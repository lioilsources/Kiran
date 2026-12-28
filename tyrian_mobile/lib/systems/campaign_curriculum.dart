import 'sigils/sigil_access.dart';
import 'sigils/sigil_catalog.dart';
import 'sigils/sigil_spec.dart';
import 'sigils/sigil_streak.dart';

/// The parts of the sigil system that are not drawn.
enum CampaignSystem { overstream, focus, flow, mega }

/// One thing the campaign teaches: the lesson after [afterNode], and the
/// task in the node behind it.
class CurriculumStep {
  /// Saved in the campaign; never rename.
  final String id;

  /// Node whose clear opens the lesson.
  final int afterNode;

  /// The sigil the lesson is taught with, or null for a system.
  final SigilKind? kind;

  /// What the lesson opens: [kind]'s shape, a layer, or a system. The tricks
  /// and the goodbye open nothing.
  final bool opensShape;
  final SigilLayer? layer;
  final CampaignSystem? system;

  /// What the lesson and the next node ask for; null only talks.
  final PracticeRule? rule;
  final int needed;

  /// A gate in the next node. The tricks are a star instead: they hang on
  /// what the node happens to send.
  final bool required;
  final String? _title;

  const CurriculumStep.shape(this.id, this.afterNode, SigilKind this.kind)
      : opensShape = true,
        layer = null,
        system = null,
        rule = PracticeRule.shape,
        needed = 3,
        required = true,
        _title = null;

  const CurriculumStep.layer(this.id, this.afterNode, SigilKind this.kind,
      SigilLayer this.layer, PracticeRule this.rule, String this._title)
      : opensShape = false,
        system = null,
        needed = 3,
        required = true;

  const CurriculumStep.system(this.id, this.afterNode,
      CampaignSystem this.system, PracticeRule this.rule, String this._title,
      {this.needed = 3})
      : opensShape = false,
        kind = null,
        layer = null,
        required = true;

  const CurriculumStep.trick(this.id, this.afterNode, PracticeRule this.rule,
      String this._title, {required this.needed, this.kind})
      : opensShape = false,
        layer = null,
        system = null,
        required = false;

  const CurriculumStep.talk(this.id, this.afterNode, String this._title)
      : opensShape = false,
        kind = null,
        layer = null,
        system = null,
        rule = null,
        needed = 0,
        required = false;

  /// The node that asks for it.
  int get practiceNode => afterNode + 1;
  SigilSpec? get spec => kind == null ? null : SigilCatalog.of(kind!);

  /// A proper noun, never translated.
  String get title => _title ?? spec!.name;

  bool get opens => opensShape || layer != null || system != null;

  /// A fresh count of what this step asks for.
  SigilStreak streak() => SigilStreak(
      rule == PracticeRule.ping ? SigilCatalog.of(SigilKind.ping) : spec,
      rule: rule!,
      needed: needed);
}

/// The order the campaign hands the sigils out (Prompts/40 §3.3), as data:
/// one step a mission, the layers at the bosses.
abstract final class CampaignCurriculum {
  static const List<CurriculumStep> steps = [
    CurriculumStep.shape('hop', 0, SigilKind.hop),
    CurriculumStep.shape('sidestep', 1, SigilKind.sidestep),
    CurriculumStep.shape('strike', 2, SigilKind.strike),
    CurriculumStep.shape('retreat', 3, SigilKind.retreat),
    CurriculumStep.layer('arms', 4, SigilKind.volley, SigilLayer.arms,
        PracticeRule.layer, 'ARMS'),
    CurriculumStep.shape('roll', 5, SigilKind.roll),
    CurriculumStep.system('overstream', 6, CampaignSystem.overstream,
        PracticeRule.gear, 'OVERSTREAM'),
    CurriculumStep.shape('dash', 7, SigilKind.dash),
    CurriculumStep.system(
        'focus', 8, CampaignSystem.focus, PracticeRule.graze, 'FOCUS'),
    CurriculumStep.layer('wing', 9, SigilKind.wingman, SigilLayer.wing,
        PracticeRule.ping, 'WING'),
    CurriculumStep.shape('echo', 10, SigilKind.echo),
    CurriculumStep.shape('shadow', 11, SigilKind.shadow),
    CurriculumStep.shape('loop', 12, SigilKind.loop),
    CurriculumStep.system(
        'flow', 13, CampaignSystem.flow, PracticeRule.chain, 'FLOW'),
    CurriculumStep.system(
        'mega', 14, CampaignSystem.mega, PracticeRule.mega, 'MEGA BLAST',
        needed: 1),
    CurriculumStep.shape('slalom', 15, SigilKind.slalom),
    CurriculumStep.shape('corkscrew', 16, SigilKind.corkscrew),
    // Five shots under one LOOP pay half of it back.
    CurriculumStep.trick('through', 17, PracticeRule.through, 'LOOP',
        needed: 5, kind: SigilKind.loop),
    CurriculumStep.trick('firstS', 18, PracticeRule.chain, 'FLOW S', needed: 9),
    CurriculumStep.talk('finale', 19, 'KIRIAN'),
  ];

  /// The talk at the first duel's door, in the middle of a mission.
  static const duel = CurriculumStep.talk('duel', 4, 'DUEL');

  /// How many lessons the pilot (3.13) had; its saves opened the rest at
  /// once ([upgrade]).
  static const _pilot = {'hop', 'sidestep'};

  /// What a pilot who finished [lessons] may use.
  static SigilAccess accessFor(Set<String> lessons) =>
      steps.every((s) => !s.opens || lessons.contains(s.id))
          ? SigilAccess.all
          : taught(lessons);

  /// Only what [lessons] taught.
  static SigilAccess taught(Set<String> lessons) {
    final learned = steps.where((s) => lessons.contains(s.id)).toList();
    bool has(CampaignSystem x) => learned.any((s) => s.system == x);
    return SigilAccess(
      flick: learned.any((s) => s.opensShape && s.spec!.isFlick),
      shapes: [
        for (final s in learned)
          if (s.opensShape && !s.spec!.isFlick) s.spec!.shape!,
      ],
      layers: {
        SigilLayer.hull,
        for (final s in learned)
          if (s.layer != null) s.layer!,
      },
      overstream: has(CampaignSystem.overstream),
      focus: has(CampaignSystem.focus),
      flow: has(CampaignSystem.flow),
      mega: has(CampaignSystem.mega),
    );
  }

  /// The first lesson earned and not yet passed, or null. The next node
  /// stays shut until it is.
  static CurriculumStep? pending(Set<int> completed, Set<String> lessons) {
    for (final s in steps) {
      if (completed.contains(s.afterNode) && !lessons.contains(s.id)) return s;
    }
    return null;
  }

  /// What [node] asks the pilot to use, or null: nothing is due, its lesson
  /// is still to come, or the node is already cleared. A trick's star can be
  /// flown for again.
  static CurriculumStep? practiceFor(
      int node, Set<int> completed, Set<String> lessons) {
    for (final s in steps) {
      if (s.practiceNode != node || s.rule == null) continue;
      if (!lessons.contains(s.id)) return null;
      return s.required && completed.contains(node) ? null : s;
    }
    return null;
  }

  /// The lesson behind [node], or null.
  static CurriculumStep? after(int node) {
    for (final s in steps) {
      if (s.afterNode == node) return s;
    }
    return null;
  }

  /// The sigils [s] is about: its own and, for a shape, the ones the open
  /// layers give the same drawing; for a layer, every shape learned so far.
  static List<SigilSpec> sigilsOf(CurriculumStep s) {
    if (!s.opensShape && s.layer == null) return const [];
    final access =
        taught({for (final x in steps.take(steps.indexOf(s) + 1)) x.id});
    return [
      s.spec!,
      for (final x in SigilCatalog.all)
        if (x.kind != s.kind &&
            access.allows(x) &&
            (s.layer != null
                ? x.layer == s.layer
                : SigilAccess.sameShape(x, s.spec!)))
          x,
    ];
  }

  /// A save from before the curriculum: what its cleared nodes teach counts
  /// as learned, the rest locks (the owner's answer 5b).
  static Set<String> fromProgress(Set<int> completed) => {
        for (final s in [...steps, duel])
          if (completed.contains(s.afterNode)) s.id,
      };

  /// A save of the pilot (3.13): its two lessons stay as they were, passed
  /// or due; for the rest it is a save from before.
  static Set<String> upgrade(Set<int> completed, Set<String> lessons) => {
        ...lessons,
        ...fromProgress(completed).difference(_pilot),
      };

  /// The mission (1-based) after which [spec] opens.
  static int opensAfterMission(SigilSpec spec) {
    final lessons = <String>{};
    for (final s in steps) {
      lessons.add(s.id);
      if (taught(lessons).allows(spec)) return s.afterNode + 1;
    }
    return steps.last.afterNode + 1;
  }
}
