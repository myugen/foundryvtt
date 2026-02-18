#!/bin/bash
# FoundryVTT Backup Script
# Creates a timestamped backup of the data directory

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
DATA_DIR="$PROJECT_DIR/data"
BACKUP_DIR="$PROJECT_DIR/backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/foundryvtt_backup_$TIMESTAMP.tar.gz"

# Max backups to keep (oldest will be deleted)
MAX_BACKUPS=5

if [ ! -d "$DATA_DIR" ]; then
  echo "❌ Data directory not found: $DATA_DIR"
  exit 1
fi

mkdir -p "$BACKUP_DIR"

echo "📦 Creating backup..."
tar -czf "$BACKUP_FILE" -C "$PROJECT_DIR" data/

BACKUP_SIZE=$(du -h "$BACKUP_FILE" | cut -f1)
echo "✅ Backup created: $BACKUP_FILE ($BACKUP_SIZE)"

# Cleanup old backups
BACKUP_COUNT=$(ls -1 "$BACKUP_DIR"/foundryvtt_backup_*.tar.gz 2>/dev/null | wc -l)
if [ "$BACKUP_COUNT" -gt "$MAX_BACKUPS" ]; then
  REMOVE_COUNT=$((BACKUP_COUNT - MAX_BACKUPS))
  echo "🧹 Removing $REMOVE_COUNT old backup(s)..."
  ls -1t "$BACKUP_DIR"/foundryvtt_backup_*.tar.gz | tail -n "$REMOVE_COUNT" | xargs rm -f
fi

echo "📋 Current backups:"
ls -lh "$BACKUP_DIR"/foundryvtt_backup_*.tar.gz 2>/dev/null
