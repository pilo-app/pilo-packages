#!/bin/sh
# Starts Gitea, then creates the first administrator if it does not exist yet.
set -eu
admin="${GITEA_ADMIN_USER:-gitea_admin}"
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
if ! docker compose -p "$PILO_PROJECT" exec -T gitea gitea admin user list --admin | awk 'NR>1{print $2}' | grep -qx "$admin"; then
  docker compose -p "$PILO_PROJECT" exec -T gitea gitea admin user create --admin \
    --username "$admin" --email "${GITEA_ADMIN_EMAIL:?GITEA_ADMIN_EMAIL is required}" \
    --password "${GITEA_ADMIN_PASSWORD:?GITEA_ADMIN_PASSWORD is required}" --must-change-password=false
fi
{
  echo "url=${GITEA_ROOT_URL:-http://localhost:3000/}"
  echo "ssh=${GITEA_DOMAIN:-localhost}:${GITEA_SSH_PORT:-2222}"
  echo "admin=$admin"
} > "$PILO_OUTPUT"
