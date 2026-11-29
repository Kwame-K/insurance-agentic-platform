#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
git pull --ff-only
export COMPOSE_FILE=compose.yaml:compose.demo.yaml:compose.ghcr.yaml
docker compose config --quiet
docker compose pull
docker compose up -d --wait --remove-orphans
docker compose ps
docker image prune -f
