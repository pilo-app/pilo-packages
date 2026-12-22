#!/bin/sh
# Starts Caddy, waits until it accepts connections, and reports the public URL.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
port="${CADDY_HTTPS_PORT:-443}"
if [ "$port" = "443" ]; then
  echo "url=https://$CADDY_DOMAIN" > "$PILO_OUTPUT"
else
  echo "url=https://$CADDY_DOMAIN:$port" > "$PILO_OUTPUT"
fi
