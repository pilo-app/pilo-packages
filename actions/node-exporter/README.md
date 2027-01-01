# Node exporter

The Host's CPU, memory, disk and network as Prometheus metrics.

## Use it

1. Add it and Prometheus, and put both on one Board Network.
2. Set Prometheus's targets to `node-exporter:9100` and apply.

## Access

It reads the Host's whole file system, read only, and sees its processes. It has no sign-in: do not open it to the
internet.

## Limits

- Network figures are those of its container, not of the Host's interfaces.
