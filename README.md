# 🎲 FoundryVTT Server

Self-hosted [Foundry Virtual Tabletop](https://foundryvtt.com) server running on Docker with [Cloudflare Tunnel](https://developers.cloudflare.com/cloudflare-one/connections/connect-networks/) for secure remote access.

Currently running **Daggerheart** by Darrington Press.

## Quick Start

```bash
cp .env.example .env
# Edit .env with your credentials
docker compose up -d
```

See [docs/setup.md](docs/setup.md) for the full setup guide.

## Scripts

| Script | Description |
|---|---|
| `scripts/backup.sh` | Backup Foundry data |
| `scripts/restore.sh` | Restore from backup |
| `scripts/update.sh` | Update containers |
