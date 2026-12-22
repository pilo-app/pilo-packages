#!/bin/sh
# Starts Nginx, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  name="${NGINX_SERVER_NAME:-_}"
  [ "$name" = "_" ] && name=localhost
  echo "url=http://$name:${NGINX_HTTP_PORT:-80}"
} > "$PILO_OUTPUT"
