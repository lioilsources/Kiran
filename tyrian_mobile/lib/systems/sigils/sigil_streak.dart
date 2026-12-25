import 'sigil_access.dart';
import 'sigil_spec.dart';

/// What the campaign wants done with the thing just learned (Prompts/40
/// §3.3). The first three are "in a row": a slip or another sigil in between
/// starts over. The rest only count.
enum PracticeRule {
  /// The target's shape, in any open layer.
  shape,

  /// Any sigil of the target's layer.
  layer,

  /// PING with a companion there to hear it.
  ping,

  /// OVERSTREAM into third gear.
  gear,

  /// A graze while FOCUS is held.
  graze,

  /// FLOW up to [SigilStreak.needed]: that many different sigils, chained.
  chain,

  /// A MEGA BLAST let go.
  mega,

  /// Shots flown over in one LOOP: enough of them pay half of it back.
  through,
}

/// "Three in a row", the rule of both campaign gates (Prompts/40 §3.8, the
/// owner's answer 1b): right after one another. A slip of the stick or any
/// other sigil in between starts the count again. What never went off — a
/// locked shape, a dry meter, a busy ship — does not touch it.
class SigilStreak {
  SigilStreak(this.target, {this.rule = PracticeRule.shape, this.needed = 3});

  /// The sigil being practised, or null for the systems.
  final SigilSpec? target;
  final PracticeRule rule;
  final int needed;

  int count = 0;
  int best = 0;
  bool _done = false;
  int _gear = 1;
  bool _looping = false;

  /// Once reached it stays reached, whatever is drawn afterwards.
  bool get done => _done;

  /// Slips and strangers break it.
  bool get inARow =>
      rule == PracticeRule.shape ||
      rule == PracticeRule.layer ||
      rule == PracticeRule.ping;

  bool isTarget(SigilSpec s) => switch (rule) {
        PracticeRule.shape => SigilAccess.sameShape(s, target!),
        PracticeRule.layer => s.layer == target!.layer,
        PracticeRule.ping => s.kind == SigilKind.ping,
        _ => false,
      };

  static bool summons(SigilSpec s) =>
      s.kind == SigilKind.wingman ||
      s.kind == SigilKind.hunter ||
      s.kind == SigilKind.warden;

  /// Costs nothing until the task is done, so the gate tests the hand and
  /// not the generator. The tricks are about CHARGE itself and stay paid.
  bool frees(SigilSpec s, {bool company = false}) {
    if (_done) return false;
    return switch (rule) {
      PracticeRule.shape || PracticeRule.layer => isTarget(s),
      PracticeRule.ping => isTarget(s) || (summons(s) && !company),
      PracticeRule.chain => needed <= 3,
      _ => false,
    };
  }

  void _add() {
    count++;
    if (count > best) best = count;
    if (count >= needed) _done = true;
  }

  /// A sigil went off. True: it counted. False: it broke the row. Null: it
  /// has no say. [company]: a companion is out.
  bool? onCast(SigilSpec s, {bool company = false}) {
    if (rule == PracticeRule.through) {
      _looping = s.kind == SigilKind.loop;
      if (!_done && _looping) count = 0;
      return null;
    }
    if (!inARow) return null;
    if (_done) return isTarget(s);
    if (rule == PracticeRule.ping) {
      if (summons(s)) return null;
      if (isTarget(s) && !company) return null;
    }
    if (!isTarget(s)) {
      count = 0;
      return false;
    }
    _add();
    return true;
  }

  /// A drawing that read as nothing.
  void onSlip() {
    if (!_done && inARow) count = 0;
  }

  /// Fed every frame: the OVERSTREAM gear and FLOW as they stand.
  void onFrame({required int gear, required int flow}) {
    if (rule == PracticeRule.gear) {
      if (!_done && gear == 3 && _gear < 3) _add();
      _gear = gear;
    } else if (rule == PracticeRule.chain && !_done) {
      count = flow < needed ? flow : needed;
      if (count > best) best = count;
      if (count >= needed) _done = true;
    }
  }

  void onGraze({required bool phase, required bool focus}) {
    if (_done) return;
    if (rule == PracticeRule.graze && focus && !phase) _add();
    if (rule == PracticeRule.through && phase && _looping) _add();
  }

  void onMega() {
    if (!_done && rule == PracticeRule.mega) _add();
  }
}
