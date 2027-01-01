# GitHub Actions runner

A self-hosted runner for a repository or an organization.

## Use it

1. In GitHub open Settings, Actions, Runners, New self-hosted runner and copy the token.
2. Set `GITHUB_URL` and the `GITHUB_RUNNER_TOKEN` secret, and apply within the hour.
3. In a workflow use `runs-on: [self-hosted, pilo]`.

## Access

Jobs run as root in the runner's container with the Host's Docker socket, so a job can take over the Host. Never use it
for a public repository or for code you do not trust.

## Limits

- `container:` jobs and `services:` need paths shared with the Host and are not supported.
- Removing the Node does not remove the runner from GitHub; remove it there.
