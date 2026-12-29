/// The parts of the ComCenter a pad moves between (Prompts/38 §3.3).
enum CcZone { loadout, hangar, skins, bar }

/// Where the two cursors stand. The left one picks what is being changed, the
/// right one ([action]) what is done with it.
///
/// Pure state: it knows the order of the zones, not how they are laid out, so
/// the wide screen and the phone's pages share it. The skins' grid keeps its
/// own cursor and asks to [leaveSkins].
class ZoneCursor {
  /// FRONT / LEFT / RIGHT / GEN; the last one holds the generator, the hull
  /// and the shield side by side.
  static const rowCount = 4;

  /// The zones a pad can reach, in LB/RB order; the bar is always the last.
  final List<CcZone> zones;

  /// How many chips stand in a loadout row.
  final int Function(int row) chipsIn;

  ZoneCursor({required this.zones, required this.chipsIn})
    : assert(zones.last == CcZone.bar);

  /// One zone fills the phone's screen (§3.8): the stick stays on its page,
  /// but for the step down to the bar, and LB/RB turn the pages.
  bool paged = false;

  /// The zone shown while the cursor is on the bar too.
  CcZone get page => _zone == CcZone.bar ? _back : _zone;

  CcZone get zone => _zone;
  CcZone _zone = CcZone.loadout;

  /// The zone to return to from the bar.
  CcZone _back = CcZone.loadout;

  int row = 0;
  int _col = 0;

  /// Kept through a shorter row, so GEN does not lose the column.
  int get chip => _col.clamp(0, chipsIn(row) - 1);

  int action = 0;
  int bar = 0;

  void enter(CcZone z) {
    if (!zones.contains(z)) return;
    if (_zone != CcZone.bar) _back = _zone;
    _zone = z;
    action = 0;
  }

  /// LB / RB and Tab.
  void cycle(int delta) {
    final ring = paged
        ? [
            for (final z in zones)
              if (z != CcZone.bar) z,
          ]
        : zones;
    final at = ring.indexOf(paged ? page : _zone);
    enter(ring[(at + delta) % ring.length]);
  }

  /// Straight to a button of the bar; up from there leads back.
  void toBar(int index) {
    enter(CcZone.bar);
    bar = index;
  }

  void pointAt(int row, int chip) {
    enter(CcZone.loadout);
    this.row = row;
    _col = chip;
  }

  /// One step of the left stick in the loadout or on the bar.
  void move(int dx, int dy, {required int barCount}) {
    switch (_zone) {
      case CcZone.loadout:
        action = 0;
        if (dy < 0 && row > 0) row--;
        if (dy > 0) {
          if (row < rowCount - 1) {
            row++;
          } else {
            enter(
              !paged && zones.contains(CcZone.hangar)
                  ? CcZone.hangar
                  : CcZone.bar,
            );
          }
        }
        if (dx < 0 && chip > 0) _col = chip - 1;
        if (dx > 0) {
          if (chip < chipsIn(row) - 1) {
            _col = chip + 1;
          } else if (!paged) {
            enter(CcZone.skins);
          }
        }
      case CcZone.bar:
        if (dy < 0) return enter(_back);
        bar = (bar + dx).clamp(0, barCount - 1);
      case CcZone.hangar || CcZone.skins:
        break;
    }
  }

  /// Off the skins' grid: left to what the player came from, down to the bar.
  void leaveSkins({required bool down}) => enter(
    down ? CcZone.bar : (_back == CcZone.skins ? CcZone.loadout : _back),
  );

  /// One step of the right stick among [count] actions.
  void moveAction(int delta, int count) =>
      action = count == 0 ? 0 : (action + delta).clamp(0, count - 1);
}
