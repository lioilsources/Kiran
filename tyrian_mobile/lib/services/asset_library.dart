import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flame/flame.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart' show AssetManifest, rootBundle;
import 'boss_loop.dart';

import '../game/game_config.dart' as config;
import '../rendering/bg_zones.dart';
import 'skin_registry.dart';

/// Voronoi fragment metadata for a single piece of a shattered sprite.
class FragmentInfo {
  final String name;
  final double seedX, seedY; // position within original sprite coords
  FragmentInfo(this.name, this.seedX, this.seedY);
}

/// Replaces Library.cls — loads and caches all game sprites.
/// BMP+mask system is eliminated; all assets are PNG with alpha channel.
class AssetLibrary {
  AssetLibrary._();
  static final AssetLibrary instance = AssetLibrary._();

  final Map<String, Sprite> _sprites = {};
  final Map<String, ui.Image> _images = {};
  final List<Sprite> _vesselFrames = [];

  /// Bumped once per [loadSkin], before the old images are disposed.
  ///
  /// Flutter overlays are not part of the component tree that
  /// [onSkinAssetsChanged] re-points: they capture a Sprite when they build and
  /// keep repainting from it on the ticker, so a skin switch leaves them
  /// drawing an atlas that `Flame.images.clearCache()` already disposed —
  /// "non-genuine Image" out of drawImageRect, which aborts the whole overlay's
  /// paint. They compare this against the value they captured and skip the draw
  /// instead. See _ShipPreviewPainter in ui/com_center.dart.
  int _generation = 0;
  int get generation => _generation;

  /// The parallax strips of the resident zone: per layer, its tiles in strip
  /// order (Prompts/39 §3.1). A skin without `backgrounds/strips.json` gets one
  /// tile per layer, the same file the game drew before strips existed.
  BgStrips _bgStrips = BgStrips.empty;
  BgStrips get bgStrips => _bgStrips;

  /// Bumped every time [bgStrips] is replaced, so the renderer can tell a new
  /// set from the one it is already drawing.
  int _bgVersion = 0;
  int get bgVersion => _bgVersion;

  /// Flame cache keys backing [_bgStrips]. Needed so a zone swap evicts
  /// exactly the images it replaced — tiles shared by both zones are in both
  /// key sets and are never disposed.
  final Set<String> _bgKeys = {};

  /// Keys a zone swap replaced while the renderer may still be drawing them:
  /// a tile scrolling off the bottom stays on screen for a while after the
  /// new zone's tiles start arriving from the top. Disposed by
  /// [releaseRetiredBackgrounds] once the renderer no longer holds them.
  final Set<String> _bgRetired = {};

  /// Parsed `strips.json` of the current skin; null when it has none.
  Map<String, dynamic>? _stripsMeta;

  /// Art zone currently resident. -1 = none; reset by [loadSkin].
  int _bgZone = -1;

  /// Art zone the game wants. Deliberately survives [loadSkin] so changing skin
  /// at sector 12 reloads zone 6, not zone 0.
  int _desiredZone = 0;

  /// Monotonic token so overlapping loads (ComCenter sector-jump spam) resolve
  /// last-wins instead of interleaving.
  int _bgLoadSeq = 0;

  int get bgZone => _bgZone;

  ui.Image? _atlasImage;
  final Map<String, Rect> _atlasRects = {};
  ui.Image? get atlasImage => _atlasImage;

  final Map<String, Sprite> _icons = {};

  /// Mod icons, one sheet per skin (`ui/mod_icons.webp` + `.json`, built by
  /// pipeline/cmd/modicons). Keyed by ModSpec.id. A skin without its own
  /// sheet borrows default's, so the hangar never mixes icons and text.
  final Map<String, Sprite> _modIcons = {};

  /// Weapon family icons for the loadout chips (`ui/weapon_icons.webp` +
  /// `.json`, same format), keyed by WeaponFamily name plus `gen`.
  final Map<String, Sprite> _weaponIcons = {};

  /// Voronoi fragment metadata per sprite name.
  /// Key = sprite name (e.g. "falcon1"), Value = list of FragmentInfo.
  final Map<String, List<FragmentInfo>> _fragments = {};
  Map<String, List<FragmentInfo>> get fragments => _fragments;

  bool _loaded = false;
  String _skinId = 'default';
  AssetManifest? _manifest;

  String get skinId => _skinId;

  /// Switch to a different skin. Clears all caches and reloads.
  /// Called right after a skin's assets have been swapped.
  ///
  /// loadSkin disposes every cached image before decoding the new atlas, which
  /// leaves every live entity holding a Sprite backed by a dead image until
  /// something re-points it. That used to be the job of a UI callback three
  /// awaits downstream — behind two audio loads that can take tens of seconds
  /// on a cold backend, and behind a `if (!mounted) return` — so closing the
  /// ComCenter mid-switch left the player's ship drawing from a disposed
  /// image, which throws and aborts the world render at that component.
  /// TyrianGame registers refreshSprites here so the swap and the re-point are
  /// one step and no UI path can skip or delay it.
  void Function()? onSkinAssetsChanged;

  Future<void> loadSkin(String skinId) async {
    _sprites.clear();
    _images.clear();
    _bgStrips = BgStrips.empty;
    _bgVersion++;
    _bgKeys.clear();
    _bgRetired.clear();
    _stripsMeta = null;
    _bgZone = -1;
    // _desiredZone is deliberately NOT reset: a skin change mid-run must land on
    // the sector the player is actually in.
    _icons.clear();
    _atlasImage = null;
    _atlasRects.clear();
    _fragments.clear();
    _bossLoop = null;
    _loaded = false;
    _manifest = null;
    // loadAll() rebuilds these, but only once the new atlas has decoded. Until
    // then they point at the atlas cleared below, and _buildShipPreview reads
    // them on every rebuild — so empty them here and let it draw its
    // placeholder for the length of the swap.
    _vesselFrames.clear();
    _generation++;
    // Clear Flame's image cache so it reloads from the new paths. This disposes
    // the atlas too, which every live Sprite references — correct for a skin
    // change (already a full stall), and exactly why a zone swap must never
    // reach it. loadZoneBackgrounds() evicts single keys instead.
    Flame.images.clearCache();
    _skinId = skinId;
    await loadAll();
    // Again: a painter built while the skin loaded drew nothing, and only a
    // new generation makes it paint the loaded art (the hull stayed blank in
    // the ComCenter until the cursor touched it).
    _generation++;
    // Before anything else can await: every live entity is still pointing at
    // the images clearCache() just disposed.
    onSkinAssetsChanged?.call();
  }

  /// Skin previews, decoded once for the app's lifetime. Deliberately NOT in
  /// Flame's image cache: [loadSkin] clears that cache and disposes everything
  /// in it, and these images are painted by selector/shop grids that stay on
  /// screen across a skin switch.
  final Map<String, ui.Image> _previewCache = {};

  /// Load preview images for all skins (skin selector / ComCenter shop).
  Future<Map<String, ui.Image>> loadPreviews() async {
    for (final skin in kSkins) {
      if (_previewCache.containsKey(skin.id)) continue;
      try {
        final data = await rootBundle.load('assets/${skin.previewPath}');
        final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
        _previewCache[skin.id] = (await codec.getNextFrame()).image;
      } catch (e) {
        print('Preview load failed for ${skin.id}: $e');
      }
    }
    return Map.of(_previewCache);
  }

  Future<void> loadAll() async {
    if (_loaded) return;

    // Pick texture filtering for this skin. Smooth (medium) filtering only helps
    // when sprites are supersampled (high-res atlas downsampled on screen) and
    // the skin isn't pixel-art; otherwise keep nearest-neighbour.
    final skin = kSkins.firstWhere(
      (s) => s.id == _skinId,
      orElse: () => const SkinInfo('default', 'default', pixelArt: true),
    );
    config.spriteFilterQuality =
        (!skin.pixelArt && config.spriteSupersample > 1.0)
        ? FilterQuality.medium
        : FilterQuality.none;

    // Flame expects images under assets/images/ by default.
    // We override the prefix so it loads from assets/ directly.
    Flame.images.prefix = 'assets/';

    // Try atlas-based loading first
    final atlasLoaded = await _tryLoadAtlas();
    _bossLoop = await _tryLoadBossLoop(_skinId);
    if (atlasLoaded) {
      // Build vessel frames from atlas sprites
      _vesselFrames.clear();
      for (int i = 0; i < 6; i++) {
        final s = _sprites['vessel_$i'];
        if (s != null) _vesselFrames.add(s);
      }

      // Background layers are NOT in the atlas — load separately
      _bgZone = -1;
      await loadZoneBackgrounds(_desiredZone);

      await _loadIcons();
      _loaded = true;
      return;
    }

    // Background layers (optional — only AI skins have them)
    _bgZone = -1;
    await loadZoneBackgrounds(_desiredZone);

    await _loadIcons();
    _loaded = true;
  }

  /// Swap the parallax layers to art [zone]. Callers resolve the zone from a
  /// sector index via `Sector.zoneForIndex` — index stopped being a proxy for
  /// zone once one level could span several sectors.
  ///
  /// A skin with `strips.json` gets its strips: the zone's scenes for layers
  /// 0 and 1, the density tier's pool for layers 2 and 3. Any layer without a
  /// strip resolves independently through zone WebP → shared WebP → legacy
  /// PNG, so a skin without zone art still gets a complete four-layer set and
  /// this becomes a no-op for it after the first call.
  ///
  /// Safe to call from a synchronous path without awaiting: [bgStrips] is
  /// replaced only once every new image has decoded, so a torn layer set is
  /// never observable.
  Future<void> loadZoneBackgrounds(int zone) async {
    _desiredZone = zone;
    if (zone == _bgZone && !_bgStrips.isEmpty) return;
    final seq = ++_bgLoadSeq;

    _stripsMeta ??= await _loadStripsMeta();
    final lanes = <List<ui.Image>>[];
    final keys = <String>{};
    for (int i = 0; i < 4; i++) {
      final lane = <ui.Image>[];
      for (final key in _stripKeys(i, zone)) {
        final img = await _tryLoadImage(key);
        if (img != null) {
          lane.add(img);
          keys.add(key);
        }
      }
      if (lane.isEmpty) {
        for (final key in _layerKeys(i, zone)) {
          final img = await _tryLoadImage(key);
          if (img != null) {
            lane.add(img);
            keys.add(key);
            break;
          }
        }
      }
      if (lane.isNotEmpty) lanes.add(lane);
    }

    if (seq != _bgLoadSeq) return; // superseded mid-flight

    // Order matters, and there must be no await between these steps: the new
    // set is installed before anything old can be disposed, and Dart schedules
    // no frame inside a synchronous block, so the swap is atomic from the
    // renderer's point of view. Breaking this yields an intermittent "Cannot
    // use a disposed Image" under sector-jump spam. Replaced keys are only
    // retired here: the renderer may still have their tiles on screen.
    for (final k in _bgKeys) {
      if (!keys.contains(k)) _bgRetired.add(k);
    }
    _bgRetired.removeAll(keys);
    _bgStrips = BgStrips(lanes);
    _bgVersion++;
    _bgKeys
      ..clear()
      ..addAll(keys);
    _bgZone = zone;
  }

  /// Dispose the tiles a zone swap replaced, except those in [inUse] — the
  /// images the renderer still has on screen. Cheap when nothing is retired.
  void releaseRetiredBackgrounds(Set<ui.Image> inUse) {
    if (_bgRetired.isEmpty) return;
    final gone = <String>[];
    for (final k in _bgRetired) {
      final img = Flame.images.containsKey(k)
          ? Flame.images.fromCache(k)
          : null;
      if (img == null || !inUse.contains(img)) gone.add(k);
    }
    for (final k in gone) {
      _bgRetired.remove(k);
      Flame.images.clear(k);
    }
  }

  /// Replace the strips outright, for tests that feed the renderer their own
  /// tiles. Nothing is disposed.
  @visibleForTesting
  void debugSetStrips(List<List<ui.Image>> lanes) {
    _bgStrips = BgStrips(lanes);
    _bgVersion++;
  }

  Future<Map<String, dynamic>?> _loadStripsMeta() async {
    final path = 'skins/$_skinId/backgrounds/strips.json';
    if (!await _assetExists(path)) return null;
    try {
      return jsonDecode(await rootBundle.loadString('assets/$path'))
          as Map<String, dynamic>;
    } catch (e) {
      print('strips.json unreadable for $_skinId: $e');
      return null;
    }
  }

  /// The tiles of layer [i]'s strip in art [zone], from `strips.json`: layers
  /// 0 and 1 list the scenes of each level, layers 2 and 3 a pool per density
  /// tier. Empty when the skin has no strips for that layer.
  List<String> _stripKeys(int i, int zone) =>
      stripKeysFor(_stripsMeta, _skinId, i, zone);

  /// [_stripKeys] without the library, for tests.
  @visibleForTesting
  static List<String> stripKeysFor(
    Map<String, dynamic>? meta,
    String skin,
    int i,
    int zone,
  ) {
    final layers = meta?['layers'];
    if (layers is! List || i >= layers.length) return const [];
    final layer = layers[i];
    if (layer is! Map) return const [];
    final List rows;
    final int at;
    if (layer['levels'] is List) {
      rows = layer['levels'] as List;
      at = zone;
    } else if (layer['tiers'] is List) {
      rows = layer['tiers'] as List;
      at = BgZones.densityFor(zone + 1);
    } else {
      return const [];
    }
    if (rows.isEmpty) return const [];
    final row = rows[at.clamp(0, rows.length - 1)];
    if (row is! List) return const [];
    return [for (final f in row) 'skins/$skin/backgrounds/$f'];
  }

  /// Where layer [i] of art [zone] may live, best first.
  List<String> _layerKeys(int i, int zone) => [
    'skins/$_skinId/backgrounds/layer_${i}_z$zone.webp',
    'skins/$_skinId/backgrounds/layer_$i.webp',
    'skins/$_skinId/backgrounds/layer_$i.png',
  ];

  /// A private copy of art [zone]'s layers for a menu that shows a zone the
  /// game is not in. Outside Flame's cache and [bgStrips], so browsing zones
  /// never touches what the flight draws. The caller disposes the images.
  Future<List<ui.Image>> decodeZoneLayers(int zone) async {
    final layers = <ui.Image>[];
    _stripsMeta ??= await _loadStripsMeta();
    for (int i = 0; i < 4; i++) {
      for (final key in [
        ..._stripKeys(i, zone).take(1),
        ..._layerKeys(i, zone),
      ]) {
        if (!await _assetExists(key)) continue;
        try {
          final data = await rootBundle.load('assets/$key');
          final codec = await ui.instantiateImageCodec(
            data.buffer.asUint8List(),
          );
          layers.add((await codec.getNextFrame()).image);
          codec.dispose();
          break;
        } catch (e) {
          print('Zone layer decode failed [$key]: $e');
        }
      }
    }
    return layers;
  }

  Future<void> _loadIcons() async {
    _icons.clear();
    for (final name in [
      'icon_life',
      'icon_bomb',
      'icon_shield',
      'icon_credit',
      'icon_gen',
      'comcenter_bg',
      'ui_button',
    ]) {
      final path = 'skins/$_skinId/ui/$name.png';
      if (!await _assetExists(path)) continue;
      try {
        final image = await Flame.images.load(path);
        final sprite = Sprite(image);
        sprite.paint.filterQuality = config.spriteFilterQuality;
        _icons[name] = sprite;
      } catch (e) {
        print('Icon load failed [$name]: $e');
      }
    }
    await _loadModIcons();
  }

  Future<void> _loadModIcons() async {
    await _loadIconSheet('mod_icons', _modIcons);
    // A skin without weapon icons keeps its own shot sprites rather than
    // borrowing default's drawings in a style that is not its own.
    await _loadIconSheet('weapon_icons', _weaponIcons, borrow: false);
  }

  /// Loads one icon sheet of the skin, or of default when the skin has none
  /// and [borrow] allows it.
  Future<void> _loadIconSheet(
    String name,
    Map<String, Sprite> into, {
    bool borrow = true,
  }) async {
    into.clear();
    for (final skin in {_skinId, if (borrow) 'default'}) {
      final base = 'skins/$skin/ui/$name';
      if (!await _assetExists('$base.json') ||
          !await _assetExists('$base.webp')) {
        continue;
      }
      try {
        final meta =
            jsonDecode(await rootBundle.loadString('assets/$base.json'))
                as Map<String, dynamic>;
        final cell = (meta['cell'] as num).toDouble();
        final cols = meta['cols'] as int;
        final image = await Flame.images.load('$base.webp');
        final icons = meta['icons'] as Map<String, dynamic>;
        for (final e in icons.entries) {
          final i = e.value as int;
          into[e.key] = Sprite(
            image,
            srcPosition: Vector2((i % cols) * cell, (i ~/ cols) * cell),
            srcSize: Vector2.all(cell),
          )..paint.filterQuality = FilterQuality.medium;
        }
        return;
      } catch (e) {
        print('Icon sheet failed [$skin/$name]: $e');
        into.clear();
      }
    }
  }

  /// The loadout icon of a weapon family (`bubble`, …, `gen`), or null.
  Sprite? weaponIcon(String id) => _weaponIcons[id];

  @visibleForTesting
  void debugSetWeaponIcon(String id, Sprite? sprite) =>
      sprite == null ? _weaponIcons.remove(id) : _weaponIcons[id] = sprite;

  /// The icon of mod [id] in this skin, or null to fall back to its name.
  Sprite? modIcon(String id) => _modIcons[id];

  /// Try to load a pre-built texture atlas for the current skin.
  ///
  /// The atlas is the only source of sprites now that sprites/ is no longer
  /// bundled, so a failure here would mean an invisible game: unlike audio,
  /// there is no per-sprite fallback to the default skin — getSprite just
  /// returns null. Retrying with the default skin's atlas turns that into
  /// "the game looks like default", which a player can recover from.
  Future<bool> _tryLoadAtlas() async {
    if (await _tryLoadAtlasFor(_skinId)) return true;
    if (_skinId == 'default') return false;
    print('Atlas missing for $_skinId — falling back to the default skin');
    return _tryLoadAtlasFor('default');
  }

  Future<bool> _tryLoadAtlasFor(String skinId) async {
    try {
      // WebP first, PNG second: the candidate-list idiom the backgrounds
      // already use. It lets a single skin sit on PNG — a rollback if one
      // atlas ever compresses badly — without touching this code.
      ui.Image? img;
      for (final key in [
        'skins/$skinId/atlas.webp',
        'skins/$skinId/atlas.png',
      ]) {
        img = await _tryLoadImage(key);
        if (img != null) break;
      }
      if (img == null) return false;

      // Load atlas JSON
      final jsonStr = await rootBundle.loadString(
        'assets/skins/$skinId/atlas.json',
      );
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      final frames = json['frames'] as Map<String, dynamic>;

      _atlasImage = img;
      _atlasRects.clear();
      _images.clear();
      _sprites.clear();
      _fragments.clear();

      for (final entry in frames.entries) {
        final name = entry.key;
        final f = entry.value as Map<String, dynamic>;
        final rect = Rect.fromLTWH(
          (f['x'] as num).toDouble(),
          (f['y'] as num).toDouble(),
          (f['w'] as num).toDouble(),
          (f['h'] as num).toDouble(),
        );
        _atlasRects[name] = rect;
        _images[name] = img;
        final sprite = Sprite(
          img,
          srcPosition: Vector2(rect.left, rect.top),
          srcSize: Vector2(rect.width, rect.height),
        );
        sprite.paint.filterQuality = config.spriteFilterQuality;
        _sprites[name] = sprite;
      }

      // Parse Voronoi fragment metadata (optional section)
      if (json.containsKey('fragments')) {
        final frags = json['fragments'] as Map<String, dynamic>;
        for (final entry in frags.entries) {
          final name = entry.key;
          final data = entry.value as Map<String, dynamic>;
          final pieces = (data['pieces'] as List).cast<Map<String, dynamic>>();
          _fragments[name] = pieces
              .map(
                (p) => FragmentInfo(
                  p['name'] as String,
                  (p['seedX'] as num).toDouble(),
                  (p['seedY'] as num).toDouble(),
                ),
              )
              .toList();
        }
      }

      return true;
    } catch (e) {
      print('Atlas load failed: $e');
      return false;
    }
  }

  BossLoop? _bossLoop;

  /// This skin's Wan idle loop for the boss, if it ships one.
  BossLoop? get bossLoop => _bossLoop;

  Future<BossLoop?> _tryLoadBossLoop(String skinId) async {
    // Through Flame's cache, so a skin change disposes it with the atlas.
    final img = await _tryLoadImage('skins/$skinId/boss_loop.webp');
    if (img == null) return null;
    try {
      final j =
          jsonDecode(
                await rootBundle.loadString(
                  'assets/skins/$skinId/boss_loop.json',
                ),
              )
              as Map<String, dynamic>;
      return BossLoop.fromJson(img, j);
    } catch (e) {
      print('Boss loop load failed: $e');
      return null;
    }
  }

  /// Returns true if the asset at [path] (relative to assets/) is in the bundle.
  /// Caches the manifest across calls within the same loadAll() invocation.
  Future<bool> _assetExists(String path) async {
    _manifest ??= await AssetManifest.loadFromAssetBundle(rootBundle);
    return _manifest!.getAssetVariants('assets/$path') != null;
  }

  /// Load a raw ui.Image, returning null if missing or on any error.
  /// Checks the AssetManifest first to avoid Flutter logging a platform error.
  Future<ui.Image?> _tryLoadImage(String path) async {
    if (!await _assetExists(path)) return null;
    try {
      return await Flame.images.load(path);
    } catch (_) {
      return null;
    }
  }

  Sprite? getSprite(String name) => _sprites[name];

  /// Frames of [hull] in this skin: `vessel_<hull>_0..5`. The stock hull is
  /// the skin's own `vessel_*`, and so is any hull the skin has no art for —
  /// check [hasHullArt] to know which one came back.
  List<Sprite> vesselFramesFor(String hull) {
    if (hull == 'falcon') return _vesselFrames;
    final frames = <Sprite>[
      for (int i = 0; i < 6; i++)
        if (_sprites['vessel_${hull}_$i'] != null)
          _sprites['vessel_${hull}_$i']!,
    ];
    return frames.isEmpty ? _vesselFrames : frames;
  }

  bool hasHullArt(String hull) =>
      hull == 'falcon' || _sprites.containsKey('vessel_${hull}_0');

  Sprite? getIcon(String name) => _icons[name];

  /// Animated vessel frames (empty if skin uses single vessel.png).
  List<Sprite> get vesselFrames => _vesselFrames;

  ui.Image? getImage(String name) => _images[name];
}

/// The parallax tiles of one art zone: per layer, its tiles in strip order.
class BgStrips {
  final List<List<ui.Image>> lanes;
  const BgStrips(this.lanes);
  static const empty = BgStrips([]);
  bool get isEmpty => lanes.isEmpty;
}
