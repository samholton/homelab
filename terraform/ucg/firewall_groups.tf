# Firewall groups (address/port groups) managed in UniFi Network.

resource "unifi_firewall_group" "all_local_ips" {
  name = "All Local IPs"
  type = "address-group"

  members = [
    "10.0.0.0/8",
    "172.16.0.0/12",
    "192.168.0.0/16",
  ]
}

resource "unifi_firewall_group" "server" {
  name = "Server"
  type = "address-group"

  members = [
    "192.168.2.89",
  ]
}

resource "unifi_firewall_group" "printers" {
  name = "Printers"
  type = "address-group"

  members = [
    "192.168.2.103",
  ]
}

resource "unifi_firewall_group" "gateway" {
  name = "Gateway"
  type = "address-group"

  members = [
    "192.168.2.1",
  ]
}

resource "unifi_firewall_group" "plex_server" {
  name = "Plex Server"
  type = "address-group"

  members = [
    "192.168.2.25",
  ]
}

resource "unifi_firewall_group" "pihole_hosts" {
  name = "PiHole Hosts"
  type = "address-group"

  members = [
    "192.168.10.10",
    "192.168.10.11",
  ]
}

resource "unifi_firewall_group" "openvpn_server" {
  name = "OpenVPN Server"
  type = "address-group"

  members = [
    "192.168.2.13",
  ]
}

resource "unifi_firewall_group" "public_doh_resolvers" {
  name = "Public DoH Resolvers"
  type = "address-group"

  members = [
    "1.0.0.1",
    "1.1.1.1",
    "149.112.112.112",
    "8.8.4.4",
    "8.8.8.8",
    "9.9.9.9",
  ]
}

resource "unifi_firewall_group" "k8s_external_gateway" {
  name = "K8S - External Gateway"
  type = "address-group"

  members = [
    "192.168.100.7",
  ]
}

resource "unifi_firewall_group" "k8s_internal_gateway" {
  name = "K8S - Internal Gateway"
  type = "address-group"

  members = [
    "192.168.100.8",
  ]
}

resource "unifi_firewall_group" "mqtt_broker" {
  name = "mqtt broker"
  type = "address-group"

  members = [
    "192.168.100.5",
  ]
}

resource "unifi_firewall_group" "not_ports" {
  name = "NoT Ports"
  type = "port-group"

  members = [
    "1883",
    "443",
    "80",
    "8123",
    "8883",
  ]
}

resource "unifi_firewall_group" "ntp_port" {
  name = "NTP Port"
  type = "port-group"

  members = [
    "123",
  ]
}

resource "unifi_firewall_group" "smtp" {
  name = "SMTP"
  type = "port-group"

  members = [
    "25",
  ]
}

resource "unifi_firewall_group" "dns_port" {
  name = "DNS Port"
  type = "port-group"

  members = [
    "53",
  ]
}

resource "unifi_firewall_group" "plex_ports" {
  name = "Plex Ports"
  type = "port-group"

  members = [
    "1900",
    "32400",
    "32410",
    "32412",
    "32413",
    "32414",
    "32469",
  ]
}

resource "unifi_firewall_group" "mqtt_port" {
  name = "mqtt port"
  type = "port-group"

  members = [
    "1883",
  ]
}

resource "unifi_firewall_group" "openvpn_port" {
  name = "OpenVPN Port"
  type = "port-group"

  members = [
    "1194",
  ]
}
