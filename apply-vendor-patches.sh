#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PATCH="$ROOT/patches/vendor/0001-fix-imgtuner-aidl-instance.patch"
VENDOR_DIR="${1:-}"

if [[ -z "$VENDOR_DIR" || ! -d "$VENDOR_DIR/.git" ]]; then
    echo "Usage: $0 /path/to/vendor/motorola/lyriq" >&2
    exit 2
fi

if git -C "$VENDOR_DIR" apply --reverse --check "$PATCH" >/dev/null 2>&1; then
    echo "Moto Camera vendor patch is already applied."
elif git -C "$VENDOR_DIR" apply --check "$PATCH"; then
    git -C "$VENDOR_DIR" apply "$PATCH"
    echo "Applied Moto Camera Image Tuning AIDL instance-name patch."
else
    echo "Cannot apply the vendor patch cleanly. Check the vendor tree revision and inspect the target init rc file." >&2
    exit 1
fi
