# Static DNS records managed in UniFi Network.
# Keyed by the original resource label; moved blocks below keep the existing state addresses.

locals {
  dns_records = {
    truenas = {
      name        = "truenas"
      record_type = "A"
      value       = local.lan_hosts.nas
    }
    unifi_samholton_com = {
      name        = "unifi.samholton.com"
      record_type = "A"
      value       = local.lan_hosts.gateway
    }
    rustfs_samholton_com = {
      name        = "rustfs.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    tautulli_samholton_com = {
      name        = "tautulli.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    docs_samholton_com = {
      name        = "docs.samholton.com"
      record_type = "CNAME"
      value       = "samholton.github.io"
    }
    zwave_js_samholton_com = {
      name        = "zwave-js.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    paperless_samholton_com = {
      name        = "paperless.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    node_red_samholton_com = {
      name        = "node-red.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    sonarr_samholton_com = {
      name        = "sonarr.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    radarr_samholton_com = {
      name        = "radarr.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    qb_samholton_com = {
      name        = "qb.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    prowlarr_samholton_com = {
      name        = "prowlarr.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    bazarr_samholton_com = {
      name        = "bazarr.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    grafana_samholton_com = {
      name        = "grafana.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    longhorn_samholton_com = {
      name        = "longhorn.samholton.com"
      record_type = "A"
      value       = local.k8s.internal_ingress
    }
    wildcard_samholton_com = {
      name        = "*.samholton.com"
      record_type = "A"
      value       = local.k8s.external_ingress
    }
    www_samholton_com = {
      name        = "www.samholton.com"
      record_type = "A"
      value       = local.k8s.external_ingress
    }
    samholton_com = {
      name        = "samholton.com"
      record_type = "A"
      value       = local.k8s.external_ingress
    }
    mqtt_samholton_com = {
      name        = "mqtt.samholton.com"
      record_type = "A"
      value       = local.k8s.mqtt_broker
    }
    truenas_samholton_com = {
      name        = "truenas.samholton.com"
      record_type = "A"
      value       = local.lan_hosts.nas
    }
    s3_samholton_com = {
      name        = "s3.samholton.com"
      record_type = "A"
      value       = local.lan_hosts.nas
    }
  }
}

resource "unifi_dns_record" "this" {
  for_each = local.dns_records

  name        = each.value.name
  record_type = each.value.record_type
  value       = each.value.value
  enabled     = true
}
