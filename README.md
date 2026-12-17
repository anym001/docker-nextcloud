# Nextcloud Docker Images (with ffmpeg)

[![Tests](https://img.shields.io/github/actions/workflow/status/anym001/docker-nextcloud/ci.yml?label=Tests)](https://github.com/anym001/docker-nextcloud/actions/workflows/ci.yml)
[![Build](https://img.shields.io/github/actions/workflow/status/anym001/docker-nextcloud/build-docker.yml?label=Build)](https://github.com/anym001/docker-nextcloud/actions/workflows/build-docker.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://github.com/anym001/docker-nextcloud/blob/HEAD/LICENSE)
[![Release](https://img.shields.io/github/v/release/anym001/docker-nextcloud?label=Release)](https://github.com/anym001/docker-nextcloud/releases)
[![GHCR](https://img.shields.io/badge/GHCR-docker--nextcloud-2496ED?logo=docker&logoColor=white)](https://github.com/anym001/docker-nextcloud/pkgs/container/docker-nextcloud)
[![Docker Hub](https://img.shields.io/badge/Docker%20Hub-docker--nextcloud-2496ED?logo=docker&logoColor=white)](https://hub.docker.com/r/anym001/docker-nextcloud)

The official [Nextcloud](https://hub.docker.com/_/nextcloud) image (apache
variant) with [`ffmpeg`](https://ffmpeg.org/) added — nothing else is changed.

Everything else is the original image, so all usage, configuration, environment
variables and volumes are exactly as documented upstream. **Please refer to the
official documentation:**

- **Docker image:** https://hub.docker.com/_/nextcloud
- **Nextcloud admin manual:** https://docs.nextcloud.com/

## Usage

Use this image as a drop-in replacement for `nextcloud` — same tags, same
configuration. Images are published to both **GHCR** and **Docker Hub**:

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

## Automated Build System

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

Both checks are dispatched from the homeserver rather than by GitHub's cron,
which GitHub disables after 60 days of repository inactivity.
- `ci.yml` — lints the Dockerfile and workflows and verifies that ffmpeg is
  present and runnable

## Contributing

PRs are welcome — see [CONTRIBUTING.md](CONTRIBUTING.md). Security issues:
please report them privately, see [SECURITY.md](SECURITY.md).

## License

The contents of this repository (Dockerfile, workflows, and documentation) are
licensed under the [MIT License](https://github.com/anym001/docker-nextcloud/blob/HEAD/LICENSE).

This project only packages the official Nextcloud image with an additional
package; it does not modify or redistribute Nextcloud's source.
[Nextcloud](https://github.com/nextcloud) and [ffmpeg](https://ffmpeg.org/) are
distributed under their own licenses, and all upstream copyrights and
trademarks remain with their respective owners.

---

Built with [Claude Code](https://claude.com/claude-code).
