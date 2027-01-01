# Zone-based firewall policies managed in UniFi Network.

resource "unifi_firewall_policy" "icmp_external_to_internal" {
  name       = "icmp"
  action     = "ALLOW"
  protocol   = "icmp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "icmp_external_to_hotspot" {
  name       = "icmp"
  action     = "ALLOW"
  protocol   = "icmp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "icmp_external_to_external" {
  name       = "icmp"
  action     = "ALLOW"
  protocol   = "icmp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "icmp_external_to_vpn" {
  name       = "icmp"
  action     = "ALLOW"
  protocol   = "icmp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_established_related_internal_to_internal" {
  name                  = "Allow Established / Related"
  action                = "ALLOW"
  protocol              = "all"
  enabled               = true
  ip_version            = "IPV4"
  connection_state_type = "RESPOND_ONLY"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_established_related_internal_to_hotspot" {
  name                  = "Allow Established / Related"
  action                = "ALLOW"
  protocol              = "all"
  enabled               = true
  ip_version            = "IPV4"
  connection_state_type = "RESPOND_ONLY"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_established_related_internal_to_external" {
  name                  = "Allow Established / Related"
  action                = "ALLOW"
  protocol              = "all"
  enabled               = false
  ip_version            = "IPV4"
  connection_state_type = "RESPOND_ONLY"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_established_related_internal_to_vpn" {
  name                  = "Allow Established / Related"
  action                = "ALLOW"
  protocol              = "all"
  enabled               = true
  ip_version            = "IPV4"
  connection_state_type = "RESPOND_ONLY"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_ntp_for_all_internal_to_internal" {
  name       = "Allow NTP for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["gateway"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["ntp_port"].id
  }
}

resource "unifi_firewall_policy" "allow_ntp_for_all_internal_to_hotspot" {
  name       = "Allow NTP for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.hotspot.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["gateway"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["ntp_port"].id
  }
}

resource "unifi_firewall_policy" "allow_ntp_for_all_internal_to_vpn" {
  name       = "Allow NTP for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.vpn.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["gateway"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["ntp_port"].id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_internal" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["openvpn_server"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["openvpn_port"].id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_hotspot" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.hotspot.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["openvpn_server"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["openvpn_port"].id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_external" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["openvpn_server"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["openvpn_port"].id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_vpn" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.vpn.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["openvpn_server"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["openvpn_port"].id
  }
}

resource "unifi_firewall_policy" "allow_lan_to_all_internal_to_internal" {
  name       = "Allow LAN to All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_lan_to_all_internal_to_hotspot" {
  name       = "Allow LAN to All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_lan_to_all_internal_to_external" {
  name       = "Allow LAN to All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = false
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_lan_to_all_internal_to_vpn" {
  name       = "Allow LAN to All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_internal" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["printers"].id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_hotspot" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["printers"].id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_external" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["printers"].id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_vpn" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["printers"].id
  }
}

resource "unifi_firewall_policy" "block_not_to_all_internal_to_internal" {
  name       = "Block NoT to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"
  logging    = true

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_not_to_all_internal_to_hotspot" {
  name       = "Block NoT to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_not_to_all_internal_to_vpn" {
  name       = "Block NoT to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_ipcam_to_all_internal_to_internal" {
  name       = "Block IPCAM to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_ipcam_to_all_internal_to_hotspot" {
  name       = "Block IPCAM to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_ipcam_to_all_internal_to_external" {
  name       = "Block IPCAM to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_ipcam_to_all_internal_to_vpn" {
  name       = "Block IPCAM to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_not_for_all_internal_to_external" {
  name       = "Allow NoT for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "BOTH"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "ANY"
    port_matching_type = "SPECIFIC"
    port               = "123"
  }
}

resource "unifi_firewall_policy" "allow_k8s_cp_vip_internal_to_external" {
  name       = "Allow K8S CP VIP"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "BOTH"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ips             = [local.k8s.control_plane]
  }
}

# ---------------------------------------------------------------------------
# The K8S VIP subnet is BGP-routed and not a UniFi network, so UniFi evaluates
# it in the External destination zone:
#   internal clients -> K8S VIPs : Internal -> External
#   internet         -> K8S VIPs : External -> External
# ---------------------------------------------------------------------------

# Internal -> External (LAN/Guest/IoT/NoT reaching the K8S VIPs)

resource "unifi_firewall_policy" "allow_lan_to_k8s_network_internal_to_external" {
  name        = "Allow LAN to K8S Network"
  description = "Trusted LAN may reach all K8S VIPs in ${local.k8s.network_cidr} (Traefik gateways, MQTT broker)."
  action      = "ALLOW"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["k8s_network"].id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_k8s_gateways_internal_to_external" {
  name        = "Allow Guest to K8S Gateways"
  description = "Guest devices may reach the Traefik gateways ${local.k8s.external_ingress}/${local.k8s.internal_ingress} on HTTP/HTTPS (80,443) only."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = [local.k8s.external_ingress, local.k8s.internal_ingress]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }

  depends_on = [unifi_firewall_policy.allow_lan_to_k8s_network_internal_to_external]
}

resource "unifi_firewall_policy" "block_guest_to_k8s_network_internal_to_external" {
  name        = "Block Guest to K8S Network"
  description = "Guest devices are blocked from all K8S VIPs except the gateway allow above (blocks MQTT ${local.k8s.mqtt_broker}, control plane ${local.k8s.control_plane}, future VIPs)."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["k8s_network"].id
  }

  depends_on = [unifi_firewall_policy.allow_guest_to_k8s_gateways_internal_to_external]
}

resource "unifi_firewall_policy" "allow_iot_to_k8s_gateways_internal_to_external" {
  name        = "Allow IoT to K8S Gateways"
  description = "IoT devices may reach the external Traefik gateway ${local.k8s.external_ingress} on HTTP/HTTPS (80,443) only (e.g. Plex at plex.samholton.com)."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.iot.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = [local.k8s.external_ingress]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }

  depends_on = [unifi_firewall_policy.block_guest_to_k8s_network_internal_to_external]
}

# Creating this policy appends it to the bottom of the Internal -> External
# list, while an in-place update preserves its existing index. After the allow
# rule above is created, reorder the two in the UniFi UI or recreate this block
# with `-replace=...block_iot_to_k8s_network_internal_to_external` so it lands
# below the allow.
resource "unifi_firewall_policy" "block_iot_to_k8s_network_internal_to_external" {
  name        = "Block IoT to K8S Network"
  description = "IoT devices are blocked from all K8S VIPs except the external gateway allow above (blocks MQTT ${local.k8s.mqtt_broker}, internal gateway ${local.k8s.internal_ingress}, control plane ${local.k8s.control_plane}, future VIPs)."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.iot.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["k8s_network"].id
  }

  depends_on = [unifi_firewall_policy.allow_iot_to_k8s_gateways_internal_to_external]
}

resource "unifi_firewall_policy" "allow_not_to_mqtt_internal_to_external" {
  name        = "Allow NoT to MQTT"
  description = "Local-only (NoT) devices may reach the MQTT broker ${local.k8s.mqtt_broker} on port 1883 only."
  action      = "ALLOW"
  protocol    = "tcp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["mqtt_broker"].id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.this["mqtt_port"].id
  }

  depends_on = [unifi_firewall_policy.block_iot_to_k8s_network_internal_to_external]
}

# Re-created so it is appended after the MQTT allow (the existing policy sits
# above newly created rules and would otherwise shadow it).
resource "unifi_firewall_policy" "block_not_to_all_egress_internal_to_external" {
  name        = "Block NoT to All"
  description = "NoT devices are blocked from all External destinations (internet and other K8S VIPs); must stay below the MQTT allow."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  depends_on = [unifi_firewall_policy.allow_not_to_mqtt_internal_to_external]
}

# External -> External (internet reaching the public gateway VIP)

resource "unifi_firewall_policy" "allow_internet_to_external_gateway_external_to_external" {
  name        = "Allow Internet to External Gateway"
  description = "Public internet may reach the external Traefik gateway ${local.k8s.external_ingress} on HTTP/HTTPS (DNAT port forwards 80,443)."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = [local.k8s.external_ingress]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }
}

resource "unifi_firewall_policy" "block_internet_to_k8s_network_external_to_external" {
  name        = "Block Internet to K8S Network"
  description = "Public internet is blocked from all K8S VIPs except the external gateway allow above (${local.k8s.mqtt_broker}, ${local.k8s.internal_ingress}, ${local.k8s.control_plane}, future VIPs)."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["k8s_network"].id
  }

  depends_on = [unifi_firewall_policy.allow_internet_to_external_gateway_external_to_external]
}

# ---------------------------------------------------------------------------
# Guest isolation (Guest VLAN): internet + Traefik gateways + Cast + printer
# only. Explicit allows must sit above the Guest block rules.
# ---------------------------------------------------------------------------

resource "unifi_firewall_policy" "allow_guest_to_iot_cast_tcp_internal_to_internal" {
  name        = "Allow Guest to IoT Cast (TCP)"
  description = "Guest devices may control/cast to IoT Google Cast devices (TCP 8008,8009,8443)."
  action      = "ALLOW"
  protocol    = "tcp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "NETWORK"
    network_ids        = [unifi_network.iot.id]
    port_matching_type = "SPECIFIC"
    port               = "8008,8009,8443"
  }
}

resource "unifi_firewall_policy" "allow_guest_to_iot_cast_udp_internal_to_internal" {
  name        = "Allow Guest to IoT Cast (UDP)"
  description = "Guest devices may cast media and use mDNS to IoT devices (UDP 5353,32768-60999)."
  action      = "ALLOW"
  protocol    = "udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "NETWORK"
    network_ids        = [unifi_network.iot.id]
    port_matching_type = "SPECIFIC"
    port               = "5353,32768-60999"
  }

  depends_on = [unifi_firewall_policy.allow_guest_to_iot_cast_tcp_internal_to_internal]
}

resource "unifi_firewall_policy" "allow_guest_dns_to_gateway_internal_to_internal" {
  name        = "Allow Guest DNS to Gateway"
  description = "Guest devices may send DNS queries to the UCG gateway address ${local.lan_hosts.gateway} (port 53)."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["gateway"].id
    port_matching_type = "SPECIFIC"
    port               = "53"
  }

  depends_on = [unifi_firewall_policy.allow_guest_to_iot_cast_udp_internal_to_internal]
}

resource "unifi_firewall_policy" "block_guest_to_iot_internal_to_internal" {
  name        = "Block Guest to IoT"
  description = "Guest devices are blocked from IoT except the Cast ports allowed above."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.iot.id]
  }

  depends_on = [unifi_firewall_policy.allow_guest_dns_to_gateway_internal_to_internal]
}

resource "unifi_firewall_policy" "block_guest_to_lan_internal_to_internal" {
  name        = "Block Guest to LAN"
  description = "Guest devices are blocked from the trusted LAN (workstations, Proxmox, K8s nodes, NAS, management) except the existing Guest->Printer allow above."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  depends_on = [unifi_firewall_policy.block_guest_to_iot_internal_to_internal]
}

resource "unifi_firewall_policy" "block_guest_to_not_internal_to_internal" {
  name        = "Block Guest to NoT"
  description = "Guest devices are blocked from the local-only (NoT) network."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  depends_on = [unifi_firewall_policy.block_guest_to_lan_internal_to_internal]
}

resource "unifi_firewall_policy" "block_guest_to_ipcam_internal_to_internal" {
  name        = "Block Guest to IPCAM"
  description = "Guest devices are blocked from the camera (IPCAM) network."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.guest.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  depends_on = [unifi_firewall_policy.block_guest_to_not_internal_to_internal]
}

# ---------------------------------------------------------------------------
# Kids zone: internet + Traefik gateways + Cast + printer + DNS only.
# A custom UniFi zone blocks Internal <-> Kids and Kids -> Kids by default;
# the explicit blocks below mirror the Guest isolation rules and keep the
# intent visible in Terraform.
# ---------------------------------------------------------------------------

resource "unifi_firewall_policy" "allow_kids_to_k8s_gateways_kids_to_external" {
  name        = "Allow Kids to K8S Gateways"
  description = "Kids devices may reach the Traefik gateways ${local.k8s.external_ingress}/${local.k8s.internal_ingress} on HTTP/HTTPS (80,443) only."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = [local.k8s.external_ingress, local.k8s.internal_ingress]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }
}

resource "unifi_firewall_policy" "block_kids_to_k8s_network_kids_to_external" {
  name        = "Block Kids to K8S Network"
  description = "Kids devices are blocked from all K8S VIPs except the gateway allow above (blocks MQTT ${local.k8s.mqtt_broker}, control plane ${local.k8s.control_plane}, future VIPs)."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["k8s_network"].id
  }

  depends_on = [unifi_firewall_policy.allow_kids_to_k8s_gateways_kids_to_external]
}

resource "unifi_firewall_policy" "allow_kids_to_internet_kids_to_external" {
  name        = "Allow Kids to Internet"
  description = "Kids devices may reach the internet; K8S VIPs were handled by the specific allow/block rules above."
  action      = "ALLOW"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  depends_on = [unifi_firewall_policy.block_kids_to_k8s_network_kids_to_external]
}

resource "unifi_firewall_policy" "allow_kids_dns_to_gateway_kids_to_internal" {
  name        = "Allow Kids DNS to Gateway"
  description = "Kids devices may send DNS queries to the UCG gateway address ${local.lan_hosts.gateway} (port 53)."
  action      = "ALLOW"
  protocol    = "tcp_udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.this["gateway"].id
    port_matching_type = "SPECIFIC"
    port               = "53"
  }
}

resource "unifi_firewall_policy" "allow_kids_to_printer_kids_to_internal" {
  name        = "Allow Kids to Printer"
  description = "Kids devices may reach the Brother printer ${local.lan_hosts.printer}."
  action      = "ALLOW"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.this["printers"].id
  }

  depends_on = [unifi_firewall_policy.allow_kids_dns_to_gateway_kids_to_internal]
}

resource "unifi_firewall_policy" "allow_kids_to_iot_cast_tcp_kids_to_internal" {
  name        = "Allow Kids to IoT Cast (TCP)"
  description = "Kids devices may control/cast to IoT Google Cast devices (TCP 8008,8009,8443)."
  action      = "ALLOW"
  protocol    = "tcp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "NETWORK"
    network_ids        = [unifi_network.iot.id]
    port_matching_type = "SPECIFIC"
    port               = "8008,8009,8443"
  }

  depends_on = [unifi_firewall_policy.allow_kids_to_printer_kids_to_internal]
}

resource "unifi_firewall_policy" "allow_kids_to_iot_cast_udp_kids_to_internal" {
  name        = "Allow Kids to IoT Cast (UDP)"
  description = "Kids devices may cast media and use mDNS to IoT devices (UDP 5353,32768-60999)."
  action      = "ALLOW"
  protocol    = "udp"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id            = unifi_firewall_zone.internal.id
    matching_target    = "NETWORK"
    network_ids        = [unifi_network.iot.id]
    port_matching_type = "SPECIFIC"
    port               = "5353,32768-60999"
  }

  depends_on = [unifi_firewall_policy.allow_kids_to_iot_cast_tcp_kids_to_internal]
}

resource "unifi_firewall_policy" "block_kids_to_iot_kids_to_internal" {
  name        = "Block Kids to IoT"
  description = "Kids devices are blocked from IoT except the Cast ports allowed above."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.iot.id]
  }

  depends_on = [unifi_firewall_policy.allow_kids_to_iot_cast_udp_kids_to_internal]
}

resource "unifi_firewall_policy" "block_kids_to_lan_kids_to_internal" {
  name        = "Block Kids to LAN"
  description = "Kids devices are blocked from the trusted LAN (workstations, Proxmox, K8s nodes, NAS, management) except the Kids->Printer allow above."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.lan.id]
  }

  depends_on = [unifi_firewall_policy.block_kids_to_iot_kids_to_internal]
}

resource "unifi_firewall_policy" "block_kids_to_not_kids_to_internal" {
  name        = "Block Kids to NoT"
  description = "Kids devices are blocked from the local-only (NoT) network."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.not_network.id]
  }

  depends_on = [unifi_firewall_policy.block_kids_to_lan_kids_to_internal]
}

resource "unifi_firewall_policy" "block_kids_to_ipcam_kids_to_internal" {
  name        = "Block Kids to IPCAM"
  description = "Kids devices are blocked from the camera (IPCAM) network."
  action      = "BLOCK"
  protocol    = "all"
  enabled     = true
  ip_version  = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.kids.id]
  }

  destination = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [unifi_network.ipcam.id]
  }

  depends_on = [unifi_firewall_policy.block_kids_to_not_kids_to_internal]
}

# Internal -> Kids return traffic. UniFi's predefined Internal -> Kids policy
# is Block All with no matching return rule (unlike External -> Kids, which has
# "Allow Return Traffic"). Without this, replies from Internal hosts (IoT Cast,
# printer, DNS gateway, and BGP-routed K8S gateways via the LAN interface) are
# dropped, so the Kids-initiated connections never complete.
resource "unifi_firewall_policy" "allow_return_traffic_internal_to_kids" {
  name                  = "Allow Return Traffic to Kids"
  description           = "Allow established/related return traffic from Internal hosts to Kids (replies to Kids-initiated Cast, printer, DNS and gateway connections)."
  action                = "ALLOW"
  protocol              = "all"
  connection_state_type = "RESPOND_ONLY"
  enabled               = true
  ip_version            = "IPV4"

  source = {
    zone_id         = unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = unifi_firewall_zone.kids.id
    matching_target = "ANY"
  }
}
