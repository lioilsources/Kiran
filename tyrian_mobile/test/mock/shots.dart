import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/ui/comcenter/boss_backdrop.dart';
import 'package:tyrian_mobile/ui/ui_theme.dart';

/// Pictures of a screen with the skins' own fonts and art, for tests run with
/// `--dart-define=SHOT_OUT=/some/dir`. FLUTTER_ROOT must be exported.
Future<void> loadShotSkin(WidgetTester tester, String skin) async {
  // A picture wants the panels, not the boss's entrance.
  BossBackdrop.introEnabled = false;
  HttpOverrides.global = null;
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    const MethodChannel('plugins.flutter.io/path_provider'),
    (_) async => Directory.systemTemp.path,
  );
  await tester.runAsync(() async {
    await AssetLibrary.instance.loadSkin(skin);
    await AssetLibrary.instance.loadPreviews();
    // Roboto: what the texts without a skin font ask for here.
    final families = <String>{'MaterialIcons', 'Roboto'};
    for (final w in [FontWeight.normal, FontWeight.bold]) {
      families.addAll(
        UiTheme.forSkin(
              skin,
            ).styled(TextStyle(fontWeight: w)).fontFamilyFallback ??
            const [],
      );
    }
    await GoogleFonts.pendingFonts();
    // A test has no system fonts for the letters a skin's font lacks: stand
    // Arial in under google_fonts' own fallback name.
    for (final f in families) {
      final path = f == 'MaterialIcons'
          ? '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/'
                'material_fonts/MaterialIcons-Regular.otf'
          : '/System/Library/Fonts/Supplemental/Arial.ttf';
      final bytes = File(path).readAsBytesSync();
      await (FontLoader(
        f,
      )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
    }
  });
}

/// Lets pictures decode, then writes what is under [key] to [path].
Future<void> saveShot(WidgetTester tester, GlobalKey key, String path) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pump(const Duration(milliseconds: 100));
  // ignore: avoid_print
  print('${path.split('/').last} ${tester.takeException() ?? 'ok'}');
  await tester.runAsync(() async {
    final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final png = await (await b.toImage()).toByteData(
      format: ui.ImageByteFormat.png,
    );
    File(path)
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());
  });
}
