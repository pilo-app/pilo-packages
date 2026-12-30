#!/bin/sh
# Starts Traefik, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=https://$TRAEFIK_DOMAIN"
} > "$PILO_OUTPUT"
