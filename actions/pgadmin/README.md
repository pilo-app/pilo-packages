# pgAdmin

pgAdmin 4 in server mode. Saved server definitions and users live in a volume, so they survive restarts and upgrades.

## Use it

1. Set `PGADMIN_DEFAULT_EMAIL` and the secret `PGADMIN_DEFAULT_PASSWORD`.
2. Apply, then open the `url` output and sign in.
3. Add a server, or press **Set up with AI** on the Node and Pilo's assistant adds your databases with you. By hand, put pgAdmin and the database on one Board network and use the database Node's name as the host name.

## Settings

| Name                       | Default     | Meaning                                         |
| -------------------------- | ----------- | ----------------------------------------------- |
| `PGADMIN_DEFAULT_EMAIL`    | none        | Required. First administrator                   |
| `PGADMIN_DEFAULT_PASSWORD` | none        | Required secret. First administrator's password |
| `PGADMIN_HTTP_PORT`        | `5050`      | Host port                                       |
| `PGADMIN_BIND`             | `127.0.0.1` | Listen address                                  |

## Notes

- The administrator is created on first start only. Changing the password here later does not change an existing account; change it in pgAdmin.
- The master-password prompt is off because the account sign-in already protects saved servers; stored database passwords are not asked for again.
- Removing the Node keeps the volume.
