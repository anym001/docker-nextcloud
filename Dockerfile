# Official Nextcloud image (apache variant) with ffmpeg added.
#
# The apache variant ships Apache + PHP and is the drop-in default for most
# deployments. We only layer ffmpeg on top so Nextcloud's preview / movie
# thumbnail generation (and apps that shell out to ffmpeg) work out of the box,
# instead of installing it at container start via a script.
#
# NEXTCLOUD_VERSION is the upstream X.Y.Z version (no leading "v"); the build
# workflow passes it and release-check.yml keeps it tracking the official image.
ARG NEXTCLOUD_VERSION=latest
FROM nextcloud:${NEXTCLOUD_VERSION}-apache

# ffmpeg comes from Debian's repos (the base image is Debian-based). The
# upgrade pulls in Debian security fixes (OpenSSL, libxml2, Apache, ...) that
# landed after upstream last built its image. It does not touch PHP itself:
# the official image compiles PHP from source, so PHP fixes only arrive with a
# refreshed base image (image-freshness.yml rebuilds on both). Existing config
# files are kept (confold) so the base image's Apache/PHP configuration stays
# untouched.
RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get upgrade -y --no-install-recommends \
        -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold \
    && apt-get install -y --no-install-recommends ffmpeg \
    && rm -rf /var/lib/apt/lists/*
