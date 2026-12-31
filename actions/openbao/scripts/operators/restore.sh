#!/bin/sh
# Replaces everything in OpenBao with the snapshot named by BACKUP_FILE, taken with the same seal key.
set -eu
: "${BACKUP_FILE:?BACKUP_FILE is required}"
[ -s "$BACKUP_FILE" ] || { echo "$BACKUP_FILE is missing or empty" >&2; exit 1; }
in_it() { docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T openbao "$@"; }
snapshot="$(in_it mktemp)"
trap 'in_it rm -f "$snapshot"' EXIT
in_it sh -c 'cat > "$1"' sh "$snapshot" < "$BACKUP_FILE"
in_it sh -s "${BAO_ADMIN_USER:-admin}" "$snapshot" <<'EOF'
set -eu
BAO_TOKEN="$(printf %s "$BAO_ADMIN_PASSWORD" | bao write -field=token "auth/userpass/login/$1" password=-)"
export BAO_TOKEN
bao operator raft snapshot restore -force "$2"
EOF
echo "restored $BACKUP_FILE"
