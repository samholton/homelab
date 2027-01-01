# Wireless networks managed in UniFi Network.
#
# Passphrases are intentionally omitted: the provider keeps `passphrase` null
# when it is not configured, so existing WLAN secrets are neither stored in
# state nor sent on updates. Use `passphrase_wo` backed by SOPS if a passphrase
# ever needs to be rotated from Terraform.

resource "unifi_wlan" "holton" {
  name          = "Holton"
  network_id    = unifi_network.lan.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids  = [data.unifi_ap_group.all.id]
    mode = "all"
  }

  security     = "wpapsk"
  pmf_mode     = "disabled"
  enabled      = true
  hide_ssid    = false
  is_guest     = false
  l2_isolation = false
  no2ghz_oui   = true
  wlan_bands   = ["2g", "5g"]
}

resource "unifi_wlan" "holton_guest" {
  name          = "Holton-Guest"
  network_id    = unifi_network.guest.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids  = [data.unifi_ap_group.all.id]
    mode = "all"
  }

  security  = "wpapsk"
  pmf_mode  = "disabled"
  enabled   = true
  hide_ssid = false
  is_guest  = false
  # Isolate Guest clients from each other on the SSID. Guest -> IoT Cast and
  # Guest -> gateway/DNS rules are cross-VLAN and remain in firewall_policies.tf.
  l2_isolation = true
  no2ghz_oui   = true
  wlan_bands   = ["2g", "5g"]
}

resource "unifi_wlan" "holton_iot" {
  name          = "Holton-IoT"
  network_id    = unifi_network.iot.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids  = [data.unifi_ap_group.all.id]
    mode = "all"
  }

  security     = "wpapsk"
  pmf_mode     = "disabled"
  enabled      = true
  hide_ssid    = false
  is_guest     = false
  l2_isolation = false
  no2ghz_oui   = false
  wlan_bands   = ["2g"]
}

resource "unifi_wlan" "holton_not" {
  name          = "Holton-NoT"
  network_id    = unifi_network.not_network.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids  = [data.unifi_ap_group.all.id]
    mode = "all"
  }

  security     = "wpapsk"
  pmf_mode     = "disabled"
  enabled      = true
  hide_ssid    = false
  is_guest     = false
  l2_isolation = false
  no2ghz_oui   = false
  wlan_bands   = ["2g"]
}

resource "unifi_wlan" "holton_kids" {
  name          = "Holton-Kids"
  network_id    = unifi_network.kids.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids  = [data.unifi_ap_group.all.id]
    mode = "all"
  }

  security              = "wpapsk"
  passphrase_wo         = var.kids_wifi_passphrase
  passphrase_wo_version = 1
  pmf_mode              = "disabled"
  enabled               = true
  hide_ssid             = false
  is_guest              = false
  l2_isolation          = true
  no2ghz_oui            = true
  wlan_bands            = ["2g", "5g"]
}
