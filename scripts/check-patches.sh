#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

PDX86_BASE="651456dcd86b1c066076ab895490e8557e2dcf9e"
PDX86_RAW="https://kernel.googlesource.com/pub/scm/linux/kernel/git/pdx86/platform-drivers-x86/+/"
PROFILE_REPO_COMMIT="7d7b9cb779c0fef3ff95dfb64d1b261b1935bf38"
PROFILE_SOURCE_URL="https://raw.githubusercontent.com/Martiya-Aryanmehr/tm2309-linux-support/$PROFILE_REPO_COMMIT/driver/bitland-mifs-wmi.c"
TREE="$TMP/battery"
mkdir -p "$TREE/drivers/platform/x86"
git -C "$TREE" init --quiet

# Patch 1 was authored against the exact profile-enabled driver snapshot.
# Reuse that pinned source file, while Kconfig is taken from the stated
# platform-drivers-x86 base commit.
echo "Fetching profile-enabled Bitland driver snapshot"
curl --fail --silent --show-error --location \
    "$PROFILE_SOURCE_URL" \
    --output "$TREE/drivers/platform/x86/bitland-mifs-wmi.c"

echo "Fetching Kconfig from platform-drivers-x86 at $PDX86_BASE"
curl --fail --silent --show-error --location \
    "$PDX86_RAW$PDX86_BASE/drivers/platform/x86/Kconfig?format=TEXT" |
    base64 --decode > "$TREE/drivers/platform/x86/Kconfig"

git -C "$TREE" add drivers/platform/x86/bitland-mifs-wmi.c drivers/platform/x86/Kconfig

while IFS= read -r patch_name; do
    [[ -z "$patch_name" ]] && continue
    case "$patch_name" in \#*) continue ;; esac
    patch_path="$ROOT/patches/v2/$patch_name"
    [[ -f "$patch_path" ]] || {
        echo "Missing patch listed in series: $patch_name" >&2
        exit 1
    }
    echo "Checking battery patch $patch_name"
    git -C "$TREE" apply --ignore-space-change --check --whitespace=error "$patch_path"
    git -C "$TREE" apply --ignore-space-change --whitespace=error "$patch_path"
done < "$ROOT/patches/v2/series"

echo "Battery charge-limit v2 series applies with context whitespace differences ignored."
