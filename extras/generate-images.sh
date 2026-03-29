#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
OUTPUT_DIR="$PROJECT_DIR/assets"

mkdir -p "$OUTPUT_DIR"

SAMPLE="$SCRIPT_DIR/sample.lua"
FONT="JetBrains Mono"
PAD_HORIZ=40
PAD_VERT=32

echo "Generating Belafonte Dark..."
silicon \
  --theme "$SCRIPT_DIR/belafonte-dark.tmTheme" \
  --language lua \
  --font "$FONT" \
  --pad-horiz "$PAD_HORIZ" \
  --pad-vert "$PAD_VERT" \
  --shadow-blur-radius 0 \
  --no-window-controls \
  --no-line-number \
  --background "#20111b" \
  --output "$OUTPUT_DIR/belafonte-dark.png" \
  "$SAMPLE"

echo "Generating Belafonte Light..."
silicon \
  --theme "$SCRIPT_DIR/belafonte-light.tmTheme" \
  --language lua \
  --font "$FONT" \
  --pad-horiz "$PAD_HORIZ" \
  --pad-vert "$PAD_VERT" \
  --shadow-blur-radius 0 \
  --no-window-controls \
  --no-line-number \
  --background "#d5ccba" \
  --output "$OUTPUT_DIR/belafonte-light.png" \
  "$SAMPLE"

echo "Done! Images saved to $OUTPUT_DIR/"
