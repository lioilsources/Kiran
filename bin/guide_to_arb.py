#!/usr/bin/env python3
"""Sigil lines of the Field Guide into the game's ARB files (Prompts/40 §4).

    bin/guide_to_arb.py            # write
    bin/guide_to_arb.py --check    # exit 1 when an ARB differs from the script

store/guides/guides.json and its translations stay the one source: a sigil's
two lines become guide<Sigil>Jax and guide<Sigil>Mira. A line that only makes
sense over the video gets a "lines_game" pair in the script, which wins here.
Languages without a Field Guide translation keep what their ARB already says.
"""
import json
import pathlib
import sys

from guide_i18n import I18N, ROOT, load

ARB = ROOT / 'tyrian_mobile/lib/l10n'

# Steam's language code -> the ARB files it feeds.
LANGS = {'english': ['en'], 'japanese': ['ja'], 'spanish': ['es'],
         'french': ['fr'], 'italian': ['it'], 'brazilian': ['pt'],
         'schinese': ['zh'], 'tchinese': ['zh_Hant']}

# JAX never says these in the campaign: they only come up in a layer's roll call.
MIRA_ONLY = {'snapshot', 'broadside', 'caltrop', 'hunter', 'warden', 'formation'}


def lines(lang):
    out = {}
    episodes = load(lang)['episodes']
    for layer in ('hull', 'arms', 'wing'):
        for item in episodes[layer]['items']:
            said = item.get('lines_game', item['lines'])
            for who, text in said:
                if who == 'jax' and item['key'] in MIRA_ONLY:
                    continue
                name = item['key'][0].upper() + item['key'][1:]
                out[f'guide{name}{who.capitalize()}'] = text
    return out


def main():
    check = '--check' in sys.argv
    stale = 0
    for lang, codes in LANGS.items():
        if lang != 'english' and not (I18N / f'{lang}.json').exists():
            continue
        said = lines(lang)
        for code in codes:
            path = ARB / f'app_{code}.arb'
            arb = json.loads(path.read_text(encoding='utf-8'))
            changed = {k: v for k, v in said.items() if arb.get(k) != v}
            if not changed:
                continue
            stale += 1
            print(f'{path.name}: {len(changed)} lines')
            if check:
                continue
            for k, v in changed.items():
                arb[k] = v
                if code == 'en' and f'@{k}' not in arb:
                    who = 'JAX names' if k.endswith('Jax') else 'MIRA explains'
                    arb[f'@{k}'] = {'description': f'Sigil lesson: {who} the '
                                    'sigil. Spoken, at most 70 characters. '
                                    'From store/guides/guides.json'}
            path.write_text(json.dumps(arb, ensure_ascii=False, indent=2) + '\n',
                            encoding='utf-8')
    sys.exit(1 if check and stale else 0)


if __name__ == '__main__':
    main()
