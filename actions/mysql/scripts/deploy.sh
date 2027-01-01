#!/bin/sh
# Starts MySQL, waits until it is ready, and reports where it listens.
set -eu
version="${MYSQL_VERSION:-9.7}"
case "$version" in
  8.4) export MYSQL_IMAGE="mysql:8.4@sha256:40cbe63f35f4ebcf8261d4bf3eceabce8a7d0043fef38b36315206a0c91a60ea" ;;
  9.7) export MYSQL_IMAGE="mysql:9.7.4@sha256:5f4a2cb7e07ec00c119d129fea05b4f6013017ff1967eec9754c33dbb076be96" ;;
  *) echo "MYSQL_VERSION must be one of 8.4, 9.7" >&2; exit 1 ;;
esac
# MySQL cannot go back to an older version of its data.
had="$(docker compose -p "$PILO_PROJECT" -f compose.yaml run --rm -T --no-deps --entrypoint sh mysql \
  -c 'cat /var/lib/mysql/mysql_upgrade_history 2>/dev/null; true' |
  grep -oE '"version": *"[0-9]+\.[0-9]+' | grep -oE '[0-9]+\.[0-9]+' | tail -1)"
if [ -n "$had" ] && [ "$had" != "$version" ] && [ "$(printf '%s\n%s\n' "$had" "$version" | sort -t. -k1,1n -k2,2n | tail -1)" = "$had" ]; then
  echo "the data was made by MySQL $had, which $version cannot read" >&2
  exit 1
fi
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${MYSQL_BIND:-127.0.0.1}"
  echo "port=${MYSQL_PORT:-3306}"
  echo "database=${MYSQL_DATABASE:-app}"
  echo "user=${MYSQL_USER:-app}"
} > "$PILO_OUTPUT"
