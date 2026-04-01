#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
OUTPUT_DIR="$PROJECT_DIR/assets"

mkdir -p "$OUTPUT_DIR"

FONT="JetBrains Mono"
PAD_HORIZ=40
PAD_VERT=32

generate() {
  local variant="$1"  # dark or light
  local lang="$2"     # lua, typescript, rust
  local sample="$3"   # path to sample file

  local theme="$SCRIPT_DIR/belafonte-${variant}.tmTheme"
  local bg
  if [ "$variant" = "dark" ]; then
    bg="#20111b"
  else
    bg="#d5ccba"
  fi

  local output="$OUTPUT_DIR/belafonte-${variant}-${lang}.png"
  echo "Generating ${variant} ${lang}..."
  silicon \
    --theme "$theme" \
    --language "$lang" \
    --font "$FONT" \
    --pad-horiz "$PAD_HORIZ" \
    --pad-vert "$PAD_VERT" \
    --shadow-blur-radius 0 \
    --no-window-controls \
    --no-line-number \
    --background "$bg" \
    --output "$output" \
    "$sample"
}

for variant in dark light; do
  generate "$variant" lua        "$SCRIPT_DIR/sample.lua"
  generate "$variant" typescript "$SCRIPT_DIR/sample.ts"
  generate "$variant" rust       "$SCRIPT_DIR/sample.rs"
done

# Keep backward-compatible filenames
cp "$OUTPUT_DIR/belafonte-dark-lua.png" "$OUTPUT_DIR/belafonte-dark.png"
cp "$OUTPUT_DIR/belafonte-light-lua.png" "$OUTPUT_DIR/belafonte-light.png"

echo "Done! Images saved to $OUTPUT_DIR/"
