#!/bin/bash
# promo_run.sh <name> <scenario> [--dart-define=... ...]
# Films one promo take with the PromoDirector (lib/game/promo_director.dart)
# on the macOS debug build and encodes it: run/promo/<name>.mp4
# (1920x1080, 30 fps, H.264). The PNG frames are deleted after encoding —
# a minute of them is several GB.
set -u
NAME=$1; SCEN=$2; shift 2
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$ROOT/run/promo/$NAME
rm -rf "$OUT"; mkdir -p "$OUT"
cd "$ROOT/tyrian_mobile" || exit 1
timeout 2400 flutter run -d macos --${PROMO_MODE:-profile} -t test_driver/promo_app.dart \
  --dart-define=PROMO="$SCEN" --dart-define=PROMO_DIR="$OUT" \
  --dart-define=MUTE=true --dart-define=STEAM_BUILD=true "$@" \
  > "$OUT.log" 2>&1 < /dev/null
rc=$?
n=$(ls "$OUT" | grep -c png)
if [ "$n" -gt 0 ]; then
  ffmpeg -v error -y -framerate 30 -i "$OUT/frame_%05d.png" \
    -c:v libx264 -crf 14 -preset slow -pix_fmt yuv420p "$ROOT/run/promo/$NAME.mp4" &&
    cp "$OUT/events.json" "$ROOT/run/promo/$NAME.events.json" 2>/dev/null
  rm -f "$OUT"/frame_*.png
fi
echo "$NAME rc=$rc frames=$n errors=$(grep -c 'world render threw\|Exception' "$OUT.log")"
