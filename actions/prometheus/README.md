# Prometheus

Prometheus 3 in a container. It scrapes itself and the targets you list, and keeps samples on a named volume.

## Use it

1. Add the package and list your targets in `PROMETHEUS_TARGETS`: comma-separated `host:port` addresses that serve
   metrics at `/metrics`.
2. Apply. The Node is ready when Prometheus reports `ready`. The `url` output is its UI.

The scrape configuration is written from `PROMETHEUS_TARGETS` each time you apply, so change the setting and apply
again to change the targets.

To chart the data, add `@pilo/grafana` and give it this Node's address in `GRAFANA_PROMETHEUS_URL`.

## Settings

| Name                   | Default     | Meaning                                                      |
| ---------------------- | ----------- | ------------------------------------------------------------ |
| `PROMETHEUS_TARGETS`   | empty       | Extra `host:port` targets, comma-separated                   |
| `PROMETHEUS_RETENTION` | `15d`       | How long to keep samples                                     |
| `PROMETHEUS_PORT`      | `9090`      | Host port                                                    |
| `PROMETHEUS_BIND`      | `127.0.0.1` | Listen address. Prometheus has no login: keep it private.    |

A service published on this Host is reachable at `host.docker.internal:<port>`.

## Notes

The image is pinned by digest. Removing the Node never deletes the data volume.
