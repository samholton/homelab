# Zone-based firewall policies managed in UniFi Network.

resource "unifi_firewall_policy" "icmp_external_to_internal" {
  name       = "icmp"
  action     = "ALLOW"
  protocol   = "icmp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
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
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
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
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.gateway.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.ntp_port.id
  }
}

resource "unifi_firewall_policy" "allow_ntp_for_all_internal_to_hotspot" {
  name       = "Allow NTP for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.hotspot.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.gateway.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.ntp_port.id
  }
}

resource "unifi_firewall_policy" "allow_ntp_for_all_internal_to_vpn" {
  name       = "Allow NTP for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.vpn.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.gateway.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.ntp_port.id
  }
}

resource "unifi_firewall_policy" "allow_mqtt_from_all_internal_to_internal" {
  name       = "allow mqtt from all"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.mqtt_broker.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.mqtt_port.id
  }
}

resource "unifi_firewall_policy" "allow_mqtt_from_all_internal_to_hotspot" {
  name       = "allow mqtt from all"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.hotspot.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.mqtt_broker.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.mqtt_port.id
  }
}

resource "unifi_firewall_policy" "allow_mqtt_from_all_internal_to_external" {
  name       = "allow mqtt from all"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.mqtt_broker.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.mqtt_port.id
  }
}

resource "unifi_firewall_policy" "allow_mqtt_from_all_internal_to_vpn" {
  name       = "allow mqtt from all"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.vpn.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.mqtt_broker.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.mqtt_port.id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_internal" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.internal.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.openvpn_server.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.openvpn_port.id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_hotspot" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.hotspot.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.openvpn_server.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.openvpn_port.id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_external" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.openvpn_server.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.openvpn_port.id
  }
}

resource "unifi_firewall_policy" "allow_vpn_from_all_internal_to_vpn" {
  name       = "Allow VPN from All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.vpn.id
    matching_target    = "IP"
    ip_group_id        = unifi_firewall_group.openvpn_server.id
    port_matching_type = "OBJECT"
    port_group_id      = unifi_firewall_group.openvpn_port.id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_internal_k8s_ingress_internal_to_internal" {
  name       = "Allow Guest to Internal K8S Ingress"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "IP"
    ips             = ["192.168.100.8", "192.168.100.18"]
  }
}

resource "unifi_firewall_policy" "allow_guest_to_internal_k8s_ingress_internal_to_hotspot" {
  name       = "Allow Guest to Internal K8S Ingress"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
    matching_target = "IP"
    ips             = ["192.168.100.8", "192.168.100.18"]
  }
}

resource "unifi_firewall_policy" "allow_internal_k8s_ingress_internal_to_external" {
  name       = "Allow Internal K8S Ingress"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "IP"
    ips             = ["192.168.100.8", "192.168.100.18"]
  }
}

resource "unifi_firewall_policy" "allow_guest_to_internal_k8s_ingress_internal_to_vpn" {
  name       = "Allow Guest to Internal K8S Ingress"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
    matching_target = "IP"
    ips             = ["192.168.100.8", "192.168.100.18"]
  }
}

resource "unifi_firewall_policy" "allow_lan_to_all_internal_to_internal" {
  name       = "Allow LAN to All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.lan.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.lan.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.lan.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.lan.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.printers.id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_hotspot" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.printers.id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_external" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.printers.id
  }
}

resource "unifi_firewall_policy" "allow_guest_to_printer_internal_to_vpn" {
  name       = "Allow Guest to Printer"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.guest.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
    matching_target = "IP"
    ip_group_id     = unifi_firewall_group.printers.id
  }
}

resource "unifi_firewall_policy" "block_not_to_all_internal_to_internal" {
  name       = "Block NoT to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.not_network.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.not_network.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "block_not_to_all_internal_to_external" {
  name       = "Block NoT to All"
  action     = "BLOCK"
  protocol   = "all"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.not_network.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.not_network.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.internal.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.hotspot.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "NETWORK"
    network_ids     = [data.unifi_network.ipcam.id]
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.vpn.id
    matching_target = "ANY"
  }
}

resource "unifi_firewall_policy" "allow_k8s_ingress_external_to_external" {
  name       = "Allow K8S Ingress"
  action     = "ALLOW"
  protocol   = "tcp_udp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = ["192.168.100.7", "192.168.100.17"]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }
}

resource "unifi_firewall_policy" "allow_k8s_ingress_external_internal_to_external" {
  name       = "Allow K8S Ingress - External"
  action     = "ALLOW"
  protocol   = "tcp_udp"
  enabled    = true
  ip_version = "IPV4"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
    matching_target    = "IP"
    ips                = ["192.168.100.7", "192.168.100.17"]
    port_matching_type = "SPECIFIC"
    port               = "80,443"
  }
}

resource "unifi_firewall_policy" "allow_not_for_all_internal_to_external" {
  name       = "Allow NoT for All"
  action     = "ALLOW"
  protocol   = "all"
  enabled    = true
  ip_version = "BOTH"

  source = {
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id            = data.unifi_firewall_zone.external.id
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
    zone_id         = data.unifi_firewall_zone.internal.id
    matching_target = "ANY"
  }

  destination = {
    zone_id         = data.unifi_firewall_zone.external.id
    matching_target = "IP"
    ips             = ["192.168.100.30"]
  }
}
