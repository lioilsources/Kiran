import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/ui/comcenter/boss_backdrop.dart';

/// The boss behind the ComCenter (Prompts/38 phase 7).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  double panels(WidgetTester tester) => tester
      .widget<Opacity>(
        find.ancestor(of: find.text('PANELS'), matching: find.byType(Opacity)),
      )
      .opacity;

  BossBackdropState boss(WidgetTester tester) =>
      tester.state(find.byType(BossBackdrop));

  Future<void> show(WidgetTester tester, String skin, {bool intro = true}) =>
      tester.pumpWidget(
        MaterialApp(
          home: BossBackdrop(
            skinId: skin,
            intro: intro,
            child: const Center(child: Text('PANELS')),
          ),
        ),
      );

  /// Real time for the decoder, then a frame.
  Future<void> real(WidgetTester tester, int ms) async {
    await tester.runAsync(
      () => Future<void>.delayed(Duration(milliseconds: ms)),
    );
    await tester.pump();
  }

  /// The clip's frames wait on the test's clock, the decoder on real time.
  Future<void> play(WidgetTester tester, int ms) async {
    for (var t = 0; t < ms; t += 62) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 4)),
      );
      await tester.pump(const Duration(milliseconds: 62));
    }
  }

  testWidgets('the boss blinks, then the panels come up', (tester) async {
    await show(tester, 'default');
    await real(tester, 300);
    expect(boss(tester).intro, isTrue);
    expect(panels(tester), 0);
    await play(tester, 1000);
    expect(boss(tester).intro, isTrue);
    await play(tester, 3000);
    expect(boss(tester).intro, isFalse);
    expect(panels(tester), 1);
  });

  testWidgets('a tap skips the entrance', (tester) async {
    await show(tester, 'abadox');
    await real(tester, 300);
    expect(boss(tester).intro, isTrue);
    await tester.tap(find.text('PANELS'), warnIfMissed: false);
    await tester.pump();
    expect(boss(tester).intro, isFalse);
    expect(panels(tester), 1);
  });

  testWidgets('without a clip the panels come at once', (tester) async {
    await show(tester, 'no_such_skin');
    await real(tester, 100);
    await tester.pump(const Duration(milliseconds: 500));
    expect(boss(tester).intro, isFalse);
    expect(panels(tester), 1);
  });

  testWidgets('no entrance when asked for none', (tester) async {
    await show(tester, 'default', intro: false);
    expect(panels(tester), 1);
    await real(tester, 300);
    expect(boss(tester).intro, isFalse);
  });

  testWidgets('a pad press in the entrance skips it and launches nothing', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    const channel = MethodChannel('com.tyrian/gamepad');
    final messenger = tester.binding.defaultBinaryMessenger;
    var pad = <String, Object>{};
    messenger.setMockMethodCallHandler(channel, (_) async => [pad]);
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final game = TyrianGame()..vessel = Vessel();
    game.vessel.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    var launches = 0;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ComCenterScreen(game: game, onStart: () => launches++),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 200));
    boss(tester).debugHoldIntro();
    await tester.pump(const Duration(milliseconds: 100));
    expect(boss(tester).intro, isTrue);
    pad = {'start': true};
    await tester.pump(const Duration(milliseconds: 150));
    pad = {};
    await tester.pump(const Duration(milliseconds: 50));
    expect(boss(tester).intro, isFalse);
    expect(launches, 0);
    await tester.pump(const Duration(milliseconds: 150));
    pad = {'start': true};
    await tester.pump(const Duration(milliseconds: 150));
    expect(launches, 1);
  });

  test('a skin with its clip plays it; the rest show their still', () {
    for (final s in kSkins) {
      expect(
        [BossBackdrop.clipOf(s.id), BossBackdrop.stillOf(s.id)],
        everyElement(startsWith('assets/skins/${s.id}/ui/')),
      );
    }
  });
}
