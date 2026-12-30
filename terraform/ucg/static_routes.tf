# Static routes managed in UniFi Network.

resource "unifi_static_route" "openvpn" {
  name     = "OpenVPN"
  type     = "nexthop-route"
  network  = local.openvpn_network
  next_hop = local.lan_hosts.openvpn
  enabled  = true
  # The controller does not report a distance for this route (it treats it as
  # the default). The provider requires a value, so keep the live route as-is.
  distance = 1

  lifecycle {
    ignore_changes = [distance]
  }
}
