import '../campaign_curriculum.dart';
import '../sigils/sigil_recognizer.dart';
import '../sigils/sigil_spec.dart';
import '../sigils/sigil_streak.dart';

/// The two commentators of the Kirian Field Guide videos.
enum GuideSpeaker { jax, mira }

/// Every line the guides say in a lesson; the words are in the ARB files
/// (lib/ui/guide_cast.dart maps them).
enum GuideLine {
  hopJax(GuideSpeaker.jax),
  hopMira(GuideSpeaker.mira),
  charge(GuideSpeaker.mira),
  sidestepJax(GuideSpeaker.jax),
  sidestepMira(GuideSpeaker.mira),
  drawHop(GuideSpeaker.jax),
  drawSidestep(GuideSpeaker.jax),
  drawAgain(GuideSpeaker.mira),
  rulesRow(GuideSpeaker.jax),
  rulesReset(GuideSpeaker.mira),
  rulesMission(GuideSpeaker.jax),
  rulesFree(GuideSpeaker.mira),
  rulesAgain(GuideSpeaker.mira),
  go(GuideSpeaker.jax),
  hit(GuideSpeaker.jax),
  slip(GuideSpeaker.mira),
  other(GuideSpeaker.mira),
  doneJax(GuideSpeaker.jax),
  doneMira(GuideSpeaker.mira);

  const GuideLine(this.speaker);
  final GuideSpeaker speaker;
}

enum CampaignLessonPhase {
  /// The ghost draws it at half speed while the guides introduce it.
  watch,

  /// The world stands still; one right drawing moves on.
  trace,

  /// The guides say the rules of both gates.
  rules,

  /// Full speed, three in a row, for real.
  live,

  /// Learned.
  done,
}

/// The lesson after a campaign mission (Prompts/40 §3.5). Pure: the game
/// feeds it readings and casts and reads back the world's speed; the overlay
/// shows [line] and calls [confirm]. There is no way to skip it.
class CampaignLesson {
  CampaignLesson(this.step, {this.firstEver = false})
      : streak = SigilStreak(step.spec);

  final CurriculumStep step;

  /// The first lesson of all says the rules in full and explains CHARGE.
  final bool firstEver;
  final SigilStreak streak;

  CampaignLessonPhase phase = CampaignLessonPhase.watch;
  int _at = 0;
  bool _demoSeen = false, _read = false;

  /// The last word on the player's drawing while tracing or live.
  GuideLine? _reaction;

  /// The closing line was read: back to the campaign.
  bool finished = false;

  SigilSpec get spec => step.spec;

  List<GuideLine> get _script => switch (phase) {
        CampaignLessonPhase.watch => switch (step.kind) {
            SigilKind.sidestep => const [
                GuideLine.sidestepJax,
                GuideLine.sidestepMira,
              ],
            _ => [
                GuideLine.hopJax,
                GuideLine.hopMira,
                if (firstEver) GuideLine.charge,
              ],
          },
        CampaignLessonPhase.trace => [
            step.kind == SigilKind.sidestep
                ? GuideLine.drawSidestep
                : GuideLine.drawHop,
          ],
        CampaignLessonPhase.rules => firstEver
            ? const [
                GuideLine.rulesRow,
                GuideLine.rulesReset,
                GuideLine.rulesMission,
                GuideLine.rulesFree,
              ]
            : const [GuideLine.rulesRow, GuideLine.rulesAgain],
        CampaignLessonPhase.live => const [GuideLine.go],
        CampaignLessonPhase.done => const [
            GuideLine.doneJax,
            GuideLine.doneMira,
          ],
      };

  GuideLine get line => _reaction ?? _script[_at];

  /// A press moves the talk on. Drawing phases only move by drawing.
  bool get waitsForConfirm => switch (phase) {
        CampaignLessonPhase.trace || CampaignLessonPhase.live => false,
        _ => true,
      };

  double get worldSpeed => switch (phase) {
        CampaignLessonPhase.watch => 0.5,
        CampaignLessonPhase.trace || CampaignLessonPhase.rules => 0.0,
        CampaignLessonPhase.live || CampaignLessonPhase.done => 1.0,
      };

  bool get ghostPlays => phase == CampaignLessonPhase.watch;

  /// Drawings are read, never flown.
  bool get countOnly => phase != CampaignLessonPhase.live;

  /// Something shoots at the player.
  bool get threat => phase == CampaignLessonPhase.live;

  void confirm() {
    if (!waitsForConfirm || finished) return;
    if (_at + 1 < _script.length) {
      _at++;
      return;
    }
    switch (phase) {
      case CampaignLessonPhase.watch:
        _read = true;
        if (_demoSeen) _go(CampaignLessonPhase.trace);
      case CampaignLessonPhase.rules:
        _go(CampaignLessonPhase.live);
      case CampaignLessonPhase.done:
        finished = true;
      case CampaignLessonPhase.trace || CampaignLessonPhase.live:
        break;
    }
  }

  /// The ghost finished a drawing.
  void onDemo() {
    _demoSeen = true;
    if (phase == CampaignLessonPhase.watch && _read) {
      _go(CampaignLessonPhase.trace);
    }
  }

  /// A gesture of the player's, before it casts.
  void onReading(SigilReading r) {
    final s = r.spec;
    if (phase == CampaignLessonPhase.trace) {
      if (s != null && streak.isTarget(s)) {
        _go(CampaignLessonPhase.rules);
      } else {
        _reaction = GuideLine.drawAgain;
      }
    } else if (phase == CampaignLessonPhase.live && s == null) {
      streak.onSlip();
      _reaction = GuideLine.slip;
    }
  }

  /// A sigil of the player's went off.
  void onCast(SigilSpec s) {
    if (phase != CampaignLessonPhase.live) return;
    _reaction = streak.onCast(s) ? GuideLine.hit : GuideLine.other;
    if (streak.done) _go(CampaignLessonPhase.done);
  }

  void _go(CampaignLessonPhase p) {
    phase = p;
    _at = 0;
    _reaction = null;
  }
}
