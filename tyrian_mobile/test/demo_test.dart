import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/game/demo.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/services/skin_store_service.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_curriculum.dart';
import 'package:tyrian_mobile/ui/campaign_map.dart';
import 'package:tyrian_mobile/ui/demo_end.dart';

/// The Steam demo (Prompts/44): missions 1-5, three endless sectors, three
/// skins — and a save the full game can go on from, and back.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.tyrian/gamepad');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  var pad = <String, Object>{};

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    pad = {};
    messenger.setMockMethodCallHandler(channel, (_) async => [pad]);
    demoOverride = steamDemoLimits;
  });
  tearDown(() {
    demoOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
  });

  CampaignState after(int missions) {
    final s = CampaignState();
    for (var i = 0; i < missions; i++) {
      s.markCompleted(i);
    }
    return s;
  }

  Widget host(Widget child, {Locale locale = const Locale('en')}) =>
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      );

  Future<void> wait(WidgetTester tester, int ms) async {
    for (var t = 0; t < ms; t += 20) {
      await tester.pump(const Duration(milliseconds: 20));
    }
  }

  test('without the switch there is no demo', () {
    demoOverride = null;
    expect(demo, isNull);
    expect(after(5).isUnlocked(5), isTrue);
    expect(after(19).isUnlocked(19), isTrue);
  });

  test('the demo ends with the first boss', () {
    final last = kCampaignNodes[steamDemoLimits.missions - 1];
    expect(last.isBoss, isTrue);
    expect(last.bossOrdinal, 1);
    expect(steamDemoLimits.isLastMission(4), isTrue);
    expect(steamDemoLimits.isLastMission(3), isFalse);
  });

  test('mission 6 stays shut, the five before it open in turn', () {
    expect(after(0).isUnlocked(1), isFalse);
    expect(after(4).isUnlocked(4), isTrue);
    expect(after(5).isUnlocked(4), isTrue);
    expect(after(5).isUnlocked(5), isFalse);
  });

  test('exactly the demo skins are open, and they exist', () {
    final open = [
      for (final s in kSkins)
        if (SkinStoreService.instance.isUnlocked(s.id)) s.id,
    ];
    expect(open.toSet(), {'default', 'galaga', 'geometry_wars'});
  });

  test('progress carries over to the full game', () {
    final saved = jsonDecode(jsonEncode(after(5).toJson()));
    demoOverride = null;
    final full = CampaignState.fromJson(saved as Map<String, dynamic>);
    expect(full.currentNode, 5);
    expect(full.isUnlocked(5), isTrue);
  });

  test('a save from deep in the full game leaves the demo unharmed', () {
    demoOverride = null;
    final before = jsonEncode(after(12).toJson());
    demoOverride = steamDemoLimits;
    final inDemo = CampaignState.fromJson(
      jsonDecode(before) as Map<String, dynamic>,
    );
    expect(inDemo.isUnlocked(5), isFalse);
    inDemo.markCompleted(2); // a demo mission flown again
    expect(jsonEncode(inDemo.toJson()), before);
  });

  test('the lesson after the last mission waits for the full game', () {
    final state = after(5);
    for (final s in CampaignCurriculum.steps) {
      if (s.afterNode < 4) state.lessons.add(s.id);
    }
    final due = CampaignCurriculum.pending(state.completed, state.lessons);
    final game = TyrianGame()..campaign = state;
    expect(game.pendingLesson, isNull);
    demoOverride = null;
    if (game.sigilsAvailable) expect(game.pendingLesson, due);
  });

  test('the full game keeps the lesson after its last mission', () {
    demoOverride = null;
    final state = after(kCampaignNodes.length);
    final last = CampaignCurriculum.steps
        .lastWhere((s) => s.afterNode == kCampaignNodes.length - 1);
    for (final s in CampaignCurriculum.steps) {
      if (s != last) state.lessons.add(s.id);
    }
    final game = TyrianGame()..campaign = state;
    expect(game.pendingLesson, game.sigilsAvailable ? last : isNull);
  });

  testWidgets('the map leads past the demo to the full game', (tester) async {
    await tester.binding.setSurfaceSize(const Size(400, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    var launched = 0, full = 0;
    await tester.pumpWidget(host(CampaignMapScreen(
      game: TyrianGame()..campaign = after(5),
      onLaunch: (_) => launched++,
      onBack: () {},
      onFullGame: () => full++,
    )));
    await tester.pump();
    // The cursor opens on mission 6.
    expect(find.text('6. ${kCampaignNodes[5].caption}'), findsOneWidget);
    expect(find.textContaining('all 20 missions'), findsOneWidget);
    await tester.tap(find.text('GET THE FULL GAME'));
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect((launched, full), (0, 2));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect((launched, full), (1, 2));
  });

  testWidgets('the end screen answers the pad and the keyboard',
      (tester) async {
    final did = <String>[];
    await tester.pumpWidget(host(DemoEnd(
      again: ('CAMPAIGN', () => did.add('again')),
      onMainMenu: () => did.add('menu'),
      onFullGame: () => did.add('full'),
    )));
    // Still holding the button that got here: no press.
    pad = {'a': true};
    await wait(tester, 60);
    expect(did, isEmpty);
    Future<void> press(String b) async {
      pad = {};
      await wait(tester, 60);
      pad = {b: true};
      await wait(tester, 60);
    }

    await press('a');
    await press('dd');
    await press('a');
    expect(did, ['full', 'again']);
    pad = {};
    await wait(tester, 60);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    expect(did, ['full', 'again', 'menu', 'menu']);
  });

  testWidgets('a run past the demo is not offered a rewind', (tester) async {
    await tester.pumpWidget(host(DemoEnd(
      again: null,
      onMainMenu: () {},
      onFullGame: () {},
    )));
    expect(find.text('PLAY AGAIN'), findsNothing);
    expect(find.text('MAIN MENU'), findsOneWidget);
  });

  testWidgets('the end screen fits a small window in every language',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(640, 400));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final en = lookupAppLocalizations(const Locale('en'));
    for (final locale in AppLocalizations.supportedLocales) {
      await tester.pumpWidget(host(
        DemoEnd(again: null, onMainMenu: () {}, onFullGame: () {}),
        locale: locale,
      ));
      await tester.pump();
      expect(tester.takeException(), isNull, reason: '$locale');
      final l = lookupAppLocalizations(locale);
      if (locale.languageCode != 'en') {
        expect(l.demoFullGame, isNot(en.demoFullGame), reason: '$locale');
        expect(l.demoGetFull, isNot(en.demoGetFull), reason: '$locale');
      }
    }
  });
}
