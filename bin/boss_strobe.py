#!/usr/bin/env python3
"""Cut the boss strobe: every boss alive (flying, flapping, blinking), then
its bullet-time break-up, one skin after another, flash frames between.

Reads the per-skin duel takes filmed by run/promo/strobe/run_all.sh
(run/promo/duel_<skin>.mp4 + .events.json + .log) and writes
run/promo/strobe/boss_strobe_landscape.mp4 (1920x1080) and
run/promo/strobe/boss_strobe_portrait.mp4 (1080x1920, cropped on the boss).

  python3 bin/boss_strobe.py [-alive 0.7] [-death 0.9] [-skins a,b,...]
"""
import argparse
import json
import os
import re
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PROMO = os.path.join(ROOT, 'run', 'promo')
OUT = os.path.join(PROMO, 'strobe')
FPS = 30
REPORT_EVERY = 60  # PromoDirector prints the boss position every 60 frames


def death_frames(events):
    """(first, last) big blast: the boss going down, and the break-up
    flying apart under bullet time (it peaks around the last one)."""
    big = [s['f'] for s in events['sfx'] if s['s'] == 'explosionLarge']
    return (min(big), max(big)) if big else (None, None)


def boss_track(log_path, death):
    """(frame, screen_u) of the boss, from the take's aim reports. Reports
    run every 60 frames while the boss lives; the last one is just before
    [death]."""
    us = []
    with open(log_path, errors='replace') as f:
        for line in f:
            m = re.search(r'boss=(-?\d+),(-?\d+) gh=(\d+)', line)
            if m:
                us.append(int(m.group(2)) / int(m.group(3)))
    if not us:
        return []
    last = (death // REPORT_EVERY) * REPORT_EVERY
    n = len(us)
    return [(last - REPORT_EVERY * (n - 1 - i), u) for i, u in enumerate(us)]


def u_at(track, frame):
    if not track:
        return 0.5
    return min(track, key=lambda p: abs(p[0] - frame))[1]


def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        sys.stderr.write(r.stderr[-2000:])
        raise SystemExit(f'failed: {" ".join(cmd[:6])} …')


def clip(src, start, dur, dst, portrait, u):
    if portrait:
        cw = 608  # 1080 * 9/16
        x = int(min(max(u * 1920 - cw / 2, 0), 1920 - cw))
        vf = f'crop={cw}:1080:{x}:0,scale=1080:1920:flags=lanczos'
    else:
        vf = 'scale=1920:1080'
    run(['ffmpeg', '-v', 'error', '-y', '-ss', f'{start:.3f}', '-i', src,
         '-t', f'{dur:.3f}', '-vf', vf + f',fps={FPS}', '-an',
         '-c:v', 'libx264', '-crf', '16', '-preset', 'medium',
         '-pix_fmt', 'yuv420p', dst])


def flash(dst, portrait, colour, frames):
    size = '1080x1920' if portrait else '1920x1080'
    run(['ffmpeg', '-v', 'error', '-y', '-f', 'lavfi', '-i',
         f'color=c={colour}:s={size}:r={FPS}', '-frames:v', str(frames),
         '-c:v', 'libx264', '-crf', '16', '-pix_fmt', 'yuv420p', dst])


SKIN = os.path.join(ROOT, 'tyrian_mobile', 'assets', 'skins', 'default')
MUSIC = os.path.join(SKIN, 'music', 'theme_5.ogg')
BLAST = os.path.join(SKIN, 'sfx', 'explosion_large.ogg')
DEBRIS = os.path.join(SKIN, 'sfx', 'explosion_small.ogg')


def mux(video, dst, deaths):
    """The game's own theme under the montage, a big blast on every
    break-up and a debris pop right after it."""
    ins = ['-i', video, '-i', MUSIC]
    mix = []
    n = 2
    for t in deaths:
        for path, delay, vol in ((BLAST, t, 1.0), (DEBRIS, t + 0.3, 0.6)):
            ins += ['-i', path]
            ms = int(delay * 1000)
            mix.append(f'[{n}:a]adelay={ms}|{ms},volume={vol}[s{n}]')
            n += 1
    dur = float(subprocess.run(
        ['ffprobe', '-v', 'error', '-show_entries', 'format=duration',
         '-of', 'csv=p=0', video], capture_output=True, text=True).stdout)
    fx = ''.join(f'[s{i}]' for i in range(2, n))
    graph = ';'.join(mix + [
        f'[1:a]volume=0.55,afade=t=out:st={dur - 1.5:.2f}:d=1.5[m]',
        f'[m]{fx}amix=inputs={n - 1}:normalize=0,alimiter=limit=0.9[a]'])
    run(['ffmpeg', '-v', 'error', '-y', *ins, '-filter_complex', graph,
         '-map', '0:v', '-map', '[a]', '-c:v', 'copy', '-c:a', 'aac',
         '-b:a', '192k', '-t', f'{dur:.3f}', '-movflags', '+faststart', dst])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-alive', type=float, default=0.7, help='seconds of live boss')
    ap.add_argument('-death', type=float, default=1.0, help='seconds of break-up')
    ap.add_argument('-skins', default='')
    a = ap.parse_args()

    skins = a.skins.split(',') if a.skins else sorted(
        f[5:-4] for f in os.listdir(PROMO)
        if f.startswith('duel_') and f.endswith('.mp4'))
    os.makedirs(OUT, exist_ok=True)
    tmp = os.path.join(OUT, 'parts')
    os.makedirs(tmp, exist_ok=True)

    for portrait in (False, True):
        tag = 'portrait' if portrait else 'landscape'
        flash(os.path.join(tmp, f'w_{tag}.mp4'), portrait, 'white', 2)
        flash(os.path.join(tmp, f'k_{tag}.mp4'), portrait, 'black', 1)
        parts = []
        deaths = []  # montage seconds where a break-up starts
        clock = 0.0
        for s in skins:
            src = os.path.join(PROMO, f'duel_{s}.mp4')
            ev = os.path.join(PROMO, f'duel_{s}.events.json')
            if not (os.path.exists(src) and os.path.exists(ev)):
                print(f'skip {s}: no take')
                continue
            d, last = death_frames(json.load(open(ev)))
            if d is None:
                print(f'skip {s}: boss never fell')
                continue
            track = boss_track(os.path.join(PROMO, f'duel_{s}.log'), d)
            alive_at = d / FPS - 4.0
            death_at = (last - 20) / FPS
            pa = os.path.join(tmp, f'{s}_a_{tag}.mp4')
            pd = os.path.join(tmp, f'{s}_d_{tag}.mp4')
            clip(src, alive_at, a.alive, pa, portrait, u_at(track, d - 120))
            clip(src, death_at, a.death, pd, portrait, u_at(track, d))
            parts += [pa, os.path.join(tmp, f'k_{tag}.mp4'), pd,
                      os.path.join(tmp, f'w_{tag}.mp4')]
            deaths.append(clock + a.alive + 1 / FPS)
            clock += a.alive + a.death + 3 / FPS
            print(f'{tag} {s}: death f{d}')
        lst = os.path.join(tmp, f'list_{tag}.txt')
        with open(lst, 'w') as f:
            f.writelines(f"file '{p}'\n" for p in parts)
        silent = os.path.join(tmp, f'silent_{tag}.mp4')
        run(['ffmpeg', '-v', 'error', '-y', '-f', 'concat', '-safe', '0',
             '-i', lst, '-c', 'copy', silent])
        dst = os.path.join(OUT, f'boss_strobe_{tag}.mp4')
        mux(silent, dst, deaths)
        print('wrote', dst)


if __name__ == '__main__':
    main()
