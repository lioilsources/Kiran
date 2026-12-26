#!/usr/bin/env python3
"""Voice JAX and MIRA's lesson lines as the game says them (Prompts/40 §3.11).

    bin/guide_game_voice.py --lines [en …]    # list them, nothing is voiced
    bin/guide_game_voice.py [en ja es fr it pt]
    bin/guide_game_voice.py --check [en …]    # Whisper listens, bad takes listed
    bin/guide_game_voice.py --size [en …]     # Opus 32 kb/s mono, measured
    bin/guide_game_voice.py --bake [en …]     # …and into the game's assets

The text is the ARB files', the speaker is GuideLine's in campaign_lesson.dart
and the voices are the Field Guide's (store/guides). A line that names a
button is voiced once for each button it can name: pad, left-handed pad and
keyboard. WAVs go to run/guide_game/<code>/<key>[_<variant>].wav; one already
voiced with the same text and voice is skipped. Run it under the broker:

    sparkctl exec kiran tts 30 10 "Kirian lesson voices" -- bin/guide_game_voice.py en
"""
import hashlib
import json
import pathlib
import re
import shutil
import subprocess
import sys

from guide_i18n import ROOT, load
from trailer_voice import SEEDS, SHIFT, env, plausible, seconds, synth

ARB = ROOT / 'tyrian_mobile/lib/l10n'
LESSON = ROOT / 'tyrian_mobile/lib/systems/training/campaign_lesson.dart'
OUT = ROOT / 'run/guide_game'
LANGS = {'en': 'english', 'ja': 'japanese', 'es': 'spanish', 'fr': 'french',
         'it': 'italian', 'pt': 'brazilian'}

LAYERS = [{'button': b} for b in ('LB', 'RB', 'Shift', 'Ctrl')]
# What {button} can be, line by line; GuideButtons in guide_cast.dart decides.
SLOTS = {
    'guideDrawHeld': LAYERS,
    'guideGoLayer': [{'button': b} for b in ('LB', 'RB', 'Shift')],
    'guideArmsJax': [{'button': b} for b in ('LB', 'RB', 'Shift')],
    'guideWingJax': [{'button': b} for b in ('RB', 'LB', 'Ctrl')],
    'guideGoPing': [{'button': b} for b in ('RB', 'LB', 'Ctrl')],
    'guideOverstreamJax': [{'button': b} for b in ('LT', 'RT')],
    'guideFocusJax': [{'button': b} for b in ('A', 'Alt')],
    'guideBreakMira': [{'button': b} for b in ('B', 'F')],
    'guideMegaJax': [{'button': b} for b in ('LB + RB', 'Shift + Ctrl')],
    'guideDuelDraw': [{'button': b} for b in ('RT', 'LT')],
    'guideFirstSMira': [{'arms': 'LB', 'wing': 'RB'}, {'arms': 'RB', 'wing': 'LB'},
                        {'arms': 'Shift', 'wing': 'Ctrl'}],
    'guideHit': [{'count': '1'}, {'count': '2'}],
}


def speakers():
    enum = LESSON.read_text().split('enum GuideLine', 1)[1].split('final GuideSpeaker', 1)[0]
    who = {f'guide{n[0].upper()}{n[1:]}': s
           for n, s in re.findall(r'(\w+)\(GuideSpeaker\.(\w+)\)', enum)}
    who['guideDrawHop'] = who.pop('guideDrawFlick')
    return who


def lines(code):
    """(file stem, speaker, text) of every line of the lessons."""
    arb = json.loads((ARB / f'app_{code}.arb').read_text(encoding='utf-8'))
    who = speakers()
    for key, text in arb.items():
        if not key.startswith('guide'):
            continue
        if key.endswith('Jax') or key.endswith('Mira'):
            speaker = 'jax' if key.endswith('Jax') else 'mira'
        else:
            speaker = who.get(key) or who.get(key.removesuffix('Keys')) or (
                'jax' if 'Jax' in key else 'mira' if 'Mira' in key else None)
        if speaker is None:
            sys.exit(f'{key}: nobody says it')
        fills = SLOTS.get(key, [{}])
        if '{' in text and fills == [{}]:
            sys.exit(f'{key}: a slot this script does not know')
        for fill in fills:
            t = text
            for slot, value in fill.items():
                # "LB" is read letter by letter, "+" as a pause.
                spoken = ' '.join(value) if value in ('LB', 'RB', 'LT', 'RT') else \
                    value.replace('LB + RB', 'L B, R B').replace(' + ', ', ')
                t = t.replace('{%s}' % slot, spoken)
            stem = '_'.join([key] + [re.sub(r'\W+', '', v).lower() for v in fill.values()])
            yield stem, speaker, t


def voice(code):
    data = load(LANGS[code])
    base = env('KIRIAN_AUDIO_URL').rstrip('/')
    folder = OUT / code
    folder.mkdir(parents=True, exist_ok=True)
    ok = failed = 0
    for stem, who, text in lines(code):
        v = data['voices'][who]
        out, stamp = folder / f'{stem}.wav', folder / f'{stem}.sha'
        digest = hashlib.sha256(f'{v["voice"]}|{v["engine"]}|{text}'.encode()).hexdigest()
        if out.exists() and stamp.exists() and stamp.read_text() == digest:
            continue
        try:
            for seed in (x + SHIFT for x in SEEDS):
                synth(base, text, data['tts_lang'], v['voice'], v['engine'], seed, str(out))
                secs = seconds(str(out))
                if plausible(text, data['tts_lang'], secs):
                    stamp.write_text(digest)
                    ok += 1
                    break
            else:
                failed += 1
                print(f'{code} {stem}: SUSPECT {secs:.2f}s  {text}', file=sys.stderr)
        except Exception as e:  # one bad line must not cost the rest
            failed += 1
            print(f'{code} {stem}: FAILED {e}', file=sys.stderr)
    print(json.dumps({'voices': {'ok': ok, 'failed': failed}}), flush=True)
    return failed


def size(code):
    total = secs = n = 0
    folder = OUT / code / 'opus'
    folder.mkdir(parents=True, exist_ok=True)
    for wav in sorted((OUT / code).glob('*.wav')):
        out = folder / f'{wav.stem}.ogg'
        subprocess.run(['ffmpeg', '-v', 'error', '-y', '-i', wav, '-ac', '1', '-c:a',
                        'libopus', '-b:a', '32k', out], check=True)
        total += out.stat().st_size
        secs += seconds(str(wav))
        n += 1
    print(f'{code}: {n} files, {secs:.0f} s, {total / 1e6:.2f} MB')


def check(code):
    """What Whisper hears against the text. mlx-whisper in the running Python
    (see bin/trailer_vo_check.py); delete a bad WAV and voice it again."""
    import difflib
    import mlx_whisper
    from trailer_vo_check import MODEL, norm
    bad = 0
    for stem, _, text in lines(code):
        heard = mlx_whisper.transcribe(
            str(OUT / code / f'{stem}.wav'), path_or_hf_repo=MODEL,
            language=code, condition_on_previous_text=False)['text'].strip()
        score = difflib.SequenceMatcher(None, norm(text), norm(heard)).ratio()
        if score < 0.75:
            bad += 1
            print(f'{code} {stem} {score:.2f}\t{text}\t{heard}', flush=True)
    print(f'{code}: {bad} to listen to', flush=True)


def bake(code):
    """Exactly the lines of today: a renamed key leaves nothing behind."""
    size(code)
    to = ROOT / 'tyrian_mobile/assets/voice' / code
    shutil.rmtree(to, ignore_errors=True)
    to.mkdir(parents=True)
    for stem, _, _ in lines(code):
        shutil.copy(OUT / code / 'opus' / f'{stem}.ogg', to)


def main():
    args = sys.argv[1:]
    mode = args.pop(0) if args and args[0].startswith('--') else ''
    failed = 0
    for code in args or LANGS:
        if mode == '--lines':
            for stem, who, text in lines(code):
                print(f'{stem}\t{who}\t{text}')
        elif mode == '--size':
            size(code)
        elif mode == '--check':
            check(code)
        elif mode == '--bake':
            bake(code)
        else:
            failed += voice(code)
    sys.exit(1 if failed else 0)


if __name__ == '__main__':
    main()
