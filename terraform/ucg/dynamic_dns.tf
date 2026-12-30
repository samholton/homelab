# Native Cloudflare Dynamic DNS entries managed in UniFi Network.
#
# For UniFi's Cloudflare provider:
#   host_name = full record name (e.g. home.example.com)
#   login     = Cloudflare zone name (e.g. example.com)
#   password  = Cloudflare API token (Zone:DNS:Edit), supplied via SOPS as
#               TF_VAR_cloudflare_ddns_token
#
# Each entry tracks the WAN IP independently; one token can cover multiple
# zones if it is scoped to all of them.

resource "unifi_dynamic_dns" "cloudflare" {
  for_each = local.cloudflare_ddns_records

  service   = "cloudflare"
  host_name = each.key
  login     = each.value
  password  = var.cloudflare_ddns_token
  interface = "wan"
}
