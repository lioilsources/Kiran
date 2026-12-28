"""The Field Guide in one language: guides.json with a translation laid over it.

    from guide_i18n import load
    data = load('japanese')     # or 'english' / None for the original

See store/guides/i18n/README.md for the overlay format.
"""
import copy
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parents[1]
GUIDES = ROOT / 'store/guides/guides.json'
I18N = ROOT / 'store/guides/i18n'

UI = {'episode': 'EPISODE {n}', 'on_steam': 'ON STEAM NOW',
      'platforms': 'PC  ·  MAC  ·  LINUX  ·  STEAM DECK', 'next': 'NEXT: {next}'}
EP_FIELDS = ('title', 'tagline', 'tag', 'layer', 'next')
ITEM_FIELDS = ('how', 'what', 'tag')


def _texts(lines, texts, where):
    if texts is None:
        return lines
    if len(texts) != len(lines):
        raise ValueError(f'{where}: {len(texts)} lines, English has {len(lines)}')
    return [[who, t] for (who, _), t in zip(lines, texts)]


def load(lang=None):
    data = json.load(open(GUIDES, encoding='utf-8'))
    data['ui'] = dict(UI)
    data['tts_lang'] = 'en'
    data['lang'] = 'english'
    for ep in data['episodes'].values():
        for item in ep['items']:
            item['how_en'] = item['how']
    if not lang or lang == 'english':
        return data
    tr = json.load(open(I18N / f'{lang}.json', encoding='utf-8'))
    data['lang'] = lang
    data['tts_lang'] = tr['tts_lang']
    data['series'] = tr.get('series', data['series'])
    data['ui'].update(tr.get('ui', {}))
    voices = copy.deepcopy(data['voices'])
    for who, v in tr.get('voices', {}).items():
        voices[who].update(v)
    data['voices'] = voices
    for key, ep in data['episodes'].items():
        t = tr.get('episodes', {}).get(key)
        if not t:
            continue
        for f in EP_FIELDS:
            if f in t:
                ep[f] = t[f]
        for f in ('intro', 'outro'):
            ep[f] = _texts(ep.get(f, []), t.get(f), f'{lang} {key} {f}')
        items = t.get('items', {})
        for item in ep['items']:
            ti = items.get(item['key'])
            if not ti:
                continue
            for f in ITEM_FIELDS:
                if f in ti:
                    item[f] = ti[f]
            item['lines'] = _texts(item['lines'], ti.get('lines'),
                                   f'{lang} {key} {item["key"]}')
    return data
