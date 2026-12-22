# Memcached

Memcached 1.6 in a container: a plain in-memory cache. Nothing is written to disk, so a restart empties it.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Apply. The Node is ready when Memcached accepts connections.

Other Nodes read the `host` and `port` outputs.

## Settings

| Name                  | Default     | Meaning                                               |
| --------------------- | ----------- | ----------------------------------------------------- |
| `MEMCACHED_MEMORY_MB` | `64`        | Memory for items, in MB                               |
| `MEMCACHED_PORT`      | `11211`     | Host port                                             |
| `MEMCACHED_BIND`      | `127.0.0.1` | Listen address                                        |

## Security

Memcached has no password. Keep it on `127.0.0.1` or on a private network: anyone who can reach the port can read and
erase the cache. Use `@pilo/valkey` if you need a password.

The image is pinned by digest.
