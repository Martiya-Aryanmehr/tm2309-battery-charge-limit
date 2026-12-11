#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "\${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

BASE_COMMIT="651456dcd86b1c066076ab895490e8557e2dcf9e"
PDX86_RAW="https://kernel.googlesource.com/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86/+/"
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

while IFS= read -r patch_name; do
    [[ -z "$patch_name" ]] && continue
    case "$patch_name" in \#*) continue ;; esac
    patch_path="$ROOT/patches/v2/$patch_name"
    [[ -f "$patch_path" ]] || {
        echo "Missing patch listed in series: $patch_name" >&2
        exit 1
    }
    echo "Checking $patch_name"
    git -C "$TREE" apply --check --whitespace=error "$patch_path"
    git -C "$TREE" apply --whitespace=error "$patch_path"
done < "$ROOT/patches/v2/series"

echo "Battery charge-limit v2 series applies cleanly to its recorded base files."
