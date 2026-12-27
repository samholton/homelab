# Credentials and endpoint are supplied through environment variables by
# `sops exec-env terraform/ucg/terraform.secret.yaml`:
#   UNIFI_API, UNIFI_USERNAME, UNIFI_PASSWORD
#
# Use the trusted hostname (https://unifi.samholton.com) so TLS verification
# works; the controller's bare-IP certificate has no IP SAN.
provider "unifi" {}
