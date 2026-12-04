# Open WebUI

Deployed with the official [Open WebUI Helm chart](https://github.com/open-webui/helm-charts)
(`open-webui` 18.5.0, app 0.13.5).

## Layout

- `helm-release.yaml` - Open WebUI, ingress route, OIDC, Postgres, and OpenCode Go configuration
- `database.yaml` - CloudNativePG cluster for chat history, users, and settings
- `pvc.yaml` - Longhorn volume for uploads and the Chroma vector store
- `openwebui.secret.yaml` - OIDC client credentials, OpenCode Go API key, and session secret
- `openwebui-db.secret.yaml` - generated Postgres credentials

## Before the first sync

### 1. Fill in the application secret

```sh
sops edit apps/openwebui/openwebui.secret.yaml
```

Replace these values:

- `OAUTH_CLIENT_ID` - Authentik OIDC client ID
- `OAUTH_CLIENT_SECRET` - Authentik OIDC client secret
- `OPENAI_API_KEY` - OpenCode Go API key

`WEBUI_SECRET_KEY` and the Postgres password are already generated.

### 2. Configure Authentik

Create two groups:

- `open-webui-users` - normal access
- `open-webui-admins` - Open WebUI administrators

Add the initial administrator to both groups. The first account to sign in is
promoted to admin automatically; keeping that account in `open-webui-admins`
preserves the role once other users exist.

Create an OAuth2/OpenID provider:

- Name: `Open WebUI`
- Client type: `Confidential`
- Redirect URI: `https://ai.samholton.com/oauth/oidc/callback` (strict
  redirect)
- Scopes: `openid`, `email`, `profile`

The stock `profile` scope supplies the `groups` claim used for both role
mapping and Open WebUI group synchronization.

Open WebUI group sync is enabled, and missing groups are created automatically
from the claim on login. Open WebUI has no allowed-groups setting, so
`OAUTH_BLOCKED_GROUPS` uses a negative-lookahead regex that blocks every group
except names starting with `open-webui-`. Only those groups are created and
synchronized; all other Authentik groups are ignored.

This means the existing `open-webui-users` and `open-webui-admins` groups sync,
and you can add more `open-webui-*` groups later for finer-grained model access
without changing the regex. Membership is authoritative for synced groups:
users are added or removed at login to match their Authentik membership.

Create an application named `Open WebUI` with the slug `open-webui`, then bind
the `open-webui-users` and `open-webui-admins` groups to it with policy
bindings. This is the actual access gate; users outside those groups cannot
authorize the application.

If you change the hostname or application slug, update
`route.hostnames`, `WEBUI_URL`, `OPENID_REDIRECT_URI`, and
`sso.oidc.providerUrl` in `helm-release.yaml`.

### 3. OpenCode Go

The OpenAI-compatible base URL is:

```text
https://opencode.ai/inference/go/openai/v1
```

The model list is discovered automatically. `deepseek-v4.1-flash` is set as the
default model, and all models available to the Go subscription remain
selectable.

`OPENAI_API_CONFIGS` adds an `x-opencode-session` header built from the Open
WebUI user and chat IDs, plus a client user agent. OpenCode Go rejects requests
without a session identifier, although Open WebUI is not one of its validated
clients and Go is intended primarily for coding-agent traffic.

## Persistence

- Chat history, users, and settings live in the `openwebui-pg` CloudNativePG
  cluster.
- Uploads and the Chroma vector store live on the `openwebui-data` Longhorn PVC,
  mounted at `/app/backend/data`.
- RAG embeddings use OpenCode Go's `text-embedding-3-small` endpoint, so no
  local embedding model needs to be downloaded or run.

The login form and password signup are disabled; authentication is SSO-only.
