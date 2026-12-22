# NATS

A NATS server with JetStream turned on. Streams are stored on a named volume, and clients must sign in.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `NATS_PASSWORD` secret.
3. Apply. The Node is ready when the server's health endpoint says `ok`.

Other Nodes read `host`, `port`, `url` and `user` and bind the same password secret.

## Settings

| Name        | Default     | Meaning                                               |
| ----------- | ----------- | ----------------------------------------------------- |
| `NATS_USER` | `pilo`      | User clients connect as                               |
| `NATS_PORT` | `4222`      | Host port                                             |
| `NATS_BIND` | `127.0.0.1` | Listen address. Use `0.0.0.0` only behind a firewall. |

The user and password are read from the environment by the server's configuration, so the password never appears on a
command line.

## Notes

This package runs one server. Clustering and TLS are not configured. The image is pinned by digest. Removing the Node
never deletes the JetStream volume.
