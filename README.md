# Pilo packages

The official packages of the Pilo Marketplace: databases, proxies, app runtimes, monitoring, developer tools and
notification channels that you place on a Pilo Board and apply to your own Hosts. They are published as `@pilo/<name>`.

These are only the packages Pilo publishes itself. To publish your own from your own repository, read
[Publishing your own package](docs/guides/publishing.md).

**[Open the wiki](docs/README.md)**: one page for each package, with every setting, secret, output and operator.

> The packages are written and tested, but not published in the Marketplace yet. [PACKAGES.md](PACKAGES.md) shows what is
> planned and where each one stands.

## What every package gives you

- **The upstream version, pinned.** A package has the version of the software it runs, and its images are pinned by
  digest, so a Host always runs the same bytes. Your own apps bring their own image or code.
- **Closed by default.** Services listen on `127.0.0.1` until you say otherwise; only the proxies are open, because that is
  their job. A service that has a password does not start without one.
- **Declared access.** The manifest says what the package needs: network, mounts, Docker or administrator rights.
- **Data that survives.** Services keep their data in volumes, and removing a Node does not delete them.
- **Documentation next to the code.** The wiki is built from the packages, and CI fails when it is out of date.

New here? Read [Using a package](docs/guides/using-packages.md).

## Packages

<!-- packages:start -->

### Databases and caches

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/cassandra/icon.svg" width="24" height="24" alt=""> | [Cassandra](docs/cassandra.md) | `5.0.9` | Apache Cassandra 5 single node with password sign-in, a persistent volume and a readiness gate. |
| <img src="actions/clickhouse/icon.svg" width="24" height="24" alt=""> | [ClickHouse](docs/clickhouse.md) | `26.8.61` | ClickHouse 26.8 LTS column database with a persistent volume, a required password and a readiness gate. |
| <img src="actions/dbo/icon.svg" width="24" height="24" alt=""> | [DBO Studio](docs/dbo.md) | `2.0.1` | DBO Studio web database client for PostgreSQL, MySQL, MongoDB, Redis and more, with local sign-in always on. |
| <img src="actions/elasticsearch/icon.svg" width="24" height="24" alt=""> | [Elasticsearch](docs/elasticsearch.md) | `9.6.0` | Elasticsearch single node with password sign-in, a persistent volume and a readiness gate. |
| <img src="actions/influxdb/icon.svg" width="24" height="24" alt=""> | [InfluxDB](docs/influxdb.md) | `3.12.4` | InfluxDB 3 Core time-series database with a persistent volume, a required admin token and a readiness gate. |
| <img src="actions/mariadb/icon.svg" width="24" height="24" alt=""> | [MariaDB](docs/mariadb.md) | `12.3.5` | MariaDB 12.3 LTS with a persistent volume, an application database and user, and backup and restore operators. |
| <img src="actions/meilisearch/icon.svg" width="24" height="24" alt=""> | [Meilisearch](docs/meilisearch.md) | `1.60.2` | Meilisearch search engine with a persistent volume, a required master key and a readiness gate. |
| <img src="actions/memcached/icon.svg" width="24" height="24" alt=""> | [Memcached](docs/memcached.md) | `1.6.47` | Memcached, an in-memory key-value cache with a memory limit and a readiness gate. |
| <img src="actions/mongo/icon.svg" width="24" height="24" alt=""> | [MongoDB](docs/mongo.md) | `9.0.10` | MongoDB 9 with authentication, a persistent volume, and backup and restore operators. |
| <img src="actions/mysql/icon.svg" width="24" height="24" alt=""> | [MySQL](docs/mysql.md) | `9.7.6` | MySQL 9.7 LTS, or 8.4 LTS if you choose, with a persistent volume, an application database and user, and backup and restore operators. |
| <img src="actions/neo4j/icon.svg" width="24" height="24" alt=""> | [Neo4j](docs/neo4j.md) | `2026.11.0` | Neo4j Community graph database with a persistent volume, a required password and a readiness gate. |
| <img src="actions/opensearch/icon.svg" width="24" height="24" alt=""> | [OpenSearch](docs/opensearch.md) | `3.10.1` | OpenSearch single node with security on, a persistent volume and a readiness gate. |
| <img src="actions/pgadmin/icon.svg" width="24" height="24" alt=""> | [pgAdmin](docs/pgadmin.md) | `9.20.1` | pgAdmin 4 web client for PostgreSQL in server mode, with a required administrator account. |
| <img src="actions/phpmyadmin/icon.svg" width="24" height="24" alt=""> | [phpMyAdmin](docs/phpmyadmin.md) | `5.2.3` | phpMyAdmin web client for a MySQL or MariaDB server. Users sign in with their database account. |
| <img src="actions/postgres/icon.svg" width="24" height="24" alt=""> | [PostgreSQL](docs/postgres.md) | `19.0.2` | PostgreSQL 15 to 19, 19 unless you choose, with a persistent volume, a readiness gate, and backup and restore operators. |
| <img src="actions/redis/icon.svg" width="24" height="24" alt=""> | [Redis](docs/redis.md) | `8.8.6` | Redis 8 with append-only persistence, a required password and a readiness gate. |
| <img src="actions/timescaledb/icon.svg" width="24" height="24" alt=""> | [TimescaleDB](docs/timescaledb.md) | `2.32.4` | TimescaleDB 2.32 on PostgreSQL 18 with a persistent volume, a readiness gate, and backup and restore operators. |
| <img src="actions/typesense/icon.svg" width="24" height="24" alt=""> | [Typesense](docs/typesense.md) | `30.2.0` | Typesense search engine with a persistent volume, a required API key and a readiness gate. |
| <img src="actions/valkey/icon.svg" width="24" height="24" alt=""> | [Valkey](docs/valkey.md) | `9.2.2` | Valkey 9, the open-source Redis-compatible store, with append-only persistence, a required password and a readiness gate. |

### Web servers and proxies

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/caddy/icon.svg" width="24" height="24" alt=""> | [Caddy](docs/caddy.md) | `2.11.9` | Caddy reverse proxy with automatic HTTPS for one domain and one upstream. |
| <img src="actions/haproxy/icon.svg" width="24" height="24" alt=""> | [HAProxy](docs/haproxy.md) | `3.4.11` | HAProxy 3.4 LTS HTTP load balancer for one or two upstream servers, with health checks. |
| <img src="actions/nginx/icon.svg" width="24" height="24" alt=""> | [Nginx](docs/nginx.md) | `1.30.9` | Nginx reverse proxy for one site and one upstream, with WebSocket support and a readiness gate. |
| <img src="actions/traefik/icon.svg" width="24" height="24" alt=""> | [Traefik](docs/traefik.md) | `3.8.3` | Traefik reverse proxy with automatic HTTPS for one domain and one upstream. |

### Networking and VPN

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/headscale/icon.svg" width="24" height="24" alt=""> | [Headscale (Headplane)](docs/headscale.md) | `0.29.9` | Headscale, a self-hosted control server for Tailscale clients, with the Headplane web panel for users and devices. |
| <img src="actions/netbird/icon.svg" width="24" height="24" alt=""> | [NetBird](docs/netbird.md) | `0.86.1` | NetBird, a self-hosted private network with its own sign-in, users, groups and access rules, with automatic HTTPS. |
| <img src="actions/openvpn/icon.svg" width="24" height="24" alt=""> | [OpenVPN (Pritunl)](docs/openvpn.md) | `1.34.4822` | OpenVPN server with the Pritunl web panel for organisations and users, with its own MongoDB. |
| <img src="actions/wireguard/icon.svg" width="24" height="24" alt=""> | [WireGuard (wg-easy)](docs/wireguard.md) | `15.5.0` | WireGuard VPN with the wg-easy web panel to create, disable and remove each person's access. |

### Apps and runtimes

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/bun-app/icon.svg" width="24" height="24" alt=""> | [Bun app](docs/bun-app.md) | `1.5.0` | Runs your Bun application from a directory on the Host in a pinned official runtime image. |
| <img src="actions/cron/icon.svg" width="24" height="24" alt=""> | [Cron](docs/cron.md) | `1.0.0` | Runs scheduled commands from a crontab in a small container, with an optional work directory and environment file. |
| <img src="actions/go-app/icon.svg" width="24" height="24" alt=""> | [Go app](docs/go-app.md) | `1.27.5` | Runs your Go application from a directory on the Host in a pinned official runtime image. |
| <img src="actions/http-service/icon.svg" width="24" height="24" alt=""> | [HTTP service](docs/http-service.md) | `1.0.0` | Runs any container image that serves HTTP, with a published port and a readiness gate. |
| <img src="actions/laravel/icon.svg" width="24" height="24" alt=""> | [Laravel](docs/laravel.md) | `1.0.0` | Runs your Laravel application as an image you built: Octane on FrankenPHP, RoadRunner or Swoole, or classic PHP-FPM behind Nginx, with optional queue worker, scheduler and migrations. |
| <img src="actions/laravel-go/icon.svg" width="24" height="24" alt=""> | [Laravel for Go](docs/laravel-go.md) | `1.0.0` | Runs your Laravel for Go application as an image you built, with optional queue worker, scheduler and migrations. |
| <img src="actions/node-app/icon.svg" width="24" height="24" alt=""> | [Node.js app](docs/node-app.md) | `26.15.1` | Runs your Node.js application from a directory on the Host in a pinned official runtime image. |
| <img src="actions/php-fpm/icon.svg" width="24" height="24" alt=""> | [PHP-FPM](docs/php-fpm.md) | `8.4.29` | PHP 8.4 FastCGI process manager for your code, ready to sit behind Nginx or Caddy. |
| <img src="actions/worker/icon.svg" width="24" height="24" alt=""> | [Worker](docs/worker.md) | `1.0.0` | Runs a background worker or queue consumer from your image: no published port, optional replicas. |

### Messaging

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/nats/icon.svg" width="24" height="24" alt=""> | [NATS](docs/nats.md) | `2.15.4` | NATS server with JetStream persistence, a required password and a readiness gate. |
| <img src="actions/rabbitmq/icon.svg" width="24" height="24" alt=""> | [RabbitMQ](docs/rabbitmq.md) | `4.4.2` | RabbitMQ 4 message broker with the management UI, a required password and a persistent volume. |

### Observability

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/grafana/icon.svg" width="24" height="24" alt=""> | [Grafana](docs/grafana.md) | `13.4.2` | Grafana 13 with a required admin password, a persistent volume and an optional Prometheus and Loki data sources. |
| <img src="actions/alloy/icon.svg" width="24" height="24" alt=""> | [Grafana Alloy](docs/alloy.md) | `1.23.0` | Grafana Alloy that sends the logs of every container on the Host to Loki. |
| <img src="actions/kibana/icon.svg" width="24" height="24" alt=""> | [Kibana](docs/kibana.md) | `9.6.0` | Kibana for an Elasticsearch with sign-in, which it sets up its own user in. |
| <img src="actions/logstash/icon.svg" width="24" height="24" alt=""> | [Logstash](docs/logstash.md) | `9.6.0` | Logstash that takes Beats and JSON lines and writes them to Elasticsearch. |
| <img src="actions/loki/icon.svg" width="24" height="24" alt=""> | [Loki](docs/loki.md) | `3.7.11` | Grafana Loki log database on one server, with a retention period and a persistent volume. |
| <img src="actions/node-exporter/icon.svg" width="24" height="24" alt=""> | [Node exporter](docs/node-exporter.md) | `1.13.1` | Prometheus exporter for the Host's CPU, memory, disk and network. |
| <img src="actions/openobserve/icon.svg" width="24" height="24" alt=""> | [OpenObserve](docs/openobserve.md) | `1.2.0` | OpenObserve single-node logs, metrics and traces platform with a required root account and local disk storage. |
| <img src="actions/prometheus/icon.svg" width="24" height="24" alt=""> | [Prometheus](docs/prometheus.md) | `3.17.0` | Prometheus 3 with the targets you list, a retention period and a persistent volume. |
| <img src="actions/uptime-kuma/icon.svg" width="24" height="24" alt=""> | [Uptime Kuma](docs/uptime-kuma.md) | `2.5.13` | Uptime Kuma 2, a self-hosted uptime monitor with a status page, on a persistent volume. |

### Developer tools

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/gitea/icon.svg" width="24" height="24" alt=""> | [Gitea](docs/gitea.md) | `28.5.0` | Gitea 28 self-hosted Git service (rootless) with SQLite by default, SSH, Actions and a first administrator created for you. |
| <img src="actions/gitea-runner/icon.svg" width="24" height="24" alt=""> | [Gitea Actions runner](docs/gitea-runner.md) | `0.6.1` | Gitea Actions runner (act_runner) that registers itself with a Gitea instance and runs jobs in Docker containers. |
| <img src="actions/github-runner/icon.svg" width="24" height="24" alt=""> | [GitHub Actions runner](docs/github-runner.md) | `2.339.1` | GitHub Actions self-hosted runner that registers itself and can use the Host's Docker. |
| <img src="actions/gitlab-runner/icon.svg" width="24" height="24" alt=""> | [GitLab Runner](docs/gitlab-runner.md) | `19.7.0` | GitLab Runner with the Docker executor that registers itself with your GitLab. |

### Security

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="actions/certbot/icon.svg" width="24" height="24" alt=""> | [Certbot](docs/certbot.md) | `5.12.1` | Gets and renews free TLS certificates from Let's Encrypt (or any ACME service) with Certbot, by HTTP or by Cloudflare DNS. |
| <img src="actions/fail2ban/icon.svg" width="24" height="24" alt=""> | [Fail2ban](docs/fail2ban.md) | `1.1.1` | Fail2ban 1.1 bans addresses that fail to sign in repeatedly, using the Host's firewall. Ships with an SSH jail. |
| <img src="actions/openbao/icon.svg" width="24" height="24" alt=""> | [OpenBao](docs/openbao.md) | `2.7.4` | OpenBao 2.7, a secret manager that sets itself up, unseals itself after a restart, and has backup and restore. |

### Notification channels

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="channels/channel-discord/icon.svg" width="24" height="24" alt=""> | [Discord](docs/channel-discord.md) | `1.0.0` | Posts notifications to a Discord channel through a webhook, as colour-coded embeds. |
| <img src="channels/channel-email/icon.svg" width="24" height="24" alt=""> | [Email](docs/channel-email.md) | `1.0.0` | Sends notifications as email through any SMTP server. |
| <img src="channels/channel-slack/icon.svg" width="24" height="24" alt=""> | [Slack](docs/channel-slack.md) | `1.0.0` | Posts notifications to a Slack channel through an incoming webhook. |
| <img src="channels/channel-telegram/icon.svg" width="24" height="24" alt=""> | [Telegram](docs/channel-telegram.md) | `1.0.0` | Sends notifications to a Telegram chat, group or channel through a bot. |
| <img src="channels/channel-webhook/icon.svg" width="24" height="24" alt=""> | [Webhook](docs/channel-webhook.md) | `1.0.0` | Sends notifications as signed JSON POST requests to any HTTP endpoint. |

### Stack templates

|  | Template | Version | What it is |
| --- | --- | --- | --- |
| <img src="templates/elk/icon.svg" width="24" height="24" alt=""> | [ELK stack](docs/elk.md) | `1.0.0` | Elasticsearch, Logstash and Kibana, with sign-in, on one Host. |
| <img src="templates/logging/icon.svg" width="24" height="24" alt=""> | [Logging stack](docs/logging.md) | `1.0.0` | Loki, Alloy and Grafana to search the logs of every container on a Host. |
| <img src="templates/monitoring/icon.svg" width="24" height="24" alt=""> | [Monitoring stack](docs/monitoring.md) | `1.0.0` | Prometheus, Node exporter, Loki, Alloy and Grafana for a Host's metrics and container logs. |

### Workflow steps

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="steps/docker-prune/icon.svg" width="24" height="24" alt=""> | [Docker prune](docs/docker-prune.md) | `1.0.0` | Frees disk space by removing unused Docker images and build cache, never volumes. |
| <img src="steps/http-check/icon.svg" width="24" height="24" alt=""> | [HTTP check](docs/http-check.md) | `1.0.0` | Waits until an address answers with a successful status, trying again a set number of times. |
| <img src="steps/s3-upload/icon.svg" width="24" height="24" alt=""> | [S3 upload](docs/s3-upload.md) | `1.0.0` | Uploads a file of an earlier step to S3 or a compatible storage. |

### Workflow templates

|  | Package | Version | What it is |
| --- | --- | --- | --- |
| <img src="workflows/deploy-and-notify/icon.svg" width="24" height="24" alt=""> | [Deploy and notify](docs/deploy-and-notify.md) | `1.0.0` | Runs your tests, deploys a Node, checks that it answers and tells you how it went. |
| <img src="workflows/weekly-cleanup/icon.svg" width="24" height="24" alt=""> | [Weekly cleanup](docs/weekly-cleanup.md) | `1.0.0` | Removes unused Docker images and build cache every week and tells you when it fails. |

<!-- packages:end -->

## Repository

```text
actions/<name>/      services, app runtimes, jobs and Host tools
channels/<name>/     notification channels
templates/<name>/    ready-made stacks and workflows (none yet)
docs/                the wiki: generated pages, plus hand-written guides in docs/guides/
scripts/             check.sh, docs.py and publish.sh
```

The Pilo application, the package format and the registry live in the Pilo repository. This one holds only package
sources.

## Contributing

1. Read [Writing a package](docs/guides/writing-a-package.md).
2. Change the package, and raise its `version` if that version was already published.
3. Run the checks:

   ```sh
   scripts/docs.py                       # rebuild the wiki (needs Python 3 and PyYAML)
   scripts/check.sh <path to pilo>       # manifest, schemas, scripts, Compose files and pinned images
   ```

4. Open a pull request. CI publishes after the merge. To try packages in a local Hub, see [PUBLISHING.md](PUBLISHING.md); icon sources are in
   [ICONS.md](ICONS.md).

## License

[MIT](LICENSE). The logos belong to their owners; see [ICONS.md](ICONS.md).
