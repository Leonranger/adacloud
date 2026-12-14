# Running AdaCloud (this fork) on a fresh machine

This fork of `opencloud-eu/opencloud-compose` adds:

- **AdaCloud branding** — green logo/theme, name changed from "OpenCloud" to "AdaCloud"
  (`config/opencloud/themes/`, applied via `WEB_ASSET_THEMES_PATH` in `docker-compose.yml`)
- **Extra web extensions**, bundled under `config/opencloud/apps/`: chat, office-home,
  forms, maps, planner, importer, unzip (registered in `config/opencloud/apps.yaml`)
- **ClamAV** antivirus and **Radicale** (CalDAV/CardDAV) enabled
- A CSP rule (`config/opencloud/csp.yaml`) allowing the chat extension to call `http://localhost:8787`

Everything needed to render those extras is committed to this repo. What is **not** committed
(by design, since it's either secret or machine-specific): `.env`, `/certs/*`, and local browser
profiles — see `.gitignore`.

## Two ways the original machine runs this

The machine this repo was developed on actually splits identity (Keycloak + LDAP) and search
(Tika) onto a **second machine** on the same LAN — see `idm/remote-keycloak.yml`,
`search/remote-tika.yml`, and `README-FOR-LAPTOP-B.md`. A fresh clone on a different network has
no such second machine, so **`.env.example` in this repo defaults to the self-contained,
single-machine equivalent** instead: `idm/ldap-keycloak.yml` + `search/tika.yml`, both running
locally. That's the setup these instructions assume.

## Steps

1. **Clone and enter the repo:**
   ```bash
   git clone https://github.com/Leonranger/adacloud.git
   cd adacloud
   ```

2. **Create your `.env` from the template:**
   ```bash
   cp .env.example .env
   ```
   Then edit `.env` and set real values for the placeholders currently set to `changeme`:
   `INITIAL_ADMIN_PASSWORD`, `LDAP_BIND_PASSWORD`, `KEYCLOAK_ADMIN_PASSWORD`. These must be set
   **before the first start** — changing them later has no effect on an already-initialized stack.

3. **Point the domains at this machine.** By default `OC_DOMAIN`, `COLLABORA_DOMAIN`,
   `KEYCLOAK_DOMAIN` and `TRAEFIK_DOMAIN` resolve to `*.opencloud.test`. Add entries to your
   hosts file (`/etc/hosts` or `C:\Windows\System32\drivers\etc\hosts`) pointing them at
   `127.0.0.1` (or the server's LAN IP if accessing from another device):
   ```
   127.0.0.1 cloud.opencloud.test
   127.0.0.1 collabora.opencloud.test
   127.0.0.1 keycloak.opencloud.test
   127.0.0.1 traefik.opencloud.test
   ```

4. **TLS certificates.** `INSECURE=true` in `.env.example` accepts self-signed certs. Traefik
   will generate its own on first start; your browser will show a certificate warning you can
   accept for local/testing use. For a real deployment, follow the "Local certificates" section
   in the main `README.md`.

5. **Start the stack:**
   ```bash
   docker compose up -d
   ```
   This brings up: `opencloud`, `thumbnails`, `yjs`, `collabora`, `traefik`, `clamav`,
   `radicale`, `ldap-server`, `keycloak`, `tika` — confirm with `docker compose ps`.

6. **Open `https://cloud.opencloud.test`** and log in via Keycloak. The AdaCloud logo/branding
   and the bundled extensions (chat, office-home, forms, maps, planner, importer, unzip) should
   already be visible — no extra setup needed, since they ship inside this repo.

## If you'd rather replicate the original two-machine setup

Use `idm/remote-keycloak.yml` and `search/remote-tika.yml` instead of `idm/ldap-keycloak.yml` /
`search/tika.yml` in `COMPOSE_FILE`, and point the relevant URLs/IPs in those files (and in
`.env`) at your own second machine. See `README-FOR-LAPTOP-B.md` for the domain/cert details that
setup depends on.
