import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/last_input.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/com_center.dart';
import 'package:tyrian_mobile/ui/comcenter/canvas.dart';
import 'package:tyrian_mobile/ui/comcenter/cc_style.dart';
import 'package:tyrian_mobile/ui/comcenter/full_layout.dart';
import 'package:tyrian_mobile/ui/ui_theme.dart';

/// The wide ComCenter (Prompts/38 phase 1). A RenderFlex overflow fails a
/// test through FlutterError; the test font is wider than any skin's.
///
/// Pictures with the skins' own fonts:
///   flutter test test/comcenter_wide_test.dart --dart-define=SHOT_OUT=/some/dir
const _shots = String.fromEnvironment('SHOT_OUT');

Future<TyrianGame> _pump(
  WidgetTester tester, {
  required Size size,
  Locale locale = const Locale('en'),
  String hull = 'falcon',
  List<ModSpec> vault = const [],
  Key? boundary,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final state = ModsState.instance..reset();
  state.unlockedHulls.addAll([for (final h in kHulls) h.id]);
  for (final m in vault) {
    state.vault.add(ModInstance('u_${m.id}', m.id));
  }
  final game = TyrianGame()..vessel = Vessel();
  final v = game.vessel..pilotName = 'OLIN';
  v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
  v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
  v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun)
    ..upgrade()
    ..upgrade();
  v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
  v.nextWeaponLevel = 2;
  v.credit = 123456789;
  v.score = 1234567;
  v.setHull(HullSpec.byId(hull));
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: RepaintBoundary(
        key: boundary,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: ComCenterScreen(
            game: game,
            onStart: () {},
            onHost: () {},
            onJoin: () {},
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 50));
  return game;
}

Finder _key(String k) => find.byKey(ValueKey(k));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));
  tearDown(() => LastInput.use(InputDevice.touch));

  const sizes = [
    Size(1280, 720),
    Size(1280, 800),
    Size(1920, 1080),
    Size(2560, 1440),
  ];

  if (_shots.isNotEmpty) return _renderShots();

  test('the canvas is never smaller than 1152x720', () {
    for (final s in [...sizes, const Size(1024, 1024), const Size(3440, 1440)]) {
      final c = s / ComCenterCanvas.scaleFor(s);
      expect(c.width, greaterThanOrEqualTo(1152 - 0.01), reason: '$s');
      expect(c.height, greaterThanOrEqualTo(720 - 0.01), reason: '$s');
    }
    expect(ComCenterCanvas.fits(const Size(1280, 720)), isTrue);
    expect(ComCenterCanvas.fits(const Size(800, 600)), isFalse);
  });

  test('short numbers', () {
    expect([750, 1073, 8000, 60000, 641, -1074, 400000, 4000000].map(shortNum), [
      '750', '1k', '8k', '60k', '641', '-1k', '400k', '4M', //
    ]);
    expect(shortNum(1250), '1.3k');
  });

  for (final size in sizes) {
    for (final lang in ['en', 'cs', 'de', 'ru', 'ja']) {
      testWidgets('fits ${size.width.round()}x${size.height.round()} ($lang)', (
        tester,
      ) async {
        for (final h in kHulls) {
          await _pump(
            tester,
            size: size,
            locale: Locale(lang),
            hull: h.id,
            vault: kMods,
          );
          expect(find.byType(FullLayout), findsOneWidget);
          // The canvas fills the window: the skins reach its right edge and
          // the launch button its bottom.
          final k = ComCenterCanvas.scaleFor(size);
          final launch = tester.getRect(
            find.byKey(const ValueKey('launch')),
          );
          expect(launch.right, closeTo(size.width - 5 * k, 1));
          expect(launch.bottom, closeTo(size.height - 5 * k, 4 * k));
          // Every rack's description, then the widest card.
          for (final r in RackKind.values) {
            final socket = _key('socket_${r.name}_0');
            if (socket.evaluate().isEmpty) continue;
            await tester.tap(socket);
            await tester.pump();
          }
          await tester.tap(
            find
                .byWidgetPredicate(
                  (w) => '${w.key}'.contains('vault_'),
                )
                .first,
          );
          await tester.pump();
          // Prompts/38 §3.1: nothing under 14 canvas units.
          for (final e in find
              .descendant(
                of: find.byType(FullLayout),
                matching: find.byType(Text),
              )
              .evaluate()) {
            final t = e.widget as Text;
            final px = t.style?.fontSize ?? 14;
            expect(px, greaterThanOrEqualTo(14), reason: t.data ?? '$t');
          }
        }
      });
    }
  }

  testWidgets('a small window keeps the one-column screen', (tester) async {
    await _pump(tester, size: const Size(800, 600));
    expect(find.byType(FullLayout), findsNothing);
  });

  testWidgets('the mouse buys, upgrades and sells', (tester) async {
    final game = await _pump(tester, size: const Size(1280, 720));
    final v = game.vessel;
    await tester.tap(find.text('VULCAN').at(1)); // LEFT row, unowned
    await tester.pump();
    expect(v.getDevice(WeaponSlot.leftGun)!.name, DevType.smallBubble.name);
    expect(find.text(DevType.smallVulcan.name), findsOneWidget);
    await tester.tap(find.text('BUY').first);
    await tester.pump();
    expect(v.getDevice(WeaponSlot.leftGun)!.name, DevType.smallVulcan.name);
    await tester.tap(find.text('UPG').first);
    await tester.pump();
    expect(v.getDevice(WeaponSlot.frontGun)!.level, 3);
    await tester.tap(find.text('SELL').first);
    await tester.pump();
    expect(v.getDevice(WeaponSlot.frontGun), isNull);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('a socket filters the vault, a card fits, UNFIT takes it off', (
    tester,
  ) async {
    final game = await _pump(
      tester,
      size: const Size(1280, 720),
      vault: [ModSpec.byId('triple')!, ...kMods.where((m) => m.fitsRack(RackKind.gen)).take(2)],
    );
    final rack = game.vessel.racks[RackKind.front]!;
    await tester.tap(_key('socket_front_0'));
    await tester.pump();
    expect(find.byWidgetPredicate((w) => '${w.key}'.contains('vault_')), findsOneWidget);
    await tester.tap(_key('vault_u_triple'));
    await tester.pump();
    await tester.tap(find.text('FIT').first);
    await tester.pump();
    expect(rack.fitted.single.modId, 'triple');
    expect(_key('vault_u_triple'), findsNothing);
    await tester.tap(find.text('UNFIT'));
    await tester.pump();
    expect(rack.fitted, isEmpty);
    expect(_key('vault_u_triple'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('three marked mods of a rarity forge', (tester) async {
    final three = kMods
        .where((m) => m.rarity == ModRarity.common && !m.curse)
        .take(3)
        .toList();
    await _pump(tester, size: const Size(1280, 720), vault: three);
    for (final m in three) {
      await tester.longPress(_key('vault_u_${m.id}'));
      await tester.pump();
    }
    await tester.tap(find.text('FORGE'));
    await tester.pump();
    expect(ModsState.instance.vault.single.spec!.rarity, ModRarity.rare);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('keys: the cursor walks the loadout and into the skins', (
    tester,
  ) async {
    await _pump(tester, size: const Size(1280, 720));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    // The description follows the cursor, which starts on the fitted Vulcan.
    expect(find.text(DevType.smallVulcan.name), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 200));
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.takeException(), isNull);
  });

  testWidgets('the wheel scrolls the vault sideways', (tester) async {
    await _pump(tester, size: const Size(1280, 720), vault: kMods);
    Finder cards() =>
        find.byWidgetPredicate((w) => '${w.key}'.contains('vault_'));
    final first = tester.widget(cards().first).key;
    final mouse = TestPointer(1, ui.PointerDeviceKind.mouse);
    mouse.hover(tester.getCenter(cards().first));
    await tester.sendEventToBinding(mouse.scroll(const Offset(0, 900)));
    await tester.pump();
    expect(find.byKey(first!), findsNothing);
  });
}

void _renderShots() {
  const skins = ['default', 'abadox', 'space_invaders', 'ikaruga'];
  for (final skin in skins) {
    testWidgets('shots $skin', (tester) async {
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
            UiTheme.forSkin(skin)
                    .styled(TextStyle(fontWeight: w))
                    .fontFamilyFallback ??
                const [],
          );
        }
        await GoogleFonts.pendingFonts();
        // A test has no system fonts for the letters a skin's font lacks:
        // stand Arial in under google_fonts' own fallback name.
        for (final f in families) {
          final path = f == 'MaterialIcons'
              ? '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/'
                    'material_fonts/MaterialIcons-Regular.otf'
              : '/System/Library/Fonts/Supplemental/Arial.ttf';
          final bytes = File(path).readAsBytesSync();
          await (FontLoader(f)
                ..addFont(Future.value(ByteData.sublistView(bytes))))
              .load();
        }
      });
      for (final (size, hull, tap) in [
        (const Size(1280, 720), 'falcon', null),
        (const Size(1280, 800), 'colossus', 'vault'),
        (const Size(1920, 1080), 'dynamo', 'socket'),
      ]) {
        final key = GlobalKey();
        await tester.pumpWidget(const SizedBox());
        await _pump(
          tester,
          size: size,
          locale: const Locale('cs'),
          hull: hull,
          vault: [for (var i = 0; i < 24; i++) kMods[(i * 7) % kMods.length]],
          boundary: key,
        );
        LastInput.use(InputDevice.pad);
        if (tap != null) {
          await tester.tap(_key('socket_front_0'));
          await tester.pump();
        }
        if (tap == 'vault') {
          await tester.tap(_key('vault_u_triple'));
          await tester.pump();
        }
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 300)),
        );
        await tester.pump(const Duration(milliseconds: 100));
        final name = '${skin}_${size.width.round()}x${size.height.round()}';
        // ignore: avoid_print
        print('$name ${tester.takeException() ?? 'ok'}');
        await tester.runAsync(() async {
          final b =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final png = await (await b.toImage()).toByteData(
            format: ui.ImageByteFormat.png,
          );
          File('$_shots/$name.png')
            ..parent.createSync(recursive: true)
            ..writeAsBytesSync(png!.buffer.asUint8List());
        });
      }
    });
  }
}
