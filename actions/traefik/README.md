# Traefik

Traefik 3 in front of one service. It gets and renews the certificate from Let's Encrypt and redirects HTTP to HTTPS.

## Use it

1. Set `TRAEFIK_DOMAIN` and `TRAEFIK_UPSTREAM`.
2. Apply.
3. Open the `url` output.

## Settings

| Name | Meaning |
| --- | --- |
| `TRAEFIK_DOMAIN` | Required. The name to serve |
| `TRAEFIK_UPSTREAM` | Required. Where to send requests |
| `TRAEFIK_EMAIL` | Optional |
| `TRAEFIK_HTTP_PORT` | Host port for HTTP |
| `TRAEFIK_HTTPS_PORT` | Host port for HTTPS |

## Notes

The domain must point at the Host and ports 80 and 443 must be reachable from the internet, or Traefik serves its own self-signed certificate. The Docker socket is not mounted, so containers are not discovered by label. The dashboard is off.
