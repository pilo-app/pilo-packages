#!/bin/sh
# Starts Pritunl and its database, waits until the panel answers, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=https://${OPENVPN_UI_BIND:-127.0.0.1}:${OPENVPN_UI_PORT:-9443}"
  echo "port=${OPENVPN_PORT:-1194}"
} > "$PILO_OUTPUT"
