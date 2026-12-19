#!/bin/bash
# promo_takes.sh — films every gameplay and menu take the Steam trailer cuts
# from (store/steam/build_trailer.py) into run/promo/. Takes about an hour;
# run it with nohup. macOS only (bin/promo_run.sh, bin/promo_ui.sh).
cd "$(dirname "$0")/.." || exit 1
R=bin/promo_run.sh
$R escalate skins --dart-define=PROMO_SKINS=default,geometry_wars,galaga,rtype --dart-define=PROMO_SWITCH=5 --dart-define=PROMO_SECONDS=22
$R elements skins --dart-define=PROMO_SKINS=default --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=19 --dart-define=PROMO_GUN_EVERY=4.5 "--dart-define=PROMO_GUNS=Bubble Gun,Small Bubble;Vulcan Cannon,Small Vulcan;Blaster,Star Gun;Laser,Small Laser"
$R boss_skins boss --dart-define=PROMO_SKINS=abadox,fantasy_zone,galaga,default --dart-define=PROMO_SWITCH=3.5 --dart-define=PROMO_SECONDS=60 --dart-define=PROMO_BOSS_KILL=13
$R boss_default boss --dart-define=PROMO_SKINS=default --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=60 --dart-define=PROMO_BOSS_KILL=12
$R riff skins --dart-define=PROMO_SWITCH=0.27 --dart-define=PROMO_SECONDS=9
$R coop coop-boss --dart-define=PROMO_SKINS=rtype --dart-define=PROMO_SWITCH=999 --dart-define=PROMO_SECONDS=50 --dart-define=PROMO_BOSS_KILL=10
bin/promo_ui.sh death
bin/promo_ui.sh shop
echo TAKES DONE
