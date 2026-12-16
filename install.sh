#!/usr/bin/env bash
set -euo pipefail

source /etc/os-release
if [[ "${ID:-}" != ubuntu || "$(dpkg --print-architecture)" != amd64 ]]; then
    printf '%s\n' 'This installer requires Ubuntu on amd64.' >&2
    exit 1
fi

case "${VERSION_ID:-}" in
    22.04|24.04) ;;
    *)
        printf '%s\n' 'This installer supports Ubuntu 22.04 and 24.04.' >&2
        exit 1
        ;;
esac

if ! command -v curl >/dev/null; then
    printf '%s\n' 'Install curl first with sudo apt install curl.' >&2
    exit 1
fi

selection=$(python3 - "$VERSION_ID" <<'PY'
import json
import re
import sys
from urllib.request import urlopen

ubuntu = sys.argv[1]
repo = 'GibsonAB/robotics-ecosystem-2027'
suffix = f'-ubuntu{ubuntu}-amd64.deb'
compatible = []
page = 1

try:
    while True:
        with urlopen(f'https://api.github.com/repos/{repo}/releases?per_page=100&page={page}', timeout=20) as response:
            releases = json.load(response)
        for release in releases:
            tag = release['tag_name']
            version = re.fullmatch(r'v(\d+)\.(\d+)(?:\.(\d+))?(?:-[A-Za-z0-9.-]+)?', tag)
            if release['draft'] or not version:
                continue
            assets = [
                asset for asset in release['assets']
                if (
                    asset['name'].endswith(suffix)
                    or (
                        ubuntu == '22.04'
                        and tag == 'v1.0.0'
                        and asset['name'] == 'robotics-ecosystem-2027-1.0-amd64.deb'
                    )
                )
                and re.fullmatch(r'robotics-ecosystem-2027-[A-Za-z0-9.-]+\.deb', asset['name'])
            ]
            if len(assets) == 1:
                numbers = tuple(int(part or 0) for part in version.groups())
                rank = (numbers, not release['prerelease'], release['published_at'])
                compatible.append((rank, release, assets[0]))
        if len(releases) < 100:
            break
        page += 1
except (OSError, ValueError, KeyError) as error:
    raise SystemExit(f'Could not read GitHub releases: {error}')

if not compatible:
    raise SystemExit(f'No compatible release found for Ubuntu {ubuntu}.')
_, release, asset = max(compatible, key=lambda match: match[0])
digest = re.fullmatch(r'sha256:([a-f0-9]{64})', asset.get('digest') or '')
if not digest:
    raise SystemExit('GitHub did not provide a valid SHA-256 for the selected installer.')
print(release['tag_name'], asset['name'], digest[1], 'prerelease' if release['prerelease'] else 'release')
PY
)
read -r tag package sha256 release_type <<< "$selection"
printf 'Selected %s (%s) for Ubuntu %s.\n' "$tag" "$release_type" "$VERSION_ID"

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
