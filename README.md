# Container Images

_A collection of container images for use in kubes.cloud, built automatically by Forgejo Actions._

## About

This repo contains a collection of container images which are used in the kubes.cloud Kubernetes cluster, and updated automatically to keep up with upstream versions. The images try to adhere to the following principles:

- The container can be run rootless.
- The container filesystem must be able to be immutable.
- No use of [s6-overlay](https://github.com/just-containers/s6-overlay).

## Available Images

| App | Description |
| --- | --- |
| `kubectl-shell` | Minimal Alpine shell with `kubectl` for debugging cluster issues |
| `out-of-your-element` | [out-of-your-element](https://git.shork.ch/mirrors/out-of-your-element) Matrix bridge for WhatsApp, built from upstream source |
| `user-instructions-kubes-cloud` | MkDocs-built static instructions site for kubes.cloud users, served by Caddy |

## Published Images

Images are published to the APOCI registry at:

```
registry.kubes.cloud/fhoekstra/<app>
```

Every app is published with a `rolling` tag plus a `<version>-<sha>` tag (or `<build-date>-<sha>` for apps without an upstream version) so exact versions can be pinned.

## Building locally

This repo uses [mise](https://mise.jdx.dev/) to manage tooling (just, jq). To build an image locally:

```sh
mise install
just local-build <app>
```

## CI

Forgejo Actions builds and publishes images on every push to `main` that touches `apps/**`, and builds (without pushing) on pull requests. The following repository secrets are expected:

- `FORGEJO_TOKEN`: token used to check out the repository in workflows
- `APOCI_REGISTRY_TOKEN`: token used to push images to `registry.kubes.cloud`
