#!/usr/bin/env python3
"""Voice the Field Guide commentators for one or more episodes.

    bin/guide_voice.py arms [wing …]
    bin/guide_voice.py -lang japanese [arms …]   # a dub (store/guides/i18n/)

Reads store/guides/guides.json and asks the SPARK audio service
(KIRIAN_AUDIO_URL in the environment) for every line, in the speaker's voice.
One WAV per line: run/guides/<en|lang>/<episode>/<section>_<nn>.wav, where section
is `intro`, `outro` or the item's key. A line already voiced with the same
text and voice is skipped; a take whose length does not fit the text is
retried with another seed (bin/trailer_voice.py).

Run it under the broker:

    sparkctl exec kiran tts 20 low "Kiran guide voices" -- bin/guide_voice.py arms
"""
import hashlib
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from guide_i18n import load  # noqa: E402
from trailer_voice import SEEDS, env, plausible, seconds, synth  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def vo_dir(lang, episode):
    return os.path.join(ROOT, 'run', 'guides', lang if lang and lang != 'english' else 'en', episode)


def lines_of(ep):
    """(file stem, speaker, text) for every line of an episode, in order."""
    for i, (who, text) in enumerate(ep.get('intro', [])):
        yield f'intro_{i:02d}', who, text
    for item in ep['items']:
        for i, (who, text) in enumerate(item['lines']):
            yield f'{item["key"]}_{i:02d}', who, text
    for i, (who, text) in enumerate(ep.get('outro', [])):
        yield f'outro_{i:02d}', who, text


def main():
    args = sys.argv[1:]
    lang = None
    if args[:1] == ['-lang']:
        lang, args = args[1], args[2:]
    data = load(lang)
    tts = data['tts_lang']
    names = args or list(data['episodes'])
    base = env('KIRIAN_AUDIO_URL').rstrip('/')
    ok = failed = 0
    for name in names:
        ep = data['episodes'][name]
        folder = vo_dir(lang, name)
        os.makedirs(folder, exist_ok=True)
        for stem, who, text in lines_of(ep):
            v = data['voices'][who]
            out = os.path.join(folder, stem + '.wav')
            stamp = out + '.sha'
            digest = hashlib.sha256(f'{v["voice"]}|{v["engine"]}|{text}'.encode()).hexdigest()
            if os.path.exists(stamp) and open(stamp).read() == digest:
                continue
            try:
                for seed in SEEDS:
                    synth(base, text, tts, v['voice'], v['engine'], seed, out)
                    secs = seconds(out)
                    if plausible(text, tts, secs):
                        break
                else:
                    failed += 1
                    print(f'{name} {stem}: SUSPECT {secs:.2f}s  {text}', file=sys.stderr)
                    continue
                open(stamp, 'w').write(digest)
                ok += 1
                print(f'{name} {stem}: {secs:.2f}s  {text}', flush=True)
            except Exception as e:  # one bad line must not cost the rest
                failed += 1
                print(f'{name} {stem}: FAILED {e}', file=sys.stderr)
    print(json.dumps({'voices': {'ok': ok, 'failed': failed}}))
    sys.exit(1 if failed else 0)


if __name__ == '__main__':
    main()
