#!/usr/bin/env python3
"""Cut the bullet-time boss scene with the skins cycling over it.

The slow-motion duel takes (run/promo/strobe/run_slow.sh) are
deterministic: every skin's take is the same fight frame for frame. This
plays that one scene once and hard-cuts between the skins every few
frames, [passes] times through all of them, so the boss flies, blinks and
breaks apart in one continuous shot while its art style keeps changing.

Writes run/promo/strobe/boss_skinflow_landscape.mp4 (1920x1080) and
boss_skinflow_portrait.mp4 (1080x1920, cropped on the boss), with the
game's theme and the boss's blasts pitched down for the slow motion.

  python3 bin/boss_skinflow.py [-passes 4]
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
SKINS = os.path.join(ROOT, 'tyrian_mobile', 'assets', 'skins')
FPS = 30
REPORT_EVERY = 60  # PromoDirector prints the boss position every 60 frames
MUSIC = os.path.join(SKINS, 'default', 'music', 'theme_5.ogg')
BLAST = os.path.join(SKINS, 'default', 'sfx', 'explosion_large.ogg')


def run(cmd):
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode != 0:
        sys.stderr.write(r.stderr[-2000:])
        raise SystemExit('failed: ' + ' '.join(cmd[:8]))


def boss_us(log_path):
    """{frame: screen u} of the boss: report k is printed at frame 60*k."""
    us = {}
    k = 0
    with open(log_path, errors='replace') as f:
        for line in f:
            m = re.search(r'boss=(-?\d+),(-?\d+) gh=(\d+)', line)
            if m:
                k += 1
                us[REPORT_EVERY * k] = int(m.group(2)) / int(m.group(3))
    return us


def u_at(track, frame):
    """Boss u at [frame], linear between reports, held past the last."""
    if not track:
        return 0.5
    keys = sorted(track)
    if frame <= keys[0]:
        return track[keys[0]]
    for a, b in zip(keys, keys[1:]):
        if a <= frame <= b:
            k = (frame - a) / (b - a)
            return track[a] + (track[b] - track[a]) * k
    return track[keys[-1]]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-passes', type=int, default=4)
    a = ap.parse_args()

    skins = sorted(d for d in os.listdir(SKINS)
                   if os.path.exists(os.path.join(PROMO, f'slow_{d}.mp4')))
    ref = json.load(open(os.path.join(PROMO, f'slow_{skins[0]}.events.json')))
    frames = ref['frames']
    for s in skins[1:]:
        e = json.load(open(os.path.join(PROMO, f'slow_{s}.events.json')))
        if e['frames'] != frames or e['sfx'] != ref['sfx']:
            print(f'warning: {s} is not frame-synchronous with {skins[0]}')
    blasts = [x['f'] for x in ref['sfx'] if x['s'] == 'explosionLarge']
    track = boss_us(os.path.join(PROMO, f'slow_{skins[0]}.log'))

    n_seg = len(skins) * a.passes
    seg = frames / n_seg
    print(f'{len(skins)} skins x {a.passes} passes, {frames} frames, '
          f'{seg:.1f} frames a cut')
    tmp = os.path.join(OUT, 'flow')
    os.makedirs(tmp, exist_ok=True)

    for portrait in (False, True):
        tag = 'portrait' if portrait else 'landscape'
        parts = []
        for i in range(n_seg):
            f0, f1 = round(i * seg), round((i + 1) * seg)
            s = skins[i % len(skins)]
            if portrait:
                cw = 608  # 1080 * 9/16
                u = u_at(track, (f0 + f1) / 2)
                x = int(min(max(u * 1920 - cw / 2, 0), 1920 - cw))
                vf = f'crop={cw}:1080:{x}:0,scale=1080:1920:flags=lanczos'
            else:
                vf = 'null'
            p = os.path.join(tmp, f'{tag}_{i:03d}.mp4')
            run(['ffmpeg', '-v', 'error', '-y', '-i',
                 os.path.join(PROMO, f'slow_{s}.mp4'), '-vf',
                 f'trim=start_frame={f0}:end_frame={f1},setpts=PTS-STARTPTS,{vf}',
                 '-an', '-c:v', 'libx264', '-crf', '16', '-preset', 'medium',
                 '-pix_fmt', 'yuv420p', '-r', str(FPS), p])
            parts.append(p)
        lst = os.path.join(tmp, f'list_{tag}.txt')
        with open(lst, 'w') as f:
            f.writelines(f"file '{p}'\n" for p in parts)
        silent = os.path.join(tmp, f'silent_{tag}.mp4')
        run(['ffmpeg', '-v', 'error', '-y', '-f', 'concat', '-safe', '0',
             '-i', lst, '-c', 'copy', silent])
        dst = os.path.join(OUT, f'boss_skinflow_{tag}.mp4')
        mux(silent, dst, [b / FPS for b in blasts], frames / FPS)
        print('wrote', dst)


def mux(video, dst, blasts, dur):
    """Theme under the scene; each blast pitched down (slow motion)."""
    ins = ['-i', video, '-i', MUSIC]
    mix = []
    for k, t in enumerate(blasts):
        ins += ['-i', BLAST]
        ms = int(t * 1000)
        n = k + 2
        mix.append(f'[{n}:a]asetrate=48000*0.6,aresample=48000,'
                   f'adelay={ms}|{ms},volume=1.2[s{n}]')
    fx = ''.join(f'[s{k + 2}]' for k in range(len(blasts)))
    graph = ';'.join(mix + [
        f'[1:a]volume=0.55,afade=t=out:st={dur - 2:.2f}:d=2[m]',
        f'[m]{fx}amix=inputs={len(blasts) + 1}:normalize=0,'
        'alimiter=limit=0.8[a]'])
    run(['ffmpeg', '-v', 'error', '-y', *ins, '-filter_complex', graph,
         '-map', '0:v', '-map', '[a]', '-c:v', 'copy', '-c:a', 'aac',
         '-b:a', '192k', '-t', f'{dur:.3f}', '-movflags', '+faststart', dst])


if __name__ == '__main__':
    main()
