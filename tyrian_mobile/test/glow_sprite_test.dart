import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/rendering/glow_sprite.dart';

const _out = String.fromEnvironment('SHOT_OUT');

/// Enemy shots and pickups glow so they read on any ground (dogfood
/// 2026-12-23): brighter than a dark background, darker than a pale one.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<List<int>> pixel(
    ui.Color ground,
    void Function(ui.Canvas) draw,
    ui.Offset at,
  ) async {
    final rec = ui.PictureRecorder();
    final c = ui.Canvas(rec);
    c.drawColor(ground, ui.BlendMode.src);
    draw(c);
    final img = await rec.endRecording().toImage(120, 60);
    final px = (await img.toByteData())!.buffer.asUint8List();
    final i = (at.dy.round() * 120 + at.dx.round()) * 4;
    if (_out.isNotEmpty) {
      final png = await img.toByteData(format: ui.ImageByteFormat.png);
      File('$_out/glow_${ground.toARGB32().toRadixString(16)}.png')
        ..createSync(recursive: true)
        ..writeAsBytesSync(png!.buffer.asUint8List());
    }
    return [px[i], px[i + 1], px[i + 2]];
  }

  void scene(ui.Canvas c) {
    final b = GlowBatch()..add(30, 30, 14, config.enemyShotGlowColor);
    b.render(c);
    c.drawCircle(
      const ui.Offset(30, 30),
      3,
      ui.Paint()..color = const ui.Color(0xFFFFD0C0),
    );
    GlowSprite.draw(c, const ui.Offset(90, 30), 20, const ui.Color(0xFF00FF00));
    c.drawRect(
      const ui.Rect.fromLTWH(84, 24, 12, 12),
      ui.Paint()..color = const ui.Color(0xFF208020),
    );
  }

  testWidgets('a glow lifts a shot off a dark ground', (tester) async {
    await tester.runAsync(() async {
      final p = await pixel(
        const ui.Color(0xFF101828),
        scene,
        const ui.Offset(30, 38),
      );
      expect(p[0], greaterThan(0x10 + 60));
    });
  });

  testWidgets('a glow still shows on a pale ground, as a dark rim', (
    tester,
  ) async {
    await tester.runAsync(() async {
      const ground = ui.Color(0xFFE8E0D0);
      final p = await pixel(ground, scene, const ui.Offset(30, 46));
      final sum = p[0] + p[1] + p[2];
      expect(sum, lessThan(0xE8 + 0xE0 + 0xD0 - 30));
    });
  });
}
