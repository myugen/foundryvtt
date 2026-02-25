# FoundryVTT - Setup Guide

## Prerequisites

- Docker & Docker Compose
- [just](https://github.com/casey/just) command runner
- [FoundryVTT](https://foundryvtt.com) account with purchased license
- [DuckDNS](https://www.duckdns.org) account (free)
- A domain with DNS access (e.g. Don Dominio)

## Quick Start

### 1. Clone the repo

```bash
git clone git@github.com:<your_user>/foundryvtt.git
cd foundryvtt
```

### 2. Configure environment

```bash
cp .env.example .env
```

Edit `.env` with your credentials:

- `FOUNDRY_USERNAME` / `FOUNDRY_PASSWORD` — your foundryvtt.com credentials
- `FOUNDRY_ADMIN_KEY` — admin password for the Foundry setup screen
- `FOUNDRY_HOSTNAME` — your public hostname (e.g. `daggerheart.myugen.dev`)
- `FOUNDRY_PROXY_PORT` — `443`
- `FOUNDRY_PROXY_SSL` — `true`
- `DUCKDNS_SUBDOMAIN` — your DuckDNS subdomain
- `DUCKDNS_TOKEN` — your DuckDNS token

### 3. Configure DuckDNS

1. Go to [duckdns.org](https://www.duckdns.org) and sign in
2. Create a subdomain (e.g. `myugen`)
3. Copy the token from the top of the page
4. Paste subdomain and token in `.env`

### 4. Configure DNS

In your domain registrar, add a **CNAME** record:

- **Name**: `daggerheart` (or your preferred subdomain)
- **Target**: `myugen.duckdns.org` (your DuckDNS subdomain)

### 5. Configure port forwarding

On your router, forward ports **80** and **443** (TCP) to your machine's local IP.

### 6. Start

```bash
just up
```

### 7. Access

- **Remote**: https://daggerheart.myugen.dev
- **LAN**: run `just ip` to get the local URL

First time setup will ask you to accept the license and enter the admin key.

## Maintenance

### Backup

```bash
just backup
```

Creates a timestamped `.tar.gz` of the data directory. Keeps the last 5 backups automatically.

### Restore

```bash
just restore backups/foundryvtt_backup_XXXXXXXX_XXXXXX.tar.gz
```

Stops Foundry, restores data, and restarts.

### Update

```bash
just update
```

Creates a backup, pulls latest images, and recreates containers.

## Daggerheart System

After first login, install the Daggerheart system:

1. Go to **Game Systems** → **Install System**
2. Search for `Daggerheart`
3. Install and create a new world with the Daggerheart system

## Directory Structure

```
foundryvtt/
├── docker-compose.yml    # Service definitions
├── Caddyfile             # Caddy reverse proxy config
├── .env                  # Credentials (git-ignored)
├── .env.example          # Template for .env
├── justfile              # Task runner commands
├── scripts/
│   ├── backup.sh         # Backup data directory
│   ├── restore.sh        # Restore from backup
│   └── update.sh         # Pull & restart containers
├── docs/
│   └── setup.md          # This file
├── data/                 # Foundry data (git-ignored)
└── backups/              # Backup archives (git-ignored)
```
