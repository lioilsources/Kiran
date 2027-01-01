import '../campaign_curriculum.dart';
import '../sigils/sigil_catalog.dart';
import '../sigils/sigil_recognizer.dart';
import '../sigils/sigil_spec.dart';
import '../sigils/sigil_streak.dart';

/// The two commentators of the Kirian Field Guide videos.
enum GuideSpeaker { jax, mira }

/// Every line the guides say in a lesson; the words are in the ARB files
/// (lib/ui/guide_cast.dart maps them).
enum GuideLine {
  /// The sigil's own two lines, one pair for each ([GuideCue.about]).
  sigilJax(GuideSpeaker.jax),
  sigilMira(GuideSpeaker.mira),
  charge(GuideSpeaker.mira),
  armsJax(GuideSpeaker.jax),
  armsMira(GuideSpeaker.mira),
  wingJax(GuideSpeaker.jax),
  wingMira(GuideSpeaker.mira),
  overstreamJax(GuideSpeaker.jax),
  overstreamMira(GuideSpeaker.mira),
  focusJax(GuideSpeaker.jax),
  focusMira(GuideSpeaker.mira),
  flowJax(GuideSpeaker.jax),
  flowMira(GuideSpeaker.mira),
  breakMira(GuideSpeaker.mira),
  megaJax(GuideSpeaker.jax),
  megaMira(GuideSpeaker.mira),
  throughJax(GuideSpeaker.jax),
  throughMira(GuideSpeaker.mira),
  firstSJax(GuideSpeaker.jax),
  firstSMira(GuideSpeaker.mira),
  finaleJax(GuideSpeaker.jax),
  finaleMira(GuideSpeaker.mira),
  duelJax(GuideSpeaker.jax),
  duelMira(GuideSpeaker.mira),
  duelDraw(GuideSpeaker.jax),
  drawFlick(GuideSpeaker.jax),
  drawShape(GuideSpeaker.jax),
  drawHeld(GuideSpeaker.jax),
  drawAgain(GuideSpeaker.mira),
  rulesRow(GuideSpeaker.jax),
  rulesReset(GuideSpeaker.mira),
  rulesMission(GuideSpeaker.jax),
  rulesFree(GuideSpeaker.mira),
  rulesAgain(GuideSpeaker.mira),
  rulesNext(GuideSpeaker.mira),
  rulesStar(GuideSpeaker.mira),
  go(GuideSpeaker.jax),
  goLayer(GuideSpeaker.jax),
  goPing(GuideSpeaker.jax),
  goGear(GuideSpeaker.jax),
  goGraze(GuideSpeaker.jax),
  goChain(GuideSpeaker.jax),
  goMega(GuideSpeaker.jax),
  goThrough(GuideSpeaker.jax),
  goFirstS(GuideSpeaker.jax),
  hit(GuideSpeaker.jax),
  slip(GuideSpeaker.mira),
  other(GuideSpeaker.mira),
  alone(GuideSpeaker.mira),
  broken(GuideSpeaker.mira),
  doneJax(GuideSpeaker.jax),
  doneMira(GuideSpeaker.mira),
  doneSystem(GuideSpeaker.jax);

  const GuideLine(this.speaker);
  final GuideSpeaker speaker;
}

/// A line and the sigil it is about, shown on the grid with it.
class GuideCue {
  final GuideLine line;
  final SigilKind? about;
  const GuideCue(this.line, [this.about]);
}

enum CampaignLessonPhase {
  /// The ghost shows it while the guides introduce it.
  watch,

  /// The player's turn, nothing in the way; one right drawing moves on.
  trace,

  /// The guides say the rules of both gates.
  rules,

  /// Full speed, for real.
  live,

  /// Learned.
  done,
}

/// The lesson after a campaign mission (Prompts/40 §3.5). Pure: the game
/// feeds it readings and casts and reads back the world's speed; the overlay
/// shows [line] and calls [confirm]. There is no way to skip it.
class CampaignLesson {
  CampaignLesson(this.step, {this.firstEver = false, this.alone = false})
      : streak = step.rule == null ? null : step.streak() {
    _demoSeen = step.rule == null;
  }

  final CurriculumStep step;

  /// The first lesson of all says the rules in full and explains CHARGE.
  final bool firstEver;

  /// Outside the campaign: not a word about a next mission.
  final bool alone;

  /// What has to be done live; null in a lesson that only talks.
  final SigilStreak? streak;

  CampaignLessonPhase phase = CampaignLessonPhase.watch;
  int _at = 0;
  bool _demoSeen = false, _read = false;

  /// The last word on the player's drawing while tracing or live.
  GuideLine? _reaction;

  /// Drawings that read wrong and rows that broke, for the statistics.
  int misses = 0;

  /// The closing line was read: back to the campaign.
  bool finished = false;

  /// Nothing to do but listen: the duel's door, the goodbye.
  bool get talkOnly => streak == null;
  bool get _drawn => step.opensShape || step.layer != null;

  late final Map<CampaignLessonPhase, List<GuideCue>> _scripts = {
    CampaignLessonPhase.watch: _watch(),
    CampaignLessonPhase.trace: [
      GuideCue(
          step.spec?.layer != SigilLayer.hull
              ? GuideLine.drawHeld
              : (step.spec!.isFlick ? GuideLine.drawFlick : GuideLine.drawShape),
          step.kind),
    ],
    CampaignLessonPhase.rules: [
      if (_drawn) ...[
        const GuideCue(GuideLine.rulesRow),
        if (alone)
          const GuideCue(GuideLine.rulesReset)
        else if (firstEver) ...const [
          GuideCue(GuideLine.rulesReset),
          GuideCue(GuideLine.rulesMission),
          GuideCue(GuideLine.rulesFree),
        ] else
          const GuideCue(GuideLine.rulesAgain),
      ] else
        GuideCue(step.required ? GuideLine.rulesNext : GuideLine.rulesStar),
    ],
    CampaignLessonPhase.live: [
      switch (step.rule) {
        PracticeRule.layer => const GuideCue(GuideLine.goLayer),
        PracticeRule.ping => const GuideCue(GuideLine.goPing, SigilKind.ping),
        PracticeRule.gear => const GuideCue(GuideLine.goGear),
        PracticeRule.graze => const GuideCue(GuideLine.goGraze),
        PracticeRule.chain => GuideCue(
            step.required ? GuideLine.goChain : GuideLine.goFirstS),
        PracticeRule.mega => const GuideCue(GuideLine.goMega),
        PracticeRule.through => const GuideCue(GuideLine.goThrough),
        _ => const GuideCue(GuideLine.go),
      },
    ],
    CampaignLessonPhase.done: [
      if (_drawn) ...const [
        GuideCue(GuideLine.doneJax),
      ],
      if (_drawn && !alone)
        const GuideCue(GuideLine.doneMira)
      else if (!_drawn)
        const GuideCue(GuideLine.doneSystem),
    ],
  };

  List<GuideCue> _watch() {
    final all = CampaignCurriculum.sigilsOf(step);
    if (step.opensShape) {
      return [
        for (final s in all) ...[
          GuideCue(GuideLine.sigilJax, s.kind),
          GuideCue(GuideLine.sigilMira, s.kind),
        ],
        if (firstEver) const GuideCue(GuideLine.charge),
      ];
    }
    return switch (step.id) {
      'arms' || 'wing' => [
          GuideCue(step.id == 'arms' ? GuideLine.armsJax : GuideLine.wingJax),
          GuideCue(step.id == 'arms' ? GuideLine.armsMira : GuideLine.wingMira),
          GuideCue(GuideLine.sigilJax, step.kind),
          GuideCue(GuideLine.sigilMira, step.kind),
          // The shapes already known, under their new names. PING is what
          // the live part wants, so it comes last and in full.
          for (final s in all.skip(1))
            if (s.kind != SigilKind.ping) GuideCue(GuideLine.sigilMira, s.kind),
          if (step.rule == PracticeRule.ping) ...const [
            GuideCue(GuideLine.sigilJax, SigilKind.ping),
            GuideCue(GuideLine.sigilMira, SigilKind.ping),
          ],
        ],
      'overstream' => const [
          GuideCue(GuideLine.overstreamJax),
          GuideCue(GuideLine.overstreamMira),
        ],
      'focus' => const [
          GuideCue(GuideLine.focusJax),
          GuideCue(GuideLine.focusMira),
        ],
      'flow' => const [
          GuideCue(GuideLine.flowJax),
          GuideCue(GuideLine.flowMira),
          GuideCue(GuideLine.breakMira),
        ],
      'mega' => const [
          GuideCue(GuideLine.megaJax),
          GuideCue(GuideLine.megaMira),
        ],
      'through' => const [
          GuideCue(GuideLine.throughJax),
          GuideCue(GuideLine.throughMira),
        ],
      'firstS' => const [
          GuideCue(GuideLine.firstSJax),
          GuideCue(GuideLine.firstSMira),
        ],
      'duel' => const [
          GuideCue(GuideLine.duelJax),
          GuideCue(GuideLine.duelMira),
          GuideCue(GuideLine.duelDraw),
        ],
      _ => const [
          GuideCue(GuideLine.finaleJax),
          GuideCue(GuideLine.finaleMira),
        ],
    };
  }

  /// Every cue of this lesson but the reactions, for the tests and the voice.
  Iterable<GuideCue> get cues => [
        for (final e in _scripts.entries)
          if (e.key == CampaignLessonPhase.watch ||
              (!talkOnly && (e.key != CampaignLessonPhase.trace || _drawn)))
            ...e.value,
      ];

  GuideCue get _cue => _scripts[phase]![_at];
  GuideLine get line => _reaction ?? _cue.line;

  /// The sigil the line is about.
  SigilKind? get about => _cue.about;

  /// What the grid shows, or null for a system's button.
  SigilSpec? get shown {
    final k = _cue.about ?? step.kind;
    return k == null ? null : SigilCatalog.of(k);
  }

  /// What the ghost draws while watching: sigils in order, or empty for a
  /// system's own demonstration.
  List<SigilSpec> get demo => switch (step.rule) {
        PracticeRule.chain when step.required => [
            for (final k in const [
              SigilKind.hop,
              SigilKind.sidestep,
              SigilKind.strike,
            ])
              SigilCatalog.of(k),
          ],
        PracticeRule.chain => [
            for (final k in const [
              SigilKind.hop,
              SigilKind.snapshot,
              SigilKind.ping,
            ])
              SigilCatalog.of(k),
          ],
        _ => [if (step.spec != null) step.spec!],
      };

  /// A press moves the talk on. Drawing phases only move by drawing.
  bool get waitsForConfirm => switch (phase) {
        CampaignLessonPhase.trace || CampaignLessonPhase.live => false,
        _ => true,
      };

  double get worldSpeed => switch (phase) {
        CampaignLessonPhase.watch => talkOnly
            ? 1.0
            : (_drawn || step.rule == PracticeRule.through ? 0.5 : 1.0),
        // The first try flies like any other: a ship that stands still looks
        // as if the drawing had not worked.
        _ => 1.0,
      };

  bool get ghostPlays => phase == CampaignLessonPhase.watch && !talkOnly;

  /// The sigils that get the ship out of the way. What they are for is a
  /// shot; the rest attack, and want something to hit.
  static const _dodges = {
    SigilKind.hop,
    SigilKind.sidestep,
    SigilKind.dash,
    SigilKind.roll,
    SigilKind.loop,
    SigilKind.corkscrew,
  };

  /// The live part sends enemies to hit instead of shots to dodge.
  bool get targets =>
      !_dodges.contains(step.kind) && step.rule != PracticeRule.graze;

  /// Something comes at the player.
  bool get threat =>
      phase == CampaignLessonPhase.live && step.rule != PracticeRule.chain;

  void confirm() {
    if (!waitsForConfirm || finished) return;
    if (_at + 1 < _scripts[phase]!.length) {
      _at++;
      return;
    }
    switch (phase) {
      case CampaignLessonPhase.watch:
        _read = true;
        if (_demoSeen) _watched();
      case CampaignLessonPhase.rules:
        _go(CampaignLessonPhase.live);
      case CampaignLessonPhase.done:
        finished = true;
      case CampaignLessonPhase.trace || CampaignLessonPhase.live:
        break;
    }
  }

  void _watched() {
    if (talkOnly) {
      finished = true;
    } else {
      _go(_drawn ? CampaignLessonPhase.trace : CampaignLessonPhase.rules);
    }
  }

  /// The ghost finished a demonstration.
  void onDemo() {
    _demoSeen = true;
    if (phase == CampaignLessonPhase.watch && _read) _watched();
  }

  /// A gesture of the player's, before it casts.
  void onReading(SigilReading r) {
    final s = r.spec;
    if (phase == CampaignLessonPhase.trace) {
      if (s != null && s.kind == step.kind) {
        _go(CampaignLessonPhase.rules);
      } else {
        _reaction = GuideLine.drawAgain;
        misses++;
      }
    } else if (phase == CampaignLessonPhase.live &&
        s == null &&
        streak!.inARow) {
      streak!.onSlip();
      _reaction = GuideLine.slip;
      misses++;
    }
  }

  /// A sigil of the player's went off. [company]: a companion is out.
  void onCast(SigilSpec s, {bool company = false}) {
    if (phase != CampaignLessonPhase.live) return;
    final hit = streak!.onCast(s, company: company);
    if (hit != null) {
      _reaction = hit ? GuideLine.hit : GuideLine.other;
      if (!hit) misses++;
    } else if (streak!.rule == PracticeRule.ping &&
        s.kind == SigilKind.ping &&
        !company) {
      _reaction = GuideLine.alone;
    }
    _settle();
  }

  /// Everything else that counts goes through here: the frame's gear and
  /// FLOW, a graze, a MEGA BLAST.
  void feed(void Function(SigilStreak) event) {
    final p = streak;
    if (p == null || phase != CampaignLessonPhase.live) return;
    final before = p.count;
    event(p);
    if (p.count > before) {
      _reaction = GuideLine.hit;
    } else if (p.count < before && p.rule == PracticeRule.chain) {
      _reaction = GuideLine.broken;
      misses++;
    }
    _settle();
  }

  void _settle() {
    if (streak!.done && phase == CampaignLessonPhase.live) {
      _go(CampaignLessonPhase.done);
    }
  }

  void _go(CampaignLessonPhase p) {
    phase = p;
    _at = 0;
    _reaction = null;
  }
}
