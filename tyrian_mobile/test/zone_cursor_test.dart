import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/ui/comcenter/zone_cursor.dart';

void main() {
  ZoneCursor make({bool hangar = false}) => ZoneCursor(
    zones: [
      CcZone.loadout,
      if (hangar) CcZone.hangar,
      CcZone.skins,
      CcZone.bar,
    ],
    chipsIn: (row) => row == 3 ? 1 : 4,
  );
  void go(ZoneCursor c, int dx, int dy) => c.move(dx, dy, barCount: 3);

  test('every chip is reachable and GEN keeps the column', () {
    final c = make();
    final seen = <(int, int)>{};
    for (var r = 0; r < 4; r++) {
      for (var i = 0; i < (r == 3 ? 1 : 4); i++) {
        c.pointAt(0, 0);
        for (var k = 0; k < r; k++) {
          go(c, 0, 1);
        }
        for (var k = 0; k < i; k++) {
          go(c, 1, 0);
        }
        seen.add((c.row, c.chip));
      }
    }
    expect(seen, hasLength(13));
    c.pointAt(2, 3);
    go(c, 0, 1);
    expect((c.row, c.chip), (3, 0));
    go(c, 0, -1);
    expect((c.row, c.chip), (2, 3));
  });

  test('over the edges: right to the skins, down to the next zone', () {
    final c = make()..pointAt(1, 3);
    go(c, 1, 0);
    expect(c.zone, CcZone.skins);
    c.leaveSkins(down: false);
    expect((c.zone, c.row, c.chip), (CcZone.loadout, 1, 3));
    c.pointAt(3, 0);
    go(c, 0, 1);
    expect(c.zone, CcZone.bar);
    go(c, 0, -1);
    expect((c.zone, c.row), (CcZone.loadout, 3));
    final h = make(hangar: true)..pointAt(3, 0);
    go(h, 0, 1);
    expect(h.zone, CcZone.hangar);
  });

  test('left leaves the skins even when they were entered from the bar', () {
    final c = make()..enter(CcZone.skins);
    c.leaveSkins(down: true);
    go(c, 0, -1);
    expect(c.zone, CcZone.skins);
    c.leaveSkins(down: false);
    expect(c.zone, CcZone.loadout);
  });

  test('LB and RB go round', () {
    final c = make();
    c.cycle(-1);
    expect(c.zone, CcZone.bar);
    c.cycle(1);
    expect(c.zone, CcZone.loadout);
    c.cycle(1);
    expect(c.zone, CcZone.skins);
  });

  test('the right cursor stays in range and resets with the left one', () {
    final c = make();
    c.moveAction(1, 2);
    c.moveAction(1, 2);
    expect(c.action, 1);
    go(c, 1, 0);
    expect(c.action, 0);
    c.moveAction(1, 0);
    expect(c.action, 0);
  });
}
