#!/usr/bin/env bash
# Trims a `flutter build web` to the browser demo (lib/web/web_demo.dart):
# the demo skin keeps everything, every other skin keeps only its menu
# preview. Without this the site would carry ~270 MB of skins nobody can play.
#   tool/web_demo_assets.sh build/web
set -euo pipefail
root="${1:-build/web}/assets/assets/skins"
keep="default"
for dir in "$root"/*/; do
  id="$(basename "$dir")"
  [ "$id" = "$keep" ] && continue
  find "$dir" -type f ! -path "$dir/ui/preview.png" ! -path "${dir}ui/preview.png" -delete
  find "$dir" -type d -empty -delete
done
du -sh "${1:-build/web}"
