#!/bin/bash
# promo_ui.sh <death|shop>
# Screen-records one menu scene of the trailer (test_driver/promo_ui_test.dart)
# into run/promo/ui/<scene>.mov. Needs Screen Recording permission for the
# terminal; keep the game window on top while it runs.
set -u
SCENE=$1
ROOT=$(cd "$(dirname "$0")/.." && pwd)
OUT=$ROOT/run/promo/ui
mkdir -p "$OUT"
cd "$ROOT/tyrian_mobile" || exit 1
defaults write com.ol1n.tyrianMobile AppleLanguages -array en
caffeinate -d -i env PROMO_UI_DIR="$OUT" PROMO_UI_SCENE="$SCENE" \
  flutter drive -d macos --driver=test_driver/promo_ui_test.dart \
  --target=test_driver/promo_app.dart \
  --dart-define=PROMO=ui --dart-define=MUTE=true --dart-define=STEAM_BUILD=true \
  > "$OUT/$SCENE.log" 2>&1 < /dev/null
rc=$?
defaults delete com.ol1n.tyrianMobile AppleLanguages
echo "$SCENE rc=$rc"
grep -E "^rec |^kill|^redeploy|^shop done|DriverError|Unhandled" "$OUT/$SCENE.log" | tail -6
