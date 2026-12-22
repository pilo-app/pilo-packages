#!/bin/sh
# Lists the certificates with their names, domains and expiry dates.
set -eu
cd "$(dirname "$0")/../.."

pin_standard="certbot/certbot:v5.12.1@sha256:413b8d8eecba42541b89c2e0fa9bcc858ac110447371a7f4fd79b789283344dc"
pin_cloudflare="certbot/dns-cloudflare:v5.12.1@sha256:bdc6f1fc86e60a534cafb5720b507b1534445662b900e8265a1fb293bd5d97fc"
certbot() {
  docker compose -p "$PILO_PROJECT" -f compose.yaml run --rm -T --no-deps "$@"
}

export CERTBOT_IMAGE="$pin_standard"
certbot certbot certificates
