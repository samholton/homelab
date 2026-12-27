#!/usr/bin/env bash
# Import existing UniFi Network resources into Terraform state.
# Safe to re-run: resources already present in state are skipped.
#
# Usage (from repository root):
#   just tf-ucg init
#   just tf-ucg-import
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TF_DIR="$SCRIPT_DIR"
TOFU="${TOFU:-tofu}"

cd "$TF_DIR"

if [ ! -d .terraform ]; then
  echo "Terraform has not been initialised in $TF_DIR. Run: just tf-ucg init" >&2
  exit 1
fi

existing="$("$TOFU" state list 2>/dev/null || true)"

import_resource() {
  local addr="$1" id="$2"
  if grep -Fxq "$addr" <<<"$existing"; then
    echo "skip   $addr (already in state)"
  else
    echo "import $addr <- $id"
    "$TOFU" import -input=false "$addr" "$id"
  fi
}

# Firewall groups
import_resource "unifi_firewall_group.all_local_ips" "3383be3e-c316-44ba-ba8e-501321ad4c25"
import_resource "unifi_firewall_group.server" "48b0440d-e28e-4d02-8d3a-0b3ea965cd21"
import_resource "unifi_firewall_group.printers" "c593e74a-549b-4815-96ad-453d8072de3f"
import_resource "unifi_firewall_group.gateway" "f3fc12fe-5b86-4c91-ad4b-49f7e7073835"
import_resource "unifi_firewall_group.plex_server" "d3a28dff-1dd5-44bd-949e-4a950c9987fb"
import_resource "unifi_firewall_group.pihole_hosts" "342e63dc-19fa-401b-bd34-bcd44545bc2f"
import_resource "unifi_firewall_group.openvpn_server" "8f35192e-4984-4c80-bb4b-e1a2e648ec2e"
import_resource "unifi_firewall_group.public_doh_resolvers" "403f0c06-4e52-411f-b524-955a4326eae8"
import_resource "unifi_firewall_group.k8s_external_gateway" "92cacce2-ab2a-4318-b610-30fe9c49c432"
import_resource "unifi_firewall_group.k8s_internal_gateway" "9d1f4ed1-14f3-4aa7-a506-58ab42ae5b50"
import_resource "unifi_firewall_group.mqtt_broker" "2de9d4bc-34cf-470b-8440-535151ee19b2"
import_resource "unifi_firewall_group.not_ports" "907710de-f18c-43a4-b32c-a07c0cff3db5"
import_resource "unifi_firewall_group.ntp_port" "1cc0e838-ef11-4999-a68d-933f9f16e253"
import_resource "unifi_firewall_group.smtp" "26e81a15-5932-427c-94e6-717391d10b16"
import_resource "unifi_firewall_group.dns_port" "7824299b-e406-47dd-a57c-44d9af5e7df2"
import_resource "unifi_firewall_group.plex_ports" "635c23ce-a49e-48a3-8ee8-a78b441258ee"
import_resource "unifi_firewall_group.mqtt_port" "0ed1b6c5-e0f7-45c7-877c-e811e2a894d1"
import_resource "unifi_firewall_group.openvpn_port" "938a048c-d0eb-4138-af4f-24e8a9e131b0"

# Firewall policies
import_resource "unifi_firewall_policy.icmp_external_to_internal" "48a8d315-7f26-43bf-b956-738fa9f615cd"
import_resource "unifi_firewall_policy.icmp_external_to_hotspot" "c7b03143-ffbc-4488-9a4c-ec38cb7d0c44"
import_resource "unifi_firewall_policy.icmp_external_to_external" "17700cb9-dbed-409c-9525-64380cc3e1af"
import_resource "unifi_firewall_policy.icmp_external_to_vpn" "51303ac1-0151-4ab6-a003-4e2cef938765"
import_resource "unifi_firewall_policy.allow_established_related_internal_to_internal" "a93d5dcb-ef0f-41c3-82d9-20cf7984ec00"
import_resource "unifi_firewall_policy.allow_established_related_internal_to_hotspot" "9035dd77-7d71-431d-a92d-1a058a35a9aa"
import_resource "unifi_firewall_policy.allow_established_related_internal_to_external" "c09a58d1-2bce-4daa-b2bb-bc08a9ce9926"
import_resource "unifi_firewall_policy.allow_established_related_internal_to_vpn" "e618be4f-22b6-42bd-a65b-86d994ee3592"
import_resource "unifi_firewall_policy.allow_ntp_for_all_internal_to_internal" "e5639bf9-9da7-422c-94b5-a8a4023689c1"
import_resource "unifi_firewall_policy.allow_ntp_for_all_internal_to_hotspot" "c1a271a9-1b34-4581-ad6b-0ff51c80f557"
import_resource "unifi_firewall_policy.allow_ntp_for_all_internal_to_vpn" "d967f880-930b-4caa-9c5b-1b2260cca0e1"
import_resource "unifi_firewall_policy.allow_mqtt_from_all_internal_to_internal" "30ca2aee-526b-4e61-a177-b7eab24a4a44"
import_resource "unifi_firewall_policy.allow_mqtt_from_all_internal_to_hotspot" "4da35843-f6a3-4d1b-ad17-c02f30f8f0e0"
import_resource "unifi_firewall_policy.allow_mqtt_from_all_internal_to_external" "0d639776-7677-4926-93de-61817011c6df"
import_resource "unifi_firewall_policy.allow_mqtt_from_all_internal_to_vpn" "6f8b2f1a-670c-416a-a1de-cec946a62a0f"
import_resource "unifi_firewall_policy.allow_vpn_from_all_internal_to_internal" "de6e940b-2edd-4985-9cc0-3650dba2dfe5"
import_resource "unifi_firewall_policy.allow_vpn_from_all_internal_to_hotspot" "cc913756-1afa-4fd4-8e48-bdd3bb549fe1"
import_resource "unifi_firewall_policy.allow_vpn_from_all_internal_to_external" "273309bd-e26a-4d0d-9c23-1ebbc93d1494"
import_resource "unifi_firewall_policy.allow_vpn_from_all_internal_to_vpn" "5143cdce-fd42-408d-8838-f95cfa60c9cf"
import_resource "unifi_firewall_policy.allow_guest_to_internal_k8s_ingress_internal_to_internal" "ea85ab1d-ae47-4265-b475-285b7d018ff9"
import_resource "unifi_firewall_policy.allow_guest_to_internal_k8s_ingress_internal_to_hotspot" "01192110-251a-4cf6-96d1-f833a0552770"
import_resource "unifi_firewall_policy.allow_internal_k8s_ingress_internal_to_external" "50b0673b-ebd8-48d1-b043-9b8c188f365b"
import_resource "unifi_firewall_policy.allow_guest_to_internal_k8s_ingress_internal_to_vpn" "7a068c29-6c92-44c2-a835-67b22ac10fbd"
import_resource "unifi_firewall_policy.allow_lan_to_all_internal_to_internal" "3e874ee1-be5a-4b7d-a70f-05a6b2f206b5"
import_resource "unifi_firewall_policy.allow_lan_to_all_internal_to_hotspot" "588669f1-9fea-435e-8fdb-25b2ae458f58"
import_resource "unifi_firewall_policy.allow_lan_to_all_internal_to_external" "cd7be3fa-7638-4345-b77b-bc7b264bcaa1"
import_resource "unifi_firewall_policy.allow_lan_to_all_internal_to_vpn" "72e061ec-3741-42e1-865c-a0b96c02f673"
import_resource "unifi_firewall_policy.allow_guest_to_printer_internal_to_internal" "842bf953-f938-425b-a198-d124f7af8c2e"
import_resource "unifi_firewall_policy.allow_guest_to_printer_internal_to_hotspot" "da5e9ac2-e9f3-4fb5-94d1-90da126ee648"
import_resource "unifi_firewall_policy.allow_guest_to_printer_internal_to_external" "25e765ab-877a-43cf-bd21-a66fd911fc13"
import_resource "unifi_firewall_policy.allow_guest_to_printer_internal_to_vpn" "a1ba40ab-f9c1-4900-8609-d285ab46b132"
import_resource "unifi_firewall_policy.block_not_to_all_internal_to_internal" "381ac217-d86b-4790-a4c3-065b1ce57990"
import_resource "unifi_firewall_policy.block_not_to_all_internal_to_hotspot" "0bd97492-9034-4b3c-b881-f0d048131764"
import_resource "unifi_firewall_policy.block_not_to_all_internal_to_external" "c93bc42c-9124-431d-a630-5d0b3eeb51c4"
import_resource "unifi_firewall_policy.block_not_to_all_internal_to_vpn" "201ab660-0180-4e92-afb9-20a362521e7d"
import_resource "unifi_firewall_policy.block_ipcam_to_all_internal_to_internal" "f009e651-68a0-4b74-b0c4-60ae1bc566ef"
import_resource "unifi_firewall_policy.block_ipcam_to_all_internal_to_hotspot" "c64df832-b539-45cf-ae3b-86adb97826bf"
import_resource "unifi_firewall_policy.block_ipcam_to_all_internal_to_external" "c938ce63-812d-420a-9205-b7c24055b625"
import_resource "unifi_firewall_policy.block_ipcam_to_all_internal_to_vpn" "f4ff2377-1ff9-4338-9927-767e9ac05bd6"
import_resource "unifi_firewall_policy.allow_k8s_ingress_external_to_external" "a8e4d9f4-a70d-421b-ab91-cf6693d43eae"
import_resource "unifi_firewall_policy.allow_k8s_ingress_external_internal_to_external" "47267165-ecb8-422f-a593-7c2956ff32c5"
import_resource "unifi_firewall_policy.allow_not_for_all_internal_to_external" "84dfa6f0-73d1-48a5-a803-3c5af54cc0df"
import_resource "unifi_firewall_policy.allow_k8s_cp_vip_internal_to_external" "414093dd-c8f1-4545-ba0d-0279498eb965"

# DNS records
import_resource "unifi_dns_record.truenas" "1693ca39-e7e7-4b29-868a-9cefabb9552c"
import_resource "unifi_dns_record.unifi_samholton_com" "d93a7d3b-99fc-4bf5-9eb9-b619ee4705ea"
import_resource "unifi_dns_record.rustfs_samholton_com" "b46c0f9a-bcf4-4726-9551-a50ac118d32b"
import_resource "unifi_dns_record.tautulli_samholton_com" "eb91465a-8b76-4d07-bb54-14e343a0da77"
import_resource "unifi_dns_record.docs_samholton_com" "b1d0cd14-84a9-462c-a47e-7005a0ab0a63"
import_resource "unifi_dns_record.zwave_js_samholton_com" "22342e2d-b417-4a79-b610-13c27ed7cd64"
import_resource "unifi_dns_record.paperless_samholton_com" "4ede0179-27a2-4538-8552-03bc94286f6d"
import_resource "unifi_dns_record.node_red_samholton_com" "ca0a5b49-e792-4b08-9b97-01ec5fbe81c9"
import_resource "unifi_dns_record.sonarr_samholton_com" "f3294785-8ef2-4eb4-b9f6-210eda86b3b0"
import_resource "unifi_dns_record.radarr_samholton_com" "7e526377-106f-4614-9775-899bd200bde0"
import_resource "unifi_dns_record.qb_samholton_com" "f795d0fa-e9c6-4fdb-ab0b-c0f17d527095"
import_resource "unifi_dns_record.prowlarr_samholton_com" "559af33f-1ebf-4251-8b87-a2b9e421de34"
import_resource "unifi_dns_record.grafana_samholton_com" "cbb785d5-9da0-464d-b277-b7b3a462caf9"
import_resource "unifi_dns_record.longhorn_samholton_com" "32143acc-59da-4504-966a-ba16a4150148"
import_resource "unifi_dns_record.wildcard_samholton_com" "79b2fc6d-ad25-4274-9c87-f07b99126ff8"
import_resource "unifi_dns_record.www_samholton_com" "3973930b-edbd-44b0-8cf0-fed704fcc6bd"
import_resource "unifi_dns_record.samholton_com" "316346c9-fe49-4146-b21a-28d0e88e3fe5"
import_resource "unifi_dns_record.mqtt_samholton_com" "a830c021-a5bf-4c3a-ae80-992e2f7a68a6"
import_resource "unifi_dns_record.truenas_samholton_com" "923f2ec7-a9bd-41d7-814b-9761c0581b62"
import_resource "unifi_dns_record.s3_samholton_com" "3454f9f3-ba4a-42e0-b5c8-00478e8b6f93"

# NAT rules
import_resource "unifi_nat.port_forward_nginx_ingress_80" "5ab31ef6-4fae-4de4-8707-12a861ba35c9"
import_resource "unifi_nat.port_forward_nginx_ingress_443" "7365a6b2-a57f-43cc-9fd7-1518bb0a5189"
import_resource "unifi_nat.openvpn" "19900620-04a8-470b-a4de-bbfcbbf34c9f"

echo
echo "Import complete. Next: just tf-ucg plan"
