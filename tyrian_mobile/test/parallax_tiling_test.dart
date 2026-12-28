import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/rendering/bg_zones.dart';
import 'package:tyrian_mobile/rendering/parallax_bg.dart';
import 'package:tyrian_mobile/services/asset_library.dart';

/// The background strips of Prompts/39 §3: tiles upright, a crossfade with no
/// dark band where they meet, the order the parts ask for, and a zone change
/// in flight that arrives from the top.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late double heightBefore;
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    heightBefore = config.gameHeight;
    config.gameHeight = 600 * 20 / 9;
  });
  tearDown(() {
    config.gameHeight = heightBefore;
    AssetLibrary.instance.debugSetStrips(const []);
  });

  Future<ui.Image> paint(void Function(ui.Canvas) draw, [int w = 64, int h = 128]) async {
    final rec = ui.PictureRecorder();
    draw(ui.Canvas(rec));
    return rec.endRecording().toImage(w, h);
  }

  Future<ui.Image> solid(ui.Color c) =>
      paint((cv) => cv.drawRect(const ui.Rect.fromLTWH(0, 0, 64, 128), ui.Paint()..color = c));

  ParallaxBackground background({int sector = 0, GameState? state}) {
    final game = TyrianGame()..vessel = Vessel();
    game.currentSectorIndex = sector;
    if (state != null) game.state = state;
    return ParallaxBackground()
      ..game = game
      ..loadLayers();
  }

  /// The red channel down the middle column, one value per field row.
  Future<List<int>> column(ParallaxBackground bg) async {
    final out = ui.PictureRecorder();
    bg.render(ui.Canvas(out));
    final h = config.gameHeight.floor();
    final image = await out.endRecording().toImage(600, h);
    final Uint8List px = (await image.toByteData())!.buffer.asUint8List();
    return [for (var y = 0; y < h; y++) px[(y * 600 + 300) * 4]];
  }

  testWidgets('a strip of one grey tile has no dark band where it overlaps',
      (tester) async {
    await tester.runAsync(() async {
      AssetLibrary.instance.debugSetStrips([
        [await solid(const ui.Color(0xFF808080))],
      ]);
      final bg = background();
      for (var step = 0; step < 12; step++) {
        final col = await column(bg);
        final want = (0x80 * ParallaxBackground.dim).round();
        for (var y = 0; y < col.length; y++) {
          expect((col[y] - want).abs(), lessThanOrEqualTo(2),
              reason: 'row $y at step $step is ${col[y]}, the rest $want');
        }
        bg.update(7);
      }
    });
  });

  testWidgets('a red tile runs smoothly into a blue one', (tester) async {
    await tester.runAsync(() async {
      AssetLibrary.instance.debugSetStrips([
        [await solid(const ui.Color(0xFFFF0000)), await solid(const ui.Color(0xFF0000FF))],
      ]);
      final bg = background();
      for (var step = 0; step < 16; step++) {
        final col = await column(bg);
        for (var y = 1; y < col.length; y++) {
          expect((col[y] - col[y - 1]).abs(), lessThan(255 / 40),
              reason: 'jump at row $y, step $step');
        }
        bg.update(5);
      }
    });
  });

  testWidgets('a dark-to-bright tile meets itself without a seam or a gap',
      (tester) async {
    await tester.runAsync(() async {
      final ramp = await paint((cv) => cv.drawRect(
          const ui.Rect.fromLTWH(0, 0, 64, 128),
          ui.Paint()
            ..shader = ui.Gradient.linear(const ui.Offset(0, 0), const ui.Offset(0, 128),
                const [ui.Color(0xFF202020), ui.Color(0xFFFFFFFF)])));
      AssetLibrary.instance.debugSetStrips([
        [ramp],
      ]);
      final bg = background();
      for (var step = 0; step < 24; step++) {
        final col = await column(bg);
        for (var y = 1; y < col.length; y++) {
          expect((col[y] - col[y - 1]).abs(), lessThan(8),
              reason: 'seam at $y, step $step');
        }
        expect(col.every((v) => v >= 0x20 * ParallaxBackground.dim - 2), isTrue,
            reason: 'gap at step $step');
        bg.update(8);
      }
    });
  });

  testWidgets('tiles are never mirrored', (tester) async {
    await tester.runAsync(() async {
      // A bright mark in the top-left corner of a dark tile.
      final marked = await paint((cv) {
        cv.drawRect(const ui.Rect.fromLTWH(0, 0, 64, 128), ui.Paint()..color = const ui.Color(0xFF000000));
        cv.drawRect(const ui.Rect.fromLTWH(0, 24, 20, 20), ui.Paint()..color = const ui.Color(0xFFFFFFFF));
      });
      AssetLibrary.instance.debugSetStrips([
        [marked],
      ]);
      final bg = background();
      for (var step = 0; step < 10; step++) {
        final out = ui.PictureRecorder();
        bg.render(ui.Canvas(out));
        final h = config.gameHeight.floor();
        final px = (await (await out.endRecording().toImage(600, h)).toByteData())!
            .buffer
            .asUint8List();
        var left = 0, right = 0;
        for (var y = 0; y < h; y++) {
          if (px[(y * 600 + 60) * 4] > 100) left++;
          if (px[(y * 600 + 540) * 4] > 100) right++;
        }
        expect(right, 0, reason: 'mark on the right at step $step');
        expect(left, greaterThan(0), reason: 'no mark at step $step');
        bg.update(9);
      }
    });
  });

  testWidgets('part II of a level opens on scene II', (tester) async {
    await tester.runAsync(() async {
      final a = await solid(const ui.Color(0xFF100000));
      final b = await solid(const ui.Color(0xFF200000));
      final c = await solid(const ui.Color(0xFF300000));
      AssetLibrary.instance.debugSetStrips([
        [a, b, c],
      ]);
      // Sector 1 is the second part of level 1.
      final game = TyrianGame()..vessel = Vessel();
      expect(game.partForIndex(0), 0);
      expect(game.partForIndex(1), 1);
      expect(background(sector: 0).debugTiles.first.first, same(a));
      final second = background(sector: 1).debugTiles.first;
      expect(second.first, same(b));
      expect(second[1], same(c), reason: 'scenes follow in order');
    });
  });

  testWidgets('dust never shows the same tile twice running, and a sector '
      'always deals the same order', (tester) async {
    await tester.runAsync(() async {
      final pool = [
        for (var i = 1; i <= 3; i++) await solid(ui.Color.fromARGB(255, i * 40, 0, 0)),
      ];
      final empty = await solid(const ui.Color(0xFF000000));
      AssetLibrary.instance.debugSetStrips([
        [empty],
        [empty],
        pool,
      ]);
      // Every pair of neighbours ever on screen differs, and the same sector
      // lays the same tiles.
      List<List<ui.Image>> run(int sector) {
        final bg = background(sector: sector);
        final shots = <List<ui.Image>>[];
        for (var i = 0; i < 60; i++) {
          shots.add(bg.debugTiles[2].toList());
          bg.update(4);
        }
        return shots;
      }

      final first = run(3);
      for (final shot in first) {
        for (var i = 1; i < shot.length; i++) {
          expect(identical(shot[i], shot[i - 1]), isFalse, reason: 'repeat in $shot');
        }
      }
      final again = run(3);
      for (var i = 0; i < first.length; i++) {
        expect(again[i], first[i]);
      }
    });
  });

  testWidgets('a new zone in flight arrives from the top', (tester) async {
    await tester.runAsync(() async {
      final old = await solid(const ui.Color(0xFF400000));
      final next = await solid(const ui.Color(0xFF004000));
      AssetLibrary.instance.debugSetStrips([
        [old],
      ]);
      final bg = background(state: GameState.playing);
      final before = bg.debugTiles.first.toList();
      AssetLibrary.instance.debugSetStrips([
        [next],
      ]);
      bg.update(1 / 60);
      final after = bg.debugTiles.first;
      // Nothing on screen was swapped.
      for (var i = 0; i < before.length; i++) {
        expect(after[i], same(before[i]), reason: 'tile $i swapped');
      }
      // Scroll until a new tile is placed: it is the new zone's, at the top.
      for (var i = 0; i < 200 && bg.debugTiles.first.last == old; i++) {
        bg.update(1);
      }
      expect(bg.debugTiles.first.last, same(next));
      expect(bg.debugTiles.first.first, same(old));
    });
  });

  testWidgets('a new zone while the player is not flying cuts straight to it',
      (tester) async {
    await tester.runAsync(() async {
      final old = await solid(const ui.Color(0xFF400000));
      final next = await solid(const ui.Color(0xFF004000));
      AssetLibrary.instance.debugSetStrips([
        [old],
      ]);
      final bg = background(state: GameState.comCenter);
      AssetLibrary.instance.debugSetStrips([
        [next],
      ]);
      bg.update(1 / 60);
      expect(bg.debugTiles.first.every((t) => identical(t, next)), isTrue);
    });
  });

  test('strips.json resolves scenes per level and pools per density tier', () {
    final meta = {
      'version': 2,
      'layers': [
        {
          'levels': [
            for (var z = 0; z < 7; z++) ['layer_0_z${z}_a.webp', 'layer_0_z${z}_b.webp'],
          ],
        },
        {},
        {
          'tiers': [
            for (var g = 0; g < 4; g++) ['layer_2_d${g}_1.webp'],
          ],
        },
      ],
    };
    expect(AssetLibrary.stripKeysFor(meta, 'x', 0, 3), [
      'skins/x/backgrounds/layer_0_z3_a.webp',
      'skins/x/backgrounds/layer_0_z3_b.webp',
    ]);
    // Zone 4 is level 5: tier 2.
    expect(AssetLibrary.stripKeysFor(meta, 'x', 2, 4), ['skins/x/backgrounds/layer_2_d2_1.webp']);
    // A layer without strips, a missing layer and no file at all fall back.
    expect(AssetLibrary.stripKeysFor(meta, 'x', 1, 0), isEmpty);
    expect(AssetLibrary.stripKeysFor(meta, 'x', 3, 0), isEmpty);
    expect(AssetLibrary.stripKeysFor(null, 'x', 0, 0), isEmpty);
  });

  test('density rises with the level and holds from level 7', () {
    expect([for (var l = 1; l <= 9; l++) BgZones.densityFor(l)], [0, 0, 1, 1, 2, 2, 3, 3, 3]);
  });
}
