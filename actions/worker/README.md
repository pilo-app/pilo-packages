# Worker

Runs a background process from your own image. There is no published port: use it for queue consumers, schedulers and other long-running jobs.

## Use it

1. Set `WORKER_IMAGE`, pinned by digest.
2. Set `WORKER_COMMAND` if the image's default command is not the worker (for example `php artisan queue:work --tries=3`).
3. Optionally point `WORKER_ENV_FILE` at a file of `KEY=value` lines on the Host.

## Settings

| Name              | Default       | Meaning                        |
| ----------------- | ------------- | ------------------------------ |
| `WORKER_IMAGE`    | none          | Required. The image            |
| `WORKER_COMMAND`  | image default | Command override               |
| `WORKER_REPLICAS` | `1`           | Number of copies               |
| `WORKER_ENV_FILE` | none          | Host file of `KEY=value` lines |

## Notes

- The command is split by Compose like a shell line, without variable expansion.
- A worker counts as ready when its container is running. Add a `HEALTHCHECK` to your image for more.
- Keep secrets in the environment file with mode 600; they are not part of the package inputs.
