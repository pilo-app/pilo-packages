# Cron

Runs scheduled commands on a Node. Jobs run inside a container (Alpine by default), not on the Host, so a job cannot touch the Host except through the work directory you mount.

## Use it

1. Put your jobs in `CRON_TABLE`, one per line, for example `*/15 * * * * sh /work/backup.sh`.
2. Mount a directory with your scripts as `CRON_WORK_DIR` if the jobs need files.
3. Apply. The `jobs` output counts the active lines.

## Settings

| Name            | Default         | Meaning                                      |
| --------------- | --------------- | -------------------------------------------- |
| `CRON_TABLE`    | none            | Required. The crontab                        |
| `CRON_IMAGE`    | pinned `alpine` | Image the jobs run in (BusyBox crond needed) |
| `CRON_WORK_DIR` | none            | Host directory mounted at `/work`            |
| `CRON_ENV_FILE` | none            | Host file of `KEY=value` lines               |

## Notes

- Times are UTC. The default image has no time zone data.
- Job output goes to the container log, so it shows in the Node's logs.
- The default image has `wget`, `sh` and BusyBox tools only. For `curl` or other tools use an Alpine based image that has them.
- A job that is still running when the next run is due runs twice; guard long jobs with `flock`.
- Changing the crontab and applying again restarts the container.
