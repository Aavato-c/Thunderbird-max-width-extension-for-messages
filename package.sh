#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
DIST_DIR="$SCRIPT_DIR/dist"
OUTPUT="$DIST_DIR/thunderbird-reading-width.xpi"

if ! command -v zip >/dev/null 2>&1; then
  echo "Error: the zip command is required to package this add-on." >&2
  exit 1
fi

mkdir -p "$DIST_DIR"
rm -f "$OUTPUT"

(
  cd "$SCRIPT_DIR"
  zip -r -X "$OUTPUT" \
    manifest.json \
    background.js \
    message.css \
    message.js \
    options/
)

printf 'Created %s\n' "$OUTPUT"
