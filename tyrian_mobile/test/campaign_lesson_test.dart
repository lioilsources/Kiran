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
import 'package:tyrian_mobile/ui/guide_cast.dart';
import 'package:tyrian_mobile/ui/lesson_overlay.dart';

SigilReading read(SigilKind? k) => SigilReading(
    spec: k == null ? null : SigilCatalog.of(k),
    drawn: const [],
    layer: SigilLayer.hull,
    drawTime: 0.2);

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
    expect((l.streak.count, l.line), (0, GuideLine.slip));
    l..onCast(it)..onCast(SigilCatalog.of(SigilKind.sidestep));
    expect((l.streak.count, l.line), (0, GuideLine.other));
    l..onCast(it)..onCast(it)..onCast(it);
    expect(l.phase, CampaignLessonPhase.done);
    talk(l);
    expect(l.finished, isTrue);
  });

  test('the guides\' lines are short in English and Czech', () {
    for (final code in ['en', 'cs']) {
      final l = lookupAppLocalizations(Locale(code));
      for (final g in GuideLine.values) {
        for (final keys in [true, false]) {
          final t = guideText(g, l, keys: keys, count: 2);
          expect(t, isNotEmpty);
          expect(t.length, lessThanOrEqualTo(70), reason: '$code ${g.name}: $t');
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
  });
}
