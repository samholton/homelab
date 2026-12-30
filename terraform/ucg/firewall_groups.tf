# Firewall groups (address/port groups) managed in UniFi Network.
# Keyed by the original resource label for for_each; every group here is
# referenced by at least one firewall policy.

locals {
  firewall_groups = {
    printers = {
      name = "Printers"
      type = "address-group"
      members = [
        local.lan_hosts.printer,
      ]
    }
    gateway = {
      name = "Gateway"
      type = "address-group"
      members = [
        local.lan_hosts.gateway,
      ]
    }
    openvpn_server = {
      name = "OpenVPN Server"
      type = "address-group"
      members = [
        local.lan_hosts.openvpn,
      ]
    }
    k8s_network = {
      name = "K8S Network"
      type = "address-group"
      members = [
        local.k8s.network_cidr,
      ]
    }
    mqtt_broker = {
      name = "mqtt broker"
      type = "address-group"
      members = [
        local.k8s.mqtt_broker,
      ]
    }
    ntp_port = {
      name = "NTP Port"
      type = "port-group"
      members = [
        "123",
      ]
    }
    mqtt_port = {
      name = "mqtt port"
      type = "port-group"
      members = [
        "1883",
      ]
    }
    openvpn_port = {
      name = "OpenVPN Port"
      type = "port-group"
      members = [
        "1194",
      ]
    }
  }
}

resource "unifi_firewall_group" "this" {
  for_each = local.firewall_groups

  name    = each.value.name
  type    = each.value.type
  members = each.value.members
}
