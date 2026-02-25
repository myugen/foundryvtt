# 🎲 FoundryVTT Server

Self-hosted [Foundry Virtual Tabletop](https://foundryvtt.com) server running on Docker with [Caddy](https://caddyserver.com) reverse proxy (automatic HTTPS) and [DuckDNS](https://www.duckdns.org) for dynamic DNS.

Currently running **Daggerheart** by Darrington Press.

## Quick Start

```bash
cp .env.example .env
# Edit .env with your credentials
just up
```

See [docs/setup.md](docs/setup.md) for the full setup guide.

## Commands

Run `just` to see all available commands. Key ones:

| Command | Description |
|---|---|
| `just up` | Start all services |
| `just down` | Stop all services |
| `just logs` | Follow all logs |
| `just backup` | Backup Foundry data |
| `just restore <file>` | Restore from backup |
| `just update` | Backup, pull latest images, restart |
| `just ip` | Show local URL for LAN play |
