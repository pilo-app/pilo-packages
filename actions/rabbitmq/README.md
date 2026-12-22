# RabbitMQ

RabbitMQ 4 in a container, with the management UI, on a named volume.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `RABBITMQ_DEFAULT_PASS` secret.
3. Apply. The Node is ready when `rabbitmq-diagnostics ping` succeeds.

Other Nodes read `host`, `port`, `user` and `vhost` (the default virtual host, `/`) and bind the same password secret.
The `management_url` output is the management UI: sign in with the same user and password.

## Settings

| Name                       | Default     | Meaning                                              |
| -------------------------- | ----------- | ---------------------------------------------------- |
| `RABBITMQ_DEFAULT_USER`    | `pilo`      | User created on first start (administrator)          |
| `RABBITMQ_AMQP_PORT`       | `5672`      | Host port for AMQP                                   |
| `RABBITMQ_BIND`            | `127.0.0.1` | Listen address for AMQP                              |
| `RABBITMQ_MANAGEMENT_PORT` | `15672`     | Host port for the management UI                      |
| `RABBITMQ_MANAGEMENT_BIND` | `127.0.0.1` | Listen address for the management UI                 |

The default user and password are created when the volume is empty. The `guest` user is not created, so nothing can
sign in without the password.

## Notes

RabbitMQ stores its data under its node name, which comes from the container's host name. The package fixes that name
(`pilo-rabbit`); do not change it, or the broker starts empty. The image is pinned by digest. Removing the Node never
deletes the data volume.
