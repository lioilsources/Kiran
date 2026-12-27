"""Assembles the trailer from gameplay clips, title cards and the sting.

    python3 store/steam/build_trailer.py                 # animatic: slates
    python3 store/steam/build_trailer.py -clips shots/   # real footage

Output: store/steam/video/kirian_trailer.mp4  (1920x1080, 60 fps, H.264)

Missing gameplay does not stop a build. Any shot without a clip becomes a slate
that states what belongs there, so the whole 75 seconds can be watched and the
pacing judged before a single frame is captured — which is the only way to find
out that a beat is four seconds too long while it is still cheap to change.

Drop clips into the -clips directory named by shot number (`1.mov`, `4.mp4`,
…); anything ffmpeg reads will do. They are trimmed to the timings in
trailer-script.md, so record long and let this cut.
"""
import argparse
import json
import pathlib
import shutil
import subprocess
import sys
import tempfile

from PIL import Image, ImageDraw, ImageFont

ROOT = pathlib.Path(__file__).resolve().parents[2]
CARDS = ROOT / 'store/steam/cards'
VIDEO = ROOT / 'store/steam/video'
FONT = '/System/Library/Fonts/HelveticaNeue.ttc'

W, H, FPS = 1920, 1080, 60
# Where the ship stands in the library hero, as a fraction of its width:
# the upright end card centres on it.
HERO_SHIP_X = 0.72

# (shot, seconds, description, card file or None, card start within the shot)
SHOTS = [
    (1, 4.0, 'Cold open — mid-fight, ends on a cannon kill shattering into ice', None, 0),
    (2, 8.0, 'Three escalating combat cuts, different zones', '01_die_keep_everything.png', 4.0),
    (3, 10.0, 'Hull explodes, back to Sector 1, same upgraded loadout', '02_progress_permanent.png', 5.0),
    (4, 12.0, 'Elemental montage — water, ice, flame, lightning, plasma', None, 0),
    (5, 10.0, 'Com Center — gun goes up a tier, generator bar drops', '03_power_is_finite.png', 4.0),
    (6, 16.5, 'Bosses — one long fight across three skins, ends on its fall', '04_campaign.png', 1.0),
    (7, 10.0, 'Skin riff — one held moment, style cut every 6-8 frames', '05_skins.png', 4.5),
    (8, 4.0, 'Co-op — two ships, one screen', '06_coop.png', 0.5),
]
STING = (9, 5.0, 'Sting — generated plate, logo, platforms', '07_available_now.png', 1.5)


def run(args):
    p = subprocess.run(args, capture_output=True, text=True)
    if p.returncode:
        sys.exit(f'ffmpeg failed:\n{" ".join(args[:6])}…\n{p.stderr[-1500:]}')


def slate(shot, seconds, text, dest):
    """A stand-in frame that says what is missing, rather than black."""
    im = Image.new('RGB', (W, H), (14, 16, 20))
    d = ImageDraw.Draw(im)
    d.text((W / 2, H / 2 - 150), f'SHOT {shot}',
           font=ImageFont.truetype(FONT, 150, index=9), anchor='ma',
           fill=(74, 222, 232))
    d.text((W / 2, H / 2 + 40), text,
           font=ImageFont.truetype(FONT, 46, index=4), anchor='ma',
           fill=(225, 228, 232))
    d.text((W / 2, H / 2 + 130), f'{seconds:.1f}s  ·  GAMEPLAY TO BE RECORDED',
           font=ImageFont.truetype(FONT, 34, index=4), anchor='ma',
           fill=(120, 128, 138))
    im.save(dest)


# A card stays up long enough to be read: at least CARD_MIN seconds, and
# with a voice-over until the line has been spoken plus a beat.
CARD_MIN = 2.8
VO_LEAD = 0.25   # the voice starts this long after the card
VO_TAIL = 0.8


def card_hold(vo_secs):
    return max(CARD_MIN, VO_LEAD + vo_secs + VO_TAIL)


def segment(tmp, idx, shot, seconds, desc, card, card_at, clip, hold=CARD_MIN,
            cards=CARDS):
    """One shot, normalised to W x H @60 so concat never re-encodes twice."""
    out = tmp / f'seg{idx:02d}.mp4'
    overlays, inputs = [], []

    if clip and clip.suffix.lower() in ('.png', '.jpg'):
        # A still (the capsule art behind the end card): a slow pan across it.
        inputs += ['-loop', '1', '-t', str(seconds), '-i', str(clip)]
        if W > H:
            base = (f'[0:v]scale=-2:{H},crop={W}:{H}:'
                    f"x='(iw-{W})/2+(t-{seconds / 2:.2f})*30':y=0,"
                    f'fps={FPS},setsar=1[bg]')
        else:
            # Upright: fill the frame; a wide still (the capsule art) centres
            # on its burning ship and drifts, a tall one (the phone's Com
            # Center) drifts down its centre.
            base = (f'[0:v]scale={W}:{H}:force_original_aspect_ratio=increase,'
                    f'crop={W}:{H}:'
                    f"x='max(0,min(iw-{W},iw*{HERO_SHIP_X}-{W / 2}))"
                    f"+(t-{seconds / 2:.2f})*12*gt(iw,{W})':"
                    f"y='(ih-{H})/2+(t-{seconds / 2:.2f})*12*gt(ih,{H})',"
                    f'fps={FPS},setsar=1[bg]')
    elif clip:
        inputs += ['-t', str(seconds), '-i', str(clip)]
        base = (f'[0:v]scale={W}:{H}:force_original_aspect_ratio=increase,'
                f'crop={W}:{H},fps={FPS},setsar=1[bg]')
    else:
        png = tmp / f'slate{idx:02d}.png'
        slate(shot, seconds, desc, png)
        inputs += ['-loop', '1', '-t', str(seconds), '-i', str(png)]
        base = f'[0:v]fps={FPS},setsar=1[bg]'

    if card:
        inputs += ['-loop', '1', '-t', str(seconds), '-i', str(cards / card)]
        # Cards fade at both ends; a hard cut on type reads as a glitch at
        # 60 fps. The end card (the sting) stays up to the last frame.
        if shot == STING[0]:
            hold = seconds - card_at
        a, b = card_at, card_at + hold
        overlays.append(
            f'[1:v]fps={FPS},setsar=1,format=rgba,'
            f"fade=t=in:st={a:.2f}:d=0.25:alpha=1,"
            f"fade=t=out:st={b - 0.25:.2f}:d=0.25:alpha=1[cd];"
            f"[bg][cd]overlay=0:0:enable='between(t,{a:.2f},{b:.2f})'[v]")
    else:
        overlays.append('[bg]null[v]')

    run(['ffmpeg', '-y', *inputs, '-filter_complex', f'{base};{";".join(overlays)}',
         '-map', '[v]', '-an', '-c:v', 'libx264', '-preset', 'medium',
         '-crf', '17', '-pix_fmt', 'yuv420p', '-r', str(FPS), str(out)])
    return out


def seconds_of(path):
    out = subprocess.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration',
                          '-of', 'default=nw=1:nk=1', str(path)],
                         capture_output=True, text=True).stdout.strip()
    return float(out or 0)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-clips', type=pathlib.Path, default=None,
                    help='directory of gameplay clips named 1.*, 2.* …')
    ap.add_argument('-sting', type=pathlib.Path,
                    default=VIDEO / 'sting_v1.webm')
    ap.add_argument('-sting-still', type=pathlib.Path,
                    default=ROOT / 'store/steam/out/library_hero_3840x1240.png',
                    help='used behind the end card when there is no sting clip')
    ap.add_argument('-music', type=pathlib.Path, default=None,
                    help="the game's own theme, laid under the cut and faded out")
    ap.add_argument('-lang', default=None,
                    help='cards from run/trailer/<lang>/cards (make_cards.py '
                         '-lang) and voice-over from run/trailer/<lang>/vo '
                         '(bin/trailer_voice.py); without it, the English '
                         'cards in the repo and no voice')
    ap.add_argument('-out', type=pathlib.Path,
                    default=VIDEO / 'kirian_trailer.mp4')
    ap.add_argument('-portrait', action='store_true',
                    help='1080x1920 for vertical video (TikTok, Shorts, '
                         'Reels): cards from cards_v (make_cards.py '
                         '-portrait), clips cut upright (trailer_cut.py '
                         '-portrait)')
    args = ap.parse_args()
    global W, H
    if args.portrait:
        W, H = 1080, 1920

    if not shutil.which('ffmpeg'):
        sys.exit('ffmpeg not found')
    VIDEO.mkdir(parents=True, exist_ok=True)
    cards = (ROOT / 'run/trailer' / args.lang /
             ('cards_v' if args.portrait else 'cards')) if args.lang else CARDS
    # A language without its own voice (Chinese) speaks another's: `vo_lang`.
    vo_lang = args.lang and json.load(open(
        ROOT / 'store/steam/trailer_i18n.json', encoding='utf-8')).get(args.lang, {}).get('vo_lang', args.lang)
    vo_dir = ROOT / 'run/trailer' / vo_lang / 'vo' if vo_lang else None

    def find(shot):
        if not args.clips:
            return None
        hits = sorted(args.clips.glob(f'{shot}.*'))
        return hits[0] if hits else None

    # The plan: every shot that carries a card stretches to fit its line.
    # Cards are numbered in film order, so the n-th card speaks vo/<n>.wav.
    plan, vo_at, t, n = [], [], 0.0, 0
    for shot, secs, desc, card, at in [*SHOTS, STING]:
        hold = CARD_MIN
        if card:
            wav = vo_dir / f'{n:02d}.wav' if vo_dir else None
            if wav and wav.exists():
                hold = card_hold(seconds_of(wav))
                vo_at.append((t + at + VO_LEAD, wav))
            n += 1
            tail = 1.2 if shot == STING[0] else 0.4
            secs = max(secs, at + hold + tail)
        plan.append((shot, secs, desc, card, at, hold))
        t += secs
    total = t

    tmp = pathlib.Path(tempfile.mkdtemp(prefix='kirian-trailer-'))
    try:
        segs, missing = [], []
        for i, (shot, secs, desc, card, at, hold) in enumerate(plan, 1):
            if shot == STING[0]:
                clip = args.sting if args.sting.exists() else (
                    args.sting_still if args.sting_still.exists() else None)
            else:
                clip = find(shot)
            if not clip:
                missing.append(shot)
            segs.append(segment(tmp, i, shot, secs, desc, card, at, clip,
                                hold, cards))
            print(f'shot {shot}: {secs:.1f}s {clip.name if clip else "SLATE"}',
                  flush=True)

        lst = tmp / 'concat.txt'
        lst.write_text(''.join(f"file '{s}'\n" for s in segs))
        silent = tmp / 'silent.mp4'
        run(['ffmpeg', '-y', '-f', 'concat', '-safe', '0', '-i', str(lst),
             '-c', 'copy', str(silent)])

        # Sound: the theme, ducked under the voice so every line is clear.
        ins, chains, labels = ['-i', str(silent)], [], []
        if args.music:
            # The theme loops in the game too; the trailer outlasts one pass.
            ins += ['-stream_loop', '-1', '-i', str(args.music)]
            chains.append(f'[1:a]atrim=0:{total:.2f},afade=t=in:d=0.3,'
                          f'afade=t=out:st={total - 2.5:.2f}:d=2.5,'
                          f'aresample=48000[mus]')
        for k, (at, wav) in enumerate(vo_at):
            ins += ['-i', str(wav)]
            idx = (2 if args.music else 1) + k
            ms = int(at * 1000)
            chains.append(f'[{idx}:a]aresample=48000,adelay={ms}|{ms},'
                          f'apad=whole_dur={total:.2f}[v{k}]')
            labels.append(f'[v{k}]')
        if labels:
            chains.append(f'{"".join(labels)}amix=inputs={len(labels)}:'
                          f'normalize=0,volume=1.6,asplit=2[vo][key]')
        if args.music and labels:
            chains.append('[mus][key]sidechaincompress=threshold=0.03:ratio=8:'
                          'attack=20:release=400[duck]')
            chains.append('[duck][vo]amix=inputs=2:normalize=0[a]')
        elif args.music:
            chains.append('[mus]anull[a]')
        elif labels:
            chains.append('[vo]anull[a]')
        if chains:
            run(['ffmpeg', '-y', *ins, '-filter_complex', ';'.join(chains),
                 '-map', '0:v', '-map', '[a]', '-c:v', 'copy', '-c:a', 'aac',
                 '-b:a', '192k', '-t', f'{total:.2f}', str(args.out)])
        else:
            shutil.copy(silent, args.out)

        print(f'\n{args.out}  {total:.0f}s  {W}x{H}@{FPS}  '
              f'voice lines: {len(vo_at)}')
        if missing:
            print(f'slates still standing in for shots: '
                  f'{", ".join(str(m) for m in missing)}')
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == '__main__':
    main()
