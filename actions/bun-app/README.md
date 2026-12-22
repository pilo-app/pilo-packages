# Bun app

Runs a Bun application on Bun 1.5, pinned by digest. Dependencies must already be in `node_modules` inside the directory.

## Use it

1. Put your application in a directory on the Host and set `APP_DIR` to it.
2. Set `APP_COMMAND` if the default does not start it, and `APP_CONTAINER_PORT` to its port.
3. Apply, then open the `url` output.

## Settings

| Name                 | Default             | Meaning                                                      |
| -------------------- | ------------------- | ------------------------------------------------------------ |
| `APP_DIR`            | none                | Required. Application directory, mounted read-only at `/app` |
| `APP_COMMAND`        | `bun run server.ts` | Start command                                                |
| `APP_CONTAINER_PORT` | `3000`              | Port inside the container                                    |
| `APP_ENV_FILE`       | none                | Host file of `KEY=value` lines                               |
| `APP_PORT`           | `3000`              | Host port                                                    |
| `APP_BIND`           | `127.0.0.1`         | Listen address                                               |

## Notes

- The application must listen on `0.0.0.0`, not `127.0.0.1`, or the Host cannot reach it.
- The code is mounted read-only and the root filesystem is read-only; `/tmp` is writable but temporary. Keep state in a database Node.
- Runs as an unprivileged user. Make the directory readable by everyone.
- Run `bun install --production` on the directory before you apply; nothing is installed here.
- Bun runs TypeScript directly, so `bun run server.ts` needs no build step.
