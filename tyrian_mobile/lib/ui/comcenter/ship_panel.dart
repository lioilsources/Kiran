import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../systems/mods/mod_spec.dart';
import '../hangar_panel.dart' show HullPainter, ModIconPainter;
import '../mod_text.dart';
import 'cc_style.dart';
import 'hangar_controller.dart';
import 'rack_text.dart';

/// The ship drawn large with its sockets where they belong: FRONT over the
/// nose, SIDE beside the hull, HULL low left, GEN low right.
class ShipPanel extends StatelessWidget {
  final HangarController c;
  final CcStyle s;

  /// The rack whose sockets are selected, and the tap that selects one.
  final RackKind? selected;
  final ValueChanged<RackKind> onSocket;

  /// The hull's description, top left; the HULL sockets reach in under it.
  final Widget info;

  const ShipPanel({
    super.key,
    required this.c,
    required this.s,
    required this.selected,
    required this.onSocket,
    required this.info,
  });

  static const _side = 60.0, _gap = 6.0, _infoWidth = 210.0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        int n(RackKind r) => c.vessel.racks[r]!.sockets;
        const shipTop = _side + _gap;
        final shipH = h - shipTop;
        final half = (w - _infoWidth) / 2;
        final cx = _infoWidth + half;
        // Two GEN sockets stand side by side right of the ship.
        final reach = math.min(
          shipH * 0.55,
          half - n(RackKind.gen) * (_side + _gap) + _gap,
        );
        final lowY = h - _side;
        final midY =
            shipTop + math.max(0.0, (shipH - _side * 2 - _gap) * 0.35);
        final frontW = n(RackKind.front) * (_side + _gap) - _gap;
        Widget label(RackKind r) =>
            s.txt(rackLabel(r, l).toUpperCase(), color: Colors.white70);
        Widget after(RackKind r, double socketRight, double y) => Positioned(
          left: socketRight + 8,
          width: math.max(0, w - socketRight - 8),
          top: y,
          child: Align(alignment: Alignment.centerLeft, child: label(r)),
        );
        final hullLeft =
            cx - reach - _side - (n(RackKind.hull) - 1) * (_side + _gap);
        return Stack(
          children: [
            Positioned(left: 0, top: 0, width: _infoWidth, child: info),
            Positioned(
              left: cx - reach,
              width: reach * 2,
              top: shipTop,
              height: shipH,
              child: Opacity(
                opacity: c.isUnlocked(c.browsed) ? 1 : 0.35,
                child: CustomPaint(painter: HullPainter(c.browsed, fill: true)),
              ),
            ),
            for (var i = 0; i < n(RackKind.front); i++)
              Positioned(
                left: cx - frontW / 2 + i * (_side + _gap),
                top: 0,
                child: _socket(RackKind.front, i),
              ),
            after(RackKind.front, cx + frontW / 2, 4),
            if (n(RackKind.side) > 0) ...[
              // Under the socket: beside it the hull's text stands.
              Positioned(
                left: cx - reach - _side - 10,
                width: _side + 20,
                top: midY + _side + 1,
                child: Center(child: label(RackKind.side)),
              ),
              Positioned(
                left: cx - reach - _side,
                top: midY,
                child: _socket(RackKind.side, 0),
              ),
            ],
            if (n(RackKind.side) > 1)
              Positioned(
                left: cx + reach,
                top: midY,
                child: _socket(RackKind.side, 1),
              ),
            if (n(RackKind.hull) > 0)
              Positioned(
                left: 0,
                width: math.max(0, hullLeft - 8),
                top: lowY + _side / 2 - 9,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: label(RackKind.hull),
                ),
              ),
            for (var i = 0; i < n(RackKind.hull); i++)
              Positioned(
                left: cx - reach - _side - i * (_side + _gap),
                top: lowY,
                child: _socket(RackKind.hull, i),
              ),
            for (var i = 0; i < n(RackKind.gen); i++)
              Positioned(
                left: cx + reach + i * (_side + _gap),
                top: lowY,
                child: _socket(RackKind.gen, i),
              ),
            if (n(RackKind.gen) > 0)
              after(
                RackKind.gen,
                cx + reach + n(RackKind.gen) * (_side + _gap) - _gap,
                lowY + _side / 2 - 9,
              ),
          ],
        );
      },
    );
  }

  Widget _socket(RackKind r, int i) {
    final rack = c.vessel.racks[r]!;
    final mod = i < rack.fitted.length ? rack.fitted[i] : null;
    final spec = mod?.spec;
    final color = spec == null ? Colors.white54 : ModText.colorOf(spec);
    final on = selected == r;
    return GestureDetector(
      key: ValueKey('socket_${r.name}_$i'),
      behavior: HitTestBehavior.opaque,
      onTap: () => onSocket(r),
      child: Opacity(
        // A gun mod that does nothing for the gun in its slot.
        opacity: mod == null || c.worksHere(mod, r) ? 1 : 0.45,
        child: Container(
          width: _side,
          height: _side,
          alignment: Alignment.center,
          decoration: s.frame(
            on ? s.accent : color,
            fill: spec == null ? Colors.black45 : color.withAlpha(50),
            width: spec == null && !on ? 1 : 2,
          ),
          child: spec == null
              // How many mods in the vault would go in here.
              ? s.txt(
                  '+${c.vaultFor(r).length}',
                  size: CcStyle.label,
                  bold: true,
                )
              : ModIcon(spec, s: s, size: _side - 10),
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
