# Field Guide translations

One file per language, named by its Steam language code (`japanese.json`,
`schinese.json`, …). It overlays `../guides.json`: anything it leaves out
stays English. The voices and the cut read the merged result
(`bin/guide_i18n.py`).

```json
{
  "tts_lang": "ja",
  "voices": {"jax": {"voice": "kokoro:jm_kumo", "engine": "kokoro"},
             "mira": {"voice": "kokoro:jf_alpha", "engine": "kokoro"}},
  "series": "KIRIAN FIELD GUIDE",
  "ui": {"episode": "EPISODE {n}", "on_steam": "ON STEAM NOW",
         "platforms": "PC  ·  MAC  ·  LINUX  ·  STEAM DECK", "next": "NEXT: {next}"},
  "episodes": {
    "<episode key>": {
      "title": "…", "tagline": "…", "tag": "…", "layer": "…", "next": "…",
      "intro": ["line 1", "line 2"],
      "outro": ["line 1", "line 2"],
      "items": {"<item key>": {"how": "…", "what": "…", "tag": "…",
                               "lines": ["line 1", "line 2"]}}
    }
  }
}
```

`intro`, `outro` and `lines` hold the text only, in the same order and count
as in English; the speaker stays. Item `name` is never translated: it is the
sigil or mod name the game shows. Rarity colours come from the English `how`.

Rules: the game's own terms stay as in the game (sigil and mod names, Com
Center, LB/RB). Lines are spoken, so they read naturally aloud and run about
as long as the English. No names of other games. Not proofread by native
speakers.
