"""Renders the trailer's title cards as 1920x1080 RGBA overlays.

    python3 store/steam/make_cards.py
    python3 store/steam/make_cards.py -lang cs -portrait   # 1080x1920, cards_v

Output: store/steam/cards/<nn>_<slug>.png

Transparent, so each card composites over the gameplay clip it belongs to
rather than cutting to black — the film keeps moving underneath the text. Each
card carries its own scrim, sized to the type, because a full-frame dim would
flatten the footage the card is supposed to be selling.

Type matches the capsules (Helvetica Neue Condensed Black, cyan accent) so the
trailer and the store page read as one thing.
"""
import argparse
import json
import pathlib

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = pathlib.Path(__file__).resolve().parents[2]
OUT = ROOT / 'store/steam/cards'

W, H = 1920, 1080
FONT = '/System/Library/Fonts/HelveticaNeue.ttc'
FACE_BLACK, FACE_BOLD = 9, 4
CYAN = (74, 222, 232)
# Japanese has no glyphs in Helvetica Neue: Hiragino Sans, heaviest weights.
JA_BLACK = '/System/Library/Fonts/ヒラギノ角ゴシック W9.ttc'
JA_BOLD = '/System/Library/Fonts/ヒラギノ角ゴシック W6.ttc'
KO = '/System/Library/Fonts/AppleSDGothicNeo.ttc'
# Chinese: the same faces the Field Guide uses (bin/guide_cut.py).
ZH = {'zh_CN': ('/System/Library/Fonts/Hiragino Sans GB.ttc', 2),
      'zh_TW': ('/System/Library/Fonts/STHeiti Medium.ttc', 0)}
MAX_W = 1700  # widest a line may run before it is set smaller
# Where a card's block centres, as a fraction of the height. Upright, a
# little above the middle: TikTok and Shorts lay captions over the bottom.
TOP_AT = 0.5
# The end card's centre. Upright, above the ship of the art behind it.
END_AT = 0.5
I18N = ROOT / 'store/steam/trailer_i18n.json'


def font(size, black, lang=None):
    if lang == 'ja':
        return ImageFont.truetype(JA_BLACK if black else JA_BOLD, size)
    if lang == 'ko':
        # Apple SD Gothic Neo: index 6 Bold (its heaviest), 4 SemiBold.
        return ImageFont.truetype(KO, size, index=6 if black else 4)
    if lang in ZH:
        path, index = ZH[lang]
        return ImageFont.truetype(path, size, index=index)
    return ImageFont.truetype(FONT, size, index=FACE_BLACK if black else FACE_BOLD)


def fitted(text, size, black, lang):
    """The font at `size`, or smaller until the line fits MAX_W."""
    probe = ImageDraw.Draw(Image.new('L', (1, 1)))
    while True:
        f = font(size, black, lang)
        if probe.textbbox((0, 0), text, font=f)[2] <= MAX_W or size <= 40:
            return f, size
        size -= 4

# (slug, main line, accent line or None) — order matches trailer-script.md.
CARDS = [
    ('die_keep_everything', 'DIE. KEEP EVERYTHING.', None),
    ('progress_permanent', 'PROGRESS IS PERMANENT', 'ONLY YOUR HULL RESETS'),
    ('power_is_finite', 'POWER IS FINITE', 'EVERY LOADOUT IS A TRADE'),
    ('campaign', '20 NODES. 4 BOSSES', 'EACH BUILT ON THE LAST'),
    ('skins', '24 VISUAL STYLES', 'ALL INCLUDED'),
    ('coop', 'LOCAL TWO-PLAYER CO-OP', None),
]
# The end card is not one of these: it is the only place the game's name
# appears in the whole film, so it gets the wordmark lockup rather than a
# line of copy. See end_card().
END = ('07_available_now', 'KIRIAN', 'AVAILABLE NOW ON STEAM',
       'WINDOWS  ·  MACOS  ·  LINUX  ·  STEAM DECK')


def lines_of(text, size, black, lang):
    """`text` as one line, or two when one would have to be set much smaller
    (a vertical frame is narrow): [(line, font)], size."""
    f, got = fitted(text, size, black, lang)
    words = text.split(' ')
    if got >= size * 0.8 or len(words) < 2:
        return [(text, f)], got
    # Break after a full stop if there is one, else where the halves balance.
    stops = [k for k in range(1, len(words)) if words[k - 1][-1] in '.,!?']
    best = stops[0] if stops else min(range(1, len(words)), key=lambda k: abs(
        len(' '.join(words[:k])) - len(' '.join(words[k:]))))
    parts = [' '.join(words[:best]), ' '.join(words[best:])]
    got = min(fitted(p, size, black, lang)[1] for p in parts)
    f = font(got, black, lang)
    return [(p, f) for p in parts], got


def card(main, accent, lang=None):
    im = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    mains, main_size = lines_of(main, 132 if len(main) <= 22 else 108, True, lang)
    accs, accent_size = lines_of(accent, 52, False, lang) if accent else ([], 0)

    measure = ImageDraw.Draw(im)
    widest = max(measure.textbbox((0, 0), t, font=f)[2] for t, f in mains + accs)

    main_lead, acc_lead = int(main_size * 1.08), int(accent_size * 1.25)
    block_h = main_lead * len(mains) + (28 + acc_lead * len(accs) if accs else 0)
    top = int(H * TOP_AT - block_h / 2)

    # Scrim: a soft dark band only as wide as it needs to be. Blurred edges so
    # it reads as shading rather than as a rectangle laid on the picture.
    pad_x, pad_y = 90 if W > H else 60, 70
    band = Image.new('L', (W, H), 0)
    ImageDraw.Draw(band).rounded_rectangle(
        (max(0, W / 2 - widest / 2 - pad_x), top - pad_y,
         min(W, W / 2 + widest / 2 + pad_x), top + block_h + pad_y),
        radius=40, fill=150)
    band = band.filter(ImageFilter.GaussianBlur(55))
    im.alpha_composite(Image.merge('RGBA', (
        Image.new('L', (W, H), 0), Image.new('L', (W, H), 0),
        Image.new('L', (W, H), 0), band)))

    d = ImageDraw.Draw(im)
    y = top
    for text, f in mains:
        d.text((W / 2 + 4, y + 4), text, font=f, anchor='ma', fill=(0, 0, 0, 190))
        d.text((W / 2, y), text, font=f, anchor='ma', fill=(255, 255, 255, 255))
        y += main_lead
    y += 28 - (main_lead - main_size)
    for text, f in accs:
        d.text((W / 2 + 3, y + 3), text, font=f, anchor='ma', fill=(0, 0, 0, 190))
        d.text((W / 2, y), text, font=f, anchor='ma', fill=CYAN + (255,))
        y += acc_lead
    return im


def end_card(word, line2, line3, lang=None):
    """Wordmark lockup for the last five seconds — the only time the game is
    named on screen, so it is set at the size the capsules use rather than as
    another line of body copy."""
    im = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    f_word = ImageFont.truetype(FONT, 210, index=FACE_BLACK)
    f_two = fitted(line2, 66, True, lang)[0]
    f_three = fitted(line3, 40, False, None)[0]

    measure = ImageDraw.Draw(im)
    widest = max(measure.textbbox((0, 0), t, font=f)[2]
                 for t, f in ((word, f_word), (line2, f_two), (line3, f_three)))
    top = int(H * END_AT - (210 + 40 + 66 + 34 + 40) / 2)

    band = Image.new('L', (W, H), 0)
    ImageDraw.Draw(band).rounded_rectangle(
        (W / 2 - widest / 2 - 120, top - 90,
         W / 2 + widest / 2 + 120, top + 400),
        radius=48, fill=165)
    band = band.filter(ImageFilter.GaussianBlur(70))
    z = Image.new('L', (W, H), 0)
    im.alpha_composite(Image.merge('RGBA', (z, z, z, band)))

    d = ImageDraw.Draw(im)
    for text, font, y, fill in (
            (word, f_word, top, (255, 255, 255, 255)),
            (line2, f_two, top + 250, CYAN + (255,)),
            (line3, f_three, top + 350, (206, 212, 220, 255))):
        d.text((W / 2 + 4, y + 4), text, font=font, anchor='ma', fill=(0, 0, 0, 200))
        d.text((W / 2, y), text, font=font, anchor='ma', fill=fill)
    return im


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-lang', default=None,
                    help='a language of trailer_i18n.json; output goes to '
                         'run/trailer/<lang>/cards instead of the repo')
    ap.add_argument('-portrait', action='store_true',
                    help='1080x1920 for vertical video, into cards_v')
    args = ap.parse_args()
    if args.portrait:
        global W, H, MAX_W, TOP_AT, END_AT
        W, H, MAX_W, TOP_AT, END_AT = 1080, 1920, 940, 0.42, 0.2
    cards, end, out = CARDS, END, OUT
    if args.lang:
        spec = json.load(open(I18N, encoding='utf-8'))[args.lang]
        cards = [(slug, m, a) for (slug, _, _), (m, a) in zip(CARDS, spec['cards'])]
        end = (END[0], END[1], spec['end'][0], spec['end'][1])
        out = ROOT / 'run/trailer' / args.lang / ('cards_v' if args.portrait else 'cards')
    out.mkdir(parents=True, exist_ok=True)
    for i, (slug, m, a) in enumerate(cards, 1):
        dest = out / f'{i:02d}_{slug}.png'
        card(m, a, args.lang).save(dest)
        print(dest.name)
    slug, w, l2, l3 = end
    dest = out / f'{slug}.png'
    end_card(w, l2, l3, args.lang).save(dest)
    print(dest.name)


if __name__ == '__main__':
    main()
