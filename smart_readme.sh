#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
KC="${KICAD_CLI:-$(command -v kicad-cli || true)}"
KC="${KC:-/Applications/KiCad/KiCad.app/Contents/MacOS/kicad-cli}"
for tool in "$KC" rsvg-convert magick; do
    command -v "$tool" >/dev/null || { echo "Missing tool: $tool" >&2; exit 1; }
done
BOARD="PCB/needle/needle"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

"$KC" sch export svg --exclude-drawing-sheet --output "$TMP" "$BOARD.kicad_sch"
sheets=("$TMP"/*.svg)
[[ ${#sheets[@]} == 1 && -f "${sheets[0]}" ]] || { echo "Expected one schematic sheet" >&2; exit 1; }
rsvg-convert -b white -w 2400 -o "$TMP/schematic.png" "${sheets[0]}"
magick "$TMP/schematic.png" -trim +repage -bordercolor white -border 30 -strip "$TMP/schematic.png"

for side in front back; do
    layer=F; view=top; mirror=()
    if [[ "$side" == back ]]; then layer=B; view=bottom; mirror=(--mirror); fi
    "$KC" pcb export svg --output "$TMP/pcb_$side.svg" --mode-single \
        --page-size-mode 2 --exclude-drawing-sheet \
        --layers "$layer.Cu,$layer.Mask,$layer.Silkscreen,Edge.Cuts" \
        ${mirror[@]+"${mirror[@]}"} "$BOARD.kicad_pcb"
    rsvg-convert -b '#001124' -w 1600 -o "$TMP/pcb_$side.png" "$TMP/pcb_$side.svg"
    magick "$TMP/pcb_$side.png" -bordercolor '#001124' -border 30 -strip "$TMP/pcb_$side.png"
    "$KC" pcb render --output "$TMP/3d_$side.png" --side "$view" \
        --quality high --width 1600 --height 1600 --background transparent "$BOARD.kicad_pcb"
    magick "$TMP/3d_$side.png" -trim +repage -bordercolor none -border 30 -strip "$TMP/3d_$side.png"
done

mkdir -p docs
for png in "$TMP"/*.png; do
    destination="docs/${png##*/}"
    cmp -s "$png" "$destination" || cp "$png" "$destination"
done
echo "Updated five images in docs/"
