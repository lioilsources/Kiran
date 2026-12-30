# Steam screenshots

Nine 1920×1080 shots for the store page, in upload order (Prompts/43). The
first four show without scrolling, so they carry the action, the sigils and
the Command Center.

| # | File | What it shows |
|---|---|---|
| 1 | `01_boss_duel.png` | First boss duel, Kiran skin, a RADIAL sigil just drawn on the pad |
| 2 | `02_sigil.png` | STORM sigil charging in the middle of a wave |
| 3 | `03_neon.png` | Dense wave, Neon Grid skin (`geometry_wars`) |
| 4 | `04_comcenter.png` | Command Center: level-9 guns, five fitted mods, four in the vault |
| 5 | `05_lesson.png` | Campaign lesson: JAX teaches DASH, the stroke on the pad |
| 6 | `06_campaign.png` | Campaign map: eight missions cleared with stars, the DASH lesson due |
| 7 | `07_arcade.png` | Dense wave, Arcade Formation skin (`galaga`) |
| 8 | `08_skins.png` | Main menu: modes and skin select |
| 9 | `09_coop.png` | Local co-op: two ships against a boss (TwinBee-style skin) |

## How they were made

Captured on 30 December 2026 from the macOS profile build of 3.16.0 (`main`),
in English, in a borderless 1280×720 pt window at 2× (2560×1440 px).

- Gameplay (1, 2, 3, 7, 9): the PromoDirector from `feat/steam-trailer`
  (`bin/promo_run.sh`), which steps the game at a fixed 1/60 s and renders the
  canvas at 1920×1080, so there are no Flutter overlays and no window. The
  autopilot flies and never dies; the stills are single frames of those takes.
  Waves: level 16 with the guns at 15 % damage, so the field stays full.
- Menus (4, 5, 6, 8): a flutter_driver run against a seeded save (campaign
  through mission 8 with stars, a level-9 loadout with mods), captured with
  `screencapture -l` on the game window only. The window's rounded corners
  were filled from the edge pixels, then scaled to 1920×1080.
- Retakes of 8 and 9 (same day): 8 is the main menu in a 1280×900 pt window,
  taken with the driver's own screenshot and cropped to 16:9 so both skin rows
  show in full. 9 was rendered at 2560×1440 and cropped to a 1920×1080 window
  around the boss and the two ships, with a light gamma lift (1.15).

The capture entry point, the driver and the seed were local to a worktree and
are not committed.
