#!/usr/bin/env bash
# Record a few seconds of the game, then print a text view of the last frame.
# Usage: tools/see.sh [frames=180] [cols=76]
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
root="$(dirname "$here")"
frames="${1:-180}"
cols="${2:-76}"
out="${TMPDIR:-/tmp}/bammbamm-see"

rm -rf "$out"
mkdir -p "$out"

godot --path "$root" --write-movie "$out/f.png" --quit-after "$frames" >/dev/null 2>&1
last="$(ls "$out" | tail -1)"
python3 "$here/eyes.py" "$out/$last" "$cols"
