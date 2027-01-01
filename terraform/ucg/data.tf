# Lookups for controller-assigned objects that are not managed by Terraform:
# built-in client QoS/user group.

data "unifi_client_qos_rate" "default" {
  name = "Default"
}

data "unifi_ap_group" "all" {
  name = "All APs"
}
