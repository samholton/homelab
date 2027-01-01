# Shared IP addresses used across firewall groups, policies, DNS records and NAT rules.
# Keep these as locals (not input variables) so there is one source of truth and
# values cannot be overridden per-run via TF_VAR_*.

locals {
  k8s = {
    network_cidr     = "192.168.100.0/24"
    external_ingress = "192.168.100.17"
    internal_ingress = "192.168.100.18"
    mqtt_broker      = "192.168.100.5"
    control_plane    = "192.168.100.30"
  }

  lan_hosts = {
    gateway = "192.168.2.1"
    printer = "192.168.2.103"
    nas     = "192.168.2.25"
    openvpn = "192.168.2.13"
  }

  openvpn_network = "10.8.0.0/16"

  kids_network = {
    subnet     = "192.168.7.1/24"
    dhcp_start = "192.168.7.50"
    dhcp_stop  = "192.168.7.254"
  }

  # Cloudflare Dynamic DNS: full hostname => Cloudflare zone name.
  cloudflare_ddns_records = {
    "samholton.com"        = "samholton.com"
    "sideyardshootout.com" = "sideyardshootout.com"
    "myforeverphotos.com"  = "myforeverphotos.com"
  }
}
