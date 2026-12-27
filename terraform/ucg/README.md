# UniFi/UCG stack

Manages the UCG-Fiber's UniFi Network configuration for the default site:

- `firewall_policies.tf` — zone-based firewall policies (`unifi_firewall_policy`)
- `firewall_groups.tf` — address/port groups (`unifi_firewall_group`)
- `dns_records.tf` — static local DNS records (`unifi_dns_record`)
- `nat_rules.tf` — V2 NAT / port-forward rules (`unifi_nat`)

Zones and networks are read through `data.tf`; they are **not** managed by this
stack. The K8s `192.168.100.0/24` subnet is BGP-routed by kube-vip and is not a
UniFi network, so firewall rules that target it use literal IPs/CIDRs.

## Important: policy ordering is not managed by Terraform

The `ubiquiti-community/unifi` provider (v0.70.x) does not accept a client-supplied
policy `index`, and UniFi appends any **created or updated** policy to the bottom of
its source/destination zone-pair rule list. Terraform therefore cannot position a
rule relative to existing rules.

Consequences:

- Importing existing policies as-is does not change their order.
- Editing a policy in Terraform re-appends it below the other rules in its zone pair.
  For order-sensitive changes (for example an ALLOW that must sit above a BLOCK),
  order new/updated rules in the UniFi UI afterwards, or design the rule set so the
  required order is the order in which Terraform applies the rules.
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
   - `UNIFI_USERNAME` / `UNIFI_PASSWORD` — the Full Admin UniFi Network account

   The S3 state-backend credentials (`AWS_ACCESS_KEY_ID` /
   `AWS_SECRET_ACCESS_KEY`) are shared with the other stacks in
   `terraform/shared/state.secret.yaml`; the justfile recipes load both files.

2. Initialise providers and state backend:

   ```bash
   just tf-ucg init
   ```

3. Import the existing firewall groups, firewall policies, DNS records and NAT
   rules. The script is idempotent and skips resources already in state:

   ```bash
   just tf-ucg-import
   ```

4. Confirm the import is clean (expect **no changes**):

   ```bash
   just tf-ucg plan
   ```

If the plan is not empty, check for controller-side changes since the import, or
fields that need to be added to the matching resource block (optional controller
fields are adopted on import when omitted).

## Day-to-day

```bash
just tf-ucg plan
just tf-ucg apply
```

Always import/adopt an existing resource before editing it in Terraform so the
provider updates it instead of creating a duplicate.

## Importing a newly created object later

Add the resource block to the matching `.tf` file and run:

```bash
just tf-ucg import unifi_firewall_policy.<label> <policy-id>
```

For a non-default site use `default:<id>` as the import id.

## Checking state

```bash
just tf-ucg state list
```
