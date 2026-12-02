#!/usr/bin/env bash
set -euo pipefail

DIR="$HOME/Pictures/Screenshots"
mkdir -p "$DIR"
FILE="$DIR/shot-$(date +%Y%m%d-%H%M%S).png"

case "${1:-region}" in
  region)
    GEOM=$(slurp -d) || exit 0
    grim -g "$GEOM" - | satty \
      --filename - \
      --output-filename "$FILE" \
      --copy-command wl-copy \
      --early-exit
    ;;
  full)
    grim "$FILE"
    wl-copy < "$FILE"
    ;;
esac
