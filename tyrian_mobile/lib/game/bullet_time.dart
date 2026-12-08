import 'game_config.dart' as config;

/// The slow-down of a boss's death: the world sinks to
/// [config.bulletTimeFloor], holds, and comes back. Runs on the wall clock,
/// so the slow-down itself is not slowed.
class BulletTime {
  double _t = -1;

  bool get active => _t >= 0;

  void start() => _t = 0;
  void stop() => _t = -1;

  static double get total =>
      config.bulletTimeIn + config.bulletTimeHold + config.bulletTimeOut;

  /// World speed for this frame, after [realDt] seconds of wall clock.
  double step(double realDt) {
    if (_t < 0) return 1;
    _t += realDt;
    final s = scaleAt(_t);
    if (_t >= total) _t = -1;
    return s;
  }

  /// World speed [t] seconds into the slow-down.
  static double scaleAt(double t) {
    const floor = config.bulletTimeFloor;
    if (t < 0) return 1;
    if (t < config.bulletTimeIn) {
      return 1 - (1 - floor) * (t / config.bulletTimeIn);
    }
    t -= config.bulletTimeIn;
    if (t < config.bulletTimeHold) return floor;
    t -= config.bulletTimeHold;
    if (t < config.bulletTimeOut) {
      final f = t / config.bulletTimeOut;
      return floor + (1 - floor) * f * f;
    }
    return 1;
  }
}
