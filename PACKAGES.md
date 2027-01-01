# Packages

160 packages are on the list.

67 packages are written. Order: databases and proxies first, then channels, then Templates.

Written packages have a page in the [wiki](docs/README.md).

Statuses: `planned`, `written` (passes the Hub's publish checks and was run locally), `published`, `dropped`.

## How versions are chosen

A package's version is the upstream version it pins, and the image is pinned by digest. Each package follows the latest
stable release of the project, read from the project's own registry and image documentation when the package was
written. Where a project has a long-term support line that its vendor recommends for production, the package follows
that line and its README says so: MySQL 9.7 (Innovation releases such as 26.10 are supported only until the next one),
MariaDB 12.3 (13.1 is the rolling line) and Nginx 1.30 (the stable branch; 1.31 is mainline).

`minio` is dropped: MinIO's community edition is no longer maintained and has no official image. An S3-compatible
store that is maintained will take its place.

## Databases and caches (`actions/`)

| Package               | What                                         | Status  |
| --------------------- | -------------------------------------------- | ------- |
| `@pilo/postgres`      | PostgreSQL with backup and restore operators | written |
| `@pilo/mysql`         | MySQL                                        | written |
| `@pilo/mariadb`       | MariaDB                                      | written |
| `@pilo/mongo`         | MongoDB                                      | written |
| `@pilo/redis`         | Redis                                        | written |
| `@pilo/valkey`        | Valkey                                       | written |
| `@pilo/memcached`     | Memcached                                    | written |
| `@pilo/clickhouse`    | ClickHouse                                   | written |
| `@pilo/influxdb`      | InfluxDB                                     | written |
| `@pilo/timescaledb`   | TimescaleDB                                  | written |
| `@pilo/elasticsearch` | Elasticsearch                                | written |
| `@pilo/opensearch`    | OpenSearch                                   | written |
| `@pilo/meilisearch`   | Meilisearch                                  | written |
| `@pilo/typesense`     | Typesense                                    | written |
| `@pilo/neo4j`         | Neo4j                                        | written |
| `@pilo/cassandra`     | Cassandra                                    | written |
| `@pilo/sqlite-volume` | SQLite file on a volume with backup          | planned |
| `@pilo/dbo`           | DBO Studio database client                   | written |
| `@pilo/phpmyadmin`    | phpMyAdmin                                   | written |
| `@pilo/pgadmin`       | pgAdmin                                      | written |

## Proxies, web servers and networking

| Package             | What                                     | Status  |
| ------------------- | ---------------------------------------- | ------- |
| `@pilo/caddy`       | Caddy reverse proxy with automatic HTTPS | written |
| `@pilo/nginx`       | Nginx                                    | written |
| `@pilo/traefik`     | Traefik                                  | written |
| `@pilo/haproxy`     | HAProxy                                  | written |
| `@pilo/static-site` | Static site publishing                   | planned |
| `@pilo/cloudflared` | Cloudflare Tunnel                        | planned |
| `@pilo/tailscale`   | Tailscale node                           | planned |
| `@pilo/wireguard`   | WireGuard with the wg-easy panel         | written |
| `@pilo/openvpn`     | OpenVPN with the Pritunl panel           | written |
| `@pilo/headscale`   | Headscale with the Headplane panel       | written |
| `@pilo/netbird`     | NetBird with HTTPS                       | written |
| `@pilo/coredns`     | CoreDNS                                  | planned |
| `@pilo/pihole`      | Pi-hole                                  | planned |

## Runtimes and apps

| Package              | What                                                | Status  |
| -------------------- | --------------------------------------------------- | ------- |
| `@pilo/http-service` | Generic container service with health checks        | written |
| `@pilo/node-app`     | Node.js app                                         | written |
| `@pilo/bun-app`      | Bun app                                             | written |
| `@pilo/python-app`   | Python app (gunicorn/uvicorn)                       | planned |
| `@pilo/go-app`       | Go app, from source or a binary                     | written |
| `@pilo/laravel-go`   | Laravel for Go app with queue and scheduler         | written |
| `@pilo/php-fpm`      | PHP-FPM                                             | written |
| `@pilo/laravel`      | Laravel app (FrankenPHP, RoadRunner, Swoole or FPM) | written |
| `@pilo/rails`        | Ruby on Rails app                                   | planned |
| `@pilo/django`       | Django app                                          | planned |
| `@pilo/spring-boot`  | Spring Boot app                                     | planned |
| `@pilo/dotnet-app`   | .NET app                                            | planned |
| `@pilo/worker`       | Background worker                                   | written |
| `@pilo/cron`         | Scheduled command                                   | written |

## Messaging and storage

| Package           | What                 | Status  |
| ----------------- | -------------------- | ------- |
| `@pilo/rabbitmq`  | RabbitMQ             | written |
| `@pilo/nats`      | NATS                 | written |
| `@pilo/kafka`     | Kafka (KRaft)        | planned |
| `@pilo/mosquitto` | MQTT broker          | planned |
| `@pilo/minio`     | MinIO object storage | dropped |
| `@pilo/syncthing` | Syncthing            | planned |
| `@pilo/nextcloud` | Nextcloud            | planned |
| `@pilo/samba`     | Samba share          | planned |

## Observability and operations

| Package               | What                                 | Status  |
| --------------------- | ------------------------------------ | ------- |
| `@pilo/grafana`       | Grafana                              | written |
| `@pilo/prometheus`    | Prometheus                           | written |
| `@pilo/loki`          | Loki                                 | written |
| `@pilo/promtail`      | Promtail, replaced by Alloy          | dropped |
| `@pilo/alertmanager`  | Alertmanager                         | planned |
| `@pilo/node-exporter` | Node exporter                        | written |
| `@pilo/alloy`         | Grafana Alloy, container logs to Loki | written |
| `@pilo/cadvisor`      | cAdvisor                             | planned |
| `@pilo/uptime-kuma`   | Uptime Kuma                          | written |
| `@pilo/netdata`       | Netdata                              | planned |
| `@pilo/tempo`         | Tempo                                | planned |
| `@pilo/jaeger`        | Jaeger                               | planned |
| `@pilo/kibana`        | Kibana                               | written |
| `@pilo/logstash`      | Logstash                             | written |
| `@pilo/sentry`        | Sentry (self-hosted)                 | planned |
| `@pilo/portainer`     | Portainer                            | planned |
| `@pilo/watchtower`    | Watchtower image updates             | planned |
| `@pilo/openobserve`   | OpenObserve logs, metrics and traces | written |

## Developer and CI tools

| Package                | What                   | Status  |
| ---------------------- | ---------------------- | ------- |
| `@pilo/gitea`          | Gitea                  | written |
| `@pilo/forgejo`        | Forgejo                | planned |
| `@pilo/gitlab-runner`  | GitLab Runner          | written |
| `@pilo/github-runner`  | GitHub Actions runner  | written |
| `@pilo/drone`          | Drone CI               | planned |
| `@pilo/registry`       | Docker registry        | planned |
| `@pilo/harbor`         | Harbor                 | planned |
| `@pilo/verdaccio`      | Verdaccio npm registry | planned |
| `@pilo/code-server`    | code-server            | planned |
| `@pilo/n8n`            | n8n                    | planned |
| `@pilo/directus`       | Directus               | planned |
| `@pilo/strapi`         | Strapi                 | planned |
| `@pilo/ghost`          | Ghost                  | planned |
| `@pilo/wordpress`      | WordPress              | planned |
| `@pilo/grafana-oncall` | Grafana OnCall         | planned |
| `@pilo/gitea-runner`   | Gitea Actions runner   | written |

## Security and identity

| Package                     | What                     | Status  |
| --------------------------- | ------------------------ | ------- |
| `@pilo/vault`               | HashiCorp Vault          | planned |
| `@pilo/openbao`             | OpenBao                  | written |
| `@pilo/infisical`           | Infisical                | planned |
| `@pilo/onepassword-connect` | 1Password Connect server | planned |
| `@pilo/keycloak`            | Keycloak                 | planned |
| `@pilo/authentik`           | authentik                | planned |
| `@pilo/authelia`            | Authelia                 | planned |
| `@pilo/vaultwarden`         | Vaultwarden              | planned |
| `@pilo/crowdsec`            | CrowdSec                 | planned |
| `@pilo/fail2ban`            | fail2ban                 | written |
| `@pilo/certbot`             | Certbot                  | written |

## Jobs (`actions/`, kind `job`)

| Package               | What                                        | Status  |
| --------------------- | ------------------------------------------- | ------- |
| `@pilo/db-backup`     | Nightly database backup to local disk or S3 | planned |
| `@pilo/db-migrate`    | Run migrations before a release             | planned |
| `@pilo/s3-sync`       | Sync a folder with S3-compatible storage    | planned |
| `@pilo/rsync`         | rsync between Hosts                         | planned |
| `@pilo/restic`        | restic backups                              | planned |
| `@pilo/docker-prune`  | Clean unused images and volumes             | planned |
| `@pilo/log-rotate`    | Rotate logs                                 | planned |
| `@pilo/ssl-renew`     | Renew certificates                          | planned |
| `@pilo/healthcheck`   | HTTP/TCP check with retries                 | planned |
| `@pilo/file-transfer` | Copy files between Hosts                    | planned |

## Host management and cloud connectors

| Package                | What                   | Status  |
| ---------------------- | ---------------------- | ------- |
| `@pilo/docker-host`    | Docker on a Host       | planned |
| `@pilo/swarm`          | Docker Swarm node      | planned |
| `@pilo/k3s`            | k3s node               | planned |
| `@pilo/ufw`            | Firewall rules         | planned |
| `@pilo/systemd-unit`   | Systemd service        | planned |
| `@pilo/ssh-keys`       | Authorized keys        | planned |
| `@pilo/hetzner`        | Hetzner Cloud          | planned |
| `@pilo/digitalocean`   | DigitalOcean           | planned |
| `@pilo/aws-ec2`        | AWS EC2                | planned |
| `@pilo/cloudflare-dns` | Cloudflare DNS records | planned |
| `@pilo/route53`        | Route 53 records       | planned |

## Notification channels (`channels/`)

| Package                    | What               | Status  |
| -------------------------- | ------------------ | ------- |
| `@pilo/channel-email`      | Email (SMTP)       | written |
| `@pilo/channel-slack`      | Slack              | written |
| `@pilo/channel-discord`    | Discord            | written |
| `@pilo/channel-telegram`   | Telegram           | written |
| `@pilo/channel-webhook`    | Generic webhook    | written |
| `@pilo/channel-teams`      | Microsoft Teams    | planned |
| `@pilo/channel-mattermost` | Mattermost         | planned |
| `@pilo/channel-matrix`     | Matrix             | planned |
| `@pilo/channel-ntfy`       | ntfy               | planned |
| `@pilo/channel-pushover`   | Pushover           | planned |
| `@pilo/channel-pagerduty`  | PagerDuty          | planned |
| `@pilo/channel-opsgenie`   | Opsgenie           | planned |
| `@pilo/channel-twilio-sms` | SMS through Twilio | planned |
| `@pilo/channel-gotify`     | Gotify             | planned |

## Stack Templates (`templates/`, after `instantiate-template`)

| Package                     | What                               | Status  |
| --------------------------- | ---------------------------------- | ------- |
| `@pilo/node-postgres-redis` | Node + Postgres + Redis            | planned |
| `@pilo/mern`                | MongoDB, Express, React, Node      | planned |
| `@pilo/laravel-mysql`       | Laravel + MySQL + worker           | planned |
| `@pilo/django-postgres`     | Django + Postgres + Redis + worker | planned |
| `@pilo/rails-postgres`      | Rails + Postgres + Redis           | planned |
| `@pilo/wordpress-mariadb`   | WordPress + MariaDB + Caddy        | planned |
| `@pilo/proxy-app-db`        | Reverse proxy + app + database     | planned |
| `@pilo/monitoring`          | Grafana + Prometheus + Loki        | written |
| `@pilo/logging`             | Loki + Alloy + Grafana             | written |
| `@pilo/elk`                 | Elasticsearch + Kibana             | written |
| `@pilo/ghost-blog`          | Ghost + MySQL                      | planned |
| `@pilo/nextcloud-stack`     | Nextcloud + Postgres + Redis       | planned |
| `@pilo/gitea-stack`         | Gitea + Postgres + runner          | planned |
| `@pilo/n8n-stack`           | n8n + Postgres                     | planned |
| `@pilo/keycloak-stack`      | Keycloak + Postgres                | planned |
| `@pilo/static-cdn`          | Static site behind Caddy           | planned |

## Workflow Templates

| Package                     | What                                    | Status  |
| --------------------------- | --------------------------------------- | ------- |
| `@pilo/deploy-and-notify`   | Test, build, deploy, notify             | written |
| `@pilo/weekly-cleanup`      | Weekly Docker cleanup                   | written |
| `@pilo/nightly-backup`      | Nightly database backup and prune       | planned |
| `@pilo/blue-green-deploy`   | Blue-green deploy with a health gate    | planned |
| `@pilo/certificate-renewal` | Renew certificates and reload the proxy | planned |
| `@pilo/db-migrate-release`  | Migrate, then release                   | planned |

## Workflow steps (`steps/`, kind `workflow-step`)

| Package              | What                                      | Status  |
| -------------------- | ----------------------------------------- | ------- |
| `@pilo/http-check`   | Wait until an address answers             | written |
| `@pilo/docker-prune` | Remove unused images and build cache      | written |
| `@pilo/s3-upload`    | Upload a file to S3-compatible storage    | written |
