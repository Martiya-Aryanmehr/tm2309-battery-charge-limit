#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

BASE_COMMIT="651456dcd86b1c066076ab895490e8557e2dcf9e"
PDX86_RAW="https://kernel.googlesource.com/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86/+/"
PROFILE_REPO_COMMIT="7d7b9cb779c0fef3ff95dfb64d1b261b1935bf38"
PROFILE_PATCH_URL="https://raw.githubusercontent.com/Martiya-Aryanmehr/tm2309-linux-support/$PROFILE_REPO_COMMIT/patches/0001-platform-x86-bitland-mifs-wmi-add-profile-support-for-xiaomi-tm2309.patch"
TREE="$TMP/battery"
mkdir -p "$TREE"
git -C "$TREE" init --quiet

for path in drivers/platform/x86/bitland-mifs-wmi.c drivers/platform/x86/Kconfig; do
    echo "Fetching $path from platform-drivers-x86 at $BASE_COMMIT" >&2
    mkdir -p "$TREE/$(dirname "$path")"
    curl --fail --silent --show-error --location \
        "$PDX86_RAW$BASE_COMMIT/$path?format=TEXT" |
        base64 --decode > "$TREE/$path"
    git -C "$TREE" add "$path"
done

# The battery v2 patch 1 was authored on top of the separate TM2309
# platform-profile change. Reproduce that prerequisite before checking
# the two-patch battery series.
PROFILE_PATCH="$TMP/tm2309-platform-profile.patch"
echo "Fetching prerequisite TM2309 platform-profile patch"
curl --fail --silent --show-error --location "$PROFILE_PATCH_URL" \
    --output "$PROFILE_PATCH"
echo "Checking prerequisite platform-profile patch"
git -C "$TREE" apply --check --whitespace=error "$PROFILE_PATCH"
git -C "$TREE" apply --whitespace=error "$PROFILE_PATCH"

while IFS= read -r patch_name; do
    [[ -z "$patch_name" ]] && continue
    case "$patch_name" in \#*) continue ;; esac
    patch_path="$ROOT/patches/v2/$patch_name"
    [[ -f "$patch_path" ]] || {
        echo "Missing patch listed in series: $patch_name" >&2
        exit 1
    }
    echo "Checking battery patch $patch_name"
    git -C "$TREE" apply --check --whitespace=error "$patch_path"
    git -C "$TREE" apply --whitespace=error "$patch_path"
done < "$ROOT/patches/v2/series"

echo "Prerequisite profile patch and battery charge-limit v2 series apply cleanly."
