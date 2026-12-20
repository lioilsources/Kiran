#!/usr/bin/env python3
"""Voice the Field Guide commentators for one or more episodes.

    bin/guide_voice.py arms [wing …]

Reads store/guides/guides.json and asks the SPARK audio service
(KIRIAN_AUDIO_URL in the environment) for every line, in the speaker's voice.
One WAV per line: run/guides/en/<episode>/<section>_<nn>.wav, where section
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
from trailer_voice import SEEDS, env, plausible, seconds, synth  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
GUIDES = os.path.join(ROOT, 'store', 'guides', 'guides.json')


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
    data = json.load(open(GUIDES, encoding='utf-8'))
    names = sys.argv[1:] or list(data['episodes'])
    base = env('KIRIAN_AUDIO_URL').rstrip('/')
    ok = failed = 0
    for name in names:
        ep = data['episodes'][name]
        folder = os.path.join(ROOT, 'run', 'guides', 'en', name)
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
                    synth(base, text, 'en', v['voice'], v['engine'], seed, out)
                    secs = seconds(out)
                    if plausible(text, 'en', secs):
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
