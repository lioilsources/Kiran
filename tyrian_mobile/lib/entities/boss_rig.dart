import 'dart:math';

/// The six beasts a skin's boss can be (pipeline creatureSpecs). Each moves
/// its own way: the species picks which parts of the rig are animated.
enum BossSpecies { dragon, hydra, wyvern, chimera, kraken, beholder }

/// An eye that can shut: an ellipse in sprite space (0..1, y down).
class EyeRig {
  final double x, y, rx, ry;
  const EyeRig(this.x, this.y, this.rx, [double? ry]) : ry = ry ?? rx;
}

/// A leg that kicks: a disc around the foot.
class LegRig {
  final double x, y, r;
  const LegRig(this.x, this.y, this.r);
}

/// Where the moving parts sit on one skin's boss sprite. All coordinates
/// are fractions of the sprite (0..1, y down, head at the top), so a rig
/// holds whatever size the art is packed at.
///
/// The boss is one picture: nothing here is a separate piece of art. The
/// renderer lays a grid over the sprite and [BossRig.displace] bends it —
/// wings beat, a tail whips, tentacles writhe, eyelids close — which is how
/// the licence-clean single frame comes alive (no Kontext frames).
class BossRig {
  final BossSpecies species;

  /// The body's axis.
  final double cx;

  /// Wings: everything further than [wingInner] from the axis, between
  /// [wingTop] and [wingBottom], beats.
  final double wingInner, wingTop, wingBottom;

  /// Tail: below [tailTop], within [tailHalfW] of [tailX], whips.
  final double tailTop, tailX, tailHalfW;

  /// Tentacles / necks: everything further than [hubR] from the hub
  /// writhes, the more the further out. [hubBodyHalfW] keeps a long
  /// body on the axis still (a hydra whose necks leave its flanks).
  final double hubX, hubY, hubR, hubBodyHalfW;

  /// A head that turns: a disc, swung about the neck below it.
  final double headX, headY, headR;

  final List<LegRig> legs;
  final List<EyeRig> eyes;

  const BossRig(
    this.species, {
    this.cx = 0.5,
    this.wingInner = 0.18,
    this.wingTop = 0.1,
    this.wingBottom = 0.55,
    this.tailTop = 0.6,
    this.tailX = 0.5,
    this.tailHalfW = 0.12,
    this.hubX = 0.5,
    this.hubY = 0.45,
    this.hubR = 0.2,
    this.hubBodyHalfW = 0,
    this.headX = 0.5,
    this.headY = 0.2,
    this.headR = 0.12,
    this.legs = const [],
    this.eyes = const [],
  });

  bool get hasWings =>
      species == BossSpecies.dragon ||
      species == BossSpecies.wyvern ||
      species == BossSpecies.chimera;
  bool get hasTail => species == BossSpecies.dragon;
  bool get writhes =>
      species == BossSpecies.hydra ||
      species == BossSpecies.kraken ||
      species == BossSpecies.beholder;
  bool get turnsHead => species == BossSpecies.chimera;
  bool get kicks => species == BossSpecies.wyvern;
  bool get blinks =>
      species == BossSpecies.kraken || species == BossSpecies.beholder;

  /// How far the point (u, v) of the sprite moves in [pose], in sprite
  /// fractions. Pure: the same pose bends the same point the same way.
  (double, double) displace(double u, double v, BossPose pose) {
    var dx = 0.0, dy = 0.0;
    final t = pose.t;
    final e = pose.energy;

    if (hasWings) {
      final d = (u - cx).abs() - wingInner;
      if (d > 0) {
        final w = _smooth(0, 0.08, d) *
            _smooth(wingTop - 0.06, wingTop + 0.04, v) *
            (1 - _smooth(wingBottom - 0.04, wingBottom + 0.06, v));
        if (w > 0) {
          final s = sin(t * 2 * pi * _wingHz * e);
          final side = u < cx ? -1.0 : 1.0;
          // Seen from above a beat folds the span in and sweeps the tips
          // forward and back.
          dx -= side * d * BossRigTuning.wingFold * (0.5 + 0.5 * s) * w;
          dy -= d * BossRigTuning.wingSweep * s * w;
        }
      }
    }

    if (hasTail && v > tailTop) {
      final s = (v - tailTop) / max(1e-3, 1 - tailTop);
      final w = pow(s, 1.3).toDouble() *
          (1 - _smooth(tailHalfW, tailHalfW + 0.08, (u - tailX).abs()));
      if (w > 0) {
        dx += BossRigTuning.tailSwing *
            w *
            sin(t * 2 * pi * _tailHz * e - 3.5 * s);
      }
    }

    if (writhes) {
      final px = u - hubX, py = v - hubY;
      final r = sqrt(px * px + py * py);
      final k = r - hubR;
      if (k > 0) {
        var w = _smooth(0, 0.1, k) * min(1.0, k / 0.3);
        if (hubBodyHalfW > 0) w *= _smooth(hubBodyHalfW, hubBodyHalfW + 0.06, px.abs());
        if (w > 0) {
          final amp = species == BossSpecies.beholder
              ? BossRigTuning.stalkSway
              : BossRigTuning.writhe;
          final th = atan2(py, px);
          final a = amp * w * sin(t * 2 * pi * _writheHz * e - 6 * k + 3 * th);
          final c = cos(a), sn = sin(a);
          dx += px * c - py * sn - px;
          dy += px * sn + py * c - py;
        }
      }
    }

    if (turnsHead) {
      final px = u - headX, py = v - headY;
      final d = sqrt(px * px + py * py);
      final w = 1 - _smooth(headR * 0.6, headR * 1.15, d);
      if (w > 0) {
        // About the neck, under the head.
        final nx = u - headX, ny = v - (headY + headR * 0.7);
        final a = BossRigTuning.headTurn * w * _headSwing(t * e);
        final c = cos(a), sn = sin(a);
        dx += nx * c - ny * sn - nx;
        dy += nx * sn + ny * c - ny;
      }
    }

    if (kicks) {
      for (var i = 0; i < legs.length; i++) {
        final l = legs[i];
        final px = u - l.x, py = v - l.y;
        final d = sqrt(px * px + py * py);
        final w = 1 - _smooth(l.r * 0.5, l.r, d);
        if (w <= 0) continue;
        // A kick: a quick stroke back, a slow draw forward, legs in turn.
        final s = sin(t * 2 * pi * _kickHz * e + i * pi);
        final stroke = s > 0 ? s * s : -0.35 * s * s;
        dy += BossRigTuning.kick * w * stroke;
      }
    }

    if (blinks && pose.blink > 0) {
      for (final eye in eyes) {
        final ex = (u - eye.x) / eye.rx, ey = (v - eye.y) / eye.ry;
        final d = sqrt(ex * ex + ey * ey);
        if (d >= 2) continue;
        // The eye folds to a slit; the skin around it is drawn over it.
        final g = d < 1 ? 1.0 : 1 - _smooth(1, 2, d);
        dy -= (v - eye.y) * pose.blink * g * 0.95;
      }
    }

    if (pose.flinch > 0) {
      dx += pose.flinch * BossRigTuning.flinch * sin(t * 90 + v * 9);
    }
    return (dx, dy);
  }

  static const double _wingHz = 0.9;
  static const double _tailHz = 0.7;
  static const double _writheHz = 0.45;
  static const double _kickHz = 1.1;

  /// A look one way, a hold, a look the other.
  static double _headSwing(double t) {
    final s = sin(t * 2 * pi * 0.28);
    return s.sign * pow(s.abs(), 0.5).toDouble();
  }

  static double _smooth(double a, double b, double x) {
    if (x <= a) return 0;
    if (x >= b) return 1;
    final f = (x - a) / (b - a);
    return f * f * (3 - 2 * f);
  }
}

/// How far each motion goes, in sprite fractions or radians.
class BossRigTuning {
  static const double wingFold = 0.22;
  static const double wingSweep = 0.16;
  static const double tailSwing = 0.07;
  static const double writhe = 0.12;
  static const double stalkSway = 0.035;
  static const double headTurn = 0.22;
  static const double kick = 0.05;
  static const double flinch = 0.012;
}

/// One instant of a boss's motion: the clock and what is happening on it.
class BossPose {
  /// Animation clock, seconds.
  double t = 0;

  /// Speed multiplier: calm at full health, frantic near the end.
  double energy = 1;

  /// 0 open .. 1 shut.
  double blink = 0;

  /// A hit's shudder, decaying to 0.
  double flinch = 0;
}

/// Drives a [BossPose]: the clock, the blinks and the flinch on a hit.
/// Pure timing, like the idle loop it replaces for sprite-frame bosses.
class BossMotion {
  BossMotion({Random? rng}) : _rng = rng ?? Random();

  final Random _rng;
  final BossPose pose = BossPose();
  double _nextBlink = 1.2;
  double _blinkT = -1;

  static const double blinkTime = 0.22;

  /// [phase] 1..3 from the boss's health; [struck] on the frame a hit lands;
  /// [tell] while a dive is announced (it shakes all over).
  void step(double dt, {int phase = 1, bool struck = false, bool tell = false}) {
    final p = pose;
    final target = switch (phase) { 1 => 1.0, 2 => 1.25, _ => 1.55 } * (tell ? 1.6 : 1);
    p.energy += (target - p.energy) * min(1.0, dt * 3);
    p.t += dt;
    if (struck || tell) p.flinch = max(p.flinch, tell ? 0.6 : 1);
    p.flinch = max(0, p.flinch - dt * 4);

    if (_blinkT >= 0) {
      _blinkT += dt;
      final f = _blinkT / blinkTime;
      p.blink = f >= 1 ? 0 : sin(f * pi);
      if (f >= 1) {
        _blinkT = -1;
        // Now and then a double blink.
        _nextBlink = _rng.nextDouble() < 0.25 ? 0.12 : 1.4 + _rng.nextDouble() * 2.6;
      }
    } else {
      _nextBlink -= dt;
      if (_nextBlink <= 0 || struck) _blinkT = 0;
    }
  }
}
