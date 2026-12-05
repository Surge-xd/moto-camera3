#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ADB_BIN="${ADB:-adb}"
DEST_ROOT="$ROOT"

ADB_ARGS=()
if [[ -n "${ADB_SERIAL:-}" ]]; then
    ADB_ARGS=(-s "$ADB_SERIAL")
fi

if ! command -v "$ADB_BIN" >/dev/null 2>&1; then
    echo "adb was not found. Install Android platform-tools or set ADB=/path/to/adb." >&2
    exit 1
fi

if ! "$ADB_BIN" "${ADB_ARGS[@]}" get-state >/dev/null 2>&1; then
    echo "No usable ADB device. Connect an XT2303-2 source device and enable USB debugging." >&2
    exit 1
fi

failed=0
while read -r source destination; do
    [[ -z "${source:-}" ]] && continue
    [[ "$source" == \#* ]] && continue

    target="$DEST_ROOT/$destination"
    mkdir -p "$(dirname "$target")"
    echo "Extracting $source -> ${destination#proprietary/}"
    if ! "$ADB_BIN" "${ADB_ARGS[@]}" pull "$source" "$target"; then
        echo "FAILED: $source" >&2
        failed=1
    fi
done < "$ROOT/proprietary-files.txt"

if [[ "$failed" -ne 0 ]]; then
    echo "One or more blobs could not be extracted. Check the device firmware and paths above." >&2
    exit 1
fi

if ! (cd "$ROOT/proprietary" && sha256sum -c SHA256SUMS); then
    echo "Blob hash verification failed. Do not build until the source firmware is checked." >&2
    exit 1
fi

echo "Moto Camera blobs extracted and verified. Proprietary files remain untracked under proprietary/."
