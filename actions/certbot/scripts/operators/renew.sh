#!/bin/sh
# Renews every certificate that is close to expiry. Run it from a schedule, for example @pilo/cron.
set -eu
cd "$(dirname "$0")/../.."

pin_standard="certbot/certbot:v5.12.1@sha256:413b8d8eecba42541b89c2e0fa9bcc858ac110447371a7f4fd79b789283344dc"
pin_cloudflare="certbot/dns-cloudflare:v5.12.1@sha256:bdc6f1fc86e60a534cafb5720b507b1534445662b900e8265a1fb293bd5d97fc"
certbot() {
  docker compose -p "$PILO_PROJECT" -f compose.yaml run --rm -T --no-deps "$@"
}

export CERTBOT_IMAGE="$pin_standard"
[ -f "${CERTBOT_DIR:?CERTBOT_DIR is required}/pilo/cloudflare.ini" ] && export CERTBOT_IMAGE="$pin_cloudflare"
port="${CERTBOT_HTTP_PORT:-80}"
certbot --publish "$port:$port" certbot renew --non-interactive --http-01-port "$port"
