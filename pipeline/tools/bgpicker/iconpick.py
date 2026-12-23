# Keys the weapon icon variants and picks one per family for each skin
# (Prompts/39 §4.1):
#   uv run --with pillow --with numpy --with scipy python iconpick.py <icons dir> <out dir> <skin>... [--choose <json>]
# Writes <out>/<skin>/<family>.png with the background already transparent,
# ready for `cmd/modicons -name weapon_icons -key none`, and
# <out>/<skin>/report.json with the score of every variant.
#
# Key: the generator paints the background in a key colour (magenta, green
# for the violet blaster) but not always flat: a darker disc or a glow of the
# same hue stays behind the object and a flood from the border stops at its
# rim, and some pictures have dark corners with the key colour as a disc in
# the middle. So everything in the key hue goes, wherever it is; no family is
# drawn in its own key hue.
#
# Score, lowest wins. What the generator gets wrong:
#   badge   a flat dark disc behind the object
#   scene   many separate pieces, or a drawing that runs into the frame
#   cover   far from a third of the cell: a speck, or a slab
# `bad` in the report marks a family whose best variant still fails.
#
# --choose {skin: {family: "v3" | null}} overrules the score; null leaves the
# icon out and the chip draws the skin's own shot (selections/weapon_icons.json).
import glob, json, os, sys
import numpy as np
from PIL import Image, ImageFilter
from scipy import ndimage

argv, choose = sys.argv[1:], {}
if "--choose" in argv:
    i = argv.index("--choose")
    choose = json.load(open(argv[i + 1]))
    del argv[i:i + 2]
src, out, skins = argv[0], argv[1], argv[2:]
SIDE = 512
BAD = 1.0


def hsv(im):
    r, g, b = im[..., 0] / 255, im[..., 1] / 255, im[..., 2] / 255
    mx, mn = np.max(im, -1) / 255, np.min(im, -1) / 255
    d = mx - mn
    h = np.zeros_like(mx)
    m = d > 1e-6
    rm, gm, bm = m & (mx == r), m & (mx == g) & (mx != r), m & (mx == b) & (mx != r) & (mx != g)
    h[rm] = ((g - b)[rm] / d[rm]) % 6
    h[gm] = (b - r)[gm] / d[gm] + 2
    h[bm] = (r - g)[bm] / d[bm] + 4
    s = np.where(mx > 1e-6, d / np.maximum(mx, 1e-6), 0)
    return h * 60, s, mx


# The key hue each family is drawn on (internal/generator/icons_v2.go).
KEY_HUE = {"blaster": 120.0}
DEFAULT_KEY_HUE = 300.0


def key(path, family):
    """The picture as RGBA with the key colour gone."""
    im = np.asarray(Image.open(path).convert("RGB").resize((SIDE, SIDE), Image.LANCZOS)).astype(float)
    c = SIDE // 20
    corners = np.concatenate([im[:c, :c].reshape(-1, 3), im[-c:, -c:].reshape(-1, 3),
                              im[:c, -c:].reshape(-1, 3), im[-c:, :c].reshape(-1, 3)])
    bg = np.median(corners, axis=0)
    h, s, v = hsv(im)
    # The hue the prompt asked for, not the corners': some pictures come with
    # dark corners and the key colour as a disc in the middle.
    kh = KEY_HUE.get(family, DEFAULT_KEY_HUE)
    dh = np.abs(((h - kh) + 180) % 360 - 180)
    back = ((dh < 34) & (s > 0.4) & (v > 0.15)) | (np.sqrt(((im - bg) ** 2).sum(-1)) < 70)
    a = ~back
    # Specks the key left behind.
    lab, n = ndimage.label(a)
    if n:
        sizes = ndimage.sum(a, lab, range(1, n + 1))
        a = np.isin(lab, [i + 1 for i, z in enumerate(sizes) if z >= SIDE * SIDE * 0.0015])
    a = ndimage.binary_erosion(a, iterations=1)
    alpha = Image.fromarray((a * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(0.8))
    rgba = Image.fromarray(im.astype(np.uint8)).convert("RGBA")
    rgba.putalpha(alpha)
    return rgba, a, im


def measure(a, im, family):
    cover = float(a.mean())
    if cover < 0.02:
        return dict(score=9.0, cover=round(cover, 3), badge=0.0, pieces=0.0, edge=0.0)
    lab, n = ndimage.label(a)
    sizes = ndimage.sum(a, lab, range(1, n + 1))
    pieces = 1.0 - float(sizes.max() / a.sum())
    rim = np.concatenate([a[:4].ravel(), a[-4:].ravel(), a[:, :4].ravel(), a[:, -4:].ravel()])
    edge = float(rim.mean())

    # Badge: the silhouette is a disc and one flat colour fills most of it.
    filled = ndimage.binary_fill_holes(a)
    ys, xs = np.nonzero(filled)
    cy, cx = ys.mean(), xs.mean()
    r = np.sqrt(filled.sum() / np.pi)
    yy, xx = np.mgrid[:SIDE, :SIDE]
    disc = (yy - cy) ** 2 + (xx - cx) ** 2 <= r * r
    iou = (filled & disc).sum() / (filled | disc).sum()
    q = (im[a] // 40).astype(int)
    code = q[:, 0] * 100 + q[:, 1] * 10 + q[:, 2]
    keys, counts = np.unique(code, return_counts=True)
    top = counts.max() / counts.sum()
    dark = im[a][code == keys[counts.argmax()]].mean() < 60
    badge = 0.0
    if iou > 0.86 and top > 0.45:
        # A bubble is round by nature: only a dark disc counts against it.
        badge = 1.0 if (family != "bubble" or dark) else 0.0

    score = abs(cover - 0.33) * 2 + badge * 3 + pieces * 4 + edge * 6
    return dict(score=round(score, 3), cover=round(cover, 3), badge=badge,
                pieces=round(pieces, 3), edge=round(edge, 3))


for skin in skins:
    files = sorted(glob.glob(f"{src}/{skin}/ui/weapon_*_v*.jpg"))
    fams = {}
    for f in files:
        fams.setdefault(os.path.basename(f).rsplit("_v", 1)[0][len("weapon_"):], []).append(f)
    os.makedirs(f"{out}/{skin}", exist_ok=True)
    for old in glob.glob(f"{out}/{skin}/*.jpg") + glob.glob(f"{out}/{skin}/*.png"):
        os.remove(old)
    report, line = {}, []
    for fam, fs in sorted(fams.items()):
        forced = choose.get(skin, {})
        if fam in forced and forced[fam] is None:
            report[fam] = dict(pick=None)
            line.append(f"{fam}:-")
            continue
        m, pics = {}, {}
        for f in fs:
            v = os.path.basename(f)[-6:-4]
            rgba, a, im = key(f, fam)
            m[v], pics[v] = measure(a, im, fam), rgba
        best = forced.get(fam) or min(m, key=lambda v: m[v]["score"])
        pics[best].save(f"{out}/{skin}/{fam}.png")
        bad = fam not in forced and m[best]["score"] > BAD
        report[fam] = dict(pick=best, bad=bad, variants=m)
        line.append(f"{fam}:{best}{'!' if bad else ''}")
    json.dump(report, open(f"{out}/{skin}/report.json", "w"), indent=1)
    print(skin, " ".join(line))
