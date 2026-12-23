#!/usr/bin/env python3
"""Listen to the trailer's voice-over with Whisper and flag bad takes.

    .venv/bin/python bin/trailer_vo_check.py [lang ...]

TTS engines clip line ends and swallow words while the take still has a
plausible length, so length alone does not catch them. Each
run/trailer/<lang>/vo/<nn>.wav is transcribed (mlx-whisper, Apple silicon;
`pip install mlx-whisper` into the repo's .venv) and compared with its line
in store/steam/trailer_i18n.json. Takes under THRESHOLD similarity are
listed; delete them and re-run bin/trailer_voice.py to voice them again.
Writes run/trailer/vo_check.json.
"""
import difflib
import json
import pathlib
import re
import sys
import unicodedata

import mlx_whisper

ROOT = pathlib.Path(__file__).resolve().parents[1]
I18N = ROOT / 'store/steam/trailer_i18n.json'
MODEL = 'mlx-community/whisper-large-v3-turbo'
THRESHOLD = 0.75


def norm(text):
    text = unicodedata.normalize('NFKC', text).lower()
    return re.sub(r'[\W_]+', '', text)


def main():
    data = json.loads(I18N.read_text(encoding='utf-8'))
    langs = sys.argv[1:] or [k for k, v in data.items()
                             if not k.startswith('_') and v.get('voice')]
    report, bad = {}, []
    for lang in langs:
        for i, text in enumerate(data[lang]['vo']):
            wav = ROOT / 'run/trailer' / lang / 'vo' / f'{i:02d}.wav'
            if not wav.exists():
                continue
            heard = mlx_whisper.transcribe(
                str(wav), path_or_hf_repo=MODEL,
                language=data[lang].get('tts_lang', lang),
                condition_on_previous_text=False)['text'].strip()
            score = difflib.SequenceMatcher(None, norm(text), norm(heard)).ratio()
            report[f'{lang}/{i:02d}'] = {'text': text, 'heard': heard,
                                         'score': round(score, 3)}
            flag = '' if score >= THRESHOLD else '  <-- BAD'
            if flag:
                bad.append(f'{lang}/{i:02d}')
            print(f'{lang} {i} {score:.2f}  {heard}{flag}', flush=True)
    (ROOT / 'run/trailer/vo_check.json').write_text(
        json.dumps(report, ensure_ascii=False, indent=1), encoding='utf-8')
    print(json.dumps({'bad': bad}))


if __name__ == '__main__':
    main()
