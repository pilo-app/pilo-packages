# Gitea Actions runner

`act_runner` registers with your Gitea and runs workflow jobs, each in its own container started through the Host's Docker.

## Use it

1. In Gitea open Site Administration, Actions, Runners and copy a registration token.
2. Set `GITEA_INSTANCE_URL` and the secret `GITEA_RUNNER_REGISTRATION_TOKEN`.
3. Apply. The runner appears in Gitea as online.

## Settings

| Name                              | Default       | Meaning                                           |
| --------------------------------- | ------------- | ------------------------------------------------- |
| `GITEA_INSTANCE_URL`              | none          | Required. Gitea address, as the runner reaches it |
| `GITEA_RUNNER_REGISTRATION_TOKEN` | none          | Required secret                                   |
| `GITEA_RUNNER_NAME`               | `pilo-runner` | Name in Gitea                                     |
| `GITEA_RUNNER_LABELS`             | Ubuntu images | Which images jobs run in                          |

## Notes

- **This package gives workflows control of the Host's Docker.** Anyone who can push a workflow to a repository this runner serves can run containers on the Host, mount Host paths and read other containers. Register it only to repositories you trust, and prefer a dedicated machine.
- The runner registers once and keeps its identity in a volume. The token is used only the first time; an applied change of token on an existing runner is ignored.
- The runner and Gitea must reach each other; with both on one Host use `http://host.docker.internal:<port>`.
