# OpenCloud — Domain Change for Laptop B (Keycloak)

Laptop A (the OpenCloud core stack) has switched its domain from the fake
`.yc` TLD to `cloud.opencloud.test.com` / `collabora.opencloud.test.com` /
`keycloak.opencloud.test.com`. This was done so OneDrive, Google Drive and
Dropbox import can work (those providers reject `.yc` as an invalid TLD).

Laptop A's side (OpenCloud, Traefik, TLS cert, Companion) is already done
and verified. **Keycloak on Laptop B is the only piece left**, because it
runs on this machine and reports its own hostname in every token/response —
it needs to be told about the new name too, or logins will fail with an
issuer mismatch.

## What's broken right now

Checked from Laptop A:

```
https://keycloak.opencloud.test.com/realms/openCloud/.well-known/openid-configuration
```

still returns:

```
"issuer":"https://keycloak.opencloud.yc/realms/openCloud"
```

but OpenCloud now expects the issuer to say `keycloak.opencloud.test.com`.
Until that matches, login will fail.

## What to change here on Laptop B

### 1. Keycloak's hostname

Find wherever Keycloak's hostname is configured — this is normally an
environment variable in this machine's `.env` or docker-compose file, named
something like `KEYCLOAK_DOMAIN` or `KC_HOSTNAME`, currently set to:

```
keycloak.opencloud.yc
```

Change it to:

```
keycloak.opencloud.test.com
```

Then restart the Keycloak container (e.g. `docker compose up -d --force-recreate keycloak`,
adjust to whatever the service is actually named here).

### 2. The `openCloud` realm's client

In Keycloak Admin Console → realm **openCloud** → **Clients** → the `web`
client (or whatever `OC_OIDC_CLIENT_ID` is set to on Laptop A — defaults to
`web`), update these three fields by **adding** the new domain (you can keep
the old `.yc` entries alongside, or remove them once the new domain is
confirmed working):

| Field | Add this |
|---|---|
| Valid redirect URIs | `https://cloud.opencloud.test.com/*` |
| Valid post logout redirect URIs | `https://cloud.opencloud.test.com/*` |
| Web origins | `https://cloud.opencloud.test.com` |

Save.

## How to verify it worked

From Laptop B (or anywhere that can reach this Keycloak), run:

```
curl -sk https://keycloak.opencloud.test.com/realms/openCloud/.well-known/openid-configuration
```

The `"issuer"` field in the response should now read:

```
"issuer":"https://keycloak.opencloud.test.com/realms/openCloud"
```

Once that's true, tell Laptop A — a login test from there will confirm the
full flow end to end.

## Nothing else changes

- LDAP config, users, groups, passwords — untouched.
- Keycloak's own admin login, realm settings, themes — untouched.
- This is a hostname/URL change only, not a data or identity change.
