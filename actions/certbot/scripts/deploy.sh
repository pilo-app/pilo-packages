#!/bin/sh
# Gets the certificate (or keeps the one that is still valid) and reports where it is.
set -eu

pin_standard="certbot/certbot:v5.12.1@sha256:413b8d8eecba42541b89c2e0fa9bcc858ac110447371a7f4fd79b789283344dc"
pin_cloudflare="certbot/dns-cloudflare:v5.12.1@sha256:bdc6f1fc86e60a534cafb5720b507b1534445662b900e8265a1fb293bd5d97fc"
certbot() {
  docker compose -p "$PILO_PROJECT" -f compose.yaml run --rm -T --no-deps "$@"
}

: "${CERTBOT_DOMAINS:?CERTBOT_DOMAINS is required}"
: "${CERTBOT_EMAIL:?CERTBOT_EMAIL is required}"
dir="${CERTBOT_DIR:?CERTBOT_DIR is required}"
mkdir -p "$dir"
export CERTBOT_IMAGE="$pin_standard"
challenge="${CERTBOT_CHALLENGE:-standalone}"
domains=""
name=""
for domain in $(echo "$CERTBOT_DOMAINS" | tr ',' ' '); do
  [ -n "$name" ] || name="$domain"
  domains="$domains -d $domain"
done
set -- certonly --non-interactive --agree-tos --no-eff-email -m "$CERTBOT_EMAIL" --cert-name "$name" --keep-until-expiring
[ "${CERTBOT_STAGING:-false}" = "true" ] && set -- "$@" --staging
[ -n "${CERTBOT_SERVER:-}" ] && set -- "$@" --server "$CERTBOT_SERVER"
case "$challenge" in
  standalone)
    port="${CERTBOT_HTTP_PORT:-80}"
    set -- "$@" --standalone --http-01-port "$port"
    run_args="--publish $port:$port"
    ;;
  webroot)
    mkdir -p "${CERTBOT_WEBROOT:-./webroot}"
    set -- "$@" --webroot -w /webroot
    run_args=""
    ;;
  dns-cloudflare)
    : "${CLOUDFLARE_API_TOKEN:?CLOUDFLARE_API_TOKEN is required for the dns-cloudflare challenge}"
    export CERTBOT_IMAGE="$pin_cloudflare"
    mkdir -p "$dir/pilo"
    ( umask 077; printf 'dns_cloudflare_api_token = %s\n' "$CLOUDFLARE_API_TOKEN" > "$dir/pilo/cloudflare.ini" )
    set -- "$@" --dns-cloudflare --dns-cloudflare-credentials /etc/letsencrypt/pilo/cloudflare.ini
    run_args=""
    ;;
  *) echo "CERTBOT_CHALLENGE must be standalone, webroot or dns-cloudflare" >&2; exit 1 ;;
esac
# shellcheck disable=SC2086
certbot $run_args certbot "$@" $domains
{
  echo "certificate=$dir/live/$name/fullchain.pem"
  echo "key=$dir/live/$name/privkey.pem"
  echo "name=$name"
} > "$PILO_OUTPUT"
