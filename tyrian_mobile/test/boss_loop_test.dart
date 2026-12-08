import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/services/boss_loop.dart';

void main() {
  testWidgets('the loop walks the sheet row by row and wraps', (tester) async {
    final rec = ui.PictureRecorder();
    ui.Canvas(rec);
    final img = await tester.runAsync(() => rec.endRecording().toImage(4, 4));
    final loop = BossLoop(image: img!, frames: 48, cols: 8, cell: 320, fps: 16, pad: 640 / 560);
    expect(loop.frameAt(0), const ui.Rect.fromLTWH(0, 0, 320, 320));
    expect(loop.frameAt(9 / 16), const ui.Rect.fromLTWH(320, 320, 320, 320));
    expect(loop.frameAt(47 / 16).topLeft, const ui.Offset(7 * 320, 5 * 320));
    expect(loop.frameAt(48 / 16), loop.frameAt(0));
    expect(loop.frameAt(3 + 1 / 16), loop.frameAt(1 / 16));
  });
}
