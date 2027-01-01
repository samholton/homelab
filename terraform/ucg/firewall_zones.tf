# Firewall zones managed in UniFi Network.
#
# Zone membership is owned here via `network_ids`; the managed
# `unifi_network.firewall_zone_id` attributes are left computed so the two
# sides do not fight. Default zones are imported as-is.

resource "unifi_firewall_zone" "internal" {
  name = "Internal"
  network_ids = [
    unifi_network.lan.id,
    unifi_network.iot.id,
    unifi_network.ipcam.id,
    unifi_network.guest.id,
    unifi_network.not_network.id,
  ]
}

resource "unifi_firewall_zone" "external" {
  name = "External"
  network_ids = [
    unifi_wan.internet_1.id,
    unifi_wan.internet_2.id,
  ]
}

resource "unifi_firewall_zone" "gateway" {
  name        = "Gateway"
  network_ids = []
}

resource "unifi_firewall_zone" "vpn" {
  name        = "Vpn"
  network_ids = []
}

resource "unifi_firewall_zone" "hotspot" {
  name        = "Hotspot"
  network_ids = []
}

resource "unifi_firewall_zone" "dmz" {
  name        = "Dmz"
  network_ids = []
}

resource "unifi_firewall_zone" "kids" {
  name        = "Kids"
  network_ids = [unifi_network.kids.id]
}
