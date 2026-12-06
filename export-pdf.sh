#!/usr/bin/env bash
# Screenshot every slide (all fragments visible) and stitch into slides.pdf
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
n=$(grep -c '^<section' index.html)
for ((i = 0; i < n; i++)); do
  chromium --headless --disable-gpu --hide-scrollbars --window-size=1920,1080 \
    --virtual-time-budget=6000 --screenshot="$tmp/$(printf %02d $i).png" \
    "file://$PWD/index.html?export#/$i" >/dev/null 2>&1
done
magick "$tmp"/*.png -quality 90 slides.pdf
rm -rf "$tmp"
echo "slides.pdf: $n slides"
