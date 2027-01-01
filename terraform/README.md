# Terraform / OpenTofu

Each stack is an independent root module with its own state key in the
manually bootstrapped `terraform-state` RustFS bucket.

| Stack | Path | State key |
| --- | --- | --- |
| RustFS | `terraform/rustfs` | `rustfs/terraform.tfstate` |
| UniFi/UCG | `terraform/ucg` | `ucg/terraform.tfstate` |

## Prerequisites

- `sops` with access to the repo's age private key
- `tofu` (OpenTofu; change `justfile` if you want to use `terraform`)
- `just`

The shared S3 state-backend credentials live in
`terraform/shared/state.secret.yaml`. Each stack's own `terraform.secret.yaml`
holds only its provider credentials. All files are flat YAML so nested
`sops exec-env` calls can place their values in the environment of the `tofu`
process without writing plaintext to disk.

Rotating the `terraform-state` access key only requires updating
`terraform/shared/state.secret.yaml`.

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
4. Store its access key/secret key in `terraform/shared/state.secret.yaml` as
   `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`.

This user only has access to the Terraform state bucket.

### 2. Terraform provider admin user

Create a separate local IAM user for the RustFS Terraform provider:

- Access key: `terraform-admin`
- Secret key: generate a strong secret
- Status: `enabled`
- Policy: built-in `consoleAdmin`

Store it in `terraform/rustfs/terraform.secret.yaml` as `RUSTFS_USER` /
`RUSTFS_SECRET`.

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

- `RUSTFS_USER` / `RUSTFS_SECRET` — the RustFS Terraform admin user/key used
  by the `caberdo/rustfs` provider

The S3 state-backend keys come from `terraform/shared/state.secret.yaml`.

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

## UniFi/UCG stack

The `ucg` stack manages the UCG-Fiber's firewall policies, firewall groups,
static DNS records and NAT rules through the `ubiquiti-community/unifi`
provider. See [`ucg/README.md`](ucg/README.md) for the full workflow.

Before the first use, edit the encrypted secrets file and replace the
placeholders:

```bash
sops edit terraform/ucg/terraform.secret.yaml
```

Required values:

- `UNIFI_API` — use the trusted hostname `https://unifi.samholton.com` (the
  bare-IP certificate has no IP SAN, so TLS verification fails against it)
- `UNIFI_API_KEY` — API key created while signed in as a UniFi Network
  **Full Admin** account (limited roles receive `403 Forbidden` on firewall writes)
- `TF_VAR_cloudflare_ddns_token` — Cloudflare API token (`Zone → DNS → Edit`)
  used by the native Cloudflare Dynamic DNS entries
- `TF_VAR_kids_wifi_passphrase` — WPA2 passphrase for the `Holton-Kids` SSID

The S3 state-backend keys come from `terraform/shared/state.secret.yaml`.

The existing controller objects are already imported into state. Initialise and
verify a clean plan:

```bash
just tf-ucg init
just tf-ucg plan
```

Policy ordering is not managed by the provider: UniFi appends created/updated
policies to the bottom of their zone pair. See [`ucg/README.md`](ucg/README.md)
before changing rules that depend on order.
