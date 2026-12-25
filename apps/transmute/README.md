# Transmute

Self-hosted file converter with per-user workspaces and native OIDC, deployed
with the `bjw-s` `app-template` chart.

## Layout

- `helm-release.yaml` - Transmute deployment, route, OIDC, and probes
- `pvc.yaml` - Longhorn volume for the SQLite database, uploads, and outputs
- `transmute.secret.yaml` - OIDC client credentials and session signing key
- `namespace.yaml` - `transmute` namespace

## Before the first sync

### 1. Fill in the application secret

```sh
sops edit apps/transmute/transmute.secret.yaml
```

Replace these values:

- `OIDC_CLIENT_ID` - Authentik OIDC client ID
- `OIDC_CLIENT_SECRET` - Authentik OIDC client secret

`AUTH_SECRET_KEY` is already generated and only needs to change if you want to
invalidate all existing sessions.

### 2. Configure Authentik

Transmute has two roles: **admin** and **member**. Only admins can manage users
and global cleanup settings; members can only see and manage their own files,
jobs, and API keys.

Roles are **not** mapped from Authentik groups. One Authentik group is enough
to control access, and Transmute roles are assigned in the Transmute UI.

Create a group:

- `transmute-users` - everyone allowed to use Transmute

Create an OAuth2/OpenID provider:

- Name: `Transmute`
- Client type: `Confidential`
- Redirect URI: `https://transmute.samholton.com/api/oidc/callback` (strict
  redirect)
- Scopes: `openid`, `email`, `profile`

Create an application named `Transmute` with the slug `transmute`, then bind
`transmute-users` to it. Without a policy binding, Authentik allows all of its
users to access the application.

The first account to sign in via OIDC on an empty database is automatically
promoted to admin. Every later user is created as a member. Promote additional
admins from the **Users** page in Transmute.

If you need to sign in with a local password while `OIDC_AUTO_LAUNCH` is
enabled, open `/auth?local=1`.

If you change the hostname or application slug, update `APP_URL`,
`OIDC_ISSUER_URL`, `route.hostnames`, and the Authentik redirect URI in
`helm-release.yaml`.
