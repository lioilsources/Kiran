import 'sigils/sigil_access.dart';
import 'sigils/sigil_catalog.dart';
import 'sigils/sigil_spec.dart';

/// One thing the campaign teaches: the lesson after [afterNode], and the
/// required task in the node behind it.
class CurriculumStep {
  /// Saved in the campaign; never rename.
  final String id;

  /// Node whose clear opens the lesson.
  final int afterNode;

  /// The sigil the lesson is taught with. Its shape is what gets unlocked.
  final SigilKind kind;

  const CurriculumStep(this.id, this.afterNode, this.kind);

  /// The node that asks for it, three in a row.
  int get practiceNode => afterNode + 1;
  SigilSpec get spec => SigilCatalog.of(kind);
}

/// The order the campaign hands the sigils out (Prompts/40 §3.3), as data.
///
/// Pilot (phase 0): the first two lessons. Once both are learned everything
/// opens, so the rest of the campaign plays as it did.
abstract final class CampaignCurriculum {
  static const List<CurriculumStep> steps = [
    CurriculumStep('hop', 0, SigilKind.hop),
    CurriculumStep('sidestep', 1, SigilKind.sidestep),
  ];

  /// What a pilot who finished [lessons] may use.
  static SigilAccess accessFor(Set<String> lessons) =>
      steps.every((s) => lessons.contains(s.id))
          ? SigilAccess.all
          : taught(lessons);

  /// Only what [lessons] taught, without the pilot's "and then everything":
  /// the rule inside a lesson.
  static SigilAccess taught(Set<String> lessons) {
    final learned = [
      for (final s in steps)
        if (lessons.contains(s.id)) s.spec,
    ];
    return SigilAccess(
      flick: learned.any((s) => s.shape == null),
      shapes: [
        for (final s in learned)
          if (s.shape != null) s.shape!,
      ],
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
  /// is still to come, or the node is already cleared.
  static CurriculumStep? practiceFor(
      int node, Set<int> completed, Set<String> lessons) {
    if (completed.contains(node)) return null;
    for (final s in steps) {
      if (s.practiceNode == node && lessons.contains(s.id)) return s;
    }
    return null;
  }

  /// A save from before the curriculum: what its cleared nodes teach counts
  /// as learned, the rest locks (the owner's answer 5b).
  static Set<String> fromProgress(Set<int> completed) => {
        for (final s in steps)
          if (completed.contains(s.afterNode)) s.id,
      };

  /// The mission (1-based) after which [spec] opens.
  static int opensAfterMission(SigilSpec spec) {
    for (final s in steps) {
      if (spec.layer == SigilLayer.hull && SigilAccess.sameShape(s.spec, spec)) {
        return s.afterNode + 1;
      }
    }
    return steps.last.afterNode + 1;
  }
}
