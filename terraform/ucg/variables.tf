variable "cloudflare_ddns_token" {
  description = "Cloudflare API token with Zone:DNS:Edit for the DDNS zones (set via TF_VAR_cloudflare_ddns_token in terraform.secret.yaml)."
  type        = string
  sensitive   = true
}

variable "kids_wifi_passphrase" {
  description = "WPA2 passphrase for the Holton-Kids SSID (set via TF_VAR_kids_wifi_passphrase in terraform.secret.yaml)."
  type        = string
  sensitive   = true
}
