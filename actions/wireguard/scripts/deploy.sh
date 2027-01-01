#!/bin/sh
# Starts WireGuard and its panel, waits until the interface is up, and reports where they listen.
set -eu
: "${WIREGUARD_HOST:?WIREGUARD_HOST is required}"
: "${WIREGUARD_ADMIN_PASSWORD:?WIREGUARD_ADMIN_PASSWORD is required}"
bind="${WIREGUARD_UI_BIND:-127.0.0.1}"
# Plain HTTP sign-in is allowed only while the panel stays on the Host.
if [ "$bind" = "127.0.0.1" ]; then insecure=true; else insecure=false; fi
export WIREGUARD_UI_INSECURE="$insecure"
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 180 --remove-orphans
{
  echo "url=http://$bind:${WIREGUARD_UI_PORT:-51821}"
  echo "endpoint=${WIREGUARD_HOST}:${WIREGUARD_PORT:-51820}"
} > "$PILO_OUTPUT"
