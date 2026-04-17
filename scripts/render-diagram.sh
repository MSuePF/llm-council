#!/usr/bin/env bash
# Render assets/diagram.svg → assets/diagram.png
# Requires: inkscape (preferred) or rsvg-convert or ImageMagick `convert`.
set -euo pipefail

cd "$(dirname "$0")/.."
SVG="assets/diagram.svg"
PNG="assets/diagram.png"
# Output width in pixels. Height scales automatically from the viewBox.
WIDTH="${WIDTH:-1360}"

if command -v inkscape >/dev/null 2>&1; then
  echo "Rendering with Inkscape → $PNG ($WIDTH px wide)"
  inkscape "$SVG" --export-type=png --export-filename="$PNG" --export-width="$WIDTH"
elif command -v rsvg-convert >/dev/null 2>&1; then
  echo "Rendering with rsvg-convert → $PNG ($WIDTH px wide)"
  rsvg-convert -w "$WIDTH" "$SVG" -o "$PNG"
elif command -v convert >/dev/null 2>&1; then
  echo "Rendering with ImageMagick → $PNG ($WIDTH px wide)"
  convert -background none -density 300 -resize "${WIDTH}x" "$SVG" "$PNG"
else
  echo "No SVG renderer found. Install one of: inkscape, rsvg-convert, imagemagick." >&2
  exit 1
fi

echo "Done."
