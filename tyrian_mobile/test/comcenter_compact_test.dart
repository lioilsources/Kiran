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
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/ui/comcenter/compact_layout.dart';
import 'package:tyrian_mobile/ui/comcenter/full_layout.dart';
import 'package:tyrian_mobile/ui/comcenter/ship_panel.dart';
import 'package:tyrian_mobile/ui/skin_selector.dart';

import 'mock/shots.dart';

/// The phone and the tablet with a controller (Prompts/38 §3.8).
///
/// Pictures: --dart-define=SHOT_OUT=/some/dir, see mock/shots.dart.
const _shots = String.fromEnvironment('SHOT_OUT');

Finder _key(String k) => find.byKey(ValueKey(k));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.tyrian/gamepad');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var pad = <String, Object>{};
  var launches = 0;
  final boundary = GlobalKey();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    platform.mobileOverride = true;
    platform.mobileLandscape = true;
    pad = {};
    launches = 0;
    messenger.setMockMethodCallHandler(channel, (_) async => [pad]);
  });
  tearDown(() {
    platform.mobileOverride = null;
    platform.mobileLandscape = false;
    LastInput.use(InputDevice.touch);
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> wait(WidgetTester tester, [int ms = 80]) async {
    for (var t = 0; t < ms; t += 20) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> press(WidgetTester tester, String b) async {
    pad = {b: true};
    await wait(tester);
    pad = {};
    await wait(tester);
  }

  Future<TyrianGame> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    Locale locale = const Locale('en'),
    String hull = 'falcon',
    List<ModSpec>? vault,
    EdgeInsets notch = EdgeInsets.zero,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final state = ModsState.instance..reset();
    state.unlockedHulls.addAll([for (final h in kHulls) h.id]);
    for (final m in vault ?? kMods) {
      state.vault.add(ModInstance('u_${m.id}', m.id));
    }
    final game = TyrianGame()..vessel = Vessel();
    final v = game.vessel..pilotName = 'OLIN';
    v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun).upgrade();
    v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
    v.credit = 123456789;
    v.score = 1234567;
    v.setHull(HullSpec.byId(hull));
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: RepaintBoundary(
          key: boundary,
          child: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(context).copyWith(padding: notch),
              child: Scaffold(
                backgroundColor: Colors.black,
                body: ComCenterScreen(
                  game: game,
                  onStart: () => launches++,
                  onHost: () {},
                  onJoin: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await wait(tester);
    return game;
  }

  if (_shots.isNotEmpty) {
    for (final skin in ['default', 'abadox', 'space_invaders']) {
      testWidgets('shots $skin', (tester) async {
        await loadShotSkin(tester, skin);
        for (final size in const [Size(844, 390), Size(667, 375)]) {
          await open(
            tester,
            size: size,
            locale: const Locale('cs'),
            hull: 'colossus',
          );
          final name = '$_shots/${skin}_${size.width.round()}';
          await press(tester, 'dr');
          await saveShot(tester, boundary, '${name}_1loadout.png');
          await press(tester, 'rb');
          await press(tester, 'dd');
          await saveShot(tester, boundary, '${name}_2hangar.png');
          await press(tester, 'rb');
          await saveShot(tester, boundary, '${name}_3skins.png');
        }
      });
    }
    return;
  }

  for (final size in const [
    Size(667, 375),
    Size(800, 360),
    Size(844, 390),
    Size(932, 430),
  ]) {
    for (final lang in ['en', 'cs', 'de', 'ru', 'ja']) {
      testWidgets('fits ${size.width.round()}x${size.height.round()} ($lang)', (
        tester,
      ) async {
        void check(String what) {
          expect(tester.takeException(), isNull, reason: what);
          for (final e in find
              .descendant(
                of: find.byType(CompactLayout),
                matching: find.byType(Text),
              )
              .evaluate()) {
            final t = e.widget as Text;
            expect(
              t.style?.fontSize ?? 14,
              greaterThanOrEqualTo(12),
              reason: '$what: ${t.data}',
            );
          }
        }

        for (final h in kHulls) {
          await open(tester, size: size, locale: Locale(lang), hull: h.id);
          expect(find.byType(CompactLayout), findsOneWidget);
          check('loadout');
          final launch = tester.getRect(_key('launch'));
          expect(launch.right, lessThanOrEqualTo(size.width));
          expect(launch.bottom, lessThanOrEqualTo(size.height));
          await press(tester, 'rb');
          expect(find.byType(ShipPanel), findsOneWidget);
          for (final r in RackKind.values) {
            final socket = _key('socket_${r.name}_0');
            if (socket.evaluate().isEmpty) continue;
            await tester.tap(socket);
            await tester.pump();
            check('${h.id} ${r.name}');
          }
          await press(tester, 'rb');
          expect(find.byType(SkinShopSection), findsOneWidget);
          check('skins');
        }
      });
    }
  }

  for (final size in const [Size(1180, 820), Size(1280, 800)]) {
    testWidgets('a tablet of $size gets the full layout', (tester) async {
      await open(tester, size: size);
      expect(find.byType(FullLayout), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('LB and RB turn three pages, the bar is not one of them', (
    tester,
  ) async {
    await open(tester);
    Type page() => find.byType(ShipPanel).evaluate().isNotEmpty
        ? ShipPanel
        : find.byType(SkinShopSection).evaluate().isNotEmpty
        ? SkinShopSection
        : CompactLayout;
    expect(page(), CompactLayout);
    await press(tester, 'rb');
    expect(page(), ShipPanel);
    await press(tester, 'rb');
    expect(page(), SkinShopSection);
    await press(tester, 'rb');
    expect(page(), CompactLayout);
    await press(tester, 'lb');
    expect(page(), SkinShopSection);
  });

  testWidgets('a finger turns the pages too', (tester) async {
    await open(tester);
    await tester.tap(_key('tab_hangar'));
    await wait(tester);
    expect(find.byType(ShipPanel), findsOneWidget);
    await tester.tap(_key('tab_skins'));
    await wait(tester);
    expect(find.byType(SkinShopSection), findsOneWidget);
  });

  testWidgets('B goes to the launch button and keeps the page', (
    tester,
  ) async {
    await open(tester);
    await press(tester, 'rb');
    await press(tester, 'b');
    expect(find.byType(ShipPanel), findsOneWidget);
    expect(launches, 0);
    await press(tester, 'a');
    expect(launches, 1);
  });

  testWidgets('a socket, then A fits the mod under the right cursor', (
    tester,
  ) async {
    final game = await open(tester, vault: [ModSpec.byId('triple')!]);
    await press(tester, 'rb');
    await tester.tap(_key('socket_front_0'));
    await wait(tester);
    await press(tester, 'a');
    expect(
      game.vessel.racks[RackKind.front]!.fitted.map((m) => m.modId),
      ['triple'],
    );
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('the notch covers nothing', (tester) async {
    await open(
      tester,
      notch: const EdgeInsets.only(left: 47, right: 47, bottom: 21),
    );
    expect(tester.getRect(_key('launch')).right, lessThanOrEqualTo(844 - 47));
    expect(tester.getRect(_key('launch')).bottom, lessThanOrEqualTo(390 - 21));
    expect(tester.takeException(), isNull);
  });

  testWidgets('taking the controller away returns the column and keeps all', (
    tester,
  ) async {
    final game = await open(tester);
    await press(tester, 'rb');
    await press(tester, 'dd');
    final before = (
      game.vessel.credit,
      game.vessel.getDevice(WeaponSlot.frontGun)?.level,
      ModsState.instance.vault.length,
    );
    platform.mobileLandscape = false;
    tester.view.physicalSize = const Size(390, 844);
    await wait(tester, 200);
    expect(tester.takeException(), isNull);
    expect(find.byType(CompactLayout), findsNothing);
    platform.mobileLandscape = true;
    tester.view.physicalSize = const Size(844, 390);
    await wait(tester, 200);
    expect(tester.takeException(), isNull);
    expect(find.byType(CompactLayout), findsOneWidget);
    expect((
      game.vessel.credit,
      game.vessel.getDevice(WeaponSlot.frontGun)?.level,
      ModsState.instance.vault.length,
    ), before);
    expect(launches, 0);
  });
}
