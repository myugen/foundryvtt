# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Self-hosted FoundryVTT server (v13) running via Docker with Caddy reverse proxy and DuckDNS for dynamic DNS. Accessible at `https://daggerheart.myugen.dev`. Currently used for **Daggerheart** by Darrington Press.

## Commands

This project uses `just` as a task runner. All commands are defined in `justfile`.

```bash
just up          # Start all services (docker compose up -d)
just down        # Stop all services
just restart     # Restart all services
just logs        # Follow all logs
just logs-foundry   # Follow Foundry logs only
just logs-caddy     # Follow Caddy logs only
just status      # Show container status
just backup      # Create timestamped backup of data/ (keeps last 5)
just restore <file> # Restore from a backup archive
just update      # Backup, pull latest images, recreate containers
just pull        # Pull latest images without restarting
just clean       # Remove stopped containers and prune unused images
just shell       # Open a shell inside the Foundry container
```

## Architecture

Three Docker services on a shared bridge network (`foundry-net`):

- **foundry** (`felddy/foundryvtt:13`) — FoundryVTT server on port 30000, data volume-mounted from `./data`
- **caddy** (`caddy:2`) — Reverse proxy with automatic Let's Encrypt SSL on ports 80/443, config in `Caddyfile`
- **duckdns** (`lscr.io/linuxserver/duckdns`) — Updates dynamic DNS so `myugen.duckdns.org` always points to the current public IP

DNS chain: `daggerheart.myugen.dev` (CNAME in Don Dominio) → `myugen.duckdns.org` → public IP.

Configuration is driven entirely by environment variables in `.env` (see `.env.example` for the template). The `data/` directory contains all Foundry runtime state (worlds, systems, modules, config, logs) and is git-ignored.

## Important Notes

- `data/` and `backups/` are git-ignored — never commit Foundry data or backup archives
- `.env` contains secrets (credentials, DuckDNS token) — only `.env.example` is tracked
- Backup script (`scripts/backup.sh`) auto-rotates, keeping the last 5 backups
- Update script (`scripts/update.sh`) always creates a backup before pulling new images
- Restore script (`scripts/restore.sh`) stops Foundry, replaces `data/`, then restarts

## Code Style

- 2-space indentation, UTF-8, LF line endings (see `.editorconfig`)
- Shell scripts use `set -euo pipefail`
