# RustFS Console Route

Routes `rustfs.samholton.com` through the internal Traefik gateway to the RustFS Console running as a TrueNAS app.

- Backend: `192.168.2.25:30293` (TrueNAS LAN IP, RustFS Console port)
- TLS from Traefik to the TrueNAS app is validated with the system CA bundle; the RustFS app must use the ACME certificate covering `rustfs.samholton.com`.
- The Console is only exposed on the internal Traefik gateway. Authentication is handled natively by RustFS OIDC SSO against Authentik.

## Required external configuration

- Point `rustfs.samholton.com` at the internal Traefik VIP (`192.168.100.18`) in local DNS.
- Enable TLS in the RustFS TrueNAS app and select the certificate covering `rustfs.samholton.com`.
- In Authentik, create a confidential OAuth2/OpenID provider and application for `https://rustfs.samholton.com` with redirect URI `https://rustfs.samholton.com/rustfs/admin/v3/oidc/callback/default`, and configure RustFS with the provider details.
- Emit a dedicated flat claim containing only exact RustFS policy names (for example `consoleAdmin`, `readwrite`, `readonly`) and configure RustFS to use it; do not rely on Authentik's default `groups` claim.
