import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/last_input.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/ui/com_center.dart';

/// Launching from the shop with a pad: the button is drawn on the launch
/// button, and B gets there without walking the skins.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.tyrian/gamepad');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var pads = <Map<String, Object>>[];
  var launches = 0;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    platform.mobileOverride = true;
    pads = [{}];
    launches = 0;
    messenger.setMockMethodCallHandler(channel, (_) async => pads);
  });
  tearDown(() {
    platform.mobileOverride = null;
    platform.mobileLandscape = false;
    LastInput.use(InputDevice.touch);
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> press(WidgetTester tester, String button) async {
    pads = [{button: true}];
    await settle(tester);
    pads = [{}];
    await settle(tester);
  }

  Future<TyrianGame> open(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final game = TyrianGame()..vessel = Vessel();
    final v = game.vessel;
    v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    v.credit = 123456789;
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ComCenterScreen(game: game, onStart: () => launches++),
      ),
    ));
    await settle(tester);
    return game;
  }

  testWidgets('B goes to the launch button, A launches', (tester) async {
    await open(tester);
    await press(tester, 'dr');
    await press(tester, 'b');
    expect(launches, 0);
    await press(tester, 'a');
    expect(launches, 1);
  });

  testWidgets('Start launches from anywhere', (tester) async {
    await open(tester);
    await press(tester, 'start');
    expect(launches, 1);
  });

  testWidgets('a button held since the flight neither buys nor launches',
      (tester) async {
    pads = [{'a': true, 'start': true, 'x': true}];
    final game = await open(tester);
    expect(launches, 0);
    expect(game.vessel.credit, 123456789);
    expect(game.vessel.getDevice(WeaponSlot.frontGun)?.level, 0);
  });

  testWidgets('the row buttons name the button that presses them',
      (tester) async {
    await open(tester);
    LastInput.use(InputDevice.pad);
    await tester.pump();
    expect(find.textContaining('[A]'), findsWidgets);
    expect(find.textContaining('[B]'), findsNothing);
  });

  testWidgets('the launch button shows its pad button, not under a finger',
      (tester) async {
    LastInput.use(InputDevice.touch);
    await open(tester);
    LastInput.use(InputDevice.touch);
    await tester.pump();
    expect(find.byIcon(Icons.menu), findsNothing);
    LastInput.use(InputDevice.pad);
    await tester.pump();
    expect(find.byIcon(Icons.menu), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hull and shield have rows of their own under the generator',
      (tester) async {
    final v = (await open(tester)).vessel;
    for (var i = 0; i < 4; i++) {
      await press(tester, 'dd');
    }
    await press(tester, 'a');
    expect((v.hpMax, v.defence[Defence.hull]), (138, 1));
    await press(tester, 'dd');
    await press(tester, 'x');
    expect(v.getDevice(WeaponSlot.frontGun), isNotNull,
        reason: 'nothing to sell down here');
    await press(tester, 'a');
    expect((v.shieldMax.round(), v.defence[Defence.shield]), (110, 1));
    await press(tester, 'dd');
    await press(tester, 'a');
    expect(launches, 1, reason: 'the bar is the next step down');
    await tester.pump(const Duration(milliseconds: 1300));
  });
}
