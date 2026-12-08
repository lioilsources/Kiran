// ignore_for_file: avoid_print
/// Build-time texture atlas packer.
///
/// Scans each skin's sprites/ directory, packs all PNGs into a single
/// atlas image using shelf-packing, and writes atlas.png + atlas.json.
///
/// Run via: dart run tool/pack_atlas.dart
///
/// The atlas ships as WebP; the PNG is only cwebp's input and is deleted.
/// Pass --keep-png to leave it in place so tool/verify_atlas.dart can measure
/// what the lossy step cost:
///
///   dart run tool/pack_atlas.dart --keep-png
///   dart run tool/verify_atlas.dart
///   rm assets/skins/*/atlas.png
library;

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:image/image.dart' as img;

/// Default number of Voronoi seed points per fragmentable sprite.
const int kDefaultFragmentCount = 6;

/// The boss breaks into many more: its death is a finale whose fragments
/// fly at the camera (BossFinale), and six slabs read as a cardboard cut-out.
const int kBossFragmentCount = 24;

/// Padding between sprites, in pixels.
///
/// 1 px was enough while the atlas was PNG. It is not enough for lossy WebP:
/// VP8 subsamples chroma 4:2:0 over 16x16 macroblocks, so colour leaks across
/// a 1 px gutter and Flame's srcRect sampling shows it as a fringe. 4 px keeps
/// every sprite inside its own chroma neighbourhood, and dropping the dead
/// frames freed far more area than this costs.
const int kPadding = 4;

/// Minimum atlas dimension (power of 2).
const int kMinSize = 512;

/// Maximum atlas dimension (power of 2). Raised to 4096 so supersampled skins
/// (see spriteSupersample / SupersampleFactor) still fit after the reference
/// sizes were doubled ("bigger sprites"). The final atlas is trimmed to the
/// next power of 2 of the actually-used area, so non-supersampled skins remain
/// small (e.g. 512).
const int kMaxSize = 4096;

/// Basename of a sprite file without its .png extension.
String _spriteNameOf(File f) =>
    f.uri.pathSegments.last.replaceAll(RegExp(r'\.png$', caseSensitive: false), '');

/// A loaded sprite ready for packing.
class _SpriteEntry {
  final String name;
  final img.Image image;
  _SpriteEntry(this.name, this.image);
}

/// A placed sprite within the atlas.
class _PlacedSprite {
  final String name;
  final int x, y, w, h;
  _PlacedSprite(this.name, this.x, this.y, this.w, this.h);
}

/// Every sprite name the game can ever ask [AssetLibrary] for.
///
/// The packer used to take whatever sat in sprites/, which is how a quarter of
/// every atlas came to be occupied by art nothing loads: four 720x720
/// explosion frames (explosions are drawn procedurally in
/// entities/explosion.dart), a plain `falcon` no HostType maps to, a `star`
/// the procedural starfield never needed, and `bouncer` — reachable only
/// through Boss's fallback, which no shipped skin can hit because they all
/// carry rododendron.
///
/// Keep this in step with: Hostile._spriteNameForType, Boss.spriteName,
/// Structure (sector_parts.dart), DevType.imgName, and Vessel._loadFrames.
const Set<String> kUsedSprites = {
  'vessel_0', 'vessel_1', 'vessel_2', 'vessel_3', 'vessel_4', 'vessel_5',
  'falcon1', 'falcon2', 'falcon3', 'falcon4', 'falcon5', 'falcon6',
  'falconx', 'falconx2', 'falconx3', 'falconxb', 'falconxt',
  'rododendron', 'rododendron_blink', 'rododendron_twitch_l', 'rododendron_twitch_r',
  // Composite-boss parts. Absent from most skins for now — BossPart falls
  // back to falconx3 until a skin's own art lands, so this stays lenient
  // (unlike the rododendron check below, which hard-fails).
  'boss_turret', 'boss_shield', 'boss_thruster', 'boss_cannon',
  'asteroid', 'asteroid1', 'asteroid2', 'asteroid3',
  'bubble', 'vulcan', 'blaster', 'laser', 'starg',
};

/// Blink and twitch frames of a creature boss. They only ever stand in for
/// the resting `rododendron` frame, and the death shatter is cut from that one.
bool _isBossIdleFrame(String lower) =>
    lower == 'rododendron_blink' ||
    lower.startsWith('rododendron_twitch');

/// Returns true if the sprite name is fragmentable (enemies + structures).
///
/// `rododendron` is on the list now: it was missing, so the boss — the most
/// watched death in the game — silently fell back to the four-quad slice in
/// shard.dart while every trash mob shattered properly.
bool _isFragmentable(String name) {
  final lower = name.toLowerCase();
  return lower.startsWith('falcon') ||
      lower.startsWith('falconx') ||
      (lower.startsWith('rododendron') && !_isBossIdleFrame(lower)) ||
      lower.startsWith('boss_') ||
      lower.startsWith('asteroid');
}

/// For each non-transparent pixel, find the nearest seed (by squared distance).
int _assignCell(int px, int py, List<Point<double>> seeds) {
  int nearest = 0;
  double minDist = double.infinity;
  for (int i = 0; i < seeds.length; i++) {
    final dx = px - seeds[i].x;
    final dy = py - seeds[i].y;
    final d = dx * dx + dy * dy;
    if (d < minDist) {
      minDist = d;
      nearest = i;
    }
  }
  return nearest;
}

/// Returns true if the pixel at (x, y) in [image] is non-transparent (alpha > 0).
bool _isOpaque(img.Image image, int x, int y) {
  return image.getPixel(x, y).a > 0;
}

/// Generate Voronoi seed points biased toward center. Seeds that land on fully
/// transparent pixels are regenerated. Returns [count] valid seeds.
List<Point<double>> _generateSeeds(
  img.Image image,
  Random rng, {
  int count = kDefaultFragmentCount,
}) {
  final w = image.width.toDouble();
  final h = image.height.toDouble();
  final seeds = <Point<double>>[];

  int attempts = 0;
  while (seeds.length < count && attempts < count * 20) {
    attempts++;
    // Bias toward center: average two uniform samples
    final rx = (rng.nextDouble() + rng.nextDouble()) / 2.0;
    final ry = (rng.nextDouble() + rng.nextDouble()) / 2.0;
    final sx = rx * w;
    final sy = ry * h;
    final px = sx.floor().clamp(0, image.width - 1);
    final py = sy.floor().clamp(0, image.height - 1);
    if (_isOpaque(image, px, py)) {
      seeds.add(Point<double>(sx, sy));
    }
  }

  // Fallback: if we couldn't find enough opaque pixels, place remaining seeds
  // uniformly (even if on transparent pixels).
  while (seeds.length < count) {
    seeds.add(Point<double>(rng.nextDouble() * w, rng.nextDouble() * h));
  }

  return seeds;
}

/// Generate Voronoi fragments for a single sprite image.
/// Returns a list of fragment _SpriteEntry plus metadata.
({List<_SpriteEntry> entries, Map<String, dynamic> meta}) _generateFragments(
  String spriteName,
  img.Image image,
) {
  final rng = Random(spriteName.hashCode);
  final seeds = _generateSeeds(image, rng,
      count: spriteName.toLowerCase() == 'rododendron'
          ? kBossFragmentCount
          : kDefaultFragmentCount);
  final numCells = seeds.length;

  // Check if sprite has any non-transparent pixels at all
  bool hasOpaquePixel = false;
  for (int y = 0; y < image.height && !hasOpaquePixel; y++) {
    for (int x = 0; x < image.width && !hasOpaquePixel; x++) {
      if (_isOpaque(image, x, y)) hasOpaquePixel = true;
    }
  }
  if (!hasOpaquePixel) {
    return (entries: <_SpriteEntry>[], meta: <String, dynamic>{});
  }

  // Assign every non-transparent pixel to the nearest seed cell.
  // Store per-cell pixel lists and compute bounding boxes.
  final cellPixels = List<List<Point<int>>>.generate(numCells, (_) => []);
  final cellMinX = List<int>.filled(numCells, image.width);
  final cellMinY = List<int>.filled(numCells, image.height);
  final cellMaxX = List<int>.filled(numCells, -1);
  final cellMaxY = List<int>.filled(numCells, -1);

  for (int y = 0; y < image.height; y++) {
    for (int x = 0; x < image.width; x++) {
      if (!_isOpaque(image, x, y)) continue;
      final cell = _assignCell(x, y, seeds);
      cellPixels[cell].add(Point<int>(x, y));
      if (x < cellMinX[cell]) cellMinX[cell] = x;
      if (y < cellMinY[cell]) cellMinY[cell] = y;
      if (x > cellMaxX[cell]) cellMaxX[cell] = x;
      if (y > cellMaxY[cell]) cellMaxY[cell] = y;
    }
  }

  // Extract fragment images
  final entries = <_SpriteEntry>[];
  final pieces = <Map<String, dynamic>>[];
  final seedsList = <List<double>>[];

  for (int i = 0; i < numCells; i++) {
    if (cellPixels[i].isEmpty) continue; // skip empty cells

    final fragW = cellMaxX[i] - cellMinX[i] + 1;
    final fragH = cellMaxY[i] - cellMinY[i] + 1;
    final fragImg = img.Image(width: fragW, height: fragH, numChannels: 4);

    for (final pt in cellPixels[i]) {
      fragImg.setPixel(
        pt.x - cellMinX[i],
        pt.y - cellMinY[i],
        image.getPixel(pt.x, pt.y),
      );
    }

    final fragName = '${spriteName}_frag_$i';
    entries.add(_SpriteEntry(fragName, fragImg));
    pieces.add({
      'name': fragName,
      'seedX': double.parse(seeds[i].x.toStringAsFixed(1)),
      'seedY': double.parse(seeds[i].y.toStringAsFixed(1)),
    });
    seedsList.add([
      double.parse(seeds[i].x.toStringAsFixed(1)),
      double.parse(seeds[i].y.toStringAsFixed(1)),
    ]);
  }

  final meta = <String, dynamic>{
    'count': pieces.length,
    'seeds': seedsList,
    'pieces': pieces,
  };

  return (entries: entries, meta: meta);
}

/// Try to shelf-pack sprites into an atlas of the given dimensions.
/// Returns placed sprites on success, or null if they don't fit.
List<_PlacedSprite>? _shelfPack(
  List<_SpriteEntry> sprites,
  int atlasW,
  int atlasH,
) {
  final placed = <_PlacedSprite>[];
  int shelfX = 0; // current x position on the shelf
  int shelfY = 0; // current shelf top-y
  int shelfH = 0; // tallest sprite on current shelf

  for (final entry in sprites) {
    final w = entry.image.width;
    final h = entry.image.height;

    // Does the sprite fit on the current shelf?
    if (shelfX + w > atlasW) {
      // Start a new shelf
      shelfY += shelfH + kPadding;
      shelfX = 0;
      shelfH = 0;
    }

    // Check vertical overflow
    if (shelfY + h > atlasH) {
      return null; // doesn't fit
    }

    placed.add(_PlacedSprite(entry.name, shelfX, shelfY, w, h));
    shelfX += w + kPadding;
    if (h > shelfH) shelfH = h;
  }

  return placed;
}

/// Pack a single skin's sprites into an atlas.
/// Keep atlas.png next to atlas.webp so verify_atlas.dart can diff them.
bool _keepPng = false;

Future<bool> _packSkin(String skinId, Directory skinsRoot) async {
  final spritesDir =
      Directory('${skinsRoot.path}${Platform.pathSeparator}$skinId${Platform.pathSeparator}sprites');

  if (!spritesDir.existsSync()) {
    print('  [$skinId] No sprites/ directory — skipping.');
    return false;
  }

  // Collect the PNGs the game actually uses. Anything else on disk is a
  // leftover: packing it costs atlas area, download size, and — because the
  // atlas is a single GPU texture — resident VRAM for every player.
  final allPngs = spritesDir
      .listSync()
      .whereType<File>()
      .where((f) => f.path.toLowerCase().endsWith('.png'))
      .toList();
  final pngFiles = allPngs
      .where((f) => kUsedSprites.contains(_spriteNameOf(f)))
      .toList();
  final skipped = allPngs.length - pngFiles.length;
  if (skipped > 0) {
    final names = allPngs
        .map(_spriteNameOf)
        .where((n) => !kUsedSprites.contains(n))
        .toList()
      ..sort();
    print('  [$skinId] skipping $skipped unused sprite(s): ${names.join(', ')}');
  }
  // Boss.spriteName falls back to 'bouncer' when rododendron is absent, and
  // bouncer is no longer packed. Catch that here rather than shipping a skin
  // whose boss is invisible.
  if (!pngFiles.any((f) => _spriteNameOf(f) == 'rododendron')) {
    print('  [$skinId] ERROR: no rododendron.png — the boss would not render.');
    return false;
  }

  if (pngFiles.isEmpty) {
    print('  [$skinId] No PNG files found — skipping.');
    return false;
  }

  // Load all sprite images
  final sprites = <_SpriteEntry>[];
  for (final file in pngFiles) {
    try {
      final bytes = file.readAsBytesSync();
      final decoded = img.decodePng(bytes);
      if (decoded == null) {
        print('  [$skinId] WARNING: Could not decode ${file.path}');
        continue;
      }
      final name = file.uri.pathSegments.last.replaceAll('.png', '');
      sprites.add(_SpriteEntry(name, decoded));
    } catch (e) {
      print('  [$skinId] WARNING: Error loading ${file.path}: $e');
    }
  }

  if (sprites.isEmpty) {
    print('  [$skinId] No valid sprites loaded — skipping.');
    return false;
  }

  // Generate Voronoi fragments for fragmentable sprites (enemies + structures)
  final fragmentsMeta = <String, dynamic>{};
  final fragmentEntries = <_SpriteEntry>[];
  for (final sprite in List<_SpriteEntry>.from(sprites)) {
    if (!_isFragmentable(sprite.name)) continue;
    final result = _generateFragments(sprite.name, sprite.image);
    if (result.entries.isNotEmpty) {
      fragmentEntries.addAll(result.entries);
      fragmentsMeta[sprite.name] = result.meta;
    }
  }
  if (fragmentEntries.isNotEmpty) {
    sprites.addAll(fragmentEntries);
    print(
      '  [$skinId] Generated ${fragmentEntries.length} Voronoi fragments '
      'for ${fragmentsMeta.length} sprites.',
    );
  }

  // Sort by height (tallest first) for better shelf packing
  sprites.sort((a, b) => b.image.height.compareTo(a.image.height));

  // Try power-of-2 sizes from kMinSize up to kMaxSize
  List<_PlacedSprite>? placed;
  int atlasW = kMinSize;
  int atlasH = kMinSize;

  // Try square sizes first, then rectangular
  for (int size = kMinSize; size <= kMaxSize; size *= 2) {
    // Try square
    placed = _shelfPack(sprites, size, size);
    if (placed != null) {
      atlasW = size;
      atlasH = size;
      break;
    }
    // Try wider rectangle
    if (size < kMaxSize) {
      placed = _shelfPack(sprites, size * 2, size);
      if (placed != null) {
        atlasW = size * 2;
        atlasH = size;
        break;
      }
      // Try taller rectangle
      placed = _shelfPack(sprites, size, size * 2);
      if (placed != null) {
        atlasW = size;
        atlasH = size * 2;
        break;
      }
    }
  }

  if (placed == null) {
    print('  [$skinId] ERROR: Sprites do not fit in ${kMaxSize}x$kMaxSize atlas!');
    return false;
  }

  // Compute the tight bounding box and round up to next power of 2
  int usedW = 0;
  int usedH = 0;
  for (final p in placed) {
    usedW = max(usedW, p.x + p.w);
    usedH = max(usedH, p.y + p.h);
  }
  atlasW = _nextPow2(usedW);
  atlasH = _nextPow2(usedH);

  // Create the atlas image (RGBA, transparent background)
  final atlas = img.Image(width: atlasW, height: atlasH, numChannels: 4);
  // Image is already zeroed (transparent)

  // Composite each sprite into the atlas
  final spriteMap = {for (final s in sprites) s.name: s};
  for (final p in placed) {
    final src = spriteMap[p.name]!.image;
    img.compositeImage(atlas, src, dstX: p.x, dstY: p.y);
  }

  // Write atlas.webp (via cwebp — package:image ships a WebP decoder but no
  // encoder). The Go pipeline already shells out the same way for background
  // art, see pipeline/internal/postprocess/processor.go saveWebP.
  //
  // -near_lossless, NOT plain lossy. Lossy WebP is VP8: DCT plus 4:2:0 chroma,
  // which is built for photographs and mangles small flat-colour sprites. At
  // q92 the `default` skin's vulcan bullet — the projectile on screen more
  // than any other art in the game — came back at 17/255 error with its flat
  // bands smeared into gradients. near_lossless is VP8L: no DCT, no chroma
  // subsampling, 0.5/255 on that same sprite and indistinguishable from the
  // PNG at 8x zoom. It costs 24.4 MB against lossy's 12.1 MB across the 14
  // atlases, down from 52.3 MB of PNG. Run tool/verify_atlas.dart after any
  // change here.
  final skinDir =
      Directory('${skinsRoot.path}${Platform.pathSeparator}$skinId');
  final atlasPng = File('${skinDir.path}${Platform.pathSeparator}atlas.png');
  final atlasWebp = File('${skinDir.path}${Platform.pathSeparator}atlas.webp');
  final pngBytes = img.encodePng(atlas);
  atlasPng.writeAsBytesSync(pngBytes);

  final cwebp = Process.runSync('cwebp', [
    '-quiet',
    '-near_lossless', '60',
    '-m', '6',
    '-metadata', 'none',
    atlasPng.path,
    '-o', atlasWebp.path,
  ]);
  if (cwebp.exitCode != 0) {
    print('  [$skinId] ERROR: cwebp failed (brew install webp): '
        '${cwebp.stderr}');
    return false;
  }
  // The PNG is scratch: it exists only as cwebp's input and is not bundled.
  if (!_keepPng) atlasPng.deleteSync();

  // Write atlas.json
  final frames = <String, dynamic>{};
  for (final p in placed) {
    frames[p.name] = {
      'x': p.x,
      'y': p.y,
      'w': p.w,
      'h': p.h,
    };
  }
  final jsonData = <String, dynamic>{
    'width': atlasW,
    'height': atlasH,
    'frames': frames,
    if (fragmentsMeta.isNotEmpty) 'fragments': fragmentsMeta,
  };
  final atlasJson = File('${skinDir.path}${Platform.pathSeparator}atlas.json');
  atlasJson.writeAsStringSync(
    const JsonEncoder.withIndent('  ').convert(jsonData),
  );

  final kb = (pngBytes.length / 1024).toStringAsFixed(1);
  print(
    '  [$skinId] ${sprites.length} sprites -> '
    '${atlasW}x$atlasH atlas ($kb KB)',
  );
  return true;
}

/// Round up to the next power of 2 (minimum 64).
int _nextPow2(int v) {
  if (v <= 64) return 64;
  v--;
  v |= v >> 1;
  v |= v >> 2;
  v |= v >> 4;
  v |= v >> 8;
  v |= v >> 16;
  v++;
  return v;
}

void main(List<String> args) async {
  _keepPng = args.contains('--keep-png');

  // Determine project root (script is in tool/)
  final scriptFile = File(Platform.script.toFilePath());
  final projectRoot = scriptFile.parent.parent;
  final skinsRoot = Directory('${projectRoot.path}${Platform.pathSeparator}assets${Platform.pathSeparator}skins');

  if (!skinsRoot.existsSync()) {
    print('ERROR: assets/skins/ directory not found at ${skinsRoot.path}');
    exit(1);
  }

  print('Atlas Packer — scanning ${skinsRoot.path}');
  print('');

  // Discover skins from directory listing
  final skinDirs = skinsRoot
      .listSync()
      .whereType<Directory>()
      .map((d) => d.uri.pathSegments.where((s) => s.isNotEmpty).last)
      .toList()
    ..sort();

  // `dart run tool/pack_atlas.dart default abadox` packs just those skins.
  final only = args.where((a) => !a.startsWith('--')).toSet();
  if (only.isNotEmpty) skinDirs.retainWhere(only.contains);

  int packed = 0;
  int failed = 0;

  for (final skinId in skinDirs) {
    final success = await _packSkin(skinId, skinsRoot);
    if (success) {
      packed++;
    } else {
      failed++;
    }
  }

  print('');
  print('Done: $packed atlases packed, $failed skipped/failed.');
}
