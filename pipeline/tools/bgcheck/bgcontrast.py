# Baseline for Prompts/39: how close is each skin's rendered background to its
# enemies' colour? Composites the four layers the way the game draws them (60 %
# each over black) and reports, per zone, the share of the background within
# dE76 25 of the enemies' signature colour.
#
#   uv run --with pillow --with numpy python bgcontrast.py ../../../tyrian_mobile/assets/skins
import glob, os, sys, colorsys, json
import numpy as np
from PIL import Image
root = sys.argv[1]
def lab(rgb):  # rgb 0..1, (...,3)
    c = np.where(rgb > 0.04045, ((rgb + 0.055) / 1.055) ** 2.4, rgb / 12.92)
    M = np.array([[0.4124, 0.3576, 0.1805], [0.2126, 0.7152, 0.0722], [0.0193, 0.1192, 0.9505]])
    xyz = c @ M.T / np.array([0.95047, 1.0, 1.08883])
    f = np.where(xyz > 0.008856, np.cbrt(xyz), 7.787 * xyz + 16 / 116)
    return np.stack([116 * f[..., 1] - 16, 500 * (f[..., 0] - f[..., 1]), 200 * (f[..., 1] - f[..., 2])], -1)
def hue(rgb): return round(colorsys.rgb_to_hsv(*rgb)[0] * 360)
rows = []
for sd in sorted(glob.glob(root + '/*/')):
    skin = os.path.basename(sd[:-1])
    px = []
    for f in glob.glob(sd + 'sprites/falcon*.png'):
        a = np.asarray(Image.open(f).convert('RGBA'), float) / 255
        m = a[..., 3] > 0.5
        px.append(a[m][:, :3])
    if not px: continue
    e = np.concatenate(px); el = lab(e)
    # enemy "signature": the saturated half of its pixels, median in Lab
    sat = e.max(1) - e.min(1); sig = np.median(el[sat >= np.median(sat)], 0); emean = e[sat >= np.median(sat)].mean(0)
    per = []
    for z in range(7):
        comp = np.zeros((256, 128, 3))
        for i in range(4):
            fs = [f for f in (f'{sd}backgrounds/layer_{i}_z{z}.webp', f'{sd}backgrounds/layer_{i}.webp') if os.path.exists(f)]
            if not fs: continue
            a = np.asarray(Image.open(fs[0]).convert('RGBA').resize((128, 256)), float) / 255
            al = a[..., 3:4] * 0.6
            comp = comp * (1 - al) + a[..., :3] * al
        bl = lab(comp.reshape(-1, 3))
        d = np.linalg.norm(bl - sig, axis=1)
        per.append((z, float(np.mean(d < 25)), float(np.median(d)), float(np.median(bl[:, 0])), hue(comp.reshape(-1, 3).mean(0))))
    worst = max(per, key=lambda p: p[1])
    rows.append((skin, hue(emean), round(float(sig[0])), [round(p[1] * 100) for p in per], round(worst[2]), [round(p[3]) for p in per], [p[4] for p in per]))
print('skin              enemy hue/L  | % bg area within dE25 of enemy colour, z0..z6 | bg median L z0..z6 | bg hue z0..z6')
for r in sorted(rows, key=lambda r: -max(r[3])):
    print(f'{r[0]:17s} {r[1]:4d} / {r[2]:3d}  | {" ".join(f"{v:3d}" for v in r[3])} | {" ".join(f"{v:3d}" for v in r[5])} | {" ".join(f"{v:3d}" for v in r[6])}')
