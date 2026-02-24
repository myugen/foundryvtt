# FoundryVTT Server Commands

# Show available commands
default:
    @just --list

# Start all services
up:
    docker compose up -d

# Stop all services
down:
    docker compose down

# Restart all services
restart:
    docker compose restart

# Follow logs (Ctrl+C to exit)
logs:
    docker compose logs -f

# Follow Foundry logs only
logs-foundry:
    docker compose logs -f foundry

# Follow Caddy logs only
logs-caddy:
    docker compose logs -f caddy

# Show container status
status:
    docker compose ps

# Create a backup of Foundry data
backup:
    bash scripts/backup.sh

# Restore from a backup (usage: just restore backups/xxx.tar.gz)
restore file:
    bash scripts/restore.sh {{ file }}

# Update images and restart (creates backup first)
update:
    bash scripts/update.sh

# Pull latest images without restarting
pull:
    docker compose pull

# Remove stopped containers and unused images
clean:
    docker compose down --remove-orphans
    docker image prune -f

# Show local IP for LAN play (share with your party)
ip:
    @echo "http://$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1):30000"

# Open a shell inside the Foundry container
shell:
    docker compose exec foundry sh
