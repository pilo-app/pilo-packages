# Grafana Alloy

Collects the logs of every container on the Host and sends them to Loki.

## Use it

1. Add Loki and this package, put both on one Board Network and apply.
2. In Grafana, query `{container=~".+"}`.

## Access

It reads the Docker socket, which gives control of the Host's containers. Add it only where you accept that.

## Limits

- Container logs only: not system journals or files.
