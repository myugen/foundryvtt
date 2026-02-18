#!/bin/bash
# FoundryVTT Update Script
# Pulls latest images and recreates containers

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

cd "$PROJECT_DIR"

echo "📦 Creating pre-update backup..."
bash "$SCRIPT_DIR/backup.sh"

echo ""
echo "⬇️  Pulling latest images..."
docker compose pull

echo ""
echo "🔄 Recreating containers..."
docker compose up -d

echo ""
echo "✅ Update complete!"
docker compose ps
