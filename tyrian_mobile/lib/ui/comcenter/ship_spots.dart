import 'dart:math' as math;
import 'dart:ui';

import '../../systems/mods/mod_spec.dart';

/// A place the left cursor can stand on in the hangar: a socket, or the ship
/// itself ([rack] null), where the vault offers hulls.
class HangarSpot {
  final RackKind? rack;
  final int index;
  const HangarSpot(RackKind this.rack, this.index);
  const HangarSpot.ship() : rack = null, index = 0;

  @override
  bool operator ==(Object other) =>
      other is HangarSpot && other.rack == rack && other.index == index;
  @override
  int get hashCode => Object.hash(rack, index);
  @override
  String toString() => rack == null ? 'ship' : '${rack!.name}$index';
}

/// Where the ship and its sockets stand in a box: FRONT over the nose, SIDE
/// beside the hull, HULL low left, GEN low right. The drawing and the
/// cursor's steps both read it, so a step goes where the eye expects.
class ShipSpots {
  static const gap = 6.0;

  final double side;
  final Map<HangarSpot, Rect> rects;

  ShipSpots._(this.side, this.rects);

  /// [lead] is the width on the left kept for the hull's description; the
  /// HULL sockets reach in under it.
  factory ShipSpots(
    Size box,
    int Function(RackKind) sockets, {
    double side = 60,
    double lead = 0,
    // The phone: HULL and GEN stack upwards instead of sideways.
    bool tight = false,
  }) {
    final shipTop = side + gap;
    final shipH = box.height - shipTop;
    final half = (box.width - lead) / 2;
    final cx = lead + half;
    // GEN sockets stand side by side right of the ship.
    final reach = math.min(
      shipH * (tight ? 0.5 : 0.55),
      tight
          ? half - side - 2
          : half - sockets(RackKind.gen) * (side + gap) + gap,
    );
    final lowY = box.height - side;
    final midY =
        shipTop + (tight ? 4 : math.max(0.0, (shipH - side * 2 - gap) * 0.35));
    final frontW = sockets(RackKind.front) * (side + gap) - gap;
    final step = side + gap;
    Rect at(double x, double y) => Rect.fromLTWH(x, y, side, side);
    return ShipSpots._(side, {
      const HangarSpot.ship(): Rect.fromLTWH(
        cx - reach,
        shipTop,
        reach * 2,
        shipH,
      ),
      for (var i = 0; i < sockets(RackKind.front); i++)
        HangarSpot(RackKind.front, i): at(cx - frontW / 2 + i * step, 0),
      for (var i = 0; i < sockets(RackKind.side); i++)
        HangarSpot(RackKind.side, i): at(
          i == 0 ? cx - reach - side : cx + reach,
          midY,
        ),
      for (var i = 0; i < sockets(RackKind.hull); i++)
        HangarSpot(RackKind.hull, i): tight
            ? at(cx - reach - side, lowY - i * step)
            : at(cx - reach - side - i * step, lowY),
      for (var i = 0; i < sockets(RackKind.gen); i++)
        HangarSpot(RackKind.gen, i): tight
            ? at(cx + reach, lowY - i * step)
            : at(cx + reach + i * step, lowY),
    });
  }

  Rect get ship => rects[const HangarSpot.ship()]!;

  /// The nearest spot that way, or null at the edge. A spot far to the side
  /// costs more than one straight ahead.
  HangarSpot? next(HangarSpot from, int dx, int dy) {
    final a = rects[from]?.center;
    if (a == null) return const HangarSpot.ship();
    HangarSpot? best;
    var bestCost = double.infinity;
    for (final MapEntry(key: spot, value: r) in rects.entries) {
      final d = r.center - a;
      final along = d.dx * dx + d.dy * dy;
      final across = (d.dx * dy).abs() + (d.dy * dx).abs();
      if (spot == from || along < 5 || across > along * 2.5) continue;
      final cost = along + across * 1.5;
      if (cost < bestCost) {
        bestCost = cost;
        best = spot;
      }
    }
    return best;
  }
}
