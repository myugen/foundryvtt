# FoundryVTT - Setup Guide

## Prerequisites

- Docker & Docker Compose
- [FoundryVTT](https://foundryvtt.com) account with purchased license
- [Cloudflare](https://cloudflare.com) account with a domain configured

## Quick Start

### 1. Clone the repo

```bash
git clone git@github.com:<tu_usuario>/foundryvtt.git
cd foundryvtt
```

### 2. Configure environment

```bash
cp .env.example .env
```

Edit `.env` with your credentials:

- `FOUNDRY_USERNAME` / `FOUNDRY_PASSWORD` — your foundryvtt.com credentials
- `FOUNDRY_ADMIN_KEY` — admin password for the Foundry setup screen
- `TUNNEL_TOKEN` — Cloudflare Tunnel token (see below)

### 3. Configure Cloudflare Tunnel

1. Go to [Cloudflare Zero Trust](https://one.dash.cloudflare.com/) → Networks → Tunnels
2. Create a new tunnel (e.g. `foundryvtt`)
3. Select **Docker** as environment, copy the token
4. Paste the token in `.env` as `TUNNEL_TOKEN`
5. Add a Public Hostname:
   - **Subdomain**: `daggerheart` (or whatever you prefer)
   - **Domain**: your domain
   - **Type**: `HTTP`
   - **URL**: `foundry:30000`

### 4. Start

```bash
docker compose up -d
```

### 5. Access

- **Local**: http://localhost:30000
- **Remote**: https://daggerheart.yourdomain.com

First time setup will ask you to accept the license and enter the admin key.

## Maintenance

### Backup

```bash
./scripts/backup.sh
```

Creates a timestamped `.tar.gz` of the data directory. Keeps the last 5 backups automatically.

### Restore

```bash
./scripts/restore.sh backups/foundryvtt_backup_XXXXXXXX_XXXXXX.tar.gz
```

Stops Foundry, restores data, and restarts.

### Update

```bash
./scripts/update.sh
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
├── .env                  # Credentials (git-ignored)
├── .env.example          # Template for .env
├── .gitignore
├── scripts/
│   ├── backup.sh         # Backup data directory
│   ├── restore.sh        # Restore from backup
│   └── update.sh         # Pull & restart containers
├── docs/
│   └── setup.md          # This file
├── data/                 # Foundry data (git-ignored)
└── backups/              # Backup archives (git-ignored)
```
