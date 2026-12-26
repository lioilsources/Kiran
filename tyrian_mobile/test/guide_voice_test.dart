import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/last_input.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/guide_voice.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_curriculum.dart';
import 'package:tyrian_mobile/systems/training/campaign_lesson.dart';
import 'package:tyrian_mobile/ui/guide_cast.dart';
import 'package:tyrian_mobile/ui/lesson_overlay.dart';

/// Prompts/40 phase 4: every line the guides can say is recorded in each
/// voiced language, under the name the game asks for.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final all = [...CampaignCurriculum.steps, CampaignCurriculum.duel];

  Set<String> stems() {
    final out = <String>{};
    final south = PadSettings.southpaw;
    final duel = PadSettings.duelBinding;
    for (final s in [true, false]) {
      PadSettings.southpaw = s;
      for (final b in DuelBinding.values) {
        PadSettings.duelBinding = b;
        for (final keys in [true, false]) {
          for (final step in all) {
            for (final first in [true, false]) {
              for (final c in CampaignLesson(step, firstEver: first).cues) {
                out.add(guideVoice(c.line,
                    keys: keys, about: c.about, layer: step.layer));
              }
            }
          }
          for (final g in const [
            GuideLine.slip, GuideLine.other, GuideLine.alone,
            GuideLine.broken, GuideLine.drawAgain,
          ]) {
            out.add(guideVoice(g, keys: keys));
          }
          for (final n in [1, 2]) {
            out.add(guideVoice(GuideLine.hit, keys: keys, count: n));
          }
        }
      }
    }
    PadSettings.southpaw = south;
    PadSettings.duelBinding = duel;
    return out;
  }

  test('every line is recorded in every voiced language', () {
    final wanted = stems();
    final pubspec = File('pubspec.yaml').readAsStringSync();
    for (final code in GuideVoice.languages) {
      expect(pubspec, contains('- assets/voice/$code/'));
      final have = {
        for (final f in Directory('assets/voice/$code').listSync())
          f.uri.pathSegments.last.replaceAll('.ogg', ''),
      };
      expect(wanted.difference(have), isEmpty, reason: '$code lacks these');
      expect(have.difference(wanted), isEmpty, reason: '$code never plays these');
    }
  });

  testWidgets('the overlay asks for each line once, in the app\'s language',
      (tester) async {
    final said = <String>[];
    GuideVoice.onSpeak = said.add;
    addTearDown(() => GuideVoice.onSpeak = null);
    for (final (locale, folder) in const [
      (Locale('fr'), 'fr'),
      (Locale('cs'), null),
      (Locale('pt', 'PT'), null),
    ]) {
      said.clear();
      final run = CampaignLesson(all.first, firstEver: true)..onDemo();
      final game = TyrianGame()
        ..vessel = Vessel()
        ..campaign = CampaignState(completed: {0})
        ..lessonRun = run;
      await tester.pumpWidget(MaterialApp(
        key: ValueKey(locale),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
            body: Stack(children: [
          LessonOverlay(game: game, onFinished: () {}),
        ])),
      ));
      for (var i = 0; i < 5; i++) {
        // The overlay's own tick waits for a gamepad plugin no test has.
        tester.element(find.byType(LessonOverlay)).markNeedsBuild();
        await tester.pump(const Duration(milliseconds: 20));
      }
      game.confirmLesson();
      for (var i = 0; i < 5; i++) {
        // The overlay's own tick waits for a gamepad plugin no test has.
        tester.element(find.byType(LessonOverlay)).markNeedsBuild();
        await tester.pump(const Duration(milliseconds: 20));
      }
      expect(
          said,
          folder == null
              ? isEmpty
              : [
                  'assets/voice/$folder/guideHopJax.ogg',
                  'assets/voice/$folder/guideHopMira.ogg',
                ],
          reason: '$locale, pad: ${LastInput.pad}');
    }
    await tester.pumpWidget(const SizedBox());
  });
}
