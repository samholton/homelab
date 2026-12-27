# Static DNS records managed in UniFi Network.

resource "unifi_dns_record" "truenas" {
  name        = "truenas"
  record_type = "A"
  value       = "192.168.2.25"
  enabled     = true
}

resource "unifi_dns_record" "unifi_samholton_com" {
  name        = "unifi.samholton.com"
  record_type = "A"
  value       = "192.168.2.1"
  enabled     = true
}

resource "unifi_dns_record" "rustfs_samholton_com" {
  name        = "rustfs.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "tautulli_samholton_com" {
  name        = "tautulli.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "docs_samholton_com" {
  name        = "docs.samholton.com"
  record_type = "CNAME"
  value       = "samholton.github.io"
  enabled     = true
}

resource "unifi_dns_record" "zwave_js_samholton_com" {
  name        = "zwave-js.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "paperless_samholton_com" {
  name        = "paperless.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "node_red_samholton_com" {
  name        = "node-red.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "sonarr_samholton_com" {
  name        = "sonarr.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "radarr_samholton_com" {
  name        = "radarr.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "qb_samholton_com" {
  name        = "qb.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "prowlarr_samholton_com" {
  name        = "prowlarr.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "grafana_samholton_com" {
  name        = "grafana.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "longhorn_samholton_com" {
  name        = "longhorn.samholton.com"
  record_type = "A"
  value       = "192.168.100.18"
  enabled     = true
}

resource "unifi_dns_record" "wildcard_samholton_com" {
  name        = "*.samholton.com"
  record_type = "A"
  value       = "192.168.100.17"
  enabled     = true
}

resource "unifi_dns_record" "www_samholton_com" {
  name        = "www.samholton.com"
  record_type = "A"
  value       = "192.168.100.17"
  enabled     = true
}

resource "unifi_dns_record" "samholton_com" {
  name        = "samholton.com"
  record_type = "A"
  value       = "192.168.100.17"
  enabled     = true
}

resource "unifi_dns_record" "mqtt_samholton_com" {
  name        = "mqtt.samholton.com"
  record_type = "A"
  value       = "192.168.100.5"
  enabled     = true
}

resource "unifi_dns_record" "truenas_samholton_com" {
  name        = "truenas.samholton.com"
  record_type = "A"
  value       = "192.168.2.25"
  enabled     = true
}

resource "unifi_dns_record" "s3_samholton_com" {
  name        = "s3.samholton.com"
  record_type = "A"
  value       = "192.168.2.25"
  enabled     = true
}
