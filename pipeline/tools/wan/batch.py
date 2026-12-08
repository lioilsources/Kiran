"""Render a Wan loop for every boss still missing one. Idempotent: a skin
whose out/<skin>/ already holds 49 frames is skipped."""
import os, subprocess, sys
from PIL import Image

SKINS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../tyrian_mobile/assets/skins")
SPECIES = {
 'abadox':'dragon','fantasy_zone':'dragon','rtype':'dragon','space_invaders':'dragon',
 'gradius_v':'hydra','lords_of_thunder':'hydra','solar_striker':'hydra','zaxxon':'hydra',
 'ikaruga':'wyvern','nex_machina':'wyvern','tempest':'wyvern',
 'axelay':'chimera','geometry_wars':'chimera','river_raid':'chimera','twinbee':'chimera',
 'asteroids':'kraken','blazing_lazers':'kraken','galaga':'kraken','luftrausers':'kraken',
 'nuclear_throne':'kraken','star_fox':'kraken','thunder_force':'kraken','tyrian_dos':'kraken',
 'default':'beholder'}
# Pink, red and magenta art keys against green instead.
GREEN = {'geometry_wars','tempest','blazing_lazers','fantasy_zone','nuclear_throne','lords_of_thunder','twinbee'}
# Bosses whose wings beat past a 560 px sprite's margin render smaller.
SIZE = {'rtype': 420, 'space_invaders': 480, 'tempest': 480}
MOTION = {
 'dragon': "a biomechanical winged dragon: its two huge wings beat slowly up and down, its long tail swings and whips from side to side, its head sways slightly",
 'hydra': "a biomechanical hydra: its serpent necks sway and coil slowly, each head moving on its own and snapping its jaws",
 'wyvern': "a biomechanical wyvern: its bat-like wings beat slowly up and down, its two clawed legs kick backward and forward in turn",
 'chimera': "a biomechanical winged chimera: its wings beat slowly up and down, its head turns to look left and then right",
 'kraken': "a biomechanical flying kraken: its tentacles writhe and curl slowly, its large eye blinks once",
 'beholder': "a biomechanical floating eye tyrant: its huge central eye blinks once, the small eyes on stalks blink, the stalks sway gently",
}
only = sys.argv[1:] or list(SPECIES)
for s in only:
    d = f"out/{s}"
    if os.path.isdir(d) and len([f for f in os.listdir(d) if f.endswith('.png')]) >= 49:
        continue
    os.makedirs(d, exist_ok=True)
    key = (0, 255, 0) if s in GREEN else (255, 0, 255)
    keyname = "green" if s in GREEN else "magenta"
    n = SIZE.get(s, 560)
    im = Image.open(f"{SKINS}/{s}/sprites/rododendron.png").convert("RGBA").resize((n, n), Image.LANCZOS)
    bg = Image.new("RGBA", (640, 640), key + (255,)); bg.alpha_composite(im, ((640 - n) // 2, (640 - n) // 2))
    bg.convert("RGB").save(f"{s}_in.png")
    prompt = (f"Seen from directly above, {MOTION[SPECIES[s]]}. It hovers in place, centered, "
              f"always the same size. Static camera, top-down view, flat solid pure {keyname} background.")
    r = subprocess.run(["python3", os.path.join(os.path.dirname(os.path.abspath(__file__)), "wan_loop.py"), s, f"{s}_in.png", prompt, "7", "49"])
    print(s, "ok" if r.returncode == 0 else "FAILED", flush=True)
