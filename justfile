# OpenTofu/Terraform helpers. Secrets are decrypted into the process environment via SOPS.
# Usage: just tf-rustfs plan

tf-rustfs *ARGS:
    sops exec-env terraform/rustfs/terraform.secret.yaml 'tofu -chdir=terraform/rustfs {{ARGS}}'
