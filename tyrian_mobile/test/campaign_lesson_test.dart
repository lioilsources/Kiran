import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_curriculum.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_catalog.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_recognizer.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';
import 'package:tyrian_mobile/systems/training/campaign_lesson.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_streak.dart';
import 'package:tyrian_mobile/ui/guide_cast.dart';
import 'package:tyrian_mobile/ui/lesson_overlay.dart';

SigilReading read(SigilKind? k) => SigilReading(
    spec: k == null ? null : SigilCatalog.of(k),
    drawn: const [],
    layer: SigilLayer.hull,
    drawTime: 0.2);

/// Everything a pilot could do at [l], once: what finishes any lesson.
void act(CampaignLesson l) {
  final want = l.step.kind;
  switch (l.phase) {
    case CampaignLessonPhase.trace:
      l.onReading(read(want));
    case CampaignLessonPhase.live:
      final p = l.streak!;
      switch (p.rule) {
        case PracticeRule.shape || PracticeRule.layer:
          l.onCast(SigilCatalog.of(want!));
        case PracticeRule.ping:
          l.onCast(SigilCatalog.of(SigilKind.ping), company: true);
        case PracticeRule.gear:
          l.feed((p) => p.onFrame(gear: 1, flow: 0));
          l.feed((p) => p.onFrame(gear: 3, flow: 0));
        case PracticeRule.graze:
          l.feed((p) => p.onGraze(phase: false, focus: true));
        case PracticeRule.chain:
          final f = p.count + 1;
          l.feed((p) => p.onFrame(gear: 1, flow: f));
        case PracticeRule.mega:
          l.feed((p) => p.onMega());
        case PracticeRule.through:
          l.onCast(SigilCatalog.of(SigilKind.loop));
          for (var i = 0; i < 5; i++) {
            l.feed((p) => p.onGraze(phase: true, focus: false));
          }
      }
    default:
      break;
  }
}

/// The lesson after a campaign mission, led by JAX and MIRA (Prompts/40).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  CampaignLesson hop({bool first = true}) =>
      CampaignLesson(CampaignCurriculum.steps[0], firstEver: first);

  void talk(CampaignLesson l) {
    final p = l.phase;
    for (var i = 0; i < 9 && l.phase == p && !l.finished; i++) {
      l.confirm();
    }
  }

  CampaignLesson live() {
    final l = hop()..onDemo();
    talk(l);
    l.onReading(read(SigilKind.hop));
    talk(l);
    expect(l.phase, CampaignLessonPhase.live);
    return l;
  }

  test('watch waits for the talk and for the ghost', () {
    final l = hop();
    talk(l);
    expect(l.phase, CampaignLessonPhase.watch, reason: 'nothing drawn yet');
    l.onDemo();
    expect(l.phase, CampaignLessonPhase.trace);
  });

  test('tracing moves on only by drawing it right', () {
    final l = hop()..onDemo();
    talk(l);
    l.confirm();
    expect(l.phase, CampaignLessonPhase.trace);
    l.onReading(read(null));
    expect((l.phase, l.line), (CampaignLessonPhase.trace, GuideLine.drawAgain));
    l.onReading(read(SigilKind.hop));
    expect(l.phase, CampaignLessonPhase.rules);
  });

  test('the first lesson says every rule, later ones remind', () {
    List<GuideLine> rules(CampaignLesson l) {
      l.onDemo();
      talk(l);
      l.onReading(read(SigilKind.hop));
      final out = <GuideLine>[];
      while (l.phase == CampaignLessonPhase.rules) {
        out.add(l.line);
        l.confirm();
      }
      return out;
    }

    expect(rules(hop()), [
      GuideLine.rulesRow,
      GuideLine.rulesReset,
      GuideLine.rulesMission,
      GuideLine.rulesFree,
    ]);
    expect(rules(hop(first: false)), [GuideLine.rulesRow, GuideLine.rulesAgain]);
  });

  test('live cannot be skipped and takes three in a row', () {
    final l = live();
    final it = SigilCatalog.of(SigilKind.hop);
    l.confirm();
    expect(l.phase, CampaignLessonPhase.live);
    l..onCast(it)..onCast(it)..onReading(read(null));
    expect((l.streak!.count, l.line), (0, GuideLine.slip));
    l..onCast(it)..onCast(SigilCatalog.of(SigilKind.sidestep));
    expect((l.streak!.count, l.line), (0, GuideLine.other));
    l..onCast(it)..onCast(it)..onCast(it);
    expect(l.phase, CampaignLessonPhase.done);
    talk(l);
    expect(l.finished, isTrue);
  });

  test('dodges meet shots, attacks meet targets', () {
    final targets = {
      for (final s in CampaignCurriculum.steps)
        if (CampaignLesson(s).targets) s.id,
    };
    expect(targets, containsAll(['strike', 'retreat', 'arms', 'shadow']));
    expect(
        targets.intersection(
            {'hop', 'sidestep', 'roll', 'dash', 'loop', 'through', 'focus'}),
        isEmpty);
  });

  const all = [...CampaignCurriculum.steps, CampaignCurriculum.duel];

  test('every lesson can be passed, and none by confirming alone', () {
    for (final step in all) {
      final lazy = CampaignLesson(step)..onDemo();
      for (var i = 0; i < 60; i++) {
        lazy.confirm();
      }
      expect(lazy.finished, step.rule == null, reason: step.id);

      final l = CampaignLesson(step)..onDemo();
      for (var i = 0; i < 60 && !l.finished; i++) {
        l.confirm();
        act(l);
      }
      expect(l.finished, isTrue, reason: step.id);
    }
  });

  test('a new shape is shown in every layer that is open', () {
    final loop = CampaignCurriculum.steps.firstWhere((s) => s.id == 'loop');
    expect({for (final c in CampaignLesson(loop).cues) ?c.about},
        {SigilKind.loop, SigilKind.radial, SigilKind.whirl});
  });

  test('the campaign says a line about every sigil there is', () {
    final said = {
      for (final step in all)
        for (final c in CampaignLesson(step).cues)
          if (c.line == GuideLine.sigilMira) c.about,
    };
    expect(said, SigilKind.values.toSet());
  });

  test('the guides\' lines are short in every language', () {
    for (final locale in AppLocalizations.supportedLocales) {
      final code = '$locale';
      final l = lookupAppLocalizations(locale);
      final cues = {
        for (final step in all)
          for (final c in CampaignLesson(step, firstEver: true).cues)
            (c.line, c.about, step.layer),
        for (final g in const [
          GuideLine.hit, GuideLine.slip, GuideLine.other, GuideLine.alone,
          GuideLine.broken, GuideLine.drawAgain, GuideLine.rulesAgain,
        ])
          (g, null, null),
      };
      for (final (g, about, layer) in cues) {
        for (final keys in [true, false]) {
          final t = guideText(g, l,
              keys: keys, count: 2, about: about, layer: layer);
          expect(t, isNotEmpty);
          expect(t.length, lessThanOrEqualTo(code == 'en' || code == 'cs' ? 70 : 85),
              reason: '$code ${g.name} $about: $t');
        }
      }
    }
  });

  group('overlay', () {
    for (final size in const [Size(844, 390), Size(1280, 800), Size(1920, 1080)]) {
      testWidgets('fits $size through the whole lesson', (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final run = hop();
        final game = TyrianGame()
          ..vessel = Vessel()
          ..campaign = CampaignState(completed: {0})
          ..lessonRun = run;
        var finished = 0;
        await tester.pumpWidget(MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Stack(children: [
              LessonOverlay(game: game, onFinished: () => finished++),
            ]),
          ),
        ));

        void check() {
          expect(tester.takeException(), isNull);
          final grid = tester.getRect(find.byKey(const ValueKey('lesson-grid')));
          final talk = tester.getRect(find.byKey(const ValueKey('lesson-talk')));
          expect(grid.overlaps(talk), isFalse, reason: '${run.phase} $grid $talk');
          expect((Offset.zero & size).contains(talk.bottomRight), isTrue);
          final name = find.byKey(const ValueKey('lesson-name'));
          if (name.evaluate().isNotEmpty) {
            expect(tester.getRect(name).overlaps(talk), isFalse);
          }
          expect(grid.top, greaterThanOrEqualTo(0));
        }

        check();
        run.onDemo();
        final it = SigilCatalog.of(SigilKind.hop);
        for (var i = 0; i < 60 && finished == 0; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          await tester.pump(const Duration(milliseconds: 20));
          if (run.phase == CampaignLessonPhase.trace) {
            run.onReading(read(SigilKind.hop));
          } else if (run.phase == CampaignLessonPhase.live) {
            run.onCast(it);
          }
          await tester.pump(const Duration(milliseconds: 20));
          check();
        }
        expect(finished, 1);
        await tester.pumpWidget(const SizedBox());
      });
    }

    // The longest line decides, in every language and at every size.
    for (final size in const [Size(568, 320), Size(844, 390), Size(1280, 800)]) {
      testWidgets('45 languages fit $size', (tester) async {
        await tester.binding.setSurfaceSize(size);
        addTearDown(() => tester.binding.setSurfaceSize(null));
        for (final locale in AppLocalizations.supportedLocales) {
          final l = lookupAppLocalizations(locale);
          CampaignLesson? longest;
          var most = 0;
          for (final step in all) {
            final run = CampaignLesson(step, firstEver: true)..onDemo();
            final n = guideText(run.line, l,
                    keys: false, count: 0, about: run.about, layer: step.layer)
                .length;
            if (n > most) (longest, most) = (run, n);
          }
          await tester.pumpWidget(MaterialApp(
            key: ValueKey(locale),
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Stack(children: [
                LessonOverlay(
                    game: TyrianGame()
                      ..vessel = Vessel()
                      ..campaign = CampaignState(completed: {0})
                      ..lessonRun = longest,
                    onFinished: () {}),
              ]),
            ),
          ));
          await tester.pump(const Duration(seconds: 4));
          expect(tester.takeException(), isNull, reason: '$locale');
          final talk =
              tester.getRect(find.byKey(const ValueKey('lesson-talk')));
          expect((Offset.zero & size).contains(talk.bottomRight), isTrue,
              reason: '$locale');
          final grid = find.byKey(const ValueKey('lesson-grid'));
          if (grid.evaluate().isNotEmpty) {
            expect(tester.getRect(grid).overlaps(talk), isFalse,
                reason: '$locale');
          }
        }
        await tester.pumpWidget(const SizedBox());
      });
    }

    testWidgets('fits a phone in every lesson', (tester) async {
      const size = Size(844, 390);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      for (final step in all) {
        final run = CampaignLesson(step)..onDemo();
        final game = TyrianGame()
          ..vessel = Vessel()
          ..campaign = CampaignState(completed: {0})
          ..lessonRun = run;
        var finished = 0;
        await tester.pumpWidget(MaterialApp(
          key: ValueKey(step.id),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: Stack(children: [
              LessonOverlay(game: game, onFinished: () => finished++),
            ]),
          ),
        ));
        for (var i = 0; i < 90 && finished == 0; i++) {
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
          act(run);
          await tester.pump(const Duration(milliseconds: 20));
          expect(tester.takeException(), isNull, reason: step.id);
          final grid = find.byKey(const ValueKey('lesson-grid'));
          final talk =
              tester.getRect(find.byKey(const ValueKey('lesson-talk')));
          if (grid.evaluate().isNotEmpty) {
            expect(tester.getRect(grid).overlaps(talk), isFalse,
                reason: '${step.id} ${run.phase}');
          }
        }
        expect(finished, 1, reason: step.id);
      }
      await tester.pumpWidget(const SizedBox());
    });
  });
}
