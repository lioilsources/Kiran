# Baseline for Prompts/39: does the background get denser with the level?
# Coverage of the overlay layers (alpha > 0.25) and edge energy of the base
# plate, median over all skins, per zone.
#
#   uv run --with pillow --with numpy python bgdensity.py ../../../tyrian_mobile/assets/skins
import glob, os, sys
import numpy as np
from PIL import Image
root = sys.argv[1]
cov = {i: [[] for _ in range(7)] for i in (1, 2, 3)}; edge = [[] for _ in range(7)]; same = {2: 0, 3: 0}; n = 0
for sd in sorted(glob.glob(root + '/*/')):
    n += 1
    for i in (2, 3):
        hs = set()
        for z in range(7):
            f = f'{sd}backgrounds/layer_{i}_z{z}.webp'
            if os.path.exists(f): hs.add(os.path.getsize(f))
        same[i] += len(hs)
    for z in range(7):
        for i in (1, 2, 3):
            f = f'{sd}backgrounds/layer_{i}_z{z}.webp'
            if not os.path.exists(f): continue
            a = np.asarray(Image.open(f).convert('RGBA').resize((128, 256)), float) / 255
            cov[i][z].append(float((a[..., 3] > 0.25).mean()))
        f = f'{sd}backgrounds/layer_0_z{z}.webp'
        if os.path.exists(f):
            g = np.asarray(Image.open(f).convert('L').resize((128, 256)), float)
            edge[z].append(float(np.abs(np.diff(g, axis=0)).mean() + np.abs(np.diff(g, axis=1)).mean()))
for i in (1, 2, 3):
    print(f'layer {i} coverage % (alpha>0.25), median over skins, z0..z6:', ' '.join(f'{100*np.median(c):4.0f}' for c in cov[i]), '| min..max z3:', f'{100*min(cov[i][3]):.0f}..{100*max(cov[i][3]):.0f}')
print('layer 0 edge energy, median, z0..z6:', ' '.join(f'{np.median(e):5.1f}' for e in edge))
print('distinct files per skin among z0..z6: layer2', round(same[2]/n, 1), 'layer3', round(same[3]/n, 1))
