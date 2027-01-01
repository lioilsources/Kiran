import 'dart:convert';

import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/demo.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/audio_log.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/duel_director.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';
import 'package:tyrian_mobile/systems/training/boss_rush.dart';
import 'package:tyrian_mobile/systems/training/campaign_lesson.dart';
import 'package:tyrian_mobile/systems/training/lesson.dart';
import 'package:tyrian_mobile/ui/arena_panel.dart';
import 'package:tyrian_mobile/ui/demo_end.dart';
import 'package:tyrian_mobile/ui/lesson_overlay.dart';
import 'package:tyrian_mobile/ui/main_menu.dart';

import 'mock/shots.dart';

const _out = String.fromEnvironment('SHOT_OUT');
const _lang = String.fromEnvironment('SHOT_LANG', defaultValue: 'en');

/// The demo's boss fight (Prompts/44): three bosses, a lent ship, a clock.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  audioBackendAvailable = false;

  test('only the Steam demo has it', () {
    expect(steamDemoLimits.bosses, 3);
    expect(webDemoLimits.bosses, 0);
  });

  test('a knockout costs time, the last boss ends it', () {
    final r = BossRush(3)..tick(10);
    r.bossDown();
    r.knockouts++;
    expect((r.round, r.done), (1, false));
    r
      ..bossDown()
      ..bossDown()
      ..tick(10);
    expect((r.done, r.time), (true, 10.0));
    expect(BossRush.clock(83.45), '1:23.4');
    expect(BossRush.clock(9.99), '0:09.9');
  });

  test('the bosses are the campaign\'s, each tougher than the last', () {
    final r = BossRush(3);
    final hp = <int>[], dmg = <int>[], parts = <int>[];
    for (var i = 0; i < 3; i++) {
      final f = r.sector(300).fleets.single;
      hp.add(f.hpOverride!);
      dmg.add(f.bossSpec!.weapDamage);
      parts.add(f.bossSpec!.parts.length);
      r.bossDown();
    }
    expect(hp, [for (var i = 0; i < 3; i++) (300 * kCampaignBosses[i].ttk).round()]);
    expect(dmg, [...dmg]..sort());
    expect(parts, [0, 1, 2]);
  });

  test('the lent ship can feed its guns', () {
    final v = Vessel()..loadFromSave(BossRush.shipSave('Test Pilot'));
    expect(v.pilotName, 'Test Pilot');
    expect(v.hp, v.hpMax);
    final sustained = Campaign.sustainedDps(v);
    expect(sustained, greaterThan(200));
    expect(sustained / Campaign.poweredDps(v), greaterThan(0.9));
    // Three hits of the hardest boss never end it.
    expect(v.hpMax + v.shieldMax, greaterThan(3 * 60));
  });

  testWidgets('lesson, talk, three bosses, and the ship comes back',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    PadSettings.scheme = PadScheme.sigil;
    demoOverride = steamDemoLimits;
    DuelDirector.hintShown = false;
    addTearDown(() => demoOverride = null);
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    if (_out.isNotEmpty) await loadShotSkin(tester, 'default');
    L10n.current = lookupAppLocalizations(const Locale(_lang));
    final game = TyrianGame();
    final shot = GlobalKey();
    Widget? over;
    late StateSetter redraw;
    await tester.runAsync(() async {
      await tester.pumpWidget(RepaintBoundary(
        key: shot,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale(_lang),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: StatefulBuilder(builder: (context, set) {
              redraw = set;
              return Stack(children: [
                GameWidget(game: game),
                if (over != null)
                  over
                else if (game.talk != null)
                  LessonOverlay(
                      key: ValueKey(game.lessonRun == null),
                      game: game,
                      onFinished: () {})
                else if (game.rush != null)
                  RushStrip(rush: game.rush!),
              ]);
            }),
          ),
        ),
      ));
      for (var i = 0; i < 600 && !game.isLoaded; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        await tester.pump();
      }
    });
    expect(game.isLoaded, isTrue);

    Future<void> fly(double seconds) async {
      redraw(() {});
      for (var t = 0.0; t < seconds; t += 1 / 60) {
        await tester.pump(const Duration(microseconds: 16667));
      }
    }

    Future<void> snap(String name) async {
      if (_out.isEmpty) return;
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 2500)));
      redraw(() {});
      await tester.pump(const Duration(milliseconds: 16));
      await saveShot(tester, shot, '$_out/$name.png');
    }

    if (_out.isNotEmpty) {
      over = MainMenu(
        onEndless: () {},
        onCampaign: () {},
        onArena: null,
        onBossFight: () {},
        onSkinChanged: () {},
      );
      await fly(0.5);
      await snap('0_menu');
      over = null;
    }

    final ship = jsonEncode(game.vessel.toSaveMap());
    var done = 0;
    game.onRushDone = () => done++;
    game.enterRush(3);

    // First time: HOP, without a word about a next mission.
    final run = game.lessonRun!;
    expect({
      for (final c in run.cues) c.line,
    }.intersection({
      GuideLine.rulesMission,
      GuideLine.rulesAgain,
      GuideLine.doneMira,
    }), isEmpty);
    void draw(int dot) =>
        game.vessel.caster.inputDots([dot], SigilLayer.hull, 0.2);
    await fly(4.5);
    await snap('1_lesson');
    for (var i = 0; i < 6; i++) {
      game.confirmLesson();
    }
    await fly(4);
    draw(1);
    while (run.phase == CampaignLessonPhase.rules) {
      game.confirmLesson();
    }
    for (final d in [1, 5, 3]) {
      draw(d);
      await fly(1);
    }
    while (!run.finished) {
      expect(run.phase, CampaignLessonPhase.done);
      game.confirmLesson();
    }
    game.leaveLesson();
    expect(SigilMastery.instance.of(SigilKind.hop).learned, isTrue);

    // What the stick does now; the world and the clock wait.
    expect(game.duelTalk, isNotNull);
    await fly(1);
    await snap('2_talk');
    expect(game.rush!.time, 0);
    expect(game.activeBoss, isNull);
    while (!game.duelTalk!.finished) {
      game.confirmLesson();
    }
    game.endDuelTalk();

    Future<Boss> nextBoss() async {
      for (var i = 0; i < 40 && game.activeBoss == null; i++) {
        await fly(0.25);
      }
      return game.activeBoss!;
    }

    final first = await nextBoss();
    expect(first.parts, isEmpty);
    await fly(3);
    await snap('3_boss1');
    expect(game.rush!.time, greaterThan(3));

    // Knocked out: the same boss, whole again, and the clock runs on.
    final before = game.rush!.time;
    first.hp = first.hpMax ~/ 2;
    game.vessel.hp = 0;
    expect(game.arenaKnockout(game.vessel), isTrue);
    await fly(0.1);
    final again = await nextBoss();
    expect(identical(again, first), isFalse);
    expect(again.hp, again.hpMax);
    expect(game.vessel.hp, greaterThan(0));
    expect((game.rush!.round, game.rush!.knockouts), (0, 1));
    expect(game.rush!.time, greaterThan(before));

    for (var i = 0; i < 3; i++) {
      final b = await nextBoss();
      expect(b.parts, hasLength(i));
      if (i == 2) {
        await fly(4);
        await snap('4_boss3');
      }
      for (final p in b.parts) {
        p.hp = 0;
      }
      b.hp = 0;
      for (var t = 0; t < 40 && done == 0 && game.rush!.round == i; t++) {
        await fly(0.25);
      }
    }
    expect(done, 1);
    expect(game.rush!.done, isTrue);
    expect(game.state, GameState.comCenter);

    game.leaveArena();
    expect(game.rush, isNull);
    expect(game.mode, GameMode.endless);
    expect(jsonEncode(game.vessel.toSaveMap()), ship,
        reason: 'the lent ship leaves nothing behind');

    // The second time there is nothing to teach.
    game.enterRush(3);
    expect((game.lessonRun, game.duelTalk), (null, null));
    await nextBoss();
    game.leaveArena();

    over = DemoEnd(
      result: (L10n.current.bossFightWon, '1:23.4  ·  K.O. 1'),
      again: (L10n.current.webDemoReplay, () {}),
      onMainMenu: () {},
      onFullGame: () {},
    );
    await fly(0.1);
    expect(find.text(L10n.current.bossFightWon), findsOneWidget);
    await snap('5_end');
    await tester.pumpWidget(const SizedBox());
  });
}
