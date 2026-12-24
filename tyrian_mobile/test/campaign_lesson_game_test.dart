import 'dart:convert';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/save_service.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_catalog.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';
import 'package:tyrian_mobile/systems/training/campaign_lesson.dart';
import 'package:tyrian_mobile/ui/lesson_overlay.dart';

import 'mock/shots.dart';

/// Pictures: `--dart-define=SHOT_OUT=dir [--dart-define=SHOT_LANG=cs]`, with
/// FLUTTER_ROOT exported.
const _out = String.fromEnvironment('SHOT_OUT');
const _lang = String.fromEnvironment('SHOT_LANG', defaultValue: 'en');

/// The campaign's first two missions on the real game, loaded and ticking:
/// no sigils, the lesson, then the gate (Prompts/40, the pilot).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('mission 1, the HOP lesson, mission 2', (tester) async {
    SharedPreferences.setMockInitialValues({});
    PadSettings.scheme = PadScheme.sigil;
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    if (_out.isNotEmpty) await loadShotSkin(tester, 'default');
    L10n.current = lookupAppLocalizations(const Locale(_lang));
    final game = TyrianGame();
    final shot = GlobalKey();
    await tester.runAsync(() async {
      await tester.pumpWidget(RepaintBoundary(
        key: shot,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale(_lang),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Stack(children: [
              GameWidget(game: game),
              LessonOverlay(game: game, onFinished: game.leaveLesson),
            ]),
          ),
        ),
      ));
      for (var i = 0; i < 600 && !game.isLoaded; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
      }
      expect(game.isLoaded, isTrue);
      await game.enterCampaign();
    });

    Future<void> fly(double seconds) async {
      for (var t = 0.0; t < seconds; t += 1 / 60) {
        await tester.pump(const Duration(microseconds: 16667));
      }
    }

    Future<void> snap(String name) async {
      if (_out.isEmpty) return;
      // The talk types on the wall clock.
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 1800)));
      await tester.pump(const Duration(milliseconds: 16));
      await saveShot(tester, shot, '$_out/$name.png');
    }

    final caster = game.vessel.caster;
    final hop = SigilCatalog.of(SigilKind.hop);
    void draw(List<int> dots) => caster.inputDots(dots, SigilLayer.hull, 0.2);

    // Mission 1: nothing to draw.
    expect(platform.fullControls, isTrue);
    game.launchCampaignNode(0);
    game.resumeFromComCenter();
    await fly(0.5);
    expect(caster.enabled, isFalse);
    expect(game.campaignTracker!.practice, isNull);
    await snap('1_mission1');

    // Cleared: the lesson is due, and the ship is lent to it.
    game.campaign!.markCompleted(0);
    game.abandonMission();
    expect(game.pendingLesson!.id, 'hop');
    final ship = jsonEncode(game.vessel.toSaveMap());
    game.enterLesson(game.pendingLesson!);
    final run = game.lessonRun!;
    await fly(4.5);
    expect(caster.enabled, isTrue);
    await snap('2_watch');
    for (var i = 0; i < 6; i++) {
      game.confirmLesson();
    }
    await fly(4);
    expect(run.phase, CampaignLessonPhase.trace, reason: 'the ghost drew it');
    expect(game.ghost, isNull);
    final before = game.vessel.position.clone();
    draw([1]);
    expect(run.phase, CampaignLessonPhase.rules);
    await fly(1.5);
    expect(game.vessel.position, before, reason: 'traced, not flown');
    await snap('3_rules');
    while (run.phase == CampaignLessonPhase.rules) {
      game.confirmLesson();
    }
    draw([1]);
    await fly(1);
    expect(run.streak.count, 1);
    draw([3, 4, 5]);
    expect(caster.lastLocked, isTrue);
    expect(run.streak.count, 1, reason: 'a locked shape is no sigil');
    await fly(0.6);
    expect(game.enemyProjectiles, isNotEmpty, reason: 'something to hop from');
    await snap('4_live');
    draw([5]);
    await fly(1);
    draw([3]);
    expect(run.phase, CampaignLessonPhase.done);
    await fly(1);
    await snap('5_done');
    while (!run.finished) {
      game.confirmLesson();
    }
    game.leaveLesson();
    expect(game.mode, GameMode.campaign);
    expect(game.campaign!.lessons, {'hop'});
    expect(jsonEncode(game.vessel.toSaveMap()), ship,
        reason: 'the lesson leaves nothing on the ship');

    // Mission 2: HOP and only HOP, three in a row, free.
    game.launchCampaignNode(1);
    game.resumeFromComCenter();
    await fly(0.5);
    final p = game.campaignTracker!.practice!;
    expect(caster.access.allows(hop), isTrue);
    expect(caster.meter.infinite, isFalse);
    caster.meter.charge = 0;
    for (var i = 0; i < 3; i++) {
      expect(p.done, isFalse);
      draw([1]);
      await fly(0.4);
      if (i == 0) await snap('6_mission2');
    }
    expect(p.done, isTrue);
    caster.meter.charge = 0;
    draw([1]);
    expect(caster.lastDry, isTrue, reason: 'practice is over, it costs again');

    // Starting over: mission 1 without sigils again, and it is saved.
    game.campaign!.markCompleted(1);
    game.vessel.credit = 999;
    await tester.runAsync(game.restartCampaign);
    expect(game.campaign!.completed, isEmpty);
    expect(game.campaign!.lessons, isEmpty);
    expect((game.vessel.credit, game.currentSectorIndex), (0, 0));
    expect(game.sigilAccess.any, isFalse);
    await tester.runAsync(() async {
      final saved = await SaveService.loadCampaignState();
      expect(saved!['completed'], isEmpty);
    });

    game.abandonMission();
    await tester.pumpWidget(const SizedBox());
  });
}
