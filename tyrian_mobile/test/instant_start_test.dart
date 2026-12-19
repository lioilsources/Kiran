import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/services/save_service.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/ui/pause_menu.dart';

/// Plan 35: the launch opens in the last skin, and the pause menu switches
/// between owned weapons.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  /// Front: Blaster fitted, Bubble Gun and Vulcan Cannon owned. Left: one gun.
  Vessel pilot() {
    final v = Vessel();
    v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun).upgrade();
    v.fitWeapon(DevType.blaster, WeaponSlot.frontGun);
    v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
    return v;
  }

  test('launch skin: unknown or missing keeps the default', () {
    final lib = AssetLibrary.instance;
    lib.startWith(null);
    expect(lib.skinId, 'default');
    lib.startWith('no_such_skin');
    expect(lib.skinId, 'default');
    lib.startWith('galaga');
    expect(lib.skinId, 'galaga');
    lib.startWith('default');
  });

  group('cycleWeapon', () {
    test('goes round the owned weapons in shop order, keeping levels', () {
      final v = pilot();
      final credit = v.credit;
      final names = [
        for (var i = 0; i < 3; i++) v.cycleWeapon(WeaponSlot.frontGun)!.name,
      ];
      expect(names, [
        DevType.bubbleGun.name,
        DevType.vulcanCannon.name,
        DevType.blaster.name,
      ]);
      expect(v.hangarEntry(DevType.bubbleGun.name, WeaponSlot.frontGun)!.level, 1);
      expect(v.ownedFor(WeaponSlot.frontGun), hasLength(3));
      expect(v.credit, credit);
      expect(v.cycleWeapon(WeaponSlot.frontGun, -1)!.name,
          DevType.vulcanCannon.name);
    });

    test('nothing to switch to changes nothing', () {
      final v = pilot();
      expect(v.cycleWeapon(WeaponSlot.leftGun), isNull);
      expect(v.cycleWeapon(WeaponSlot.rightGun), isNull);
      expect(v.getDevice(WeaponSlot.leftGun)!.name, DevType.smallBubble.name);
    });

    test('an emptied slot gets its owned weapon back', () {
      final v = pilot();
      v.sellFitted(WeaponSlot.frontGun);
      expect(v.cycleWeapon(WeaponSlot.frontGun)!.name, DevType.bubbleGun.name);
    });
  });

  group('SaveService.saveFitted', () {
    Future<Map<String, dynamic>> saved() async =>
        (await SaveService.loadGameState())!;

    Future<void> store(Vessel v) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('game_state',
          jsonEncode({'saveVersion': 2, 'level': 7, ...v.toSaveMap()}));
    }

    test('the next launch flies with the switched weapon', () async {
      final v = pilot();
      await store(v);
      final before = await saved();
      v.credit += 5000; // collected since the level began
      final fitted = v.cycleWeapon(WeaponSlot.frontGun)!;
      await SaveService.saveFitted(WeaponSlot.frontGun.index, fitted.name);

      final after = await saved();
      expect(after['level'], 7);
      expect(after['credit'], before['credit']);
      final loaded = Vessel()..loadFromSave(after);
      expect(loaded.getDevice(WeaponSlot.frontGun)!.name, DevType.bubbleGun.name);
      expect(loaded.getDevice(WeaponSlot.frontGun)!.level, 1);
      expect(loaded.getDevice(WeaponSlot.leftGun)!.name, DevType.smallBubble.name);
      expect(loaded.ownedFor(WeaponSlot.frontGun), hasLength(3));
    });

    test('a weapon the save does not hold leaves it alone', () async {
      await store(pilot());
      final before = await saved();
      await SaveService.saveFitted(WeaponSlot.frontGun.index, DevType.laser.name);
      await SaveService.saveFitted(WeaponSlot.rightGun.index, DevType.bubbleGun.name);
      expect(await saved(), before);
    });
  });

  testWidgets('the pause menu lists only slots with a choice and switches',
      (tester) async {
    final game = TyrianGame()..vessel = pilot();
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Stack(children: [
          PauseMenu(game: game, onResume: () {}, onSkins: () {}),
        ]),
      ),
    ));
    await tester.pump();
    expect(find.textContaining('FRONT: '), findsOneWidget);
    expect(find.textContaining('LEFT: '), findsNothing);
    expect(find.textContaining('RIGHT: '), findsNothing);

    await tester.tap(find.textContaining('FRONT: '));
    await tester.pump();
    expect(game.vessel.getDevice(WeaponSlot.frontGun)!.name,
        DevType.bubbleGun.name);
    expect(find.textContaining('FRONT: '), findsOneWidget);
    await tester.pumpWidget(const SizedBox()); // stops the pad timer
  });
}
