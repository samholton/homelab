# Internal networks managed in UniFi Network.
#
# WAN networks are managed in wan.tf; firewall zones are managed in
# firewall_zones.tf. `firewall_zone_id` is left unset/computed because zone
# membership is owned by `unifi_firewall_zone.network_ids`.

resource "unifi_network" "lan" {
  name               = "LAN"
  subnet             = "192.168.2.1/24"
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"
  domain_name        = "lan"

  dhcp_server = {
    enabled           = true
    start             = "192.168.2.50"
    stop              = "192.168.2.254"
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }

  dhcp_guarding = {
    enabled = true
    servers = ["192.168.2.1"]
  }
}

resource "unifi_network" "guest" {
  name               = "Guest"
  subnet             = "192.168.3.1/24"
  vlan               = 3
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"

  dhcp_server = {
    enabled           = true
    start             = "192.168.3.50"
    stop              = "192.168.3.254"
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }
}

resource "unifi_network" "iot" {
  name               = "IoT"
  subnet             = "192.168.4.1/24"
  vlan               = 4
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"

  dhcp_server = {
    enabled           = true
    start             = "192.168.4.50"
    stop              = "192.168.4.254"
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }
}

resource "unifi_network" "ipcam" {
  name               = "IPCAM"
  subnet             = "192.168.5.1/24"
  vlan               = 5
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"

  dhcp_server = {
    enabled           = true
    start             = "192.168.5.50"
    stop              = "192.168.5.254"
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }
}

resource "unifi_network" "not_network" {
  name               = "NoT"
  subnet             = "192.168.6.1/24"
  vlan               = 6
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"

  dhcp_server = {
    enabled           = true
    start             = "192.168.6.50"
    stop              = "192.168.6.254"
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }
}

resource "unifi_network" "kids" {
  name               = "Kids"
  subnet             = local.kids_network.subnet
  vlan               = 7
  enabled            = true
  purpose            = "corporate"
  setting_preference = "manual"

  dhcp_server = {
    enabled           = true
    start             = local.kids_network.dhcp_start
    stop              = local.kids_network.dhcp_stop
    gateway_enabled   = false
    conflict_checking = true
    leasetime         = "24h0m0s"
  }
}
