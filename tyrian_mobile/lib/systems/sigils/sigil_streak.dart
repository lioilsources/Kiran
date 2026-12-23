import 'sigil_access.dart';
import 'sigil_spec.dart';

/// "Three in a row", the rule of both campaign gates (Prompts/40 §3.8, the
/// owner's answer 1b): right after one another. A slip of the stick or any
/// other sigil in between starts the count again. What never went off — a
/// locked shape, a dry meter, a busy ship — does not touch it.
class SigilStreak {
  SigilStreak(this.target, {this.needed = 3});

  /// The sigil being practised; its shape counts in any layer.
  final SigilSpec target;
  final int needed;

  int count = 0;
  int best = 0;
  bool _done = false;

  /// Once reached it stays reached, whatever is drawn afterwards.
  bool get done => _done;

  bool isTarget(SigilSpec s) => SigilAccess.sameShape(s, target);

  /// A sigil went off. True when it was the one being practised.
  bool onCast(SigilSpec s) {
    if (_done) return isTarget(s);
    if (!isTarget(s)) {
      count = 0;
      return false;
    }
    count++;
    if (count > best) best = count;
    if (count >= needed) _done = true;
    return true;
  }

  /// A drawing that read as nothing.
  void onSlip() {
    if (!_done) count = 0;
  }
}
