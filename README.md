# Pilo packages

The official packages of the Pilo Marketplace, published as `@pilo/<name>`. The Pilo app repository holds the package
format, the registry and the tools; this repository holds only package sources.

## Layout

```text
actions/<name>/       Actions: services, databases, proxies, jobs, integrations
channels/<name>/      Notification channels
templates/<name>/     Stack and workflow Templates
```

Each package is the tree the package spec describes:

```text
action.yaml | template.yaml   manifest (name: "@pilo/<name>")
icon.svg                      required, a small plain SVG (16 KiB at most)
README.md                     required: what it does, how to use it (8 KiB are shown in the Marketplace)
schema/inputs.json            settings
schema/secrets.json           secrets
schema/outputs.json           values for other Nodes
scripts/                      lifecycle and operator scripts
```

## Rules

- Names are lowercase `[a-z0-9-]`. A version is never reused; a fix is a new version.
- Pin every image by digest. No credentials in the tree.
- Declare the least access: `permissions` lists network, mounts, `privileged` and `hostAdmin`, and a package that asks for
  more than it needs does not merge.
- A Template pins the exact Actions it uses (`name@version` and digest).
- Publishing is done by CI with the `@pilo` publisher key after merge, never from a laptop. See [PUBLISHING.md](PUBLISHING.md).

## Packages

See [PACKAGES.md](PACKAGES.md) for the planned set and where each one stands.
