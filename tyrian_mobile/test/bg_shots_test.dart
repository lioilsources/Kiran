import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/rendering/parallax_bg.dart';
import 'package:tyrian_mobile/services/asset_library.dart';

const _out = String.fromEnvironment('SHOT_OUT');
const _only = String.fromEnvironment('SHOT_SKINS');

/// One picture per skin: its seven levels side by side, drawn by the game's
/// own background renderer from the baked strips, a few seconds into each
/// level's first part (plan 39, phase 4). Runs only with
/// `--dart-define=SHOT_OUT=/some/dir` (and optionally SHOT_SKINS=a,b).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('background strips per level', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final skins = _only.isNotEmpty
        ? _only.split(',')
        : [
            for (final d in Directory('assets/skins').listSync())
              if (File('${d.path}/backgrounds/strips.json').existsSync())
                d.path.split('/').last,
          ];
    const w = 270, h = 600;
    final before = config.gameHeight;
    config.gameHeight = config.gameWidth * h / w;
    addTearDown(() => config.gameHeight = before);
    for (final skin in skins..sort()) {
      await tester.runAsync(() async {
        await AssetLibrary.instance.loadSkin(skin);
        final rec = ui.PictureRecorder();
        final sheet = ui.Canvas(rec);
        for (var z = 0; z < 7; z++) {
          await AssetLibrary.instance.loadZoneBackgrounds(z);
          final game = TyrianGame()..vessel = Vessel();
          game.currentSectorIndex = z * 3;
          final bg = ParallaxBackground()
            ..game = game
            ..loadLayers()
            ..setLevel(z + 1);
          for (var i = 0; i < 90; i++) {
            bg.update(1 / 30);
          }
          sheet.save();
          sheet.translate(z * (w + 6.0), 0);
          sheet.scale(w / config.gameWidth);
          sheet.clipRect(
            ui.Rect.fromLTWH(0, 0, config.gameWidth, config.gameHeight),
          );
          sheet.drawColor(const ui.Color(0xFF000000), ui.BlendMode.src);
          bg.render(sheet);
          sheet.restore();
        }
        final img = await rec.endRecording().toImage(7 * (w + 6), h);
        final png = await img.toByteData(format: ui.ImageByteFormat.png);
        File('$_out/bg_$skin.png')
          ..createSync(recursive: true)
          ..writeAsBytesSync(png!.buffer.asUint8List());
      });
    }
  }, skip: _out.isEmpty);
}
