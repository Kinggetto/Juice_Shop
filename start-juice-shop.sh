#!/usr/bin/env bash
# Simple Docker-based OWASP Juice Shop starter (Desktop version)
# Author: ChatGPT
# Date: $(date +%Y-%m-%d)

set -euo pipefail

log() { echo "[JuiceShop] $*"; }

# Check Docker
if ! command -v docker >/dev/null 2>&1; then
  log "Docker not found. Installing..."
  sudo apt update && sudo apt install -y docker.io
fi

# Ensure Docker is running
if ! systemctl is-active --quiet docker; then
  log "Starting Docker..."
  sudo systemctl enable --now docker
fi

# Pull Juice Shop image if missing
if ! sudo docker image inspect bkimminich/juice-shop:latest >/dev/null 2>&1; then
  log "Pulling Juice Shop image..."
  sudo docker pull bkimminich/juice-shop
fi

# Stop and remove old container if needed
if sudo docker ps -a --format '{{.Names}}' | grep -qx juice-shop; then
  log "Stopping old container..."
  sudo docker stop juice-shop >/dev/null 2>&1 || true
  log "Removing old container..."
  sudo docker rm juice-shop >/dev/null 2>&1 || true
fi

# Start new container
log "Starting Juice Shop on port 3000..."
sudo docker run -d --name juice-shop -p 3000:3000 --restart unless-stopped bkimminich/juice-shop >/dev/null

# Wait for it to respond
log "Waiting for Juice Shop to start..."
for i in {1..90}; do
  if curl -s http://127.0.0.1:3000 >/dev/null 2>&1; then
    log "Juice Shop is up! Open http://localhost:3000 in your browser."
    exit 0
  fi
  sleep 1
done

log "Juice Shop did not start within 20s. Run 'sudo docker logs juice-shop' to check logs."
