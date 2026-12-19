#!/usr/bin/env python3
"""Cut the trailer's gameplay clips from the promo takes.

    python3 bin/trailer_cut.py            # run/promo/*.mp4 -> run/trailer-clips/
    python3 bin/trailer_cut.py -portrait  # run/promo/*_v.mp4 -> run/trailer-clips-v/

Each take's events.json logs how many hostiles were on the field twice a
second (`crowd`, PromoDirector). A shot takes the busiest stretch of its take
rather than fixed timecodes, so a re-filmed take never hands the trailer an
empty field. Clips run a few seconds longer than the shot: build_trailer.py
trims them, and a card with a long voice-over line stretches its shot.

Shot 5 (Com Center) is a still that is not filmed here; it is copied from
store/steam/screenshots.
"""
import argparse
import json
import pathlib
import shutil
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
TAKES = ROOT / 'run/promo'
OUT = ROOT / 'run/trailer-clips'
SPARE = 4.0
SUF = ''  # '_v': the upright takes (PORTRAIT=1 bin/promo_takes.sh)
PHONE_CC = ROOT / 'tyrian_mobile/marketing/play-assets/phone/kirian_comcenter.png'  # seconds beyond the shot's nominal length


def crowd(take):
    """[(seconds, hostiles)] for a take."""
    ev = json.loads((TAKES / f'{take}{SUF}.events.json').read_text())
    fps = ev.get('fps', 30)
    return [(f / fps, n) for f, n in ev.get('crowd', [])], ev


def busiest(take, length, lo=0.0, hi=None):
    """Start of the `length`-second window in [lo, hi] with the most hostiles."""
    pts, ev = crowd(take)
    end = ev['frames'] / ev.get('fps', 30)
    hi = min(hi if hi is not None else end, end) - length
    best, best_t = -1, lo
    t = lo
    while t <= hi:
        s = sum(n for at, n in pts if t <= at < t + length)
        if s > best:
            best, best_t = s, t
        t += 0.5
    return best_t


def cut(take, start, length, dest):
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-ss', f'{start:.2f}',
                    '-t', f'{length:.2f}', '-i', str(TAKES / f'{take}{SUF}.mp4'),
                    '-an', '-c:v', 'libx264', '-crf', '14', '-preset', 'medium',
                    '-pix_fmt', 'yuv420p', str(dest)], check=True)


def join(parts, dest):
    lst = dest.with_suffix('.txt')
    lst.write_text(''.join(f"file '{p}'\n" for p in parts))
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-f', 'concat', '-safe', '0',
                    '-i', str(lst), '-c', 'copy', str(dest)], check=True)
    lst.unlink()
    for p in parts:
        p.unlink()


def skin_spans(take):
    """[(start, end)] seconds of each skin in a take."""
    pts, ev = crowd(take)
    fps = ev.get('fps', 30)
    end = ev['frames'] / fps
    starts = [c['frame'] / fps for c in ev['cuts']]
    return list(zip(starts, starts[1:] + [end]))


def phone_still(dest):
    """The phone's Com Center, with the dev build's LAN address and frame
    counter taken out: neither belongs in a public video."""
    from PIL import Image, ImageDraw, ImageFilter
    im = Image.open(PHONE_CC).convert('RGB')
    ImageDraw.Draw(im).rectangle((630, 262, 920, 326), fill=(0, 0, 0))
    box = (860, 2378, 1175, 2432)
    im.paste(im.crop(box).filter(ImageFilter.GaussianBlur(14)), box[:2])
    im.save(dest)


def main():
    global SUF, OUT
    ap = argparse.ArgumentParser()
    ap.add_argument('-portrait', action='store_true',
                    help='cut the upright takes for vertical video')
    if ap.parse_args().portrait:
        SUF, OUT = '_v', ROOT / 'run/trailer-clips-v'
    OUT.mkdir(parents=True, exist_ok=True)
    tmp = OUT / 'parts'
    tmp.mkdir(exist_ok=True)

    # 1  Cold open: the busiest moment of the whole escalation.
    t1 = busiest('escalate', 4 + SPARE)
    cut('escalate', t1, 4 + SPARE, OUT / '1.mp4')

    # 2  Three escalating cuts, three looks: the montage take's first wave
    #    (default skin), the co-op take without its second ship's moment
    #    (another skin) and the escalation's Neon Grid stretch.
    spans = skin_spans('escalate')
    parts = []
    for i, (take, a, b) in enumerate([
            ('elements', 8, 24),
            ('coop', 0, None),
            ('escalate', spans[1][0], min(spans[1][1], t1))]):
        p = tmp / f'2_{i}.mp4'
        cut(take, busiest(take, 4, a, b), 4, p)
        parts.append(p)
    join(parts, OUT / '2.mp4')

    # 3  Progress is permanent: the escalation after the cold open, so it
    #    does not repeat the montage that follows.
    cut('escalate', busiest('escalate', 10 + SPARE, t1 + 4 + SPARE),
        10 + SPARE, OUT / '3.mp4')

    # 4  Elemental montage: the busiest 3 s of each loadout (PROMO_GUN_EVERY).
    gun_every = 11.0
    parts = []
    for i in range(5):
        a = i * gun_every + 1.5
        p = tmp / f'4_{i}.mp4'
        cut('elements', busiest('elements', 3, a, a + gun_every - 1.5), 3, p)
        parts.append(p)
    join(parts, OUT / '4.mp4')

    # 5  Com Center still.
    if SUF:
        phone_still(OUT / '5.png')
    else:
        shutil.copy(ROOT / 'store/steam/screenshots/04_comcenter_default.png',
                    OUT / '5.png')

    # 6  Bosses: one boss from its arrival to its fall, its look changing
    #    every few seconds (PROMO_SWITCH); the shot ends on the explosion,
    #    before the next skin would bring in what reads as a new boss.
    pts, ev = crowd('boss_skins')
    fps = ev.get('fps', 30)
    arrive = ev['cuts'][1]['frame'] / fps if len(ev['cuts']) > 1 else 0.0
    fall = next((s['f'] / fps for s in ev['sfx'] if s['s'] == 'explosionLarge'),
                arrive + 16)
    shot = 16.5  # build_trailer.py SHOTS[5]: end on the fall + 1.5 s
    start = max(0.0, arrive - 0.5, fall + 1.5 - shot)
    cut('boss_skins', start, fall + 1.5 - start, OUT / '6.mp4')

    # 7  Skin riff: the busiest stretch, the skins change under it.
    cut('riff', busiest('riff', 10 + SPARE), 10 + SPARE, OUT / '7.mp4')

    # 8  Co-op.
    cut('coop', busiest('coop', 4 + SPARE), 4 + SPARE, OUT / '8.mp4')

    tmp.rmdir()
    for f in sorted(OUT.iterdir()):
        print(f.name)


if __name__ == '__main__':
    sys.exit(main())
