# Nextcloud Docker Images with ffmpeg

[![Tests](https://img.shields.io/github/actions/workflow/status/anym001/docker-nextcloud/ci.yml?label=Tests)](https://github.com/anym001/docker-nextcloud/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://github.com/anym001/docker-nextcloud/blob/HEAD/LICENSE)
[![Release](https://img.shields.io/github/v/release/anym001/docker-nextcloud?label=Release)](https://github.com/anym001/docker-nextcloud/releases)
[![GHCR](https://img.shields.io/badge/GHCR-docker--nextcloud-2496ED?logo=docker&logoColor=white)](https://github.com/anym001/docker-nextcloud/pkgs/container/docker-nextcloud)
[![Docker Hub](https://img.shields.io/badge/Docker%20Hub-docker--nextcloud-2496ED?logo=docker&logoColor=white)](https://hub.docker.com/r/anym001/docker-nextcloud)

**Video previews in Nextcloud, without installing ffmpeg yourself.** This is the official
[Nextcloud](https://hub.docker.com/_/nextcloud) image (apache variant) with
[ffmpeg](https://ffmpeg.org/) added.

## Features

- **Drop-in replacement:** same configuration, environment variables and volumes as the
  official image
- **Up to date:** new Nextcloud versions are detected and built automatically, from
  major version 33
- **Security updates:** the newest patch of each major version is rebuilt when the
  official image or a Debian package gets a security fix

## Requirements

- A machine that runs Docker
- A Nextcloud setup as described for the
  [official image](https://hub.docker.com/_/nextcloud)

## Quick start

Replace `nextcloud` with this image in your setup. Images are published to **GHCR** and
**Docker Hub** — use whichever you prefer:

```
docker pull ghcr.io/anym001/docker-nextcloud:latest
docker pull anym001/docker-nextcloud:latest      # Docker Hub
```

Tags:

- `<version>` — e.g. `34.0.0` (fixed, built for each official version)
- `<major>` — e.g. `34` (rolling; tracks the newest patch of that major, like the official `nextcloud:34`)
- `latest` — points to the newest official version

To confirm ffmpeg is available inside the container:

```
docker exec <container> ffmpeg -version
```

## Configuration

Everything works as documented upstream:

- [Official Docker image](https://hub.docker.com/_/nextcloud): environment variables,
  volumes, Compose examples
- [Nextcloud admin manual](https://docs.nextcloud.com/)

Nextcloud doesn't create video previews by default. To turn them on, add
`OC\Preview\Movie` to `enabledPreviewProviders` in `config.php`.

## Automated builds

New official Nextcloud versions (major 33 and up, excluding beta/RC builds)
are detected automatically on Docker Hub and rebuilt with ffmpeg. Every
stable version not yet published by this repo is built, not just the
newest — so a new patch release on an older major still gets an image;
`latest` always points to the overall newest version.

Security fixes in PHP, Apache or Debian usually arrive **without** a new
Nextcloud version: upstream rebuilds the existing tag (e.g. `34.0.1-apache`).
Each image therefore records the exact base it was built from
(`org.opencontainers.image.base.digest`), and the newest patch of every major
is rebuilt as soon as that base changes upstream, or as soon as Debian
security updates are pending inside the image (applied by `apt-get upgrade`
during the build). A rebuild overwrites the version, major and `latest` tags,
like the official image does; older patch tags are not refreshed, so stay on
the newest patch. The shared logic lives in
[anym001/ci-workflows](https://github.com/anym001/ci-workflows).

- `release-check.yml` — checks the official image tags; triggers a build for
  every stable apache version (>= 33) missing from this repo's GitHub releases
- `image-freshness.yml` — triggers a rebuild of the newest patch of each major
  when its base image changed upstream or Debian security updates are pending
- `build-docker.yml` — records the base image, builds the image and pushes it
  to GHCR and Docker Hub, then creates a GitHub Release (skipped for rebuilds)
- `ci.yml` — lints the Dockerfile and workflows and verifies that ffmpeg is
  present and runnable

`release-check.yml` and `image-freshness.yml` are dispatched by an external scheduler
rather than by GitHub's cron,
which GitHub disables after 60 days of repository inactivity.

## Contributing

Bug reports and pull requests are welcome. Start with
[CONTRIBUTING.md](https://github.com/anym001/docker-nextcloud/blob/HEAD/CONTRIBUTING.md).
Please report security issues privately, as described in
[SECURITY.md](https://github.com/anym001/docker-nextcloud/blob/HEAD/SECURITY.md).

## License

[MIT](https://github.com/anym001/docker-nextcloud/blob/HEAD/LICENSE). You may use, change and share the
contents of this repository (Dockerfile, workflows and documentation).

The images package the official [Nextcloud](https://github.com/nextcloud) image with
[ffmpeg](https://ffmpeg.org/) added. Both have their own licenses, and all upstream
copyrights and trademarks remain with their respective owners.

Copyright (C) 2025 anym001

---

Built with [Claude Code](https://claude.com/claude-code)
