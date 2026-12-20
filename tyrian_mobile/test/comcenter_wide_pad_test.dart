import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/last_input.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/device.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/ui/comcenter/full_layout.dart';
import 'package:tyrian_mobile/ui/comcenter/zone_cursor.dart';

/// The wide ComCenter through the pad's channel (Prompts/38 phase 2).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.tyrian/gamepad');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var pad = <String, Object>{};
  var launches = 0;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ModsState.instance.reset();
    pad = {};
    launches = 0;
    messenger.setMockMethodCallHandler(channel, (_) async => [pad]);
  });
  tearDown(() {
    LastInput.use(InputDevice.touch);
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> wait(WidgetTester tester, int ms) async {
    for (var t = 0; t < ms; t += 20) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> hold(
    WidgetTester tester,
    Map<String, Object> state,
    int ms,
  ) async {
    pad = state;
    await wait(tester, ms);
    pad = {};
    await wait(tester, 60);
  }

  Future<void> press(WidgetTester tester, String b) =>
      hold(tester, {b: true}, 60);

  /// FRONT: Vulcan flies, Bubble waits. LEFT: Bubble. RIGHT: empty.
  Future<Vessel> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final game = TyrianGame()..vessel = Vessel();
    final v = game.vessel;
    v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
    v.nextWeaponLevel = 2;
    v.credit = 123456789;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ComCenterScreen(game: game, onStart: () => launches++),
        ),
      ),
    );
    await wait(tester, 60);
    return v;
  }

  Device? front(Vessel v) => v.getDevice(WeaponSlot.frontGun);
  CcZone? zone(WidgetTester tester) =>
      tester.widget<FullLayout>(find.byType(FullLayout)).zone;

  testWidgets('A upgrades the gun that flies', (tester) async {
    final v = await open(tester);
    await press(tester, 'a');
    expect((front(v)!.name, front(v)!.level), (DevType.vulcanCannon.name, 1));
    await wait(tester, 1300);
  });

  testWidgets('moving over a chip changes nothing; A fits or buys it', (
    tester,
  ) async {
    final v = await open(tester);
    await hold(tester, {'lx': -1.0}, 60);
    expect(front(v)!.name, DevType.vulcanCannon.name);
    expect(find.text('FIT'), findsOneWidget);
    await press(tester, 'a');
    expect(front(v)!.name, DevType.bubbleGun.name);
    expect(v.credit, 123456789);
    await press(tester, 'dr');
    await press(tester, 'dr');
    expect(find.text('BUY'), findsOneWidget);
    await press(tester, 'a');
    expect(front(v)!.name, DevType.frontWeapons[2].name);
    expect(v.credit, 123456789 - DevType.frontWeapons[2].price);
    await wait(tester, 1300);
  });

  testWidgets('a short X sells nothing, a held one sells', (tester) async {
    final v = await open(tester);
    await hold(tester, {'x': true}, 200);
    expect(front(v), isNotNull);
    await hold(tester, {'x': true}, 500);
    expect(front(v), isNull);
    await wait(tester, 1300);
  });

  testWidgets('the right stick picks SELL, which A must hold', (tester) async {
    final v = await open(tester);
    await hold(tester, {'rx': 1.0}, 60);
    await press(tester, 'a');
    expect((front(v)!.level, v.credit), (0, 123456789));
    await hold(tester, {'a': true}, 500);
    expect(front(v), isNull);
    expect(
      v.hangarEntry(DevType.bubbleGun.name, WeaponSlot.frontGun),
      isNotNull,
    );
    await wait(tester, 1300);
  });

  testWidgets('moving away while holding sells nothing', (tester) async {
    final v = await open(tester);
    pad = {'x': true};
    await wait(tester, 200);
    pad = {'x': true, 'dd': true};
    await wait(tester, 600);
    pad = {};
    await wait(tester, 60);
    expect(front(v), isNotNull);
    expect(v.getDevice(WeaponSlot.leftGun), isNotNull);
  });

  testWidgets('a held stick repeats: down to the launch button', (
    tester,
  ) async {
    await open(tester);
    await hold(tester, {'ly': 1.0}, 900);
    expect(zone(tester), CcZone.bar);
  });

  testWidgets('RB walks the zones; B and A launch, up leads back', (
    tester,
  ) async {
    await open(tester);
    expect(zone(tester), CcZone.loadout);
    await press(tester, 'rb');
    expect(zone(tester), CcZone.skins);
    await press(tester, 'b');
    expect(zone(tester), CcZone.bar);
    await press(tester, 'du');
    expect(zone(tester), CcZone.skins);
    await press(tester, 'b');
    expect(launches, 0);
    await press(tester, 'a');
    expect(launches, 1);
  });

  testWidgets('Start launches from the skins', (tester) async {
    await open(tester);
    await press(tester, 'rb');
    await press(tester, 'start');
    expect(launches, 1);
  });

  testWidgets('nothing held since the flight counts', (tester) async {
    pad = {
      'a': true, 'x': true, 'b': true, 'rb': true, 'start': true, //
      'ly': 1.0, 'rx': 1.0,
    };
    final v = await open(tester);
    await wait(tester, 900);
    expect(launches, 0);
    expect(zone(tester), CcZone.loadout);
    expect((front(v)!.level, v.credit), (0, 123456789));
  });

  testWidgets('a locked chip does nothing but describe itself', (tester) async {
    final v = await open(tester);
    await press(tester, 'dr');
    await press(tester, 'dr');
    expect(find.textContaining('Unlocks at'), findsOneWidget);
    await press(tester, 'a');
    expect(v.credit, 123456789);
    await wait(tester, 3000);
  });

  testWidgets('keys: E and Enter sell; letters go to the pilot name', (
    tester,
  ) async {
    final v = await open(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyE);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(front(v), isNull);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.keyS), isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pump();
    expect(launches, 0);
    expect(await tester.sendKeyEvent(LogicalKeyboardKey.keyS), isTrue);
    await wait(tester, 1300);
  });
}
