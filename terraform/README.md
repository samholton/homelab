# Terraform / OpenTofu

Each stack is an independent root module with its own state key in the
manually bootstrapped `terraform-state` RustFS bucket.

| Stack | Path | State key |
| --- | --- | --- |
| RustFS | `terraform/rustfs` | `rustfs/terraform.tfstate` |
| UniFi/UCG (future) | `terraform/ucg` | `ucg/terraform.tfstate` |

## Prerequisites

- `sops` with access to the repo's age private key
- `tofu` (OpenTofu; change `justfile` if you want to use `terraform`)
- `just`

The encrypted `terraform.secret.yaml` files live in each stack directory. They
are flat YAML so `sops exec-env` can place their values in the environment of
the `tofu` process without writing plaintext to disk.

## Manual RustFS setup

These are one-time bootstrap steps performed in the RustFS Console. Keep the
RustFS root credentials as break-glass access only.

### 1. Terraform state bucket and backend user

1. Create bucket `terraform-state` with **versioning enabled**.
2. Create a policy named `terraform-state-backend`:

   ```json
   {
     "Version": "2012-10-17",
     "Statement": [
       {
         "Sid": "ListStateBucket",
         "Effect": "Allow",
         "Action": ["s3:ListBucket", "s3:GetBucketLocation"],
         "Resource": ["arn:aws:s3:::terraform-state"]
       },
       {
         "Sid": "ReadWriteStateObjects",
         "Effect": "Allow",
         "Action": ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"],
         "Resource": ["arn:aws:s3:::terraform-state/*"]
       }
     ]
   }
   ```

3. Create a local IAM user `terraform-state` with a strong secret key and
   attach `terraform-state-backend`.
4. Store its access key/secret key in `terraform.secret.yaml` as
   `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`.

This user only has access to the Terraform state bucket.

### 2. Terraform provider admin user

Create a separate local IAM user for the RustFS Terraform provider:

- Access key: `terraform-admin`
- Secret key: generate a strong secret
- Status: `enabled`
- Policy: built-in `consoleAdmin`

Store it in `terraform.secret.yaml` as `RUSTFS_USER` / `RUSTFS_SECRET`.

Use `consoleAdmin` for this dedicated automation user; do not reuse the root
credentials or the state-backend user, and do not place this key in Kubernetes.

### 3. CNPG backup IAM users

Create these local IAM users manually in RustFS Console with no policy attached
(Terraform will attach the generated `cnpg-<cluster>-backup` policy):

- `cnpg-immich`
- `cnpg-authentik`
- `cnpg-home-assistant`
- `cnpg-nextcloud`
- `cnpg-openwebui`
- `cnpg-paperless`
- `cnpg-mfp-immich`

Store each user's key only in the corresponding app's SOPS Kubernetes Secret,
such as the Immich Barman secret. Terraform does not receive or store these
keys.

## RustFS stack

The `rustfs` stack manages the `cnpg-backups` bucket and the prefix-scoped
policy for each CNPG cluster, and attaches that policy to the matching
manually-created RustFS IAM user.

Before the first apply, edit the encrypted secrets file and replace the
placeholders:

```bash
sops edit terraform/rustfs/terraform.secret.yaml
```

Required values:

- `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY` — the `terraform-state` IAM
  user/key used by the S3 state backend
- `RUSTFS_USER` / `RUSTFS_SECRET` — the RustFS Terraform admin user/key used
  by the `caberdo/rustfs` provider

Create the CNPG IAM users listed in
[Manual RustFS setup](#3-cnpg-backup-iam-users) in RustFS Console with no policy
attached; Terraform will attach the generated policy.

Run commands through the SOPS wrapper:

```bash
just tf-rustfs init
just tf-rustfs plan
just tf-rustfs apply
```

Add future CNPG clusters in two places:

1. `cnpg_clusters` in `variables.tf`, adding an entry with the cluster's
   backup prefix
2. Create the matching `cnpg-<key>` IAM user manually in RustFS Console and
   store its key in the app's SOPS secret

Terraform creates one prefix-scoped policy per entry and attaches it to the
manually-created user, e.g. `cnpg-immich-backup` for prefix `immich-pg/`. It
fails at plan/apply with a clear error if an expected `cnpg-<key>` user does
not exist.

State is stored in the manually created `terraform-state` bucket, which must
already have versioning enabled. The backend uses `use_lockfile = true`.
