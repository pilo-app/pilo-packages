# HAProxy

HAProxy 3.4, the long-term support release, balancing HTTP between one or two servers.

## Use it

1. Set `HAPROXY_UPSTREAM`.
2. Apply.
3. Open the `url` output.

## Settings

| Name | Meaning |
| --- | --- |
| `HAPROXY_UPSTREAM` | Required. address:port |
| `HAPROXY_UPSTREAM_2` | A second server |
| `HAPROXY_HTTP_PORT` | Host port |
| `HAPROXY_BIND` | Listen address |

## Notes

This package serves plain HTTP; use `@pilo/caddy` or `@pilo/traefik` for automatic HTTPS. Servers are checked with a TCP connection and taken out while they do not answer. Upstream names are resolved at start, so they must resolve when you apply.
