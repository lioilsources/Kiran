import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/ui/comcenter/ship_spots.dart';

void main() {
  // The hangar's box at 1280x720, on the Steam Deck and on a tall window.
  const boxes = [Size(680, 285), Size(610, 285), Size(680, 520)];

  for (final hull in kHulls) {
    for (final box in boxes) {
      test('${hull.id} in $box: every spot is reachable, none is a trap', () {
        final s = ShipSpots(box, hull.socketsFor, lead: 210);
        for (final start in s.rects.keys) {
          final seen = {start};
          final open = [start];
          while (open.isNotEmpty) {
            final at = open.removeLast();
            for (final (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
              final to = s.next(at, dx, dy);
              if (to != null && seen.add(to)) open.add(to);
            }
          }
          expect(seen, s.rects.keys.toSet(), reason: 'from $start');
        }
      });

      test('${hull.id} in $box: the sockets do not overlap', () {
        final s = ShipSpots(box, hull.socketsFor, lead: 210);
        final r = s.rects.values.toList();
        for (var i = 0; i < r.length; i++) {
          for (var j = i + 1; j < r.length; j++) {
            expect(r[i].deflate(0.1).overlaps(r[j].deflate(0.1)), isFalse);
          }
          expect((Offset.zero & box).inflate(0.1).contains(r[i].topLeft), isTrue);
          expect(r[i].right, lessThanOrEqualTo(box.width + 0.1));
        }
      });
    }
  }

  test('from the nose: down to the ship, up and out', () {
    final s = ShipSpots(boxes.first, kHulls.first.socketsFor, lead: 210);
    final nose = s.rects.keys.firstWhere((k) => '$k' == 'front0');
    expect(s.next(nose, 0, 1), const HangarSpot.ship());
    expect(s.next(nose, 0, -1), isNull);
  });
}
