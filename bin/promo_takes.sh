#!/bin/bash
# promo_takes.sh [take ...] — films the gameplay takes the Steam trailer cuts
# from (store/steam/build_trailer.py) into run/promo/. All of them take about
# an hour; run it with nohup. Name takes to film only those. The menu scenes
# (death, shop) are screen-recorded and need an idle Mac: PROMO_UI=1.
# macOS only (bin/promo_run.sh, bin/promo_ui.sh).
#
# Takes run long on purpose: events.json logs how many hostiles are on the
# field (`crowd`), and the cut picks the busiest stretch from it.
cd "$(dirname "$0")/.." || exit 1
R=bin/promo_run.sh
want() { [ -z "$WANT" ] || [[ " $WANT " == *" $1 "* ]]; }
WANT="$*"
# Level 9 with the guns at 40 %: the field stays busy (10-20 hostiles) and
# looks like play. Full-strength guns clear each wave as it enters and leave
# the footage empty; level 11 and up pile the waves up at the edge.
FIELD="--dart-define=PROMO_LEVEL=9 --dart-define=PROMO_DAMAGE=0.4"
want escalate && $R escalate skins $FIELD --dart-define=PROMO_SKINS=default,geometry_wars,galaga,rtype --dart-define=PROMO_SWITCH=15 --dart-define=PROMO_SECONDS=60
want elements && $R elements skins $FIELD --dart-define=PROMO_SKINS=default --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=60 --dart-define=PROMO_GUN_EVERY=11 "--dart-define=PROMO_GUNS=Bubble Gun,Small Bubble;Vulcan Cannon,Small Vulcan;Blaster,Star Gun;Laser,Small Laser;Star Gun,Small Laser"
want boss_skins && $R boss_skins boss --dart-define=PROMO_SKINS=abadox,fantasy_zone,galaga,default --dart-define=PROMO_SWITCH=3.5 --dart-define=PROMO_SECONDS=60 --dart-define=PROMO_BOSS_KILL=13
want boss_default && $R boss_default boss --dart-define=PROMO_SKINS=default --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=60 --dart-define=PROMO_BOSS_KILL=12
want riff && $R riff skins $FIELD --dart-define=PROMO_SWITCH=0.27 --dart-define=PROMO_SECONDS=45
want coop && $R coop coop-boss --dart-define=PROMO_SKINS=rtype --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=50 --dart-define=PROMO_BOSS_KILL=10
if [ -n "${PROMO_UI:-}" ]; then
  bin/promo_ui.sh death
  bin/promo_ui.sh shop
fi
echo TAKES DONE
