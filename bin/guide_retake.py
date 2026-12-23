#!/usr/bin/env python3
"""Retake the Field Guide lines Whisper flagged, keeping the clearest take.

    .venv/bin/python bin/guide_retake.py japanese [french …]

For every line under the threshold in run/guides/<lang>/vo_check.json
(bin/guide_vo_check.py), voice TAKES more seeds, transcribe each and keep
whichever Whisper understands best, the current take included. Needs the
SPARK audio service, so run it under `sparkctl exec … tts`.
"""
import difflib
import hashlib
import json
import os
import shutil
import sys

import mlx_whisper

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from guide_i18n import load  # noqa: E402
from guide_vo_check import PROMPT, THRESHOLD, comparable  # noqa: E402
from guide_voice import lines_of, vo_dir  # noqa: E402
from trailer_vo_check import MODEL  # noqa: E402
from trailer_voice import env, synth  # noqa: E402

SEEDS = (101, 211, 307, 401, 503, 601)


def main():
    base = env('KIRIAN_AUDIO_URL').rstrip('/')
    for lang in sys.argv[1:]:
        data = load(lang)
        root = os.path.dirname(vo_dir(lang, 'x'))
        report = json.load(open(os.path.join(root, 'vo_check.json'), encoding='utf-8'))

        def score(path, text):
            heard = mlx_whisper.transcribe(
                path, path_or_hf_repo=MODEL, language=data['tts_lang'],
                initial_prompt=PROMPT.get(lang), condition_on_previous_text=False)['text']
            return difflib.SequenceMatcher(None, comparable(text, lang),
                                           comparable(heard, lang)).ratio()

        fixed = left = 0
        for name, ep in data['episodes'].items():
            for stem, who, text in lines_of(ep):
                key = f'{name}/{stem}'
                if report.get(key, {}).get('score', 0) >= THRESHOLD:
                    continue
                v = data['voices'][who]
                wav = os.path.join(vo_dir(lang, name), stem + '.wav')
                best = score(wav, text) if os.path.exists(wav) else -1
                for seed in SEEDS:
                    if best >= 0.9:
                        break
                    trial = wav + f'.{seed}.wav'
                    try:
                        synth(base, text, data['tts_lang'], v['voice'], v['engine'], seed, trial)
                    except Exception as e:  # one bad seed must not cost the line
                        print(f'{lang} {key} seed {seed}: {e}', file=sys.stderr)
                        continue
                    s = score(trial, text)
                    if s > best:
                        best = s
                        shutil.move(trial, wav)
                    elif os.path.exists(trial):
                        os.remove(trial)
                digest = hashlib.sha256(f'{v["voice"]}|{v["engine"]}|{text}'.encode()).hexdigest()
                open(wav + '.sha', 'w').write(digest)
                report[key] = dict(report.get(key, {}), score=round(best, 3))
                ok = best >= THRESHOLD
                fixed += ok
                left += not ok
                print(f'{lang} {key}: {best:.2f}{"" if ok else "  still bad"}  {text}', flush=True)
        with open(os.path.join(root, 'vo_check.json'), 'w', encoding='utf-8') as f:
            json.dump(report, f, ensure_ascii=False, indent=1)
        print(f'{lang}: {fixed} fixed, {left} still bad', flush=True)


if __name__ == '__main__':
    main()
