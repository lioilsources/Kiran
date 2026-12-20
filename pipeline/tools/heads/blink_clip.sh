#!/bin/bash
# The ComCenter's blink clip of a boss head (Prompts/38 phase 7): frames 8..49
# of a head_loop.py loop (first = last, so the clip ends on the still), lossy
# animated WebP at 16 fps: 640 px at quality 60, less where that tops 450 kB
# (busy loops, all glow and motion, run to 1.7 MB).
#   blink_clip.sh <loop-dir> <out.webp>
set -euo pipefail
loop=$1; out=$2
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
budget=${BUDGET:-460800}
for try in "640 60" "640 45" "544 45" "544 35" "480 35"; do
  set -- $try
  rm -f "$tmp"/f*.png; i=0
  for f in $(ls "$loop"/f_*.png | sed -n '8,49p'); do
    i=$((i+1)); magick "$f" -resize "$1"x "$tmp/$(printf f%03d.png $i)"
  done
  [ $i = 42 ] || { echo "$loop: $i frames, want 42" >&2; exit 1; }
  img2webp -loop 1 -lossy -q "$2" -m 6 -d 62 "$tmp"/f*.png -o "$out" >/dev/null 2>&1
  size=$(stat -f %z "$out" 2>/dev/null || stat -c %s "$out")
  [ "$size" -le "$budget" ] && break
done
echo "$out ${1}px q$2 $size"
