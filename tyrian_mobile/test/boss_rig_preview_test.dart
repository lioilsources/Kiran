import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/entities/boss_rig.dart';
import 'package:tyrian_mobile/game/boss_rigs.dart';
import 'package:tyrian_mobile/rendering/boss_mesh.dart';

/// Renders every rigged boss through a second of motion, for eyeballing the
/// rigs: `BOSS_PREVIEW=dir flutter test test/boss_rig_preview_test.dart`
/// writes `skin_frame.png` files there. Skipped without the variable.
void main() {
  final out = Platform.environment['BOSS_PREVIEW'];
  testWidgets('preview rigged bosses', (tester) async {
    await tester.runAsync(() async {
      Directory(out!).createSync(recursive: true);
      final only = Platform.environment['BOSS_PREVIEW_SKINS']?.split(',');
      final mesh = BossMesh();
      for (final e in kBossRigs.entries) {
        if (only != null && !only.contains(e.key)) continue;
        final bytes =
            File('assets/skins/${e.key}/sprites/rododendron.png').readAsBytesSync();
        final codec = await ui.instantiateImageCodec(bytes, targetWidth: 256, targetHeight: 256);
        final image = (await codec.getNextFrame()).image;
        final src = ui.Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
        final pose = BossPose();
        const frames = 12;
        for (var f = 0; f < frames; f++) {
          pose
            ..t = f / frames * 2.2
            ..energy = 1
            ..blink = (f == 4 || f == 5) ? (f == 4 ? 0.7 : 1.0) : 0;
          final rec = ui.PictureRecorder();
          final c = ui.Canvas(rec);
          c.drawRect(const ui.Rect.fromLTWH(0, 0, 320, 320),
              ui.Paint()..color = const ui.Color(0xFF202020));
          mesh.draw(c, image, src, e.value, pose,
              x: 160, y: 160, angle: 0, scale: 1);
          final img = await rec.endRecording().toImage(320, 320);
          final png = await img.toByteData(format: ui.ImageByteFormat.png);
          File('$out/${e.key}_${f.toString().padLeft(2, '0')}.png')
              .writeAsBytesSync(png!.buffer.asUint8List());
        }
        mesh.clear();
      }
    });
  }, skip: out == null);
}
