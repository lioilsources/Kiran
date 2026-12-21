#!/usr/bin/env python3
"""Voice the Steam trailer's narration in each language.

    bin/trailer_voice.py cs en de          # or no languages: all with a voice

Reads store/steam/trailer_i18n.json (`vo`, `voice`, `engine` per language)
and asks the SPARK audio service for each line (KIRIAN_AUDIO_URL, from the
environment or the repo's .env). Czech is Olin's cloned voice
(custom:ol1n-mikes). A language whose `voice` is null has no engine that
speaks it and gets cards only.

One WAV per line lands in run/trailer/<lang>/vo/<nn>.wav. A line already
voiced with the same text and voice is skipped. A take whose length does not
fit the text (a mangled read) is retried with another seed, up to three
times, then kept as <nn>.suspect.wav and the trailer shows the card silently.

The engines are GPU services; run it under the broker:

    sparkctl exec kiran tts 20 low "Kiran trailer voices" -- bin/trailer_voice.py
"""
import hashlib
import json
import os
import subprocess
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
I18N = os.path.join(ROOT, 'store', 'steam', 'trailer_i18n.json')

# Characters a second a normal read covers, per script; see
# bin/tutorial_narrate.py for why a take far off this was not read.
RATE = {'ja': 7.0, 'ko': 7.0, 'zh': 4.5}
DEFAULT_RATE = 14.0
SUSPECT = 2.5
SEEDS = (7, 11, 23)
# TRAILER_SEED=n shifts every seed: a retake of a line that read badly
# (bin/trailer_vo_check.py) after deleting its WAV.
SHIFT = int(os.environ.get('TRAILER_SEED', '0'))


def env(name):
    if name in os.environ:
        return os.environ[name]
    path = os.path.join(ROOT, '.env')
    if os.path.exists(path):
        for line in open(path, encoding='utf-8'):
            line = line.strip()
            if line.startswith(name + '='):
                return line.split('=', 1)[1].strip()
    sys.exit(f'{name} is not set (environment or .env, see .env.example)')


def call(url, payload=None):
    data = None if payload is None else json.dumps(payload).encode()
    req = urllib.request.Request(url, data=data,
                                 headers={'content-type': 'application/json'})
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)


def synth(base, text, lang, voice, engine, seed, out):
    # The cloned voice runs on an engine whose licence the service does not
    # mark commercial (chatterbox-cs); Olin accepted that for his own voice.
    payload = {'text': text, 'language': lang, 'voice': voice, 'engine': engine,
               'commercial_only': not voice.startswith('custom:'),
               'format': 'wav', 'seed': seed}
    jid = call(f'{base}/v1/audio/tts', payload)['job_id']
    for _ in range(600):
        st = call(f'{base}/v1/audio/jobs/{jid}')
        if st.get('status') in ('done', 'completed', 'succeeded'):
            o = st['outputs'][0]
            url = o['url'] if o['url'].startswith('http') else base + o['url']
            with urllib.request.urlopen(url, timeout=120) as r, open(out, 'wb') as f:
                f.write(r.read())
            return
        if st.get('status') in ('failed', 'error', 'cancelled'):
            raise RuntimeError(f'{lang}: {st}')
        time.sleep(1)
    raise TimeoutError(f'{lang}: job {jid} did not finish')


def seconds(path):
    out = subprocess.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration',
                          '-of', 'default=nw=1:nk=1', path],
                         capture_output=True, text=True).stdout.strip()
    return float(out or 0)


def plausible(text, lang, secs):
    expect = max(0.6, len(text) / RATE.get(lang, DEFAULT_RATE))
    return expect / SUSPECT <= secs <= expect * SUSPECT


def main():
    data = json.load(open(I18N, encoding='utf-8'))
    langs = sys.argv[1:] or [k for k, v in data.items()
                             if not k.startswith('_') and v.get('voice')]
    base = env('KIRIAN_AUDIO_URL').rstrip('/')
    ok = failed = 0
    for lang in langs:
        spec = data[lang]
        if not spec.get('voice'):
            print(f'{lang}: no voice, cards only')
            continue
        folder = os.path.join(ROOT, 'run', 'trailer', lang, 'vo')
        os.makedirs(folder, exist_ok=True)
        for i, text in enumerate(spec['vo']):
            out = os.path.join(folder, f'{i:02d}.wav')
            stamp = out + '.sha'
            digest = hashlib.sha256(
                f'{spec["voice"]}|{spec["engine"]}|{text}'.encode()).hexdigest()
            if os.path.exists(out) and os.path.exists(stamp) and open(stamp).read() == digest:
                continue
            try:
                for seed in (x + SHIFT for x in SEEDS):
                    synth(base, text, spec.get('tts_lang', lang), spec['voice'], spec['engine'], seed, out)
                    secs = seconds(out)
                    if plausible(text, spec.get('tts_lang', lang), secs):
                        break
                    print(f'{lang} {i}: seed {seed} gave {secs:.2f}s, retrying',
                          file=sys.stderr)
                else:
                    os.replace(out, out.replace('.wav', '.suspect.wav'))
                    failed += 1
                    print(f'{lang} {i}: SUSPECT {secs:.2f}s  {text}', file=sys.stderr)
                    continue
                open(stamp, 'w').write(digest)
                ok += 1
                print(f'{lang} {i}: {secs:.2f}s  {text}', flush=True)
            except Exception as e:  # one bad line must not cost the rest
                failed += 1
                print(f'{lang} {i}: FAILED {e}', file=sys.stderr)
    print(json.dumps({'voices': {'ok': ok, 'failed': failed}}))
    sys.exit(1 if failed else 0)


if __name__ == '__main__':
    main()
