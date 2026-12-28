# Builds the files of the "Kirian pozadí levelů" picker (Prompts/39 §3.7) from
# the output of `go run ./cmd/bgcheck pick`:
#
#   uv run --with pillow python build.py <picks dir> <skins assets dir> <site dir> <skin>...
#
# Per skin it writes sheets/v_<skin>_L<n>.webp (one row per slot, column 0 the
# tile in the game today, then the candidates v1..vN), enemies/<skin>_<n>.png
# and adds the skin to site/manifest_v.json with every candidate's numbers.
import json, os, sys, glob
from PIL import Image

picks, assets, site, skins = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
W, H = 192, 384
os.makedirs(f"{site}/sheets", exist_ok=True)
os.makedirs(f"{site}/enemies", exist_ok=True)
mp = f"{site}/manifest_v.json"
man = json.load(open(mp)) if os.path.exists(mp) else {}


def shipped(skin, layer, level, tier):
    z = level - 1 if layer < 2 else min(6, 2 * tier + 1)
    for n in (f"layer_{layer}_z{z}.webp", f"layer_{layer}.webp", f"layer_{layer}.png"):
        p = f"{assets}/{skin}/backgrounds/{n}"
        if os.path.exists(p):
            return p
    return None


def tile(path):
    im = Image.open(path).convert("RGBA").resize((W, H), Image.LANCZOS)
    return im


for skin in skins:
    rep = json.load(open(f"{picks}/{skin}/report.json"))
    entry = {"enemy": rep["enemy"], "levels": rep["levels"], "joins": rep["joins"], "layers": {}}
    for layer in range(4):
        slots = [s for s in rep["slots"] if s["Layer"] == layer]
        cols = 1 + max(len(s["candidates"] or []) for s in slots)
        sheet = Image.new("RGBA", (cols * W, len(slots) * H), (0, 0, 0, 0))
        rows = []
        for r, s in enumerate(slots):
            sp = shipped(skin, layer, s["Level"], s["Tier"])
            if sp:
                sheet.paste(tile(sp), (0, r * H))
            for c in s["candidates"] or []:
                k = int(c["v"][1:])
                cp = f"{picks}/{skin}/cand/{s['Name']}_{c['v']}.webp"
                if os.path.exists(cp):
                    sheet.paste(tile(cp), (k * W, r * H))
            rows.append({
                "name": s["Name"], "level": s["Level"], "tier": s["Tier"], "index": s["Index"],
                "target": s["Target"], "pick": s["pick"], "pass": s["pass"], "shipped": bool(sp),
                "cands": [{k: c.get(k) for k in ("v", "seam", "horizon", "stripe", "cover", "clash", "medianL", "centre", "fails")} for c in s["candidates"] or []],
            })
        sheet.save(f"{site}/sheets/v_{skin}_L{layer}.webp", "WEBP", quality=72, method=5)
        entry["layers"][str(layer)] = {"cols": cols, "rows": rows}
    names = sorted(glob.glob(f"{assets}/{skin}/sprites/falcon*.png")) + [f"{assets}/{skin}/sprites/bubble.png"]
    sprites = []
    for i, p in enumerate(n for n in names if os.path.exists(n)):
        im = Image.open(p).convert("RGBA")
        im.thumbnail((96, 96))
        im.save(f"{site}/enemies/{skin}_{i}.png")
        sprites.append(f"enemies/{skin}_{i}.png")
    entry["enemies"] = sprites
    if man.get(skin, {}).get("icons"):
        entry["icons"] = man[skin]["icons"]
    man[skin] = entry
    print(skin, "ok")
json.dump(man, open(mp, "w"), separators=(",", ":"))
