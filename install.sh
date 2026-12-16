#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release
if [[ "${ID:-}" != ubuntu || "$(dpkg --print-architecture)" != amd64 ]]; then
    printf '%s\n' 'This installer requires Ubuntu on amd64.' >&2
    exit 1
fi

case "${VERSION_ID:-}" in
    22.04)
        tag=v1.0.0
        package=robotics-ecosystem-2027-1.0-amd64.deb
        sha256=15e8def45d24cb2c9407adfe6f8b2388221c115fc77506a1140ff7a339dbf4e8
        printf '%s\n' 'Selected Ubuntu 22.04 / ROS 2 Humble (stable).'
        ;;
    24.04)
        tag=v1.1.0-jazzy-qa1
        package=robotics-ecosystem-2027-1.1.0-jazzy-qa1-ubuntu24.04-amd64.deb
        sha256=97e72a6b61b10768fba15d888a8a1c9206a02737d9e6e7a6e061847e30e78ccd
        printf '%s\n' 'Selected Ubuntu 24.04 / ROS 2 Jazzy (QA prerelease).'
        ;;
    *)
        printf '%s\n' 'This installer supports Ubuntu 22.04 and 24.04.' >&2
        exit 1
        ;;
esac

if ! command -v curl >/dev/null; then
    printf '%s\n' 'Install curl first with sudo apt install curl.' >&2
    exit 1
fi

download_dir=$(mktemp -d)
trap 'rm -rf -- "$download_dir"' EXIT
cd "$download_dir"
curl --fail --location --silent --show-error --retry 2 --proto '=https' \
    --output "$package" \
    "https://github.com/GibsonAB/robotics-ecosystem-2027/releases/download/$tag/$package"
printf '%s  %s\n' "$sha256" "$package" | sha256sum --check
chmod a+rx "$download_dir"
chmod a+r "$package"
sudo apt install "./$package"
