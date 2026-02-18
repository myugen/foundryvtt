#!/bin/bash
# FoundryVTT Restore Script
# Restores data from a backup file

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DATA_DIR="$PROJECT_DIR/data"
BACKUP_DIR="$PROJECT_DIR/backups"

# Check if backup file was provided
if [ $# -eq 0 ]; then
  echo "Usage: $0 <backup_file>"
  echo ""
  echo "Available backups:"
  ls -lh "$BACKUP_DIR"/foundryvtt_backup_*.tar.gz 2>/dev/null || echo "  No backups found in $BACKUP_DIR"
  exit 1
fi

BACKUP_FILE="$1"

if [ ! -f "$BACKUP_FILE" ]; then
  echo "❌ Backup file not found: $BACKUP_FILE"
  exit 1
fi

echo "⚠️  This will replace all current Foundry data."
echo "   Backup: $BACKUP_FILE"
read -p "   Continue? (y/N): " CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
  echo "❌ Restore cancelled."
  exit 0
fi

# Stop Foundry before restoring
echo "🛑 Stopping Foundry..."
cd "$PROJECT_DIR"
docker compose down

# Remove current data and restore
echo "📦 Restoring from backup..."
rm -rf "$DATA_DIR"
tar -xzf "$BACKUP_FILE" -C "$PROJECT_DIR"

# Restart Foundry
echo "🚀 Starting Foundry..."
docker compose up -d

echo "✅ Restore complete!"
