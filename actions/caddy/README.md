# Caddy

A reverse proxy in front of one service, with HTTPS handled for you.

## Use it

1. Point your domain's DNS record at the Host.
2. Add the package, then set `CADDY_DOMAIN` and `CADDY_UPSTREAM`.
3. Apply. The `url` output is the address to open.

For a public domain Caddy asks Let's Encrypt for a certificate, so ports 80 and 443 must reach the Host. For
`localhost` or an internal name it makes its own certificate, which browsers will not trust until you install Caddy's
root.

## Upstream

- A container on the same Docker network: `app:3000`.
- A service published on this Host: `http://host.docker.internal:3000`.
- Another machine: `http://10.0.0.5:3000`.

## Settings

| Name               | Default | Meaning                    |
| ------------------ | ------- | -------------------------- |
| `CADDY_DOMAIN`     | none    | Required. The name to serve |
| `CADDY_UPSTREAM`   | none    | Required. Where to send requests |
| `CADDY_HTTP_PORT`  | `80`    | Host port for HTTP         |
| `CADDY_HTTPS_PORT` | `443`   | Host port for HTTPS        |

## Notes

- Certificates and Caddy's state live on named volumes, so a restart does not ask for new certificates.
- Removing the Node never deletes those volumes.
- This package serves one domain and one upstream. For several sites, use one Node per site.
