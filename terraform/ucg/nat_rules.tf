# NAT rules managed in UniFi Network.

resource "unifi_nat" "port_forward_nginx_ingress_80" {
  description        = "Port Forward NGINX Ingress 80"
  type               = "DNAT"
  enabled            = true
  protocol           = "tcp_udp"
  ip_version         = "IPV4"
  in_interface       = data.unifi_network.internet_1.id
  ip_address         = local.k8s.external_ingress
  rule_index         = 0
  setting_preference = "manual"

  destination_filter = {
    filter_type = "ADDRESS_AND_PORT"
    port        = "80"
  }
}

resource "unifi_nat" "port_forward_nginx_ingress_443" {
  description        = "Port Forward NGINX Ingress 443"
  type               = "DNAT"
  enabled            = true
  protocol           = "tcp_udp"
  ip_version         = "IPV4"
  in_interface       = data.unifi_network.internet_1.id
  ip_address         = local.k8s.external_ingress
  rule_index         = 1
  setting_preference = "manual"

  destination_filter = {
    filter_type = "ADDRESS_AND_PORT"
    port        = "443"
  }
}

resource "unifi_nat" "openvpn" {
  description        = "OpenVPN"
  type               = "DNAT"
  enabled            = true
  protocol           = "tcp_udp"
  ip_version         = "IPV4"
  in_interface       = data.unifi_network.internet_1.id
  ip_address         = local.lan_hosts.openvpn
  rule_index         = 2
  setting_preference = "manual"

  destination_filter = {
    filter_type = "ADDRESS_AND_PORT"
    port        = "1194"
  }
}
