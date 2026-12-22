# Redis

Redis 8 in a container. Data is written to an append-only file on a named volume, and a password is required.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `REDIS_PASSWORD` secret.
3. Apply. The Node is ready when Redis answers `PING`.

Other Nodes read the `host` and `port` outputs and bind the same secret for the password.

## As a cache or as a store

Redis keeps its data and refuses writes at the memory limit by default (`noeviction`). For a cache, set
`REDIS_MAXMEMORY` (for example `256mb`) and `REDIS_EVICTION` to `allkeys-lru`.

## Settings

| Name              | Default      | Meaning                                              |
| ----------------- | ------------ | ---------------------------------------------------- |
| `REDIS_PORT`      | `6379`       | Host port                                            |
| `REDIS_BIND`      | `127.0.0.1`  | Listen address. Use `0.0.0.0` only behind a firewall. |
| `REDIS_MAXMEMORY` | `0`          | Memory limit; `0` is none                            |
| `REDIS_EVICTION`  | `noeviction` | What to drop at the limit                            |

## Upgrade

The image is pinned by digest. Removing the Node never deletes the data volume.

Redis 8 is offered under the RSALv2, SSPLv1 and AGPLv3 licences. If you want a fully permissive licence, use
`@pilo/valkey`, which speaks the same protocol.
