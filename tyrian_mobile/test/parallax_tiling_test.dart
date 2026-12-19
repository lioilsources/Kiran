import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/rendering/parallax_bg.dart';
import 'package:tyrian_mobile/services/asset_library.dart';

/// The background covers the whole field of a long phone, with no line where
/// one tile meets the next, wherever the scroll happens to be.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('no gap and no seam on a 20:9 field', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final before = config.gameHeight;
    final layers = AssetLibrary.instance.bgLayers;
    final kept = [...layers];
    addTearDown(() {
      config.gameHeight = before;
      layers
        ..clear()
        ..addAll(kept);
    });
    config.gameHeight = 600 * 20 / 9;

    await tester.runAsync(() async {
      // Dark at one end and bright at the other: a plain repeat jumps.
      final rec = ui.PictureRecorder();
      ui.Canvas(rec).drawRect(
          const ui.Rect.fromLTWH(0, 0, 64, 128),
          ui.Paint()
            ..shader = ui.Gradient.linear(const ui.Offset(0, 0),
                const ui.Offset(0, 128), const [ui.Color(0xFF202020), ui.Color(0xFFFFFFFF)]));
      layers
        ..clear()
        ..add(await rec.endRecording().toImage(64, 128));

      final bg = ParallaxBackground()
        ..game = (TyrianGame()..vessel = Vessel())
        ..loadLayers();
      for (var step = 0; step < 24; step++) {
        final out = ui.PictureRecorder();
        bg.render(ui.Canvas(out));
        final h = config.gameHeight.floor();
        final image = await out.endRecording().toImage(600, h);
        final Uint8List px =
            (await image.toByteData())!.buffer.asUint8List();
        int? last;
        for (var y = 0; y < h; y++) {
          final at = (y * 600 + 300) * 4;
          expect(px[at + 3], greaterThan(140), reason: 'gap at $y, step $step');
          if (last != null) {
            expect((px[at] - last).abs(), lessThan(8),
                reason: 'seam at $y, step $step');
          }
          last = px[at];
        }
        bg.update(8); // a good part of a tile
      }
    });
  });
}
