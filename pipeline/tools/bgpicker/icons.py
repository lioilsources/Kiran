# Contact sheet of the icon pilot (Prompts/39 §4) for the picker:
#   uv run --with pillow --with numpy python icons.py <icons dir> <site dir> <skin>...
# Per skin: weapon family icons, then every mod with its four variants, each
# keyed off its flat background, at 96 px and at the 44 px the vault uses.
import json, os, sys, glob
import numpy as np
from PIL import Image, ImageDraw, ImageFont

src, site, skins = sys.argv[1], sys.argv[2], sys.argv[3:]
os.makedirs(f"{site}/icons", exist_ok=True)
mp = f"{site}/manifest_v.json"
man = json.load(open(mp)) if os.path.exists(mp) else {}
BIG, SMALL, PANEL = 96, 44, (26, 31, 46, 255)
try:
    font = ImageFont.truetype("/System/Library/Fonts/Menlo.ttc", 13)
except Exception:
    font = ImageFont.load_default()


def keyed(path):
    im = np.asarray(Image.open(path).convert("RGB")).astype(float)
    corners = np.concatenate([im[:8, :8].reshape(-1, 3), im[-8:, -8:].reshape(-1, 3)])
    bg = np.median(corners, axis=0)
    d = np.sqrt(((im - bg) ** 2).sum(-1))
    a = np.clip((d - 60) / 60, 0, 1)
    out = np.dstack([im, a * 255]).astype(np.uint8)
    img = Image.fromarray(out, "RGBA")
    bb = img.getbbox()
    if bb:
        img = img.crop(bb)
    s = max(img.size)
    sq = Image.new("RGBA", (s, s))
    sq.paste(img, ((s - img.width) // 2, (s - img.height) // 2))
    return sq


def cell(img, size):
    c = Image.new("RGBA", (size + 8, size + 8), PANEL)
    c.alpha_composite(img.resize((size, size), Image.LANCZOS), (4, 4))
    return c


for skin in skins:
    files = sorted(glob.glob(f"{src}/{skin}/ui/*_v*.jpg"))
    groups = {}
    for f in files:
        n = os.path.basename(f).rsplit("_v", 1)[0]
        groups.setdefault(n, []).append(f)
    names = sorted([n for n in groups if n.startswith("weapon_")]) + sorted([n for n in groups if n.startswith("mod_")])
    per_row, cw = 2, 4 * (BIG + 8) + 4 * (SMALL + 8) + 150
    rows = (len(names) + per_row - 1) // per_row
    sheet = Image.new("RGBA", (per_row * cw, rows * (BIG + 16)), (7, 10, 18, 255))
    dr = ImageDraw.Draw(sheet)
    for i, n in enumerate(names):
        x0, y0 = (i % per_row) * cw, (i // per_row) * (BIG + 16)
        dr.text((x0 + 4, y0 + BIG // 2), n.split("_", 1)[1], fill=(225, 232, 245), font=font)
        x = x0 + 150
        icons = [keyed(f) for f in groups[n][:4]]
        for k, ic in enumerate(icons):
            sheet.alpha_composite(cell(ic, BIG), (x, y0))
            dr.text((x + 4, y0 + 2), f"v{k+1}", fill=(138, 150, 174), font=font)
            x += BIG + 8
        for ic in icons:
            sheet.alpha_composite(cell(ic, SMALL), (x, y0 + BIG - SMALL))
            x += SMALL + 8
    out = f"icons/{skin}.webp"
    sheet.save(f"{site}/{out}", "WEBP", quality=80)
    man.setdefault(skin, {"enemy": "", "levels": [], "joins": {}, "layers": {}, "enemies": []})
    man[skin]["icons"] = [out]
    print(skin, len(names), sheet.size)
json.dump(man, open(mp, "w"), separators=(",", ":"))
