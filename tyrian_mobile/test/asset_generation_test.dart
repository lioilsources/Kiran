import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a hull drawn while a skin loads is drawn again after', (
    tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (_) async => Directory.systemTemp.path,
    );
    final lib = AssetLibrary.instance;
    await tester.runAsync(() async {
      final load = lib.loadSkin('abadox');
      // What a painter built while the skin loads remembers.
      final during = lib.generation;
      await load;
      // Painters repaint when the generation differs: it must, now.
      expect(lib.generation, isNot(during));
      expect(lib.vesselFramesFor(kHulls.first.id), isNotEmpty);
    });
  });
}
