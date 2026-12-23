import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/rendering/parallax_bg.dart';

void main() {
  // The duel turns the frame; the turned rows must cover it wherever the
  // lane has scrolled to (dogfood 2026-12-23: the bottom tile low on the
  // field left no rows, the world render threw and boss and ship vanished).
  group('ParallaxBackground.turnedRows', () {
    const lo = -75.0, hi = 1191.0;
    double h(int m) => 900;

    void covers(double anchor) {
      final rows = ParallaxBackground.turnedRows(anchor, h, lo, hi);
      expect(rows, isNotEmpty, reason: 'anchor $anchor');
      final tops = rows.map((r) => r.$2).toList();
      expect(tops.reduce((a, b) => a < b ? a : b), lessThanOrEqualTo(lo));
      final lowest = rows.first;
      expect(lowest.$2 + h(lowest.$1), greaterThanOrEqualTo(hi));
      for (var i = 1; i < tops.length; i++) {
        expect(tops[i], lessThan(tops[i - 1]), reason: 'bottom first');
      }
    }

    test('bottom tile inside the frame', () => covers(400));
    test('bottom tile below the frame', () => covers(1562));
    test('bottom tile far below the frame', () => covers(4000));
    test('bottom tile above the frame', () => covers(-500));
  });
}
