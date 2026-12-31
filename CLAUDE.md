# CLAUDE.md

## Project Overview

Kiran is a Flutter/Flame 2D vertical-scrolling space shooter — a cross-platform mobile remake of the classic DOS game Tyrian, originally ported from TyrianVB (VB6/Win32). The original VB6 game is the design reference for all gameplay values (HP, damage, weapon stats, sector structure).

## Key Directories

```
tyrian_mobile/
├── lib/
│   ├── entities/       # Game objects: Vessel, Hostile, Projectile, Structure, Collectable, Explosion, Shard
│   ├── game/           # TyrianGame (FlameGame), game_config.dart (constants)
│   ├── input/          # Touch drag, keyboard, gamepad handlers
│   ├── net/            # UDP co-op multiplayer protocol
│   ├── rendering/      # BatchRenderer, ParallaxBg, shader passes (bloom, vignette, CRT, chromatic aberration)
│   ├── services/       # AssetLibrary (singleton), SaveService, SoundService, SkinRegistry
│   ├── systems/        # Device/Weapon, Fleet, Sector, PathSystem, Campaign, sigils/, mods/, duel
│   └── ui/             # Flutter overlays: OsdPanel, ComCenter, SkinSelector, FloatText
├── assets/skins/       # 24 skin dirs (23 + default), each with sprites/, ui/, sfx/, backgrounds/, atlas.png, atlas.json
├── shaders/            # GLSL fragment shaders (.frag)
└── tool/               # pack_atlas.dart — texture atlas builder

pipeline/               # Go asset generation pipeline (ComfyUI images, AiStack audio) — see pipeline/SKILL.md
tyrian_vba_64bit/       # Original VB6 source (reference only)
```

## Common Commands

```bash
cd tyrian_mobile

# Run on device
flutter run -d ios
flutter run -d android
flutter run -d macos

# Build
flutter build ios
flutter build apk

flutter analyze --no-fatal-infos && flutter test   # gate, same as CI

# Rebuild texture atlases
dart run tool/pack_atlas.dart

# Asset pipeline — full pipeline for one skin (see pipeline/SKILL.md for all flags)
cd ../pipeline
go run ./cmd/generate -skin <id>         # generate images via ComfyUI
go run ./cmd/audiogen -skin <id>        # generate SFX + music via AiStack (root docs/AUDIO.md)
go run ./cmd/postprocess -skin <id>     # bg removal, resize, glow frames, MP3→OGG
cd ../tyrian_mobile
dart run tool/pack_atlas.dart           # pack sprites → atlas.png + atlas.json
```

## Architecture

- **Entity system**: All game objects extend Flame `PositionComponent`. `TyrianGame` owns the root component tree.
- **Services**: Singletons (`AssetLibrary`, `SoundService`, `SaveService`) loaded at startup. `AssetLibrary` resolves per-skin assets with fallback to `default` skin.
- **Skin system**: Each skin lives in `assets/skins/<name>/`. `SkinRegistry` maps skin IDs to asset paths and shader presets.
- **Shader pipeline**: Flutter `FragmentProgram` loads `.frag` files at runtime. Passes are composited in `TyrianGame.render()`.
- **Sector / Fleet**: `Sector` drives enemy wave scripting. `Fleet` manages groups of `Hostile` entities following paths defined in `PathSystem`.
- **UI**: Flutter Material overlays rendered on top of the Flame canvas via `GameWidget` overlays. `ComCenter` is the main between-sector shop.

## Conventions

- Flame `PositionComponent` hierarchy — do not use Flutter widgets inside the game canvas.
- All gameplay numeric constants (HP, damage, credit thresholds, weapon stats) must match VB6 source values. See `game_config.dart` and `tyrian_mobile/Prompts/00-GAMEPLAY-original.md`.
- Per-skin asset keys follow the pattern `skins/<name>/sprites/<asset>.png`.
- Shader uniforms are set per-frame in the corresponding `*Pass` class under `lib/rendering/passes/`.
- Portrait-first layout. Landscape mode is desktop-only (macOS/Windows) and handled via camera rotation, not separate layout.

## Constraints

- **Web = demo only** — `tyrian_mobile/web/` builds the browser demo (first level, `default` skin, store links; `lib/web/web_demo.dart`, deployed by `.github/workflows/web.yml` under `/play/`). Platform checks go through `kIsWeb`-safe helpers in `platform_config.dart`; never call `dart:io` `Platform` unguarded.
- **VB6 parity — stats only (since v2.4.0)** — HP, damage, prices and per-level economy (±20%) still track the original VB6 values. Sector *composition* does not: waves are hand-authored in `lib/systems/sector_parts.dart`, three ~60s parts per level, with design rules enforced by `test/sector_parts_test.dart`.
- **Difficulty**: `Challenge` (`lib/game/challenge.dart`) multiplies enemy HP, damage, cadence and score at four choke points. `normal` is 1.0 everywhere — that is where VB6 parity lives and what the parity tests build at. Do not add a fifth scaling site; route new enemy damage through `spawnEnemyProjectile`.
- **Demo builds** — `lib/game/demo.dart` holds the limits for the web demo and the Steam demo (`STEAM_DEMO` dart-define; missions 1–5, first 3 endless sectors, 3 skins); build the Steam demo without `TELEMETRY_KEY` (plans: `tyrian_mobile/Prompts/44-*`; see also `AGENTS.md`).
- **Audio**: Use `just_audio` only — `flame_audio` was removed for cross-platform `.ogg` support.
- **Sprite scale**: `spriteScale` in `game_config.dart` is the single source of truth for all entity sizing. Do not hardcode pixel sizes in entities.
