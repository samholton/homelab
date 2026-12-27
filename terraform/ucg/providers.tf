# Credentials and endpoint are supplied through environment variables by
# `sops exec-env terraform/ucg/terraform.secret.yaml`:
#   UNIFI_API, UNIFI_USERNAME, UNIFI_PASSWORD, UNIFI_INSECURE
provider "unifi" {}
