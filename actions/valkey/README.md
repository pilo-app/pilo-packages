# Valkey

Valkey 9 in a container: the Linux Foundation's BSD-licensed fork of Redis, compatible with Redis clients. Data is
written to an append-only file on a named volume, and a password is required.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `VALKEY_PASSWORD` secret.
3. Apply. The Node is ready when Valkey answers `PING`.

Other Nodes read the `host` and `port` outputs and bind the same secret for the password. Any Redis client works.

## As a cache or as a store

Valkey keeps its data and refuses writes at the memory limit by default (`noeviction`). For a cache, set
`VALKEY_MAXMEMORY` (for example `256mb`) and `VALKEY_EVICTION` to `allkeys-lru`.

## Settings

| Name               | Default      | Meaning                                               |
| ------------------ | ------------ | ----------------------------------------------------- |
| `VALKEY_PORT`      | `6379`       | Host port                                             |
| `VALKEY_BIND`      | `127.0.0.1`  | Listen address. Use `0.0.0.0` only behind a firewall. |
| `VALKEY_MAXMEMORY` | `0`          | Memory limit; `0` is none                             |
| `VALKEY_EVICTION`  | `noeviction` | What to drop at the limit                             |

The image is pinned by digest. Removing the Node never deletes the data volume.
