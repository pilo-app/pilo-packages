#!/bin/sh
# Writes the PHP settings, starts PHP-FPM and reports its FastCGI address.
set -eu
cat > pilo.ini <<INI
memory_limit = ${PHP_MEMORY_LIMIT:-256M}
upload_max_filesize = ${PHP_UPLOAD_LIMIT:-32M}
post_max_size = ${PHP_UPLOAD_LIMIT:-32M}
expose_php = Off
INI
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans --force-recreate
{
  echo "address=${PHP_FPM_BIND:-127.0.0.1}:${PHP_FPM_PORT:-9000}"
} > "$PILO_OUTPUT"
