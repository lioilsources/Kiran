import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/gamepad_input.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/ui/campaign_map.dart';

/// Menus follow the Steam convention: A confirms, B goes back.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('A confirms; B and View go back', () {
    const a = GamepadState(buttonA: true);
    const b = GamepadState(buttonB: true);
    const view = GamepadState(back: true);
    expect((a.menuConfirm, a.menuBack), (true, false));
    expect((b.menuConfirm, b.menuBack), (false, true));
    expect((view.menuConfirm, view.menuBack), (false, true));
  });

  group('campaign map', () {
    const channel = MethodChannel('com.tyrian/gamepad');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    var pads = <Map<String, Object>>[];

    setUp(() {
      platform.mobileOverride = true;
      pads = [{}];
      messenger.setMockMethodCallHandler(channel, (_) async => pads);
    });
    tearDown(() {
      platform.mobileOverride = null;
      platform.mobileLandscape = false;
      messenger.setMockMethodCallHandler(channel, null);
    });

    Future<(int, int)> press(WidgetTester tester, String button,
        {bool heldFromBefore = false}) async {
      var launches = 0, backs = 0;
      if (heldFromBefore) pads = [{button: true}];
      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: CampaignMapScreen(
            game: TyrianGame()..campaign = CampaignState(),
            onLaunch: (_) => launches++,
            onBack: () => backs++,
          ),
        ),
      ));
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      pads = [{button: true}];
      for (var i = 0; i < 5; i++) {
        await tester.pump(const Duration(milliseconds: 20));
      }
      await tester.pumpWidget(const SizedBox());
      return (launches, backs);
    }

    testWidgets('A launches', (t) async => expect(await press(t, 'a'), (1, 0)));
    testWidgets('B leaves', (t) async => expect(await press(t, 'b'), (0, 1)));
    testWidgets('a button held since before does nothing', (t) async =>
        expect(await press(t, 'a', heldFromBefore: true), (0, 0)));
  });

  test('the shop hint names A in every language', () {
    final arbs = Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.arb'));
    for (final f in arbs) {
      final hint = RegExp('"padControlsHint": "(.*)"')
          .firstMatch(f.readAsStringSync())
          ?.group(1);
      if (hint == null) continue;
      expect(hint, contains('[A]'), reason: f.path);
      expect(hint, isNot(contains('[B]')), reason: f.path);
    }
  });
}
