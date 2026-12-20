import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../systems/mods/mod_spec.dart';
import '../hangar_panel.dart' show HullPainter, ModIconPainter;
import '../mod_text.dart';
import 'cc_style.dart';
import 'hangar_controller.dart';
import 'rack_text.dart';
import 'ship_spots.dart';

/// The ship drawn large with its sockets where they belong: FRONT over the
/// nose, SIDE beside the hull, HULL low left, GEN low right.
class ShipPanel extends StatelessWidget {
  final HangarController c;
  final CcStyle s;

  /// The zone's cursor is here, held by a pad ([letter]) or not.
  final bool active, letter;
  final ValueChanged<HangarSpot> onSpot;

  /// The hull's description, top left; the HULL sockets reach in under it.
  /// Null on the phone, where the sockets stand close and unlabelled.
  final Widget? info;

  const ShipPanel({
    super.key,
    required this.c,
    required this.s,
    required this.active,
    required this.letter,
    required this.onSpot,
    this.info,
  });

  static const _infoWidth = 210.0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final tight = info == null;
        final spots = c.spots = ShipSpots(
          box.biggest,
          (r) => c.vessel.racks[r]!.sockets,
          lead: tight ? 0 : _infoWidth,
          side: tight ? 48 : 60,
          tight: tight,
        );
        final side = spots.side;
        Rect? last(RackKind r) =>
            spots.rects[HangarSpot(r, c.vessel.racks[r]!.sockets - 1)];
        final sideRect = spots.rects[const HangarSpot(RackKind.side, 0)];
        final hullRect = last(RackKind.hull);
        Widget label(RackKind r) =>
            s.txt(rackLabel(r, l).toUpperCase(), color: Colors.white70);
        Widget after(RackKind r, double dy) => Positioned(
          left: last(r)!.right + 8,
          width: math.max(0, w - last(r)!.right - 8),
          top: last(r)!.top + dy,
          child: Align(alignment: Alignment.centerLeft, child: label(r)),
        );
        return Stack(
          clipBehavior: Clip.none,
          children: [
            if (info != null)
              Positioned(left: 0, top: 0, width: _infoWidth, child: info!),
            Positioned.fromRect(
              rect: spots.ship,
              child: s.cursor(
                left: active && c.spot == const HangarSpot.ship(),
                letter: letter,
                GestureDetector(
                  key: const ValueKey('ship'),
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSpot(const HangarSpot.ship()),
                  child: Opacity(
                    opacity: c.isUnlocked(c.browsed) ? 1 : 0.35,
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: HullPainter(c.browsed, fill: true),
                    ),
                  ),
                ),
              ),
            ),
            if (!tight) ...[
              if (last(RackKind.front) != null) after(RackKind.front, 4),
              if (last(RackKind.gen) != null) after(RackKind.gen, side / 2 - 9),
              // Under the socket: beside it the hull's text stands.
              if (sideRect != null)
                Positioned(
                  left: sideRect.left - 10,
                  width: side + 20,
                  top: sideRect.bottom + 1,
                  child: Center(child: label(RackKind.side)),
                ),
              if (hullRect != null)
                Positioned(
                  left: 0,
                  width: math.max(0, hullRect.left - 8),
                  top: hullRect.center.dy - 9,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: label(RackKind.hull),
                  ),
                ),
            ],
            for (final MapEntry(key: spot, value: rect) in spots.rects.entries)
              if (spot.rack != null)
                Positioned.fromRect(rect: rect, child: _socket(spot)),
          ],
        );
      },
    );
  }

  Widget _socket(HangarSpot spot) {
    final r = spot.rack!, i = spot.index;
    final rack = c.vessel.racks[r]!;
    final mod = i < rack.fitted.length ? rack.fitted[i] : null;
    final spec = mod?.spec;
    final color = spec == null ? Colors.white54 : ModText.colorOf(spec);
    return s.cursor(
      left: active && c.spot == spot,
      letter: letter,
      GestureDetector(
        key: ValueKey('socket_${r.name}_$i'),
        behavior: HitTestBehavior.opaque,
        onTap: () => onSpot(spot),
        child: Opacity(
          // A gun mod that does nothing for the gun in its slot.
          opacity: mod == null || c.worksHere(mod, r) ? 1 : 0.45,
          child: Container(
            alignment: Alignment.center,
            decoration: s.frame(
              color,
              fill: spec == null ? Colors.black45 : color.withAlpha(50),
              width: spec == null ? 1 : 2,
            ),
            child: spec == null
                // How many mods in the vault would go in here.
                ? s.txt(
                    '+${c.vaultFor(r).length}',
                    size: CcStyle.label,
                    bold: true,
                  )
                : ModIcon(spec, s: s, size: s.compact ? 38 : 50),
          ),
        ),
      ),
    );
  }
}

/// The skin's icon of a mod, or its first letters where no skin has one.
class ModIcon extends StatelessWidget {
  final ModSpec spec;
  final CcStyle s;
  final double size;
  const ModIcon(this.spec, {super.key, required this.s, required this.size});

  @override
  Widget build(BuildContext context) => ModIconPainter.has(spec.id)
      ? SizedBox.square(
          dimension: size,
          child: CustomPaint(painter: ModIconPainter(spec.id)),
        )
      : s.txt(
          spec.name.substring(0, math.min(3, spec.name.length)),
          color: ModText.colorOf(spec),
          bold: true,
        );
}

/// The hull's name between its arrows, its perk and its numbers.
class HullInfo extends StatelessWidget {
  final HangarController c;
  final CcStyle s;
  final ValueChanged<int> onBrowse;
  const HullInfo({
    super.key,
    required this.c,
    required this.s,
    required this.onBrowse,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final h = c.browsed;
    final open = c.isUnlocked(h);
    Widget arrow(IconData i, int delta) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onBrowse(delta),
      child: SizedBox(
        width: 36,
        height: 44,
        child: Icon(i, size: 30, color: s.accent),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        s.heading(l.sectionHangar),
        Row(
          children: [
            arrow(Icons.chevron_left, -1),
            Expanded(
              child: s.txt(
                h.name,
                size: CcStyle.title,
                bold: true,
                align: TextAlign.center,
                color: h.id == c.vessel.hull.id ? s.accent : Colors.white,
              ),
            ),
            arrow(Icons.chevron_right, 1),
          ],
        ),
        s.txt(
          open ? ModText.perk(h.perk, l) : ModText.hullUnlock(h.id, l),
          lines: 3,
          color: open ? Colors.white70 : s.theme.danger,
        ),
        const SizedBox(height: 6),
        s.txt('${l.hudHp} ×${h.hpMul}  ${l.hudShield} ×${h.shieldMul}'),
        s.txt('${l.hudGen} ×${h.genMaxMul}  ${l.statAgility} ×${h.agility}'),
        s.txt('${l.statHitbox} ×${h.hitbox}'),
      ],
    );
  }
}

/// The hull's name between its arrows: all the phone's page has room for.
class HullName extends StatelessWidget {
  final HangarController c;
  final CcStyle s;
  final ValueChanged<int> onBrowse;
  const HullName({
    super.key,
    required this.c,
    required this.s,
    required this.onBrowse,
  });

  @override
  Widget build(BuildContext context) {
    Widget arrow(IconData i, int delta) => GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onBrowse(delta),
      child: SizedBox(
        width: 40,
        height: 32,
        child: Icon(i, size: 26, color: s.accent),
      ),
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        arrow(Icons.chevron_left, -1),
        SizedBox(
          width: 110,
          child: s.txt(
            c.browsed.name,
            size: CcStyle.button,
            bold: true,
            align: TextAlign.center,
            color: c.browsed.id == c.vessel.hull.id ? s.accent : Colors.white,
          ),
        ),
        arrow(Icons.chevron_right, 1),
      ],
    );
  }
}
