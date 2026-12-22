[Wiki](../README.md) › Using a package

# Using a package

What all packages have in common. The page of each package has its own steps.

## Add one to a Board

1. Add the package to your Board and place it on a Host. The page lists what the Host needs, usually Docker with Compose.
2. Fill in the settings and secrets marked **required**. The other settings have a default or may stay empty.
3. Apply. Most services report ready only when they answer; the page says so when a package checks less than that.

## Settings, secrets and outputs

| | What it is | Example |
| --- | --- | --- |
| **Setting** | A value you choose. It is not hidden. | `POSTGRES_PORT` |
| **Secret** | A password, token or key, kept apart from settings | `POSTGRES_PASSWORD` |
| **Output** | A value the package reports, for other Nodes to use | `host`, `port` |

Passwords are never outputs. Bind the same secret to each Node that needs it.

## Who can reach a service

Services listen on `127.0.0.1`, so only the Host itself can reach them. A setting that ends in `_BIND` changes that.
Caddy and Nginx are the exception: they are made to be reached from outside.

- **For people:** keep the service on `127.0.0.1` and put [Caddy](../caddy.md) or [Nginx](../nginx.md) in front. Caddy
  gets a TLS certificate by itself.
- **For other machines:** set the address to a private one. `0.0.0.0` opens the port on every network, and Docker's
  published ports can bypass a firewall such as `ufw`.

Each package runs in its own Docker network. For a package to reach something on the same Host, use
`host.docker.internal` as the host name where its page mentions it. On Linux that name is the Docker bridge address, not
`127.0.0.1`, so the target must listen on an address that containers can reach. Do not open it to the internet for this.

## Data, backups and removal

- Data lives in Docker volumes. Removing a Node removes its containers and keeps the volumes.
- A volume is not a backup. [PostgreSQL](../postgres.md), [MySQL](../mysql.md), [MariaDB](../mariadb.md) and
  [MongoDB](../mongo.md) have `backup` and `restore` operators. Copy the result to another machine.
- Many services read the first user and password only when their volume is created. Changing the secret later does not
  change the stored password; the page says when this is the case.

## Upgrades

A new package version brings a new image. Before a major version, make a backup and read the upstream release notes.
[PostgreSQL](../postgres.md) needs a dump and restore between major versions.

## Before you trust a package with a Host

Look at **Access** on its page. A few packages reach further than others:

- [Gitea Actions runner](../gitea-runner.md) controls the Host's Docker, which amounts to administrator rights.
- [Fail2ban](../fail2ban.md) changes the Host's firewall.
