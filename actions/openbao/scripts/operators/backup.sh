#!/bin/sh
# Writes a snapshot of everything in OpenBao, still encrypted, to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/openbao-$(date -u +%Y%m%dT%H%M%SZ).snap"
trap 'rm -f "$file.part"' EXIT
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T openbao sh -s "${BAO_ADMIN_USER:-admin}" > "$file.part" <<'EOF'
set -eu
BAO_TOKEN="$(printf %s "$BAO_ADMIN_PASSWORD" | bao write -field=token "auth/userpass/login/$1" password=-)"
export BAO_TOKEN
snapshot="$(mktemp)"
trap 'rm -f "$snapshot"; bao token revoke -self >/dev/null 2>&1' EXIT
bao operator raft snapshot save "$snapshot" >&2
cat "$snapshot"
EOF
mv "$file.part" "$file"
echo "$file"
