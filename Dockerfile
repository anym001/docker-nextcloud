# Official Nextcloud image (apache variant) with ffmpeg added.
#
# The apache variant ships Apache + PHP and is the drop-in default for most
# deployments. We only layer ffmpeg on top so Nextcloud's preview / movie
# thumbnail generation (and apps that shell out to ffmpeg) work out of the box,
# instead of installing it at container start via a script.
#
# NEXTCLOUD_VERSION is the upstream X.Y.Z version (no leading "v"); the build
# workflow passes it and release-check.yml keeps it tracking the official image.
#
# NEXTCLOUD_DIGEST optionally pins the base to an exact manifest
# ("@sha256:..."). The build workflow resolves and passes it so the
# org.opencontainers.image.base.digest label always names the base that was
# really used; release-check.yml compares that label with Docker Hub to rebuild
# when upstream refreshes the same tag (e.g. for a PHP or Debian security fix).
ARG NEXTCLOUD_VERSION=latest
ARG NEXTCLOUD_DIGEST=""
FROM nextcloud:${NEXTCLOUD_VERSION}-apache${NEXTCLOUD_DIGEST}

# ffmpeg comes from Debian's repos (the base image is Debian-based). The
# upgrade pulls in Debian security fixes (OpenSSL, libxml2, Apache, ...) that
# landed after upstream last built its image. It does not touch PHP itself:
# the official image compiles PHP from source, so PHP fixes only arrive with a
# refreshed base (see NEXTCLOUD_DIGEST above). Existing config files are kept
# (confold) so the base image's Apache/PHP configuration stays untouched.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --no-install-recommends \
        -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*
