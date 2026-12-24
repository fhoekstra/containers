> [!WARNING]
> The ghcr.io images attached to this repo are no longer being built. Switch to `registry.kubes.cloud/fhoekstra/APP-NAME-HERE` instead.

# Container Images

_A collection of container images for use in kubes.cloud, built automatically by Forgejo Actions._

## About

This repo contains a collection of container images which are used in the kubes.cloud Kubernetes cluster, and updated automatically to keep up with upstream versions. The images try to adhere to the following principles:

- The container can be run rootless.
- The container filesystem must be able to be immutable.
- No use of [s6-overlay](https://github.com/just-containers/s6-overlay).

## Available Images

| App                             | Description                                                                                       |
| ------------------------------- | ------------------------------------------------------------------------------------------------- |
| `kubectl-shell`                 | Minimal Alpine shell with `kubectl` for combining bash scripting with kubectl commands            |
| `out-of-your-element`           | [out-of-your-element](https://git.shork.ch/mirrors/out-of-your-element) Matrix bridge for Discord |
| `user-instructions-kubes-cloud` | MkDocs-built static instructions site for kubes.cloud users, served by Caddy                      |

## Published Images

Images are published to the APOCI registry at:

```
registry.kubes.cloud/fhoekstra/<app>
```

## Building locally

This repo uses [mise](https://mise.jdx.dev/) to manage tooling (just, jq). To build an image locally:

```sh
mise install
just local-build <app>
```
