#!/bin/sh
# Starts the application with the chosen runtime, plus the queue worker and scheduler if asked.
set -eu
: "${LARAVEL_IMAGE:?LARAVEL_IMAGE is required}"
: "${APP_KEY:?APP_KEY is required}"
: "${REDIS_URL:?REDIS_URL is required}"
runtime="${LARAVEL_RUNTIME:-frankenphp}"
compose() { docker compose -p "$PILO_PROJECT" -f compose.yaml "$@"; }
export LARAVEL_OCTANE_SERVER="$runtime"
case "$runtime" in
  frankenphp|roadrunner|swoole) profiles="octane" ;;
  fpm)
    profiles="fpm"
    public="${LARAVEL_APP_PATH:-/var/www/html}/public"
    # Nginx has to serve the built assets itself, so copy them out of the image on every deploy.
    rm -rf public
    mkdir -p public
    docker run --rm --entrypoint sh -v "$PWD/public:/out" "$LARAVEL_IMAGE" -c "cp -a '$public/.' /out/"
    cat > nginx.conf <<NGINX
server {
  listen 80;
  root /app/public;
  index index.php;
  client_max_body_size ${LARAVEL_UPLOAD_LIMIT:-32M};
  location / {
    try_files \$uri /index.php?\$query_string;
  }
  location = /index.php {
    fastcgi_pass fpm:9000;
    include fastcgi_params;
    fastcgi_param SCRIPT_FILENAME ${LARAVEL_APP_PATH:-/var/www/html}/public/index.php;
    fastcgi_param DOCUMENT_ROOT ${LARAVEL_APP_PATH:-/var/www/html}/public;
    fastcgi_read_timeout 60s;
  }
  location ~ \\.php\$ { return 404; }
  location ~ /\\.(?!well-known) { deny all; }
}
NGINX
    ;;
  *) echo "LARAVEL_RUNTIME must be frankenphp, roadrunner, swoole or fpm" >&2; exit 1 ;;
esac
[ "${LARAVEL_QUEUE:-false}" = "true" ] && profiles="$profiles,queue"
[ "${LARAVEL_SCHEDULER:-false}" = "true" ] && profiles="$profiles,scheduler"
if [ "${LARAVEL_MIGRATE:-false}" = "true" ]; then
  COMPOSE_PROFILES=tools compose run --rm -T --no-deps migrate
fi
COMPOSE_PROFILES="$profiles" compose up -d --wait --remove-orphans --force-recreate
{
  echo "url=${APP_URL:-http://localhost:8000}"
  echo "runtime=$runtime"
} > "$PILO_OUTPUT"
