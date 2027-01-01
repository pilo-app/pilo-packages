#!/bin/sh
# Writes the configuration of Headscale and its panel, starts both, and reports where they listen.
set -eu
: "${HEADSCALE_URL:?HEADSCALE_URL is required}"
: "${HEADPLANE_COOKIE_SECRET:?HEADPLANE_COOKIE_SECRET is required}"
[ "${#HEADPLANE_COOKIE_SECRET}" -eq 32 ] || { echo "HEADPLANE_COOKIE_SECRET must be exactly 32 characters" >&2; exit 1; }
bind="${HEADPLANE_BIND:-127.0.0.1}"
# A browser sends a Secure cookie only over HTTPS, which the panel has only behind a proxy.
if [ "$bind" = "127.0.0.1" ]; then secure=false; else secure=true; fi
panel="${HEADPLANE_URL:-http://localhost:${HEADPLANE_PORT:-3000}}"
mkdir -p config
# A proxy on the Host reaches Headscale through Docker's network; its forwarded addresses are believed only while
# nothing else can reach the port.
if [ "${HEADSCALE_BIND:-127.0.0.1}" = "127.0.0.1" ]; then proxies='["172.16.0.0/12", "192.168.0.0/16"]'; else proxies='[]'; fi
cat > config/headscale.yaml <<CONFIG
server_url: "$HEADSCALE_URL"
listen_addr: 0.0.0.0:8080
trusted_proxies: $proxies
metrics_listen_addr: 127.0.0.1:9090
grpc_listen_addr: 127.0.0.1:50443
noise:
  private_key_path: /var/lib/headscale/noise_private.key
prefixes:
  v4: 100.64.0.0/10
  v6: fd7a:115c:a1e0::/48
  allocation: sequential
derp:
  urls:
    - https://controlplane.tailscale.com/derpmap/default
  auto_update_enabled: true
  update_frequency: 24h
database:
  type: sqlite
  sqlite:
    path: /var/lib/headscale/db.sqlite
    write_ahead_log: true
dns:
  magic_dns: true
  base_domain: "${HEADSCALE_DNS_DOMAIN:-tail.internal}"
  override_local_dns: false
  nameservers:
    global: []
unix_socket: /var/run/headscale/headscale.sock
disable_check_updates: true
logtail:
  enabled: false
CONFIG
cat > config/headplane.yaml <<CONFIG
server:
  host: 0.0.0.0
  port: 3000
  base_url: "$panel"
  cookie_secret: "$HEADPLANE_COOKIE_SECRET"
  cookie_secure: $secure
  data_path: /var/lib/headplane
headscale:
  url: http://headscale:8080
  public_url: "$HEADSCALE_URL"
  config_path: /etc/headscale/config.yaml
CONFIG
# The panel's file holds the cookie secret; the panel runs as root in its container.
chmod 600 config/headplane.yaml
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 300 --remove-orphans --force-recreate
{
  echo "url=$HEADSCALE_URL"
  echo "panel_url=$panel/admin"
} > "$PILO_OUTPUT"
