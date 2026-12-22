# Nginx

Nginx 1.30 as a reverse proxy in front of one service.

## Use it

1. Add the package, then set `NGINX_UPSTREAM` (and `NGINX_SERVER_NAME` if you serve a particular name).
2. Apply. The `url` output is the address to open.

Requests are passed to the upstream with the usual `Host`, `X-Real-IP`, `X-Forwarded-For` and `X-Forwarded-Proto`
headers, and WebSocket upgrades work.

This package serves plain HTTP. For automatic HTTPS use `@pilo/caddy`, or put Nginx behind a load balancer that ends
TLS.

## Upstream

- A service published on this Host: `http://host.docker.internal:3000`.
- Another machine: `http://10.0.0.5:3000`.

Nginx resolves the upstream name when it starts. If the name does not resolve, the Node fails to start instead of
waiting, so use an address that exists when you apply.

## Settings

| Name                | Default | Meaning                                         |
| ------------------- | ------- | ----------------------------------------------- |
| `NGINX_UPSTREAM`    | none    | Required. Where to send requests, with scheme   |
| `NGINX_SERVER_NAME` | `_`     | The host name to answer to                      |
| `NGINX_MAX_BODY`    | `10m`   | Largest request body                            |
| `NGINX_HTTP_PORT`   | `80`    | Host port                                       |
| `NGINX_BIND`        | `0.0.0.0` | Listen address                                |

## Versions

This package follows Nginx's stable line (1.30), which the Nginx project recommends for production. A newer mainline
line (1.31 at the time of writing) gets features first. The image is pinned by digest.
