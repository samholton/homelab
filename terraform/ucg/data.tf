# Lookups for controller-assigned IDs (zones, networks). These are not managed by Terraform.

data "unifi_firewall_zone" "external" {
  name = "External"
}

data "unifi_firewall_zone" "hotspot" {
  name = "Hotspot"
}

data "unifi_firewall_zone" "internal" {
  name = "Internal"
}

data "unifi_firewall_zone" "vpn" {
  name = "Vpn"
}

data "unifi_network" "guest" {
  name = "Guest"
}

data "unifi_network" "internet_1" {
  name = "Internet 1"
}

data "unifi_network" "ipcam" {
  name = "IPCAM"
}

data "unifi_network" "lan" {
  name = "LAN"
}

data "unifi_network" "not_network" {
  name = "NoT"
}

data "unifi_network" "iot" {
  name = "IoT"
}
