# OpenTofu/Terraform helpers. Secrets are decrypted into the process environment via SOPS.
# Shared S3 state-backend credentials live in terraform/shared/state.secret.yaml; each
# stack's own terraform.secret.yaml holds only its provider credentials.
# Usage: just tf-rustfs plan
#        just tf-ucg plan

tf-rustfs *ARGS:
    sops exec-env terraform/shared/state.secret.yaml 'sops exec-env terraform/rustfs/terraform.secret.yaml "tofu -chdir=terraform/rustfs {{ARGS}}"'

tf-ucg *ARGS:
    sops exec-env terraform/shared/state.secret.yaml 'sops exec-env terraform/ucg/terraform.secret.yaml "tofu -chdir=terraform/ucg {{ARGS}}"'
