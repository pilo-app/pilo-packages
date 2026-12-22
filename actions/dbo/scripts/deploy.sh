#!/bin/sh
# Starts DBO Studio, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=${DBO_PUBLIC_URL:-http://localhost:9000}"
  echo "user=$DBO_ADMIN_EMAIL"
} > "$PILO_OUTPUT"
