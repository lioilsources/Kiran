#!/bin/bash
# promo_run.sh <name> <scenario> [--dart-define=... ...]
# Films one promo take with the PromoDirector (lib/game/promo_director.dart)
# on the macOS build and encodes it: run/promo/<name>.mp4 (1920x1080,
# 30 fps, H.264; PORTRAIT=1: 1080x1920 for vertical video). Frames stream as raw RGBA through a FIFO into ffmpeg
# (PROMO_RAW), so nothing large lands on disk. PROMO_MODE=debug|profile.
set -u
NAME=$1; SCEN=$2; shift 2
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$ROOT/run/promo/$NAME
MP4=$ROOT/run/promo/$NAME.mp4
rm -rf "$OUT"; mkdir -p "$OUT"
mkfifo "$OUT/frames.rgba"
SIZE=1920x1080; PORT=()
if [ -n "${PORTRAIT:-}" ]; then SIZE=1080x1920; PORT=(--dart-define=PROMO_PORTRAIT=true); fi
ffmpeg -v error -y -f rawvideo -pix_fmt rgba -s $SIZE -r 30 \
  -i "$OUT/frames.rgba" -c:v libx264 -crf 14 -preset medium -pix_fmt yuv420p \
  "$MP4" > "$OUT.ffmpeg.log" 2>&1 &
FF=$!
cd "$ROOT/tyrian_mobile" || exit 1
timeout 2400 flutter run -d macos --"${PROMO_MODE:-profile}" -t test_driver/promo_app.dart \
  --dart-define=PROMO="$SCEN" --dart-define=PROMO_DIR="$OUT" --dart-define=PROMO_RAW=true \
  --dart-define=MUTE=true --dart-define=STEAM_BUILD=true ${PORT[@]+"${PORT[@]}"} "$@" \
  > "$OUT.log" 2>&1 < /dev/null
rc=$?
# Let ffmpeg drain; a take that never opened the FIFO leaves it blocked on
# open, so hand it an empty writer to read EOF from.
for _ in $(seq 120); do kill -0 $FF 2>/dev/null || break; sleep 1; done
if kill -0 $FF 2>/dev/null; then
  exec 3>"$OUT/frames.rgba"; exec 3>&-
fi
wait $FF 2>/dev/null
cp "$OUT/events.json" "$ROOT/run/promo/$NAME.events.json" 2>/dev/null
dur=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$MP4" 2>/dev/null)
echo "$NAME rc=$rc seconds=${dur:-0} $(grep -o 'done: .*' "$OUT.log" | tail -1)"
