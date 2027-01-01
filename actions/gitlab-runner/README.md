# GitLab Runner

A runner with the Docker executor.

## Use it

1. In GitLab open the project's Settings, CI/CD, Runners, create a runner and copy its `glrt-` token.
2. Set `GITLAB_URL` and the `GITLAB_RUNNER_TOKEN` secret, and apply.

## Access

It has the Host's Docker socket, so a job can take over the Host. Use it only for code you trust.

## Limits

- One job at a time. Jobs are not privileged, so Docker-in-Docker does not work.
- Removing the Node does not remove the runner from GitLab.
