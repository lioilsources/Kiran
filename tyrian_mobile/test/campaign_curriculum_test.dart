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

  const steps = CampaignCurriculum.steps;
  Set<String> upTo(int n) => {for (final s in steps.take(n)) s.id};

  test('one lesson a mission, each thing once, in order', () {
    expect(steps.length, kCampaignNodes.length);
    expect({for (final s in steps) s.id}.length, steps.length);
    for (var i = 0; i < steps.length; i++) {
      expect(steps[i].afterNode, i);
    }
    final shapes = [for (final s in steps) if (s.opensShape) s.kind];
    expect(shapes.toSet().length, shapes.length);
    final systems = [for (final s in steps) if (s.system != null) s.system];
    expect(systems.toSet(), CampaignSystem.values.toSet());
    expect(systems.length, CampaignSystem.values.length);
  });

  test('the layers open at the bosses, with shapes to draw in them', () {
    for (final s in steps.where((s) => s.layer != null)) {
      expect(kCampaignNodes[s.afterNode].isBoss, isTrue, reason: s.id);
      expect(CampaignCurriculum.sigilsOf(s).length, greaterThan(1));
    }
  });

  test('mission 1 has no sigils; the end has all of them', () {
    expect(CampaignCurriculum.accessFor({}).any, isFalse);
    expect(CampaignCurriculum.accessFor({'hop'}).any, isTrue);
    expect(CampaignCurriculum.accessFor(upTo(steps.length)),
        same(SigilAccess.all));
    // Rule by rule too, not only by the shortcut.
    final end = CampaignCurriculum.taught(upTo(steps.length));
    expect(SigilCatalog.all.where((s) => !end.allows(s)), isEmpty);
    expect(end.overstream && end.focus && end.flow && end.mega, isTrue);
  });

  test('access only grows, and PING never comes before a companion', () {
    for (var n = 1; n <= steps.length; n++) {
      final was = CampaignCurriculum.taught(upTo(n - 1));
      final now = CampaignCurriculum.taught(upTo(n));
      for (final s in SigilCatalog.all) {
        if (was.allows(s)) expect(now.allows(s), isTrue);
      }
      if (now.allows(SigilCatalog.of(SigilKind.ping))) {
        expect(now.allows(SigilCatalog.of(SigilKind.wingman)), isTrue);
      }
    }
  });

  test('every sigil says the mission it really opens after', () {
    for (final s in SigilCatalog.all) {
      final m = CampaignCurriculum.opensAfterMission(s);
      expect(CampaignCurriculum.taught(upTo(m)).allows(s), isTrue);
      expect(CampaignCurriculum.taught(upTo(m - 1)).allows(s), isFalse,
          reason: s.name);
    }
  });

  test('missions 2 to 18 each have one gate; 19 and 20 a star', () {
    for (var node = 1; node < 20; node++) {
      final p = CampaignCurriculum.practiceFor(node, {}, upTo(node))!;
      expect(p.required, node < 18, reason: 'mission ${node + 1}');
      expect(p.streak().needed, p.needed);
    }
    expect(CampaignCurriculum.practiceFor(0, {}, {}), isNull);
  });

  test('every gate can be used by a pilot who has just learned it', () {
    for (var n = 1; n < steps.length; n++) {
      final s = steps[n - 1];
      if (s.rule == null) continue;
      final a = CampaignCurriculum.taught(upTo(n));
      final p = s.streak();
      final ok = switch (s.rule!) {
        PracticeRule.shape ||
        PracticeRule.layer ||
        PracticeRule.ping =>
          SigilCatalog.all.any((x) => a.allows(x) && p.isTarget(x)),
        PracticeRule.gear => a.overstream,
        PracticeRule.graze => a.focus,
        PracticeRule.chain => a.flow,
        PracticeRule.mega => a.mega,
        PracticeRule.through => a.allows(SigilCatalog.of(SigilKind.loop)),
      };
      expect(ok, isTrue, reason: s.id);
    }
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
    // A trick's star can be flown for again.
    expect(CampaignCurriculum.practiceFor(18, {18}, {'through'})!.id, 'through');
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
        ..remove('lessons')
        ..remove('curriculum');
      expect(CampaignState.fromJson(old).lessons, {'hop'});
      final far = CampaignState(currentNode: 5, completed: {0, 1, 2, 3, 4})
          .toJson()
          ..remove('lessons')
          ..remove('curriculum');
      final c = CampaignState.fromJson(far);
      expect(c.lessons, {...upTo(5), 'duel'});
      expect(c.upgraded, isTrue);
      expect(CampaignState.fromJson(c.toJson()).upgraded, isFalse,
          reason: 'said once');
    });

    test('a save of the pilot keeps its two lessons and learns the rest', () {
      Map<String, dynamic> pilot(Set<int> done, Set<String> lessons) =>
          CampaignState(completed: done, lessons: lessons).toJson()
            ..remove('curriculum');
      final far = CampaignState.fromJson(
          pilot({0, 1, 2, 3, 4, 5}, {'hop', 'sidestep'}));
      expect(far.lessons, {...upTo(6), 'duel'});
      expect(CampaignCurriculum.pending(far.completed, far.lessons), isNull);
      final due = CampaignState.fromJson(pilot({0, 1}, {'hop'}));
      expect(CampaignCurriculum.pending(due.completed, due.lessons)!.id,
          'sidestep');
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
        ..startPractice(steps[0]);
      expect(grade(t).requiredMet, isFalse);
      expect(grade(t).objectives.first.spec.kind, ObjectiveKind.castSigil);
      for (var i = 0; i < 3; i++) {
        t.practice!.onCast(SigilCatalog.of(SigilKind.hop));
      }
      expect(grade(t).requiredMet, isTrue);
      t.beginNode(1);
      expect(t.practice, isNull, reason: 'a retry counts from nothing');
    });

    test('a trick is a star: missed it does not fail the node', () {
      final trick = steps.firstWhere((s) => s.id == 'through');
      final t = CampaignTracker()
        ..beginNode(18)
        ..kills = 999
        ..startPractice(trick);
      final r = t.evaluate(
          node: kCampaignNodes[18], vessel: Vessel(), hullDamage: true);
      final o = r.objectives.singleWhere(
          (o) => o.spec.kind == ObjectiveKind.castSigil);
      expect((o.required, o.met), (false, false));
      expect(r.requiredMet, isTrue);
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
