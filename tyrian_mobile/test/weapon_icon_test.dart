import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/ui/comcenter/weapon_icon.dart';
import 'package:flame/components.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'dart:ui' as ui;

/// The drawn weapon icons (plan 39, §4.1) are 40 pt on a full canvas and
/// 30 pt compact, shrunk to a short chip; with them in place the loadout
/// still fits wide screens in every language. Portrait phones draw no chip
/// icon at all (the chips are too narrow), which the last test pins.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ModsState.instance.reset();
  });
  tearDown(() {
    for (final id in ids) {
      AssetLibrary.instance.debugSetWeaponIcon(id, null);
    }
  });

  Future<void> giveIcons(WidgetTester tester) async {
    final image = await tester.runAsync(() {
      final r = ui.PictureRecorder();
      ui.Canvas(r).drawCircle(
        const ui.Offset(32, 32),
        28,
        ui.Paint()..color = const ui.Color(0xFFFFAA00),
      );
      return r.endRecording().toImage(64, 64);
    });
    for (final id in ids) {
      AssetLibrary.instance.debugSetWeaponIcon(id, Sprite(image!));
    }
  }

  Future<TyrianGame> pump(
    WidgetTester tester,
    Locale locale, {
    Size size = const Size(375, 812),
  }) async {
    tester.view.physicalSize = size * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final game = TyrianGame()..vessel = Vessel();
    final v = game.vessel;
    v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun).upgrade();
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
    v.nextWeaponLevel = 2;
    v.credit = 123456789;
    v.score = 1234567;

    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          backgroundColor: Colors.black,
          body: ComCenterScreen(game: game, onStart: () {}),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 50));
    return game;
  }

  for (final size in const [
    Size(1280, 720),
    Size(960, 540),
    Size(1920, 1080),
  ]) {
    for (final locale in const [
      Locale('en'),
      Locale('cs'),
      Locale('de'),
      Locale('ru'),
      Locale('ja'),
    ]) {
      testWidgets('weapon icons fit $size ($locale)', (tester) async {
        await giveIcons(tester);
        await pump(tester, locale, size: size);
        final found = find.byType(WeaponIcon);
        // 4 chip families on three gun rows, plus the generator.
        expect(found.evaluate().length, greaterThanOrEqualTo(10));
        for (var i = 0; i < found.evaluate().length; i++) {
          expect(
            tester.getSize(found.at(i)).height,
            greaterThanOrEqualTo(24),
            reason: '$size $locale',
          );
        }
      });
    }
  }

  testWidgets('the generator row shows its drawn icon', (tester) async {
    await giveIcons(tester);
    await pump(tester, const Locale('en'), size: const Size(1280, 720));
    expect(
      tester
          .widgetList<WeaponIcon>(find.byType(WeaponIcon))
          .where((w) => w.id == 'gen'),
      hasLength(1),
    );
  });

  testWidgets('a portrait phone keeps its chips text only', (tester) async {
    await giveIcons(tester);
    await pump(tester, const Locale('en'));
    final chips = find
        .byType(WeaponIcon)
        .evaluate()
        .where((e) => (e.widget as WeaponIcon).id != 'gen');
    expect(chips, isEmpty);
  });

  testWidgets('without a sheet or a shot sprite there is no empty plate', (
    tester,
  ) async {
    await pump(tester, const Locale('en'), size: const Size(1280, 720));
    final found = find.byType(WeaponIcon);
    for (var i = 0; i < found.evaluate().length; i++) {
      expect(tester.getSize(found.at(i)).width, 0);
    }
  });
}

const ids = ['bubble', 'vulcan', 'blaster', 'starg', 'laser', 'gen'];
