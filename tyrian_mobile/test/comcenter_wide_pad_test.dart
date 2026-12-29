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
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/systems/dps_preview.dart';
import 'package:tyrian_mobile/ui/comcenter/detail_panel.dart';
import 'package:tyrian_mobile/ui/comcenter/full_layout.dart';
import 'package:tyrian_mobile/ui/comcenter/shake.dart';
import 'package:tyrian_mobile/ui/comcenter/stats_panel.dart';
import 'package:tyrian_mobile/ui/comcenter/zone_cursor.dart';
import 'package:tyrian_mobile/ui/format.dart';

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
  Future<Vessel> open(WidgetTester tester, {int credit = 123456789}) async {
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
    v.credit = credit;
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
    await hold(tester, {'ly': 1.0}, 1600);
    expect(zone(tester), CcZone.bar);
  });

  testWidgets('RB walks the zones; B and A launch, up leads back', (
    tester,
  ) async {
    await open(tester);
    expect(zone(tester), CcZone.loadout);
    await press(tester, 'rb');
    expect(zone(tester), CcZone.hangar);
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
    await press(tester, 'lb');
    await press(tester, 'lb');
    expect(zone(tester), CcZone.skins);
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

  group('hangar', () {
    final vault = ModsState.instance;
    void stock(List<String> ids) {
      for (final (i, id) in ids.indexed) {
        vault.vault.add(ModInstance('u$i', id));
      }
    }

    List<String> rack(Vessel v, RackKind r) => [
      for (final i in v.racks[r]!.fitted) i.modId,
    ];

    testWidgets('left a socket, right a mod, A fits, X takes it off', (
      tester,
    ) async {
      stock(['hydra', 'triple']);
      final v = await open(tester);
      await press(tester, 'rb');
      await hold(tester, {'rx': 1.0}, 60);
      await press(tester, 'a');
      expect(rack(v, RackKind.front), ['triple']);
      // The socket is taken: the next A swaps.
      await press(tester, 'a');
      expect(rack(v, RackKind.front), ['hydra']);
      expect(vault.vault.single.modId, 'triple');
      await press(tester, 'x');
      expect(rack(v, RackKind.front), isEmpty);
      expect(vault.vault, hasLength(2));
      await wait(tester, 3000);
    });

    testWidgets('a swap keeps the other socket where it was', (tester) async {
      stock(['double', 'triple', 'hydra']);
      final v = await open(tester);
      v.fitMod(vault.vault.removeAt(0), RackKind.front);
      v.fitMod(vault.vault.removeAt(0), RackKind.front);
      await press(tester, 'rb');
      await press(tester, 'a');
      expect(rack(v, RackKind.front), ['hydra', 'triple']);
      await wait(tester, 3000);
    });

    testWidgets('the ship offers hulls; a locked one stays on the ground', (
      tester,
    ) async {
      vault.unlockedHulls.add('dart');
      final v = await open(tester);
      await press(tester, 'rb');
      await press(tester, 'dd');
      expect(find.byKey(const ValueKey('hull_dart')), findsOneWidget);
      final from = kHulls.indexWhere((h) => h.id == 'falcon');
      Future<void> to(String id) async {
        final n = kHulls.indexWhere((h) => h.id == id) - from;
        await hold(tester, {'rx': -1.0}, 1200);
        for (var i = 0; i < from + n; i++) {
          await hold(tester, {'rx': 1.0}, 60);
        }
      }

      await to('colossus');
      await press(tester, 'a');
      expect(v.hull.id, 'falcon');
      await to('dart');
      expect(v.hull.id, 'falcon', reason: 'looking changes nothing');
      await press(tester, 'a');
      expect(v.hull.id, 'dart');
      await wait(tester, 3000);
    });

    testWidgets('Y marks three, A on the forge makes one', (tester) async {
      final three = kMods
          .where(
            (m) => m.rarity == ModRarity.common && m.fitsRack(RackKind.front),
          )
          .take(3);
      stock([for (final m in three) m.id]);
      await open(tester);
      await press(tester, 'rb');
      for (var i = 0; i < 3; i++) {
        await press(tester, 'y');
        await hold(tester, {'rx': 1.0}, 60);
      }
      await press(tester, 'a');
      expect(vault.vault.single.spec!.rarity, ModRarity.rare);
      await wait(tester, 3000);
    });

    testWidgets('leaving shows the whole vault again', (tester) async {
      stock(['triple', kMods.firstWhere((m) => m.fitsRack(RackKind.gen)).id]);
      await open(tester);
      expect(find.text('VAULT 2'), findsOneWidget);
      await press(tester, 'rb');
      expect(find.text('VAULT 1'), findsWidgets);
      await press(tester, 'lb');
      expect(find.text('VAULT 2'), findsOneWidget);
    });
  });

  testWidgets('no credits: opens on the launch button, A there launches', (
    tester,
  ) async {
    await open(tester, credit: 10);
    expect(zone(tester), CcZone.bar);
    expect(find.text('LEVEL 1'), findsOneWidget);
    await press(tester, 'a');
    expect(launches, 1);
  });

  testWidgets('a purchase out of reach shakes and says what is missing', (
    tester,
  ) async {
    final v = await open(tester, credit: 10);
    await press(tester, 'du');
    expect(zone(tester), CcZone.loadout);
    final price = front(v)!.price;
    expect(find.text('Missing ${fmtNum(price - 10)} credits'), findsOneWidget);
    int refused() => tester
        .widgetList<Shake>(find.byType(Shake))
        .fold(0, (sum, w) => sum + w.count);
    expect(refused(), 0);
    await press(tester, 'a');
    expect(refused(), 1);
    expect((v.credit, front(v)!.level), (10, 0));
    await wait(tester, 400);
  });

  testWidgets('STATS foretell what A then does', (tester) async {
    final v = await open(tester);
    StatsPanel panel() => tester.widget<StatsPanel>(find.byType(StatsPanel));
    for (final move in [
      <String, Object>{},
      {'lx': -1.0},
      {'dr': true},
      {'dr': true},
    ]) {
      if (move.isNotEmpty) await hold(tester, move, 60);
      final d = panel().delta;
      if (d == null) continue;
      final (dps, load) = (
        DpsPreview.powered(v).round(),
        v.generatorLoad.round(),
      );
      await press(tester, 'a');
      expect(DpsPreview.powered(v).round() - dps, d.dps);
      expect(v.generatorLoad.round() - load, d.load);
    }
    await wait(tester, 1300);
  });

  testWidgets('a mod won since the last visit is NEW once', (tester) async {
    ModsState.instance.dropRarity(ModRarity.rare);
    await open(tester);
    expect(find.text('NEW'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await open(tester);
    expect(find.text('NEW'), findsNothing);
  });

  testWidgets('the skins describe the card under the cursor', (tester) async {
    await open(tester);
    await press(tester, 'lb');
    await press(tester, 'lb');
    expect(zone(tester), CcZone.skins);
    final panel = tester.widget<DetailPanel>(find.byType(DetailPanel));
    expect(panel.detail, isA<SkinDetail>());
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

  testWidgets('the hull and the shield stand beside the generator', (
    tester,
  ) async {
    final v = await open(tester);
    v.credit = 5000;
    for (var i = 0; i < 3; i++) {
      await press(tester, 'dd');
    }
    // From the Vulcan's column straight down: the hull.
    expect(find.text('HP 125 → 138'), findsOneWidget);
    final stats = tester.widget<StatsPanel>(find.byType(StatsPanel));
    expect((stats.delta!.hp, stats.delta!.shield), (13, 0));
    await press(tester, 'a');
    expect((v.hpMax, v.defence[Defence.hull], v.credit), (138, 1, 3000));
    await press(tester, 'dr');
    expect(find.text('SH 100 → 110'), findsOneWidget);
    await press(tester, 'a');
    expect((v.shieldMax.round(), v.defence[Defence.shield]), (110, 1));
    expect(v.credit, 1000);
    // Too dear now: refused, and nothing changes.
    await press(tester, 'a');
    expect((v.credit, v.defence[Defence.shield]), (1000, 1));
    await press(tester, 'dl');
    await press(tester, 'dl');
    v.credit = 2000;
    await press(tester, 'a');
    expect(v.getDevice(WeaponSlot.generator)!.level, 1);
    await wait(tester, 1300);
  });

  testWidgets('a tap picks the part, the button buys it', (tester) async {
    final v = await open(tester);
    await tester.tap(find.text('Shield'));
    await wait(tester, 60);
    expect(find.byType(DetailPanel), findsOneWidget);
    await tester.tap(find.text(fmtNum(2000)).first);
    await wait(tester, 60);
    expect(v.defence, {Defence.hull: 0, Defence.shield: 1});
    await wait(tester, 1300);
  });
}
