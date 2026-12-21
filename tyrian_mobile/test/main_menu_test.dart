import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/last_input.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/ui/campaign_map.dart';
import 'package:tyrian_mobile/ui/main_menu.dart';
import 'package:tyrian_mobile/ui/skin_reveal.dart';
import 'package:tyrian_mobile/ui/skin_selector.dart';

import 'mock/shots.dart';

/// Prompts/38 §4: a skin is a look, a mode is a button.
///
/// Pictures: --dart-define=SHOT_OUT=/some/dir, see mock/shots.dart.
const _shots = String.fromEnvironment('SHOT_OUT');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.tyrian/gamepad');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var pad = <String, Object>{};
  final runs = <String>[];
  final boundary = GlobalKey();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    pad = {};
    runs.clear();
    messenger.setMockMethodCallHandler(channel, (_) async => [pad]);
  });
  tearDown(() {
    LastInput.use(InputDevice.touch);
    platform.mobileOverride = null;
    platform.mobileLandscape = false;
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<void> wait(WidgetTester tester, int ms) async {
    for (var t = 0; t < ms; t += 20) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  Future<void> press(WidgetTester tester, String b) async {
    pad = {b: true};
    await wait(tester, 60);
    pad = {};
    await wait(tester, 60);
  }

  Future<void> show(
    WidgetTester tester,
    Widget screen, {
    Size size = const Size(1280, 720),
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        debugShowCheckedModeBanner: false,
        home: RepaintBoundary(
          key: boundary,
          child: Scaffold(body: screen),
        ),
      ),
    );
    await wait(tester, 100);
  }

  MainMenu menu({bool arena = true}) => MainMenu(
    onEndless: () => runs.add('endless'),
    onCampaign: () => runs.add('campaign'),
    onArena: arena ? () => runs.add('arena') : null,
    onSkinChanged: () => runs.add('skin'),
  );

  if (_shots.isNotEmpty) {
    for (final skin in ['default', 'space_invaders']) {
      testWidgets('shots $skin', (tester) async {
        await loadShotSkin(tester, skin);
        Future<void> shot(String name) =>
            saveShot(tester, boundary, '$_shots/${skin}_$name.png');
        const cs = Locale('cs');
        await show(tester, menu(), locale: cs);
        LastInput.use(InputDevice.pad);
        await wait(tester, 40);
        await shot('menu_1280x720');
        await press(tester, 'dd');
        await shot('menu_grid');
        platform.mobileOverride = true;
        platform.mobileLandscape = true;
        await show(
          tester,
          menu(),
          size: const Size(844, 390),
          locale: cs,
        );
        await shot('menu_phone');
        platform.mobileOverride = null;
        final map = CampaignMapScreen(
          game: TyrianGame()..campaign = CampaignState(currentNode: 2),
          onLaunch: (_) {},
          onBack: () {},
        );
        await show(tester, map, locale: cs);
        LastInput.use(InputDevice.pad);
        await shot('map');
        await press(tester, 'y');
        await shot('map_skins');
        final reveal = SkinReveal.show(
          tester.element(find.byType(Scaffold)),
          skin,
        )!;
        await wait(tester, 300);
        await tester.runAsync(
          () => precacheImage(
            AssetImage(SkinReveal.imageOf(skin)),
            tester.element(find.byType(Scaffold)),
          ),
        );
        await wait(tester, 300);
        await tester.runAsync(() async {
          final view = tester.binding.renderViews.first;
          final layer = view.debugLayer! as OffsetLayer;
          final png = await (await layer.toImage(
            view.paintBounds,
          )).toByteData(format: ui.ImageByteFormat.png);
          File('$_shots/${skin}_reveal.png')
              .writeAsBytesSync(png!.buffer.asUint8List());
        });
        reveal.cancel();
      });
    }
    return;
  }

  testWidgets('A runs the mode under the cursor, which is then the first', (
    tester,
  ) async {
    await show(tester, menu());
    await press(tester, 'dr');
    await press(tester, 'a');
    expect(runs, ['endless']);
    await tester.pumpWidget(const SizedBox());
    await show(tester, menu());
    await press(tester, 'a');
    expect(runs, ['endless', 'endless']);
  });

  testWidgets('A on a skin runs no mode; Start does, from the grid too', (
    tester,
  ) async {
    await show(tester, menu());
    await press(tester, 'dd');
    // The grid opens on the skin in use: nothing to load, nothing to run.
    await press(tester, 'a');
    expect(runs, isEmpty);
    await press(tester, 'rb');
    await press(tester, 'start');
    expect(runs, ['endless']);
  });

  testWidgets('a button held since before does nothing', (tester) async {
    pad = {'a': true, 'start': true};
    await show(tester, menu());
    expect(runs, isEmpty);
  });

  testWidgets('a tap on a mode runs it', (tester) async {
    await show(tester, menu());
    await tester.tap(find.byKey(const ValueKey('mode_arena')));
    await wait(tester, 60);
    expect(runs, ['arena']);
  });

  testWidgets('the modes say how far the player is', (tester) async {
    SharedPreferences.setMockInitialValues({
      'campaign_state':
          '{"campaignSaveVersion":1,"currentNode":6,"completed":[0],'
          '"vessel":{}}',
    });
    await show(tester, menu());
    expect(find.text('7/${kCampaignNodes.length}'), findsOneWidget);
  });

  for (final (size, mobile) in [
    (const Size(1280, 720), false),
    (const Size(1280, 800), false),
    (const Size(1920, 1080), false),
    (const Size(800, 600), false),
    (const Size(844, 390), true),
    (const Size(667, 375), true),
    (const Size(1180, 820), true),
  ]) {
    testWidgets('fits $size${mobile ? ' with a controller' : ''}', (
      tester,
    ) async {
      if (mobile) {
        platform.mobileOverride = true;
        platform.mobileLandscape = true;
      }
      for (final lang in ['en', 'cs', 'de', 'ru', 'ja']) {
        await show(tester, menu(), size: size, locale: Locale(lang));
        expect(tester.takeException(), isNull, reason: lang);
      }
      // Every mode, skin and option is in reach of the stick.
      await press(tester, 'dd');
      await press(tester, 'dl');
      for (var i = 0; i < 12; i++) {
        await press(tester, 'dd');
        expect(tester.takeException(), isNull);
      }
    });
  }

  group('campaign map', () {
    final launches = <int>[];
    var backs = 0;
    Future<void> map(WidgetTester tester, {Size? size}) {
      launches.clear();
      backs = 0;
      return show(
        tester,
        CampaignMapScreen(
          game: TyrianGame()..campaign = CampaignState(),
          onLaunch: launches.add,
          onBack: () => backs++,
        ),
        size: size ?? const Size(1280, 720),
      );
    }

    SkinShopSectionState grid(WidgetTester tester) =>
        tester.state(find.byType(SkinShopSection));

    testWidgets('the skins stand beside the map, a fifth of the width', (
      tester,
    ) async {
      await map(tester);
      final side = tester.getRect(find.byType(SkinShopSection));
      expect(side.left, greaterThan(1280 * 0.75));
      expect(grid(tester).hasPadFocus, isFalse);
    });

    testWidgets('Y or right takes the cursor to the skins, B back', (
      tester,
    ) async {
      await map(tester);
      await press(tester, 'y');
      expect(grid(tester).hasPadFocus, isTrue);
      await press(tester, 'b');
      expect(grid(tester).hasPadFocus, isFalse);
      expect(backs, 0);
      await press(tester, 'dr');
      expect(grid(tester).hasPadFocus, isTrue);
      // Left from the first column returns to the map; the cursor opens on
      // the skin in use, Kiran, in the second.
      await press(tester, 'dl');
      expect(grid(tester).hasPadFocus, isTrue);
      await press(tester, 'dl');
      expect(grid(tester).hasPadFocus, isFalse);
      await press(tester, 'b');
      expect(backs, 1);
      expect(launches, isEmpty);
    });

    testWidgets('A on the skin in use returns and launches nothing', (
      tester,
    ) async {
      await map(tester);
      await press(tester, 'y');
      await press(tester, 'a');
      expect(grid(tester).hasPadFocus, isFalse);
      expect(launches, isEmpty);
    });

    for (final (size, phone) in [
      (const Size(1280, 720), false),
      (const Size(1920, 1080), false),
      (const Size(844, 390), true),
      (const Size(667, 375), true),
    ]) {
      testWidgets('the map and its skins fit $size', (tester) async {
        if (phone) {
          platform.mobileOverride = true;
          platform.mobileLandscape = true;
        }
        for (final lang in ['en', 'cs', 'de', 'ru', 'ja']) {
          launches.clear();
          await show(
            tester,
            CampaignMapScreen(
              game: TyrianGame()..campaign = CampaignState(),
              onLaunch: launches.add,
              onBack: () {},
            ),
            size: size,
            locale: Locale(lang),
          );
          expect(find.byType(SkinShopSection), findsOneWidget);
          expect(tester.takeException(), isNull, reason: lang);
        }
      });
    }

    testWidgets('a phone without a controller has no Y and no hints', (
      tester,
    ) async {
      platform.mobileOverride = true;
      messenger.setMockMethodCallHandler(channel, (_) async => []);
      await map(tester, size: const Size(390, 844));
      expect(find.byType(SkinShopSection), findsNothing);
      await press(tester, 'y');
      expect(find.byType(SkinShopSection), findsNothing);
    });
  });

  testWidgets('the pause says that a pick flies on', (tester) async {
    await show(tester, SkinSelector(onPlay: () {}, onDiscard: () {}));
    expect(find.text('CHANGE SKIN'), findsOneWidget);
  });

  testWidgets('a phone without a controller keeps SELECT SKIN', (
    tester,
  ) async {
    platform.mobileOverride = true;
    await show(
      tester,
      SkinSelector(onPlay: () {}, onDiscard: () {}),
      size: const Size(390, 844),
    );
    expect(find.text('SELECT SKIN'), findsOneWidget);
    expect(find.text('CHANGE SKIN'), findsNothing);
  });

  testWidgets('the head comes, stays a moment and goes', (tester) async {
    await show(tester, const SizedBox());
    final context = tester.element(find.byType(Scaffold));
    final reveal = SkinReveal.show(context, 'abadox')!;
    await wait(tester, 300);
    expect(find.textContaining('ABADOX'), findsNothing);
    expect(
      find.text(
        kSkins
            .firstWhere((s) => s.id == 'abadox')
            .name
            .split(' (')
            .first
            .toUpperCase(),
      ),
      findsOneWidget,
    );
    reveal.cancel();
    await tester.pump();
    expect(find.byType(Image), findsNothing);
  });

  test('every skin has its head', () async {
    for (final s in kSkins) {
      final data = await rootBundle.load(SkinReveal.imageOf(s.id));
      expect(data.lengthInBytes, greaterThan(10000), reason: s.id);
    }
    expect(AssetLibrary.instance.skinId, isNotEmpty);
  });
}
