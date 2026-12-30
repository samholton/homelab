variable "cloudflare_ddns_token" {
  description = "Cloudflare API token with Zone:DNS:Edit for the DDNS zones (set via TF_VAR_cloudflare_ddns_token in terraform.secret.yaml)."
  type        = string
  sensitive   = true
}
