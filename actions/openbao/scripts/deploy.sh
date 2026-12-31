#!/bin/sh
# Starts OpenBao, waits until it is set up and unsealed, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${BAO_BIND:-127.0.0.1}"
  echo "port=${BAO_PORT:-8200}"
  echo "url=${BAO_URL:-http://127.0.0.1:${BAO_PORT:-8200}}"
} > "$PILO_OUTPUT"
