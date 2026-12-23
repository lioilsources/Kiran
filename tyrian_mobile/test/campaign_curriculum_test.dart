import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_curriculum.dart';
import 'package:tyrian_mobile/systems/campaign_tracker.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_access.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_catalog.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_streak.dart';

/// The campaign's order of lessons and both of its gates (Prompts/40).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('one lesson a mission, each thing once, in order', () {
    const steps = CampaignCurriculum.steps;
    expect({for (final s in steps) s.id}.length, steps.length);
    expect({for (final s in steps) s.kind}.length, steps.length);
    for (var i = 0; i < steps.length; i++) {
      expect(steps[i].afterNode, i);
    }
  });

  test('mission 1 has no sigils; the end has all of them', () {
    expect(CampaignCurriculum.accessFor({}).any, isFalse);
    expect(CampaignCurriculum.accessFor({'hop'}).any, isTrue);
    final end = CampaignCurriculum.accessFor(
        {for (final s in CampaignCurriculum.steps) s.id});
    expect(end, same(SigilAccess.all));
  });

  test('a lesson is due from the clear until it is passed', () {
    expect(CampaignCurriculum.pending({}, {}), isNull);
    expect(CampaignCurriculum.pending({0}, {})!.id, 'hop');
    expect(CampaignCurriculum.pending({0}, {'hop'}), isNull);
    // Missed ones queue up, one after another.
    expect(CampaignCurriculum.pending({0, 1, 2}, {})!.id, 'hop');
    expect(CampaignCurriculum.pending({0, 1, 2}, {'hop'})!.id, 'sidestep');
  });

  test('the next node asks for it, until it is cleared', () {
    expect(CampaignCurriculum.practiceFor(1, {0}, {}), isNull);
    expect(CampaignCurriculum.practiceFor(1, {0}, {'hop'})!.kind, SigilKind.hop);
    expect(CampaignCurriculum.practiceFor(1, {0, 1}, {'hop'}), isNull);
    expect(CampaignCurriculum.practiceFor(0, {}, {'hop'}), isNull);
  });

  group('the save', () {
    test('lessons round-trip', () {
      final c = CampaignState(completed: {0}, lessons: {'hop'});
      expect(CampaignState.fromJson(c.toJson()).lessons, {'hop'});
      expect(CampaignState.fromJson(CampaignState(completed: {0}).toJson()).lessons,
          isEmpty, reason: 'a lesson still due stays due');
    });

    test('a save from before locks by its progress', () {
      final old = CampaignState(currentNode: 1, completed: {0}).toJson()
        ..remove('lessons');
      expect(CampaignState.fromJson(old).lessons, {'hop'});
      final far = CampaignState(currentNode: 5, completed: {0, 1, 2, 3, 4})
          .toJson()
        ..remove('lessons');
      expect(CampaignCurriculum.accessFor(CampaignState.fromJson(far).lessons),
          same(SigilAccess.all));
    });
  });

  group('the gate in a mission', () {
    NodeResult grade(CampaignTracker t) => t.evaluate(
        node: kCampaignNodes[1], vessel: Vessel(), hullDamage: false);

    test('without sigils the node grades as it always did', () {
      final r = grade(CampaignTracker()..beginNode(1));
      expect(r.objectives.map((o) => o.spec.id),
          kCampaignNodes[1].objectives.map((o) => o.id));
    });

    test('unmet it fails the node, met it does not', () {
      final t = CampaignTracker()
        ..beginNode(1)
        ..kills = 99
        ..practice = SigilStreak(SigilCatalog.of(SigilKind.hop));
      expect(grade(t).requiredMet, isFalse);
      expect(grade(t).objectives.first.spec.kind, ObjectiveKind.castSigil);
      for (var i = 0; i < 3; i++) {
        t.practice!.onCast(SigilCatalog.of(SigilKind.hop));
      }
      expect(grade(t).requiredMet, isTrue);
      t.beginNode(1);
      expect(t.practice, isNull, reason: 'a retry counts from nothing');
    });
  });

  group('the game', () {
    final scheme = PadSettings.scheme;
    tearDown(() => PadSettings.scheme = scheme);

    TyrianGame at(CampaignState c) => TyrianGame()
      ..vessel = Vessel()
      ..mode = GameMode.campaign
      ..campaign = c;

    test('endless has everything whatever the campaign says', () {
      final g = at(CampaignState())..mode = GameMode.endless;
      expect(g.sigilAccess, same(SigilAccess.all));
    });

    test('the task is there with sigils and gone without', () {
      final g = at(CampaignState(completed: {0}, lessons: {'hop'}));
      PadSettings.scheme = PadScheme.sigil;
      expect(g.objectivesFor(1).first.kind == ObjectiveKind.castSigil,
          platform.fullControls);
      PadSettings.scheme = PadScheme.classic;
      expect(g.objectivesFor(1), kCampaignNodes[1].objectives);
      expect(at(CampaignState(completed: {0})).pendingLesson, isNull);
    });
  });
}
