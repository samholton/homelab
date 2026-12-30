# WAN networks managed in UniFi Network.
#
# Both uplinks use DHCP; no PPPoE/static credentials are configured, so there
# are no secret values in this file. If a PPPoE or static WAN is added later,
# supply its credentials via SOPS and use `password_wo` for PPPoE passwords.

resource "unifi_wan" "internet_1" {
  name         = "Internet 1"
  networkgroup = "WAN"
  type         = "dhcp"
  type_v6      = "disabled"
  enabled      = true

  report_wan_event = true

  dns = {
    preference = "manual"
    primary    = "1.1.1.1"
    secondary  = "1.0.0.1"
  }

  load_balance = {
    type              = "weighted"
    weight            = 50
    failover_priority = 1
  }
}

resource "unifi_wan" "internet_2" {
  name         = "Internet 2"
  networkgroup = "WAN2"
  type         = "dhcp"
  type_v6      = "disabled"
  enabled      = true

  report_wan_event = false

  load_balance = {
    type              = "failover-only"
    failover_priority = 2
  }
}
