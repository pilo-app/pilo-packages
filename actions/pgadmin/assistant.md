# Setting up pgAdmin

The goal: the databases the person chooses appear in pgAdmin, ready to open.

## Look first

- Nodes of the PostgreSQL family: `@pilo/postgres` and `@pilo/timescaledb`. Read each with `pilo_node` for its database (`POSTGRES_DB`, default `app`) and user (`POSTGRES_USER`, default `postgres`).
- PostgreSQL in stacks imported from a server (`pilo_status`, then `pilo_external_service`).

## Ask

Which of them to add, and under what names, if there is more than one. With a single one, say what you will do and go on. Never ask for a password and never put one in a command: pgAdmin asks for it when the server is first opened, and can keep it.

## Connect

pgAdmin and a database Node on the same Host talk over a shared Board network:

1. Use a network both are on. Without one, `pilo_edit_board` `add_network`, then `attach_network` for each.
2. The host name is the database Node's name in lower case, with a dash for anything but letters and digits. The port is 5432, whatever port the Node publishes on the Host.
3. A draft change runs nothing. Ask the person to apply a Plan, and continue once it has run.

A database on another Host is reached at an address of that Host, and only if it is published there (`POSTGRES_BIND`). The default, `127.0.0.1`, is not reachable. Say so and let the person decide; do not publish a database by yourself. The same holds for an imported database that shares no network with pgAdmin.

## Add the servers

After pgAdmin has been applied, on its Host. Find its container with `docker ps` (service `pgadmin`; if there are several, ask which).

See what is there, so nothing is added twice:

```sh
docker exec <container> sh -c '/venv/bin/python /pgadmin4/setup.py dump-servers /tmp/have.json --user "$PGADMIN_DEFAULT_EMAIL" >/dev/null && cat /tmp/have.json'
```

Add only the missing ones, one entry for each, numbered from 1:

```sh
echo '{"Servers":{"1":{"Name":"<name>","Group":"Pilo","Host":"<host>","Port":5432,"MaintenanceDB":"<database>","Username":"<user>","SSLMode":"prefer"}}}' |
  docker exec -i <container> sh -c 'cat > /tmp/add.json && /venv/bin/python /pgadmin4/setup.py load-servers /tmp/add.json --user "$PGADMIN_DEFAULT_EMAIL"'
```

Never pass `--replace`: it deletes the servers the person added by hand. If you cannot run commands on the Host, give the person these commands, or the values to type under Register → Server.

## Check

The dump lists the new servers, and pgAdmin reaches each one:

```sh
docker exec <container> /venv/bin/python -c 'import socket;socket.create_connection(("<host>",5432),3);print("reachable")'
```

Then tell the person to open pgAdmin's `url`, sign in with the administrator's email, and open a server under the Pilo group. The database's password is the one set as that Node's `POSTGRES_PASSWORD`.
