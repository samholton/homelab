# UniFi/UCG stack

Manages the UCG-Fiber's UniFi Network configuration for the default site:

- `firewall_policies.tf` — zone-based firewall policies (`unifi_firewall_policy`)
- `firewall_groups.tf` — address/port groups (`unifi_firewall_group`)
- `firewall_zones.tf` — zone-based firewall zones (`unifi_firewall_zone`: Internal, External, Gateway, Vpn, Hotspot, Dmz, Kids)
- `networks.tf` — internal LAN/VLAN networks (`unifi_network`: LAN, Guest, IoT, IPCAM, NoT, Kids)
- `wan.tf` — WAN uplinks (`unifi_wan`: Internet 1, Internet 2)
- `wlan.tf` — wireless SSIDs (`unifi_wlan`: Holton, Holton-Guest, Holton-Kids, Holton-IoT, Holton-NoT)
- `dns_records.tf` — static local DNS records (`unifi_dns_record`)
- `nat_rules.tf` — V2 NAT / port-forward rules (`unifi_nat`)
- `static_routes.tf` — static routes (`unifi_static_route`)
- `dynamic_dns.tf` — native Cloudflare Dynamic DNS entries (`unifi_dynamic_dns`)

The internal networks in `networks.tf`, WAN uplinks in `wan.tf`, WLANs in
`wlan.tf`, and firewall zones in `firewall_zones.tf` are managed by Terraform.
Zone membership is owned by `unifi_firewall_zone.network_ids`, while
`unifi_network.firewall_zone_id` is left computed so the two sides do not
fight. WLAN passphrases are deliberately omitted from config/state; use
`passphrase_wo` if rotating from Terraform is ever needed. The K8s `192.168.100.0/24` subnet
is BGP-routed by kube-vip and is not a UniFi network, so firewall rules that
target it use literal IPs/CIDRs.

Because `192.168.100.0/24` is not a UniFi network, UniFi evaluates it in the
**External destination zone**: rules for internal clients reaching it belong to
`Internal → External`, and rules for internet clients belong to
`External → External`.

## Important: policy ordering is not managed by Terraform

The `ubiquiti-community/unifi` provider (v0.70.x) does not accept a client-supplied
policy `index`, and UniFi appends any **created or updated** policy to the bottom of
its source/destination zone-pair rule list. Terraform therefore cannot position a
rule relative to existing rules.

Consequences:

- Importing existing policies as-is does not change their order.
- Creating a policy appends it below the other rules in its zone pair. Updating a
  policy's fields in place preserves its existing index (observed with provider
  v0.70.2). For order-sensitive changes (for example an ALLOW that must sit above a
  BLOCK), create the allow first and the block second, recreate the block with
  `just tf-ucg apply -replace=unifi_firewall_policy.<name>` so it lands below the
  allow, or reorder the rules in the UniFi UI afterwards.
- Reordering a rule in the UniFi UI is safe: Terraform does not track `index`, so the
  next plan will still be clean as long as the rule contents did not change.

## Initial setup (one-time, performed by a Full Admin)

The UniFi account must have the **Full Admin** role (creating/updating/deleting
firewall policies through the local API returns `403 Forbidden` for limited roles).

1. Edit the encrypted secret file and replace the placeholders:

   ```bash
   sops edit terraform/ucg/terraform.secret.yaml
   ```

   Required values:

   - `UNIFI_API` — use the trusted hostname `https://unifi.samholton.com` so TLS
     verification works (the bare `192.168.2.1` certificate has no IP SAN)
   - `UNIFI_API_KEY` — API key created while signed in as the Full Admin UniFi
     Network account (skips per-run login/throttling; username/password are
     ignored when this is set)
   - `TF_VAR_cloudflare_ddns_token` — Cloudflare API token with
     `Zone → DNS → Edit` for the DDNS zones; add hostname → zone entries to
     `local.cloudflare_ddns_records` in `locals.tf`
   - `TF_VAR_kids_wifi_passphrase` — WPA2 passphrase for the `Holton-Kids`
     SSID (write-only, not stored in state)

   The S3 state-backend credentials (`AWS_ACCESS_KEY_ID` /
   `AWS_SECRET_ACCESS_KEY`) are shared with the other stacks in
   `terraform/shared/state.secret.yaml`; the justfile recipes load both files.

2. Initialise providers and state backend:

   ```bash
   just tf-ucg init
   ```

3. Confirm the state matches the controller (expect **no changes**):

   ```bash
   just tf-ucg plan
   ```

The existing firewall zones, firewall groups, firewall policies, internal
networks, WAN uplinks, WLANs, DNS records, NAT rules, static routes and dynamic
DNS entries are imported into state under the `ucg/terraform.tfstate` key.

## Day-to-day

Make all changes to managed firewall policies/groups, networks, WAN uplinks,
DNS records, NAT rules, static routes and dynamic DNS entries through Terraform
only — avoid
editing them in the UniFi UI, or the next plan will show drift.

```bash
just tf-ucg plan
just tf-ucg apply
```

If a managed object is ever created outside Terraform by mistake, either delete
it in the UI and let Terraform recreate it, or adopt it into the matching
resource block with `just tf-ucg import <address> <id>`.

## Checking state

```bash
just tf-ucg state list
```
