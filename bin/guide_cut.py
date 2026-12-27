#!/usr/bin/env python3
"""Cut one Field Guide episode from its take and its voices.

    bin/guide_cut.py arms              # landscape, YouTube
    bin/guide_cut.py arms -portrait    # upright, TikTok / Shorts
    bin/guide_cut.py arms -lang japanese   # a dub: <ep>_landscape_japanese.mp4

Reads store/guides/guides.json, the take run/promo/guide_<ep>[_v].mp4 with
its events.json (bin/guide_takes.py) and the voices run/guides/en/<ep>/
(bin/guide_voice.py). Writes run/guides/out/<ep>_{landscape,vertical}.mp4
and a matching .srt (YouTube takes it as captions; the video also has them
burned in, since TikTok viewers mostly watch muted).

The episode runs: a title over the opening seconds of play, then one cut per
item starting just before the take shows it (the moment the ghost starts
drawing a sigil, or a mod loadout goes on), long enough for its lines, then
the outro over the following play and an end card.
"""
import argparse
import json
import math
import pathlib
import subprocess
import tempfile

from PIL import Image, ImageDraw, ImageFont

from guide_i18n import load

ROOT = pathlib.Path(__file__).resolve().parents[1]
FONT = '/System/Library/Fonts/HelveticaNeue.ttc'
BLACK, BOLD = 9, 4
# Helvetica has no CJK. (regular file, index), (black file, index) per language.
_HIRA = '/System/Library/Fonts/ヒラギノ角ゴシック W{}.ttc'
CJK = {'japanese': ((_HIRA.format(6), 0), (_HIRA.format(8), 0)),
       'schinese': (('/System/Library/Fonts/Hiragino Sans GB.ttc', 2),
                    ('/System/Library/Fonts/Hiragino Sans GB.ttc', 2)),
       'tchinese': (('/System/Library/Fonts/STHeiti Medium.ttc', 0),
                    ('/System/Library/Fonts/STHeiti Medium.ttc', 0)),
       # Apple SD Gothic Neo: index 4 SemiBold, 6 Bold (its heaviest).
       'koreana': (('/System/Library/Fonts/AppleSDGothicNeo.ttc', 4),
                   ('/System/Library/Fonts/AppleSDGothicNeo.ttc', 6))}
LANG = 'english'
GAP = 0.25        # silence between two lines
LEAD_IN = 0.35    # a cut starts this long before its item shows
MIN_ITEM = 3.6    # the shortest an item stays on screen
END_CARD = 3.2
MUSIC_VOL = 0.2
ACCENT = (74, 222, 232)
RARITY = {'COMMON': (235, 240, 245), 'RARE': (110, 180, 255),
          'MYTHIC': (255, 190, 70), 'CURSE': (255, 90, 90)}


def font(size, black=False):
    if LANG in CJK:
        path, index = CJK[LANG][1 if black else 0]
        return ImageFont.truetype(path, size, index=index)
    return ImageFont.truetype(FONT, size, index=BLACK if black else BOLD)


def fitted(c, s, size, black, width):
    """The font at `size`, smaller if `s` would not fit in `width`."""
    f = font(size, black)
    while size > 20 and c.text_w(s, f) > width:
        size = int(size * 0.92)
        f = font(size, black)
    return f


def seconds(path):
    out = subprocess.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration',
                          '-of', 'csv=p=0', str(path)], capture_output=True, text=True)
    return float(out.stdout.strip() or 0)


def hexrgb(h):
    h = h.lstrip('#')
    return tuple(int(h[i:i + 2], 16) for i in (0, 2, 4))


class Canvas:
    def __init__(self, w, h):
        self.w, self.h = w, h
        self.im = Image.new('RGBA', (w, h), (0, 0, 0, 0))
        self.d = ImageDraw.Draw(self.im)

    def text_w(self, s, f):
        b = self.d.textbbox((0, 0), s, font=f)
        return b[2] - b[0]

    def save(self, path):
        self.im.save(path)
        return path


def wrap(c, text, f, width):
    if LANG in CJK:  # no spaces between words: break between characters
        lines, cur = [], ''
        for ch in text:
            if cur and c.text_w(cur + ch, f) > width and ch not in '，。、！？：；）」』':
                lines.append(cur)
                cur = ch
            else:
                cur += ch
        return lines + ([cur] if cur else [])
    words, lines, cur = text.split(), [], ''
    for w in words:
        t = (cur + ' ' + w).strip()
        if c.text_w(t, f) <= width or not cur:
            cur = t
        else:
            lines.append(cur)
            cur = w
    if cur:
        lines.append(cur)
    return lines


def diagram(c, x, y, size, dots, landscape, color):
    """The stroke on the 3x3 sigil grid, as the stick draws it. Dot 1 is the
    ship's forward: up when upright, right on a landscape screen."""
    step = size / 3.1
    cx, cy = x + size / 2, y + size / 2

    def at(i):
        gx, gy = i % 3 - 1, i // 3 - 1
        if landscape:  # forward (up) turns to the right
            gx, gy = -gy, gx
        return cx + gx * step, cy + gy * step

    c.d.ellipse([x, y, x + size, y + size], fill=(0, 0, 0, 150),
                outline=(255, 255, 255, 90), width=3)
    for i in range(9):
        px, py = at(i)
        r = size * 0.03
        c.d.ellipse([px - r, py - r, px + r, py + r], fill=(255, 255, 255, 150))
    if not dots:  # a flick: from the centre out, any way
        pts = [at(4), at(1)]
    elif 4 not in dots:
        # Round the rim: quarter turns, half circles and circles are drawn
        # as arcs, the way a thumb rolls the stick, not along the grid.
        ring = [1, 2, 5, 8, 7, 6, 3, 0]
        rad = step * 1.2
        pts = []
        for a, b in zip(dots, dots[1:]):
            ia, ib = ring.index(a), ring.index(b)
            turn = 1 if (ib - ia) % 8 == 1 else -1
            for k in range(13):
                ang = (ia + turn * k / 12) * math.pi / 4  # clockwise from forward
                gx, gy = math.sin(ang), -math.cos(ang)
                if landscape:
                    gx, gy = -gy, gx
                pts.append((cx + gx * rad, cy + gy * rad))
    else:
        pts = [at(i) for i in dots]
    c.d.line(pts, fill=color + (255,), width=max(6, int(size * 0.05)), joint='curve')
    sx, sy = pts[0]
    r = size * 0.055
    c.d.ellipse([sx - r, sy - r, sx + r, sy + r], fill=color + (255,))
    if dots and len(dots) > 9:  # round twice
        f = font(int(size * 0.24), True)
        tw = c.text_w('2×', f)
        c.d.text((cx - tw / 2, cy - size * 0.16), '2×', font=f, fill=color + (255,))
    # arrow head on the last segment
    (ax, ay), (bx, by) = pts[-2], pts[-1]
    ang = math.atan2(by - ay, bx - ax)
    L = size * 0.11
    for da in (2.6, -2.6):
        c.d.line([(bx, by), (bx + L * math.cos(ang + da), by + L * math.sin(ang + da))],
                 fill=color + (255,), width=max(6, int(size * 0.05)))


def item_card(w, h, item, layer_tag, landscape, out):
    c = Canvas(w, h)
    if landscape:
        x, y, name_s, sub_s, dia = 70, 60, 104, 38, 190
    else:
        x, y, name_s, sub_s, dia = 60, 150, 112, 40, 230
    mod = 'seg' in item
    if mod:  # mods have no stroke: the name carries the rarity's colour
        dia = -60
    fn, fs = font(name_s, True), font(int(sub_s * 0.82))
    tag = font(int(sub_s * 0.8), True)
    detail = item['how'] + '  ·  ' + item['what']
    text_w = max(c.text_w(item['name'], fn), c.text_w(detail, fs),
                 c.text_w(layer_tag, tag))
    if not landscape and text_w + dia + 110 > w - 60:
        # Upright there is no room beside the diagram: the detail wraps.
        detail = item['how'] + '\n' + item['what']
        text_w = max(c.text_w(item['name'], fn), c.text_w(item['how'], fs),
                     c.text_w(item['what'], fs), c.text_w(layer_tag, tag))
    pw = text_w + dia + 110
    if not landscape:
        x = (w - pw) // 2
    ph = max(dia + 60 if not mod else 0, 40 + sub_s + name_s + (2 if '\n' in detail else 1) * int(sub_s * 1.1) + 40)
    c.d.rounded_rectangle([x, y, x + pw, y + ph], radius=28, fill=(5, 8, 18, 175))
    tx = x + 36
    c.d.text((tx, y + 24), layer_tag, font=tag, fill=ACCENT + (255,))
    name_col = RARITY.get(item['how_en'].split('·')[-1].strip(), (255, 255, 255)) if mod else (255, 255, 255)
    c.d.text((tx, y + 24 + sub_s), item['name'], font=fn, fill=name_col + (255,))
    c.d.multiline_text((tx, y + 40 + sub_s + name_s), detail, font=fs,
                       spacing=8, fill=(220, 225, 235, 255))
    if not mod:
        diagram(c, x + pw - dia - 30, y + 30, dia, item.get('dots'), landscape, ACCENT)
    return c.save(out)


def subtitle(w, h, who, text, landscape, out):
    c = Canvas(w, h)
    size = 46 if landscape else 50
    f, fn = font(size), font(int(size * 0.8), True)
    # Upright, left of the sigil pad and above TikTok's own caption.
    width = 1300 if landscape else 700
    lines = wrap(c, text, f, width)
    lh = int(size * 1.22)
    bh = lh * len(lines) + int(size * 0.8) + 40
    bw = max(max(c.text_w(l, f) for l in lines), c.text_w(who['name'], fn)) + 70
    x = (w - bw) // 2 if landscape else 40
    y = (h - 70 - bh) if landscape else int(h * 0.835) - bh
    c.d.rounded_rectangle([x, y, x + bw, y + bh], radius=22, fill=(5, 8, 18, 190))
    c.d.text((x + 35, y + 16), who['name'], font=fn, fill=hexrgb(who['color']) + (255,))
    for i, l in enumerate(lines):
        c.d.text((x + 35, y + 16 + int(size * 0.85) + i * lh), l, font=f,
                 fill=(255, 255, 255, 255))
    return c.save(out)


def title_card(w, h, data, ep, landscape, out):
    c = Canvas(w, h)
    c.d.rectangle([0, 0, w, h], fill=(0, 0, 0, 120))
    big = font(150 if landscape else 120, True)
    cy = h * (0.42 if landscape else 0.36)
    room = w - 120
    lines = [(data['series'], font(44, True), ACCENT),
             (data['ui']['episode'].format(n=ep['n']), font(40), (220, 225, 235)),
             (ep['title'], fitted(c, ep['title'], big.size, True, room), (255, 255, 255)),
             (ep['tagline'], fitted(c, ep['tagline'], 64, True, room), ACCENT),
             (ep['layer'], fitted(c, ep['layer'], 36, False, room), (220, 225, 235))]
    y = cy - 200
    for s, f, col in lines:
        tw = c.text_w(s, f)
        c.d.text(((w - tw) / 2, y), s, font=f, fill=col + (255,))
        y += f.size * 1.3
    return c.save(out)


def end_card(w, h, nxt, ui, landscape, out):
    c = Canvas(w, h)
    c.d.rectangle([0, 0, w, h], fill=(0, 0, 0, 170))
    y = h * (0.36 if landscape else 0.32)
    for s, f, col in [('KIRIAN', font(170 if landscape else 150, True), (255, 255, 255)),
                      (ui['on_steam'], font(64, True), ACCENT),
                      (ui['platforms'], font(36), (220, 225, 235)),
                      (ui['next'].format(next=nxt) if nxt else '', font(44, True), (255, 200, 120))]:
        if s:
            tw = c.text_w(s, f)
            c.d.text(((w - tw) / 2, y), s, font=f, fill=col + (255,))
        y += f.size * 1.45
    return c.save(out)


def srt_time(t):
    ms = int(round(t * 1000))
    return f'{ms // 3600000:02d}:{ms // 60000 % 60:02d}:{ms // 1000 % 60:02d},{ms % 1000:03d}'


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('episode')
    ap.add_argument('-portrait', action='store_true')
    ap.add_argument('-lang', default='english')
    # A language no TTS here speaks well (Chinese) keeps the English voices
    # and gets its own subtitles and cards: -lang schinese -voices english.
    ap.add_argument('-voices', default=None)
    args = ap.parse_args()
    global LANG
    LANG = args.lang
    data = load(args.lang)
    ep = data['episodes'][args.episode]
    landscape = not args.portrait
    suf = '' if landscape else '_v'
    w, h = (1920, 1080) if landscape else (1080, 1920)
    take = ROOT / f'run/promo/guide_{args.episode}{suf}.mp4'
    events = json.load(open(ROOT / f'run/promo/guide_{args.episode}{suf}.events.json'))
    voices_lang = args.voices or args.lang
    vo = ROOT / 'run/guides' / ('en' if voices_lang == 'english' else voices_lang) / args.episode
    out_dir = ROOT / 'run/guides/out'
    out_dir.mkdir(parents=True, exist_ok=True)
    tmp = pathlib.Path(tempfile.mkdtemp(prefix=f'guide_{args.episode}_'))
    layer_tag = ep.get('tag', ep['title'])

    # When each item first shows in the take.
    shown = {}
    for e in events.get('sigils', []):
        shown.setdefault(e['kind'], e['frame'] / 30)
    # Mod items are the take's loadouts in order; a second in, the new
    # guns and mods have had time to fill the screen.
    seg_items = [i for i in ep['items'] if 'seg' in i]
    for item, e in zip(seg_items, events.get('mods', [])):
        shown[item['key']] = e['frame'] / 30 + 1.0

    def voiced(prefix, lines):
        out = []
        for i, (who, text) in enumerate(lines):
            p = vo / f'{prefix}_{i:02d}.wav'
            out.append((who, text, p, seconds(p)))
        return out

    # segments: (source start, duration, overlays[(png, t0, t1)], lines[(who,text,wav,t0)])
    segs = []
    intro = voiced('intro', ep.get('intro', []))
    t, placed = 3.2, []  # the title holds alone for a moment
    for who, text, p, d in intro:
        placed.append((who, text, p, t, d))
        t += d + GAP
    title = title_card(w, h, data, ep, landscape, tmp / 'title.png')
    segs.append((0.5, t + 0.3, [(title, 0, 3.4)], placed))

    src_end = 0
    for item in ep['items']:
        key = item['key']
        if key not in shown:
            print(f'{key}: not in the take, skipped')
            continue
        lines = voiced(key, item['lines'])
        t, placed = 0.45, []
        for who, text, p, d in lines:
            placed.append((who, text, p, t, d))
            t += d + GAP
        dur = max(t + 0.45, MIN_ITEM)
        start = max(0, shown[key] - LEAD_IN)
        card = item_card(w, h, item, item.get('tag', layer_tag), landscape, tmp / f'card_{key}.png')
        segs.append((start, dur, [(card, 0, dur)], placed))
        src_end = start + dur

    outro = voiced('outro', ep.get('outro', []))
    t, placed = 0.3, []
    for who, text, p, d in outro:
        placed.append((who, text, p, t, d))
        t += d + GAP
    dur = t + END_CARD
    end = end_card(w, h, ep.get('next'), data['ui'], landscape, tmp / 'end.png')
    take_len = seconds(take)
    segs.append((min(src_end, take_len - dur), dur, [(end, t - 0.2, dur)], placed))

    # Render each segment with its overlays, then join.
    parts, clock, voices, srt = [], 0.0, [], []
    for k, (src, dur, overlays, placed) in enumerate(segs):
        subs = []
        for j, (who, text, p, t0, d) in enumerate(placed):
            png = subtitle(w, h, data['voices'][who], text, landscape, tmp / f's{k}_{j}.png')
            subs.append((png, t0, t0 + d + 0.15))
            voices.append((p, clock + t0))
            srt.append((clock + t0, clock + t0 + d, f'{data["voices"][who]["name"]}: {text}'))
        layers = overlays + subs
        cmd = ['ffmpeg', '-v', 'error', '-y', '-ss', f'{src:.3f}', '-t', f'{dur:.3f}', '-i', str(take)]
        for png, _, _ in layers:
            # Longer than the cut and at its rate: an image stream that ends
            # first leaves the last frames bare.
            cmd += ['-loop', '1', '-framerate', '30', '-t', f'{dur + 1:.3f}', '-i', str(png)]
        fc, last = [], '0:v'
        fc.append(f'[0:v]fps=30,scale={w}:{h},setsar=1[b0]')
        last = 'b0'
        for i, (_, a, b) in enumerate(layers):
            fc.append(f"[{last}][{i + 1}:v]overlay=0:0:enable='between(t,{a:.3f},{b:.3f})'[o{i}]")
            last = f'o{i}'
        part = tmp / f'part{k:02d}.mp4'
        cmd += ['-filter_complex', ';'.join(fc), '-map', f'[{last}]', '-an', '-t', f'{dur:.3f}',
                '-c:v', 'libx264', '-crf', '17', '-preset', 'medium', '-pix_fmt', 'yuv420p',
                '-r', '30', str(part)]
        subprocess.run(cmd, check=True)
        parts.append(part)
        clock += dur

    lst = tmp / 'parts.txt'
    lst.write_text(''.join(f"file '{p}'\n" for p in parts))
    silent = tmp / 'video.mp4'
    subprocess.run(['ffmpeg', '-v', 'error', '-y', '-f', 'concat', '-safe', '0', '-i', str(lst),
                    '-c', 'copy', str(silent)], check=True)

    # Audio: the theme looped under the voices, faded at both ends.
    total = clock
    cmd = ['ffmpeg', '-v', 'error', '-y', '-i', str(silent),
           '-stream_loop', '-1', '-i', str(ROOT / ep['music'])]
    for p, _ in voices:
        cmd += ['-i', str(p)]
    fc = [f'[1:a]volume={MUSIC_VOL},afade=t=in:d=1,afade=t=out:st={total - 2.5:.2f}:d=2.5,'
          f'atrim=0:{total:.3f}[m]']
    mix = ['[m]']
    for i, (_, at) in enumerate(voices):
        ms = int(at * 1000)
        fc.append(f'[{i + 2}:a]aresample=48000,adelay={ms}|{ms},volume=1.6[v{i}]')
        mix.append(f'[v{i}]')
    fc.append(f'{"".join(mix)}amix=inputs={len(mix)}:normalize=0,'
              f'loudnorm=I=-14:TP=-1.5:LRA=11[a]')
    name = f'{args.episode}_{"landscape" if landscape else "vertical"}'
    if args.lang != 'english':
        name += '_' + args.lang
    out = out_dir / f'{name}.mp4'
    cmd += ['-filter_complex', ';'.join(fc), '-map', '0:v', '-map', '[a]',
            '-c:v', 'copy', '-c:a', 'aac', '-b:a', '192k', '-ar', '48000',
            '-t', f'{total:.3f}', '-movflags', '+faststart', str(out)]
    subprocess.run(cmd, check=True)
    (out_dir / f'{name}.srt').write_text(''.join(
        f'{i + 1}\n{srt_time(a)} --> {srt_time(b)}\n{s}\n\n' for i, (a, b, s) in enumerate(srt)))
    print(f'{out}  {total:.1f}s')


if __name__ == '__main__':
    main()
