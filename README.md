# Caddy Docker Proxy

[![Build](https://github.com/mar0b/caddy-docker-proxy/actions/workflows/build.yml/badge.svg)](https://github.com/mar0b/caddy-docker-proxy/actions/workflows/build.yml)

A custom build of [Caddy](https://github.com/caddyserver/caddy) with [Caddy Docker Proxy](https://github.com/lucaslorentz/caddy-docker-proxy), based on Alpine Linux.

I use this image in my homelab with Fedora CoreOS, rootless Podman and Quadlet. The main reason for maintaining it is to keep Caddy up to date independently of Caddy Docker Proxy releases.

## Features

- Latest stable releases of Caddy and Caddy Docker Proxy
- Daily checks for new upstream releases
- Automated builds with GitHub Actions
- Version verification before publishing
- Lightweight Alpine base with shell and curl
- HTTP/3 support

## Container image

Images are available on the [GitHub Container Registry](https://github.com/mar0b/caddy-docker-proxy/pkgs/container/caddy-docker-proxy).

```sh
podman pull ghcr.io/mar0b/caddy-docker-proxy:latest
```

Or with Docker:

```sh
docker pull ghcr.io/mar0b/caddy-docker-proxy:latest
```

## Tags

| Tag | Description |
| --- | --- |
| `latest` | Latest successfully published build |
| `<caddy>-proxy-<proxy>` | Specific version combination |

For example:

```text
ghcr.io/mar0b/caddy-docker-proxy:2.11.9-proxy-2.13.1
```

## Updates

GitHub Actions checks both upstream projects daily. If a new stable version is available, a new image is built, verified and published.

Builds can also be triggered manually.

## Build locally

```sh
git clone https://github.com/mar0b/caddy-docker-proxy.git
cd caddy-docker-proxy

podman build \
  --build-arg CADDY_VERSION=2.11.9 \
  --build-arg PROXY_VERSION=2.13.1 \
  -t caddy-docker-proxy \
  -f Containerfile .
```

## Upstream projects

This repository only provides automated container builds. All credit goes to the maintainers and contributors of the upstream projects.

- [Caddy](https://github.com/caddyserver/caddy)
- [Caddy Docker Proxy](https://github.com/lucaslorentz/caddy-docker-proxy)
- [xcaddy](https://github.com/caddyserver/xcaddy)

For configuration and usage, please refer to the upstream documentation.

## License

[Apache License 2.0](LICENSE)
