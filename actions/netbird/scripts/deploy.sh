#!/bin/sh
# Writes the configuration of the server and its proxy, starts everything, and reports where it listens.
set -eu
: "${NETBIRD_DOMAIN:?NETBIRD_DOMAIN is required}"
: "${NETBIRD_RELAY_SECRET:?NETBIRD_RELAY_SECRET is required}"
: "${NETBIRD_STORE_KEY:?NETBIRD_STORE_KEY is required}"
: "${NETBIRD_SESSION_KEY:?NETBIRD_SESSION_KEY is required}"
https="${NETBIRD_HTTPS_PORT:-443}"
url="https://$NETBIRD_DOMAIN"
[ "$https" = "443" ] || url="$url:$https"
export NETBIRD_URL="$url"
mkdir -p config
cat > config/server.yaml <<CONFIG
server:
  listenAddress: ":80"
  exposedAddress: "https://$NETBIRD_DOMAIN:$https"
  stunPorts:
    - ${NETBIRD_STUN_PORT:-3478}
  metricsPort: 9090
  healthcheckAddress: ":9000"
  logLevel: "info"
  logFile: "console"
  authSecret: "$NETBIRD_RELAY_SECRET"
  dataDir: "/var/lib/netbird"
  auth:
    issuer: "$NETBIRD_URL/oauth2"
    signKeyRefreshEnabled: true
    sessionCookieEncryptionKey: "$NETBIRD_SESSION_KEY"
    dashboardRedirectURIs:
      - "$NETBIRD_URL/nb-auth"
      - "$NETBIRD_URL/nb-silent-auth"
    cliRedirectURIs:
      - "http://localhost:53000/"
  # Only the proxy of this package reaches the server, over a private network of Docker.
  reverseProxy:
    trustedHTTPProxies:
      - "10.0.0.0/8"
      - "172.16.0.0/12"
      - "192.168.0.0/16"
  store:
    engine: "sqlite"
    encryptionKey: "$NETBIRD_STORE_KEY"
CONFIG
chmod 600 config/server.yaml
cat > config/Caddyfile <<CONFIG
$NETBIRD_DOMAIN {
  @grpc path /signalexchange.SignalExchange/* /management.ManagementService/* /management.ProxyService/*
  handle @grpc {
    reverse_proxy h2c://server:80
  }
  @backend path /api/* /oauth2/* /relay* /ws-proxy/*
  handle @backend {
    reverse_proxy server:80
  }
  handle {
    reverse_proxy dashboard:80
  }
}
CONFIG
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans --force-recreate
{
  echo "url=$NETBIRD_URL"
  echo "setup_url=$NETBIRD_URL/setup"
} > "$PILO_OUTPUT"
