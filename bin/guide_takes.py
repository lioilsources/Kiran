#!/usr/bin/env python3
"""Film the takes of Field Guide episodes (store/guides/guides.json).

    bin/guide_takes.py arms [wing …]            # landscape
    PORTRAIT=1 bin/guide_takes.py arms          # upright, as guide_<ep>_v

Each episode's `take` names a PromoDirector scenario and its dart-defines;
bin/promo_run.sh films it to run/promo/guide_<ep>[_v].mp4 + .events.json.
Takes run minutes each: start it with nohup.
"""
import json
import os
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parents[1]
data = json.load(open(ROOT / 'store/guides/guides.json', encoding='utf-8'))
suf = '_v' if os.environ.get('PORTRAIT') else ''
for name in sys.argv[1:] or list(data['episodes']):
    take = data['episodes'][name]['take']
    defines = [f'--dart-define={k}={v}' for k, v in take['defines'].items()]
    subprocess.run([str(ROOT / 'bin/promo_run.sh'), f'guide_{name}{suf}', take['scenario'], *defines])
