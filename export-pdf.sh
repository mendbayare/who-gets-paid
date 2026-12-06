#!/usr/bin/env bash
# Screenshot every slide (all fragments visible) and stitch into PDFs:
#   slides.pdf          original colours
#   slides-present.pdf  high-contrast projector colours
set -euo pipefail
cd "$(dirname "$0")"
n=$(grep -c '^<section' index.html)
for mode in original present; do
  tmp=$(mktemp -d)
  q=export; out=slides.pdf
  [ "$mode" = present ] && q=export\&present && out=slides-present.pdf
  for ((i = 0; i < n; i++)); do
    chromium --headless --use-angle=swiftshader --enable-unsafe-swiftshader --hide-scrollbars --window-size=1920,1080 \
      --virtual-time-budget=10000 --screenshot="$tmp/$(printf %02d $i).png" \
      "file://$PWD/index.html?$q#/$i" >/dev/null 2>&1
  done
  magick "$tmp"/*.png -quality 90 "$out"
  rm -rf "$tmp"
  echo "$out: $n slides"
done
