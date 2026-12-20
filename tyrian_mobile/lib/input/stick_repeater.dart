import 'dart:async';

/// Turns a held stick or D-pad into steps: one at once, the next after a
/// pause, then a steady run.
class StickRepeater {
  static const first = Duration(milliseconds: 350);
  static const next = Duration(milliseconds: 120);

  final void Function(int dx, int dy) onStep;
  StickRepeater(this.onStep);

  Timer? _timer;

  /// Null until the stick was seen centred: a stick still held from the
  /// flight is no step.
  (int, int)? _dir;

  /// The direction now, each axis -1, 0 or 1; call on every poll.
  void update(int dx, int dy) {
    // One axis at a time: a diagonal would step twice.
    final dir = (dy == 0 ? dx : 0, dy);
    if (_dir == null && dir != (0, 0)) return;
    if (dir == _dir) return;
    _dir = dir;
    _timer?.cancel();
    if (dir == (0, 0)) return;
    onStep(dir.$1, dir.$2);
    _timer = Timer(first, () {
      onStep(dir.$1, dir.$2);
      _timer = Timer.periodic(next, (_) => onStep(dir.$1, dir.$2));
    });
  }

  void dispose() => _timer?.cancel();
}
