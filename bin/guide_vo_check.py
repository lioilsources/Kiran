#!/usr/bin/env python3
"""Listen to a Field Guide dub with Whisper and flag bad takes.

    .venv/bin/python bin/guide_vo_check.py japanese [spanish …] [-delete]

The same check as bin/trailer_vo_check.py, over every line of every episode
in run/guides/<lang>/. With -delete a bad take loses its WAV and stamp, so
TRAILER_SEED=<n> bin/guide_voice.py -lang <lang> voices it again with other
seeds. Writes run/guides/<lang>/vo_check.json.
"""
import difflib
import json
import os
import re
import sys

import mlx_whisper

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from guide_i18n import load  # noqa: E402
from guide_voice import lines_of, vo_dir  # noqa: E402
from trailer_vo_check import MODEL, norm  # noqa: E402

THRESHOLD = 0.7
# Whisper writes Mandarin in simplified characters unless told otherwise.
PROMPT = {'tchinese': '以下是繁體中文的句子。', 'schinese': '以下是简体中文的句子。'}


def comparable(text, lang):
    """In Japanese and Chinese lines the game's terms stay in Latin script
    and Whisper writes them back in katakana or characters, so only the
    native part of each side is compared."""
    if lang == 'japanese':
        text = re.sub(r'[A-Za-z+]+|[\u30a0-\u30ff]+', '', text)
    elif lang in ('schinese', 'tchinese'):
        text = re.sub(r'[A-Za-z+]+', '', text)
    return norm(text)


def main():
    args = [a for a in sys.argv[1:] if a != '-delete']
    delete = '-delete' in sys.argv
    total_bad = {}
    for lang in args:
        data = load(lang)
        report, bad = {}, []
        for name, ep in data['episodes'].items():
            folder = vo_dir(lang, name)
            for stem, _, text in lines_of(ep):
                wav = os.path.join(folder, stem + '.wav')
                if not os.path.exists(wav):
                    continue
                heard = mlx_whisper.transcribe(
                    wav, path_or_hf_repo=MODEL, language=data['tts_lang'],
                    initial_prompt=PROMPT.get(lang),
                    condition_on_previous_text=False)['text'].strip()
                score = difflib.SequenceMatcher(None, comparable(text, lang),
                                                comparable(heard, lang)).ratio()
                report[f'{name}/{stem}'] = {'text': text, 'heard': heard, 'score': round(score, 3)}
                if score < THRESHOLD:
                    bad.append(f'{name}/{stem}')
                    print(f'{lang} {name}/{stem} {score:.2f}  {heard}  <-- BAD', flush=True)
                    if delete:
                        for p in (wav, wav + '.sha'):
                            if os.path.exists(p):
                                os.remove(p)
        out = os.path.join(os.path.dirname(vo_dir(lang, 'x')), 'vo_check.json')
        with open(out, 'w', encoding='utf-8') as f:
            json.dump(report, f, ensure_ascii=False, indent=1)
        print(f'{lang}: {len(report)} lines, {len(bad)} bad', flush=True)
        total_bad[lang] = bad
    print(json.dumps({'bad': {k: len(v) for k, v in total_bad.items()}}))


if __name__ == '__main__':
    main()
