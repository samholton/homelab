# RustFS Console Route

Routes `rustfs.samholton.com` through the internal Traefik gateway to the RustFS Console running as a TrueNAS app.

- Backend: `192.168.2.25:30293` (TrueNAS LAN IP, RustFS Console port)
- TLS from Traefik to the TrueNAS app is validated with the system CA bundle; the RustFS app must use the ACME certificate covering `rustfs.samholton.com`.
- Access is protected by Authentik forward auth.

## Required external configuration

- Point `rustfs.samholton.com` at the internal Traefik VIP (`192.168.100.18`) in local DNS.
- Create an Authentik forward-auth proxy provider/application for `https://rustfs.samholton.com`.
- Enable TLS in the RustFS TrueNAS app and select the certificate covering `rustfs.samholton.com`.
