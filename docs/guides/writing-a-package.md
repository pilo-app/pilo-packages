[Wiki](../README.md) › Writing a package

# Writing a package

A package is a directory with a manifest at its root: `action.yaml`, or `template.yaml` for a Template. The official
packages here are good examples, such as [`actions/redis`](../../actions/redis) for a service or
[`channels/channel-slack`](../../channels/channel-slack) for a channel. To publish your own, start with
[Publishing your own package](publishing.md).

## Manifest

| Field | What it is |
| --- | --- |
| `apiVersion` | `action.pilo.dev/v1alpha1`, or `template.pilo.dev/v1alpha1` |
| `name` | `@publisher/name`, lowercase letters, digits and dashes |
| `version` | A semantic version such as `1.2.0` |
| `kind` | For example `service`, `channel`, `workflow-step` or `template` |
| `displayName`, `description` | What people see in the Marketplace |
| `license` | An SPDX identifier such as `MIT` |
| `os`, `arch` | `linux`, `macos`; `amd64`, `arm64` |
| `requires.capabilities` | What the Host needs, such as `docker` and `compose` |
| `permissions` | `network` (`none`, `egress`, `ingress` or `host`), `mounts`, `privileged`, `hostAdmin` |
| `lifecycle.deploy` | The script that starts the package |
| `inputs`, `secrets`, `outputs` | Paths of the three schemas |
| `stack`, `dependencies` | For a Template: the Board document and the pinned packages it uses |

A package holds at most 4096 files and 64 MiB, with no file over 32 MiB. The upload itself is at most 32 MB.

## Files

| File | What it holds |
| --- | --- |
| `action.yaml` | The manifest: name, version, kind, categories, what the Host needs and the access it asks for |
| `compose.yaml` | The containers, for a package that runs any |
| `scripts/deploy.sh` | Starts the package and writes its outputs |
| `scripts/operators/*.sh` | Extra commands, such as `backup` |
| `schema/inputs.json` | The settings |
| `schema/secrets.json` | The secrets |
| `schema/outputs.json` | The outputs |
| `icon.svg` | The logo of the software (see [ICONS.md](../../ICONS.md)), an SVG of 16 KiB at most |
| `README.md` | What it does and how to use it. The Marketplace shows the first 8 KiB |

## What the deploy script gets

Settings and secrets arrive as environment variables with the names from the schemas. The Runner adds:

| Variable | Meaning |
| --- | --- |
| `PILO_PROJECT` | The Compose project name. Always pass it: `docker compose -p "$PILO_PROJECT"` |
| `PILO_OUTPUT` | The file to write outputs to, one `name=value` on each line |
| `PILO_NODE` | The ID of the Node |

```sh
#!/bin/sh
# Starts the service, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${EXAMPLE_BIND:-127.0.0.1}"
  echo "port=${EXAMPLE_PORT:-8080}"
} > "$PILO_OUTPUT"
```

Applying twice must be safe. A failed start must end with a non-zero exit code.

## Rules

- **Version:** a published version is never reused; a fix is a new version.
- **Images:** pinned by digest, from the project's own registry.
- **Defaults:** listen on `127.0.0.1`, require the password, and keep data in a named volume.
- **Health:** give every service a health check, unless its image has one, so `--wait` means something.
- **Access:** declare the least. `hostAdmin: true` is for a package that controls the Host, which includes mounting the
  Docker socket.
- **Secrets:** never print them or put them on a command line, and commit none.
- **Settings:** each one needs a `title` and a `description`; the wiki is built from them.

## The README

Start with a title and one paragraph. The official packages use these headings:

- `## Use it`: numbered steps.
- `## Settings`: a table of the settings. The wiki replaces the table with a full one built from the schemas and keeps
  the text around it.
- `## Notes`: limits, risks and what happens on removal.

The comment on the second line of an operator script becomes its description in the wiki.

## Test it

1. Run the deploy script for real, with `PILO_PROJECT` and `PILO_OUTPUT` set, and use the service: sign in, write, read.
2. Try the failures too: a wrong password, a missing setting, a second deploy.
3. Run `backup` and `restore` against real data if the package has them.
4. Clean up by project name, with `docker compose -p <project> down -v`. Never use a name filter; it matches other
   containers too.
5. Run `pilo pkg check <dir>`.

## Adding to the official packages

This applies to pull requests to this repository only.

- The directory is named after the package: `actions/redis/` is `@pilo/redis`.
- The version is the latest stable upstream release, or the long-term support line where the vendor recommends it.
- Run `scripts/docs.py`, then `scripts/check.sh <path to pilo>`.
- Mark the package `written` in [PACKAGES.md](../../PACKAGES.md).
