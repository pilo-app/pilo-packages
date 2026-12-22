# Grafana

Grafana 13 in a container, on a named volume. Sign-up is off and usage reporting is off.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Set the `GF_SECURITY_ADMIN_PASSWORD` secret.
3. Apply, then open the `url` output and sign in as the admin user.

To chart a Prometheus Node, set `GRAFANA_PROMETHEUS_URL` (for example `http://host.docker.internal:9090` for a
`@pilo/prometheus` Node on the same Host). A data source named Prometheus is added and made the default.

## Settings

| Name                     | Default     | Meaning                                                     |
| ------------------------ | ----------- | ----------------------------------------------------------- |
| `GF_SECURITY_ADMIN_USER` | `admin`     | Admin user created on first start                           |
| `GRAFANA_PROMETHEUS_URL` | empty       | Adds a Prometheus data source when set                      |
| `GRAFANA_ROOT_URL`       | empty       | The public address, when Grafana is behind a proxy          |
| `GRAFANA_PORT`           | `3000`      | Host port                                                   |
| `GRAFANA_BIND`           | `127.0.0.1` | Listen address. Put a proxy with HTTPS in front to expose it. |

The admin user is created when the volume is empty. To change the password later, use the Grafana UI or
`grafana cli admin reset-admin-password`.

## Notes

The image is pinned by digest. Dashboards, users and plugins live on the volume; removing the Node never deletes it.
