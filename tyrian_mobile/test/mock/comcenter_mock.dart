import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/device.dart';
import 'package:tyrian_mobile/systems/dps_preview.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/format.dart';
import 'package:tyrian_mobile/ui/mod_text.dart';
import 'package:tyrian_mobile/ui/skin_painter.dart';
import 'package:tyrian_mobile/ui/ui_theme.dart';

/// Prompts/38 phase 0: a static picture of the gamepad ComCenter. Real ship,
/// guns, mods and skins; no input. Nothing here ships — phase 1 builds the
/// real widgets in lib/ui/comcenter/ once the layout is approved. Texts with
/// no l10n key yet are Czech literals for the owner's eyes.
enum MockZone { loadout, hangar, skins }

/// The reference canvas of Prompts/38 §3.1.
({double scale, Size canvas, bool compact}) mockCanvas(
  Size window, {
  required bool phone,
}) {
  final scale = phone
      ? math.min(window.height / 400, window.width / 700)
      : math.min(window.height / 720, window.width / 1152);
  return (scale: scale, canvas: window / scale, compact: phone);
}

/// Font sizes (Prompts/38 §3.1), in canvas units.
class _Sizes {
  final double text, label, button;
  const _Sizes(this.text, this.label, this.button);
  static const full = _Sizes(14, 16, 18), compact = _Sizes(12, 13, 14);
}

const _famColors = {
  'bubble': Color(0xFF4FA8FF),
  'vulcan': Color(0xFFFF8A3D),
  'blaster': Color(0xFFB66DFF),
  'starg': Color(0xFFFFD84A),
  'laser': Color(0xFF3DF2FF),
};

class ComCenterMock extends StatelessWidget {
  final Vessel vessel;
  final Map<String, ui.Image> previews;
  final MockZone zone;
  final bool phone;

  /// Variant B: the description beside the ship, which then grows.
  final bool detailBeside;

  /// The left cursor's socket in the hangar, the right cursor's vault card.
  final RackKind rack;
  final String candidate;

  const ComCenterMock({
    super.key,
    required this.vessel,
    required this.previews,
    required this.zone,
    required this.phone,
    this.detailBeside = false,
    this.rack = RackKind.front,
    required this.candidate,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final c = mockCanvas(box.biggest, phone: phone);
      return FittedBox(
        child: SizedBox.fromSize(
          size: c.canvas,
          child: _Screen(this, c.canvas, context.l10n),
        ),
      );
    },
  );
}

class _Screen extends StatelessWidget {
  final ComCenterMock m;
  final Size size;
  final AppLocalizations l;
  _Screen(this.m, this.size, this.l);

  final UiTheme t = UiTheme.forSkin(AssetLibrary.instance.skinId);
  Vessel get v => m.vessel;
  bool get compact => m.phone;
  _Sizes get s => compact ? _Sizes.compact : _Sizes.full;

  // ── Text ──

  Widget txt(
    String text, {
    Color color = Colors.white,
    double? size,
    bool bold = false,
    int lines = 1,
    TextAlign align = TextAlign.start,
  }) => Text(
    text,
    maxLines: lines,
    overflow: TextOverflow.ellipsis,
    textAlign: align,
    style: t.styled(
      TextStyle(
        color: color,
        fontSize: size ?? s.text,
        height: t.fontScale > 1 ? 1.0 : 1.15,
        fontWeight: bold ? FontWeight.bold : FontWeight.normal,
      ),
    ).copyWith(fontFamilyFallback: const ['MockFallback']),
  );

  Widget heading(String text) => txt(
    text,
    color: Color.lerp(t.accent, Colors.white, 0.35)!,
    size: s.label,
    bold: true,
  );

  /// A pad button's glyph on the control it presses.
  Widget key_(String k, {Color color = Colors.white}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
    decoration: BoxDecoration(
      color: Colors.black54,
      border: Border.all(color: color.withAlpha(200)),
      borderRadius: BorderRadius.circular(9),
    ),
    child: k == '☰'
        ? Icon(Icons.menu, size: s.label, color: color)
        : txt(k, color: color, bold: true),
  );

  // ── The two cursors ──

  /// White = the left stick, accent = the right one, each with its letter.
  Widget cursor(Widget child, {bool left = false, bool right = false}) {
    if (!left && !right) return child;
    final c = left ? Colors.white : t.accentBright;
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                border: Border.all(color: c, width: 3),
                borderRadius: BorderRadius.circular(t.cornerRadius),
              ),
            ),
          ),
        ),
        Positioned(
          top: -9,
          left: -7,
          child: Container(
            width: 20,
            height: 20,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: c, shape: BoxShape.circle),
            child: txt(
              left ? 'L' : 'R',
              color: Colors.black,
              bold: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget panel(
    Widget child, {
    bool active = false,
    EdgeInsets pad = const EdgeInsets.fromLTRB(10, 6, 10, 6),
  }) => Container(
    padding: pad,
    decoration: BoxDecoration(
      color: t.surfaceDark.withAlpha(205),
      border: Border.all(
        color: t.accent.withAlpha(active ? 255 : 70),
        width: active ? 2 : 1,
      ),
      borderRadius: BorderRadius.circular(t.cornerRadius),
    ),
    child: child,
  );

  Widget sprite(Sprite? sp, double w, [double? h]) => SizedBox(
    width: w,
    height: h ?? w,
    child: sp == null ? null : CustomPaint(painter: _FitPainter(sp)),
  );

  // ── STATS ──

  /// What the vault card under the right cursor would add, on the real rules.
  int? _candidateDps() {
    final i = ModsState.instance.vault
        .where((i) => i.modId == m.candidate)
        .firstOrNull;
    if (i == null) return null;
    final before = DpsPreview.powered(v);
    if (v.fitMod(i, m.rack) != null) return null;
    final after = DpsPreview.powered(v);
    v.unfitMod(i);
    return DpsPreview.shown(before, after);
  }

  Device? get _front => v.getDevice(WeaponSlot.frontGun);

  Widget stats() {
    final load = v.generatorLoad;
    final delta = m.zone == MockZone.loadout && _front != null
        ? DpsPreview(v)
              .chip(WeaponSlot.frontGun, DevType.byName(_front!.name)!, fitted: _front)
              ?.value
        : m.zone == MockZone.hangar
        ? _candidateDps()
        : null;
    final dps = DpsPreview.powered(v);
    final gap = SizedBox(height: compact ? 3 : 6);
    Widget bar(String name, String value, double k, Color c) => Row(
      children: [
        SizedBox(width: compact ? 34 : 40, child: txt(name, color: c, bold: true)),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: k.clamp(0, 1),
              minHeight: compact ? 9 : 12,
              color: c,
              backgroundColor: Colors.black54,
            ),
          ),
        ),
        SizedBox(
          width: compact ? 64 : 82,
          child: txt(value, align: TextAlign.end),
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        heading(l.sectionStats),
        gap,
        bar(l.hudHp, '${v.hp}/${v.hpMax}', v.hp / v.hpMax, t.danger),
        gap,
        bar(
          l.hudShield,
          '${v.shield.round()}/${v.shieldMax.round()}',
          v.shield / v.shieldMax,
          t.accentBright,
        ),
        gap,
        bar(
          l.hudGen,
          '${v.genValue.round()}/${v.genMax.round()}',
          v.genValue / v.genMax,
          t.upgrade,
        ),
        gap,
        bar(
          l.hudPower,
          '${load.round()} %',
          load / 100,
          load > 100 ? t.danger : t.success,
        ),
        SizedBox(height: compact ? 4 : 9),
        Row(
          children: [
            txt(
              '${l.dps} ${fmtNum(dps)}',
              size: compact ? s.label : 20,
              bold: true,
            ),
            const SizedBox(width: 10),
            if (delta != null)
              txt(
                delta > 0 ? '+${fmtNum(delta)}' : fmtNum(delta),
                size: compact ? s.label : 20,
                color: delta < 0 ? t.danger : t.success,
                bold: true,
              ),
          ],
        ),
        if (!compact) ...[
          gap,
          txt(l.nextWeapon, color: t.upgrade),
          txt(
            '${l.familyLaser} · ještě ${fmtNum(Vessel.wepLevScores[2] - v.score)} b.',
          ),
        ],
      ],
    );
  }

  // ── LOADOUT ──

  String _family(DevType d) => switch (d.imgName) {
    'bubble' => l.familyBubble,
    'vulcan' => l.familyVulcan,
    'blaster' => l.familyBlaster,
    'starg' => l.familyStar,
    'laser' => l.familyLaser,
    _ => d.name,
  };

  /// Chips have room for a glance; the button and the description carry the
  /// exact number.
  static String _short(int n) {
    final a = n.abs();
    if (a < 1000) return '$n';
    final k = n / 1000;
    return a < 10000 && a % 1000 != 0
        ? '${k.toStringAsFixed(1)}k'
        : '${k.round()}k';
  }

  Widget chip(WeaponSlot slot, int i, {bool left = false}) {
    final type = (slot == WeaponSlot.frontGun
        ? DevType.frontWeapons
        : DevType.sideWeapons)[i];
    final fittedHere = v.getDevice(slot);
    final fitted = fittedHere?.name == type.name ? fittedHere : null;
    final owned = fitted ?? v.hangarEntry(type.name, slot);
    final unlocked = i <= v.nextWeaponLevel;
    final c = _famColors[type.imgName] ?? t.accent;
    final delta = unlocked
        ? DpsPreview(v).chip(slot, type,
              fitted: fitted, hangar: fitted == null ? owned : null)
        : null;
    final sub = !unlocked
        ? 'od ${Vessel.wepLevScores[i - 1] ~/ 1000000}M'
        : owned != null
        ? l.levelShort(owned.level)
        : _short(type.price);
    final deltaText = delta == null
        ? null
        : txt(
            delta.value > 0 ? '+${_short(delta.value)}' : _short(delta.value),
            color: !delta.powered || delta.value < 0 ? t.danger : t.success,
          );
    final name = txt(_family(type), color: c, bold: true);
    return cursor(
      Opacity(
        opacity: unlocked ? 1 : 0.45,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: compact ? 2 : 4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: fitted != null ? c.withAlpha(55) : t.surfaceMid,
            border: Border.all(
              color: fitted != null ? c : Colors.white24,
              width: fitted != null ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(t.cornerRadius),
          ),
          child: compact
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [name, txt(sub), ?deltaText],
                )
              : Row(
                  children: [
                    // The Deck's narrower chips give the icon up for the numbers.
                    if (unlocked && size.width < 1200)
                      const SizedBox.shrink()
                    else if (unlocked)
                      sprite(AssetLibrary.instance.getSprite(type.imgName), 18)
                    else
                      const Icon(Icons.lock, size: 18, color: Colors.white70),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          name,
                          Row(
                            children: [
                              Flexible(child: txt(sub)),
                              if (deltaText != null) ...[
                                const SizedBox(width: 6),
                                deltaText,
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
      left: left,
    );
  }

  Widget action(
    String label,
    String? sub,
    Color c, {
    bool right = false,
    String? pad,
  }) => cursor(
    Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: c.withAlpha(right ? 90 : 40),
        border: Border.all(color: c.withAlpha(170)),
        borderRadius: BorderRadius.circular(t.cornerRadius),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (pad != null && !compact) ...[
                key_(pad, color: c),
                const SizedBox(width: 5),
              ],
              Flexible(child: txt(label, color: c, size: s.button, bold: true)),
            ],
          ),
          if (sub != null) txt(sub),
        ],
      ),
    ),
    right: right,
  );

  Widget loadout({required double labelW, required double actionW}) {
    final on = m.zone == MockZone.loadout;
    final gap = compact ? 5.0 : 4.0;
    Widget row(String label, List<Widget> cells, List<Widget> actions) =>
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: labelW,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: txt(
                    label.toUpperCase(),
                    size: compact ? s.text : s.label,
                    bold: true,
                    color: Colors.white70,
                  ),
                ),
              ),
              for (final c in cells)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: gap),
                    child: c,
                  ),
                ),
              SizedBox(width: gap),
              SizedBox(
                width: actionW * 2 + gap,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      if (i > 0) SizedBox(width: gap),
                      SizedBox(width: actionW, child: actions[i]),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
    Widget gun(String label, WeaponSlot slot, {bool selected = false}) {
      final d = v.getDevice(slot);
      return row(
        label,
        [
          for (var i = 0; i < 4; i++)
            chip(
              slot,
              i,
              left: selected && d?.name == DevType.frontWeapons[i].name,
            ),
        ],
        d == null
            ? [action(l.buy, fmtNum(DevType.sideWeapons[0].price), t.success)]
            : [
                action(
                  l.upgradeShort,
                  fmtNum(d.price),
                  t.upgrade,
                  right: selected,
                  pad: selected ? 'A' : null,
                ),
                action(
                  l.sell,
                  fmtNum(d.price),
                  t.danger,
                  pad: selected ? 'X' : null,
                ),
              ],
      );
    }

    final gen = v.getDevice(WeaponSlot.generator)!;
    final between = SizedBox(height: gap);
    return Column(
      children: [
        gun(l.slotFront, WeaponSlot.frontGun, selected: on),
        between,
        gun(l.slotLeft, WeaponSlot.leftGun),
        between,
        gun(l.slotRight, WeaponSlot.rightGun),
        between,
        row(
          l.slotGen,
          [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: t.upgrade.withAlpha(35),
                border: Border.all(color: t.upgrade.withAlpha(150)),
                borderRadius: BorderRadius.circular(t.cornerRadius),
              ),
              child: Row(
                children: [
                  sprite(AssetLibrary.instance.getIcon('icon_gen'), 24),
                  const SizedBox(width: 8),
                  Expanded(
                    child: txt(
                      '${gen.name} ${l.levelShort(gen.level)} · '
                      '${v.genMax.round()}',
                      bold: true,
                    ),
                  ),
                ],
              ),
            ),
          ],
          [action(l.upgradeShort, fmtNum(gen.price), t.upgrade)],
        ),
      ],
    );
  }

  // ── HANGAR ──

  List<ModInstance> _vault(RackKind? r) =>
      [
        for (final i in ModsState.instance.vault)
          if (r == null || i.spec!.fitsRack(r)) i,
      ]..sort((a, b) {
        final k = b.spec!.rarity.index.compareTo(a.spec!.rarity.index);
        return k != 0
            ? k
            : kMods.indexOf(a.spec!).compareTo(kMods.indexOf(b.spec!));
      });

  String _rackLabel(RackKind r) => switch (r) {
    RackKind.front => l.slotFront,
    RackKind.side => l.rackSide,
    RackKind.gen => l.slotGen,
    RackKind.hull => l.rackHull,
  }.toUpperCase();

  Widget socket(RackKind r, int i, double side) {
    final rack = v.racks[r]!;
    final mod = i < rack.fitted.length ? rack.fitted[i].spec : null;
    final on = m.zone == MockZone.hangar && m.rack == r && i == 0;
    final c = mod == null ? Colors.white54 : ModText.colorOf(mod);
    return SizedBox.square(
      dimension: side,
      child: cursor(
        Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: mod == null ? Colors.black45 : c.withAlpha(50),
            border: Border.all(color: c, width: mod == null ? 1 : 2),
            borderRadius: BorderRadius.circular(t.cornerRadius),
          ),
          child: mod != null
              ? sprite(AssetLibrary.instance.modIcon(mod.id), side - 10)
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    txt('+${_vault(r).length}', size: s.label, bold: true),
                  ],
                ),
        ),
        left: on,
      ),
    );
  }

  /// The ship with its sockets where they belong: FRONT over the nose, SIDE
  /// beside the hull, HULL low left, GEN low right.
  Widget ship(double w, double h) {
    final side = compact ? 48.0 : 60.0;
    const gap = 6.0;
    int n(RackKind r) => v.racks[r]!.sockets;
    final shipTop = side + 6;
    final shipH = h - shipTop;
    final cx = w / 2;
    final reach = math.min(shipH * (compact ? 0.5 : 0.55), w / 2 - side - 2);
    final lowY = h - side;
    final midY = shipTop + (compact ? 4 : math.max(0, (shipH - side * 2 - gap) * 0.35));
    Widget at(double x, double y, Widget c) => Positioned(left: x, top: y, child: c);
    final frontW = n(RackKind.front) * side + (n(RackKind.front) - 1) * gap;
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: cx - reach,
            width: reach * 2,
            top: shipTop,
            height: shipH,
            child: CustomPaint(
              painter: _FitPainter(
                AssetLibrary.instance.vesselFramesFor(v.hull.id).first,
              ),
            ),
          ),
          for (var i = 0; i < n(RackKind.front); i++)
            at(cx - frontW / 2 + i * (side + gap), 0, socket(RackKind.front, i, side)),
          if (n(RackKind.side) > 0)
            at(cx - reach - side, midY, socket(RackKind.side, 0, side)),
          if (n(RackKind.side) > 1)
            at(cx + reach, midY, socket(RackKind.side, 1, side)),
          for (var i = 0; i < n(RackKind.hull); i++)
            at(
              cx - reach - side - (compact ? 0 : i * (side + gap)),
              lowY - (compact ? i * (side + gap) : 0),
              socket(RackKind.hull, i, side),
            ),
          for (var i = 0; i < n(RackKind.gen); i++)
            at(cx + reach + i * (side + gap), lowY, socket(RackKind.gen, i, side)),
          if (!compact) ...[
            at(cx + frontW / 2 + 8, 4, txt(_rackLabel(RackKind.front), color: Colors.white70)),
            for (final (r, y) in [
              if (n(RackKind.side) > 0) (RackKind.side, midY),
              (RackKind.hull, lowY),
            ])
              Positioned(
                right: w -
                    (cx -
                        reach -
                        side -
                        (r == RackKind.hull
                            ? (n(r) - 1) * (side + gap)
                            : 0)) +
                    8,
                top: y + side / 2 - 8,
                child: txt(_rackLabel(r), color: Colors.white70),
              ),
            at(
              cx + reach + n(RackKind.gen) * (side + gap) + 2,
              lowY + side / 2 - 8,
              txt(_rackLabel(RackKind.gen), color: Colors.white70),
            ),
          ],
        ],
      ),
    );
  }

  Widget hullInfo() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      heading(l.sectionHangar),
      const SizedBox(height: 6),
      txt('‹ ${v.hull.name} ›', size: 22, bold: true),
      const SizedBox(height: 4),
      txt(ModText.perk(v.hull.perk, l), lines: 3, color: Colors.white70),
      const SizedBox(height: 6),
      txt('${l.hudHp} ×${v.hull.hpMul}  ${l.hudShield} ×${v.hull.shieldMul}'),
      txt('${l.hudGen} ×${v.hull.genMaxMul}  ${l.statAgility} ×${v.hull.agility}'),
      txt('${l.statHitbox} ×${v.hull.hitbox}'),
    ],
  );

  /// What sits in the rack under the left cursor.
  Widget rackInfo() {
    final rack = v.racks[m.rack]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        heading('${_rackLabel(m.rack)} ${rack.fitted.length}/${rack.sockets}'),
        const SizedBox(height: 6),
        for (final i in rack.fitted) ...[
          txt(i.spec!.name, color: ModText.colorOf(i.spec!), bold: true),
          for (final line in ModText.effectLines(i.spec!.effects, l).take(2))
            txt('· $line'),
          const SizedBox(height: 3),
        ],
        if (rack.fitted.length < rack.sockets)
          txt(
            'Volno: v trezoru sedí ${_vault(m.rack).length} modů',
            lines: 2,
            color: t.upgrade,
          ),
      ],
    );
  }

  // ── VAULT ──

  Widget modCard(ModInstance i) {
    final spec = i.spec!;
    final c = ModText.colorOf(spec);
    return cursor(
      Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          color: c.withAlpha(35),
          border: Border.all(color: c),
          borderRadius: BorderRadius.circular(t.cornerRadius),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 1,
                child: sprite(AssetLibrary.instance.modIcon(spec.id), 10, 10),
              ),
            ),
            txt(spec.name, color: c, bold: true),
          ],
        ),
      ),
      right: m.zone == MockZone.hangar && spec.id == m.candidate,
    );
  }

  Widget forge() => Container(
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: t.upgrade.withAlpha(25),
      border: Border.all(color: t.upgrade.withAlpha(130)),
      borderRadius: BorderRadius.circular(t.cornerRadius),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        txt(l.modForge, color: t.upgrade, bold: true),
        const SizedBox(height: 2),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [key_('Y', color: t.upgrade), const SizedBox(width: 4), txt('0/3')],
        ),
      ],
    ),
  );

  Widget filters() {
    final active = m.zone == MockZone.hangar ? m.rack : null;
    return Row(
      children: [
        for (final r in <RackKind?>[null, ...RackKind.values])
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: txt(
              r == null ? l.vaultAll : _rackLabel(r),
              color: r == active ? t.accentBright : Colors.white54,
              bold: r == active,
            ),
          ),
      ],
    );
  }

  Widget vaultRow() {
    final mods = _vault(m.zone == MockZone.hangar ? m.rack : null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            heading('${l.sectionVault} ${mods.length}'),
            const SizedBox(width: 18),
            filters(),
          ],
        ),
        const SizedBox(height: 5),
        Expanded(
          child: LayoutBuilder(
            builder: (context, b) {
              final n = (b.maxWidth / 110).floor() - 1;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final i in mods.take(n))
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: modCard(i),
                      ),
                    ),
                  SizedBox(width: 104, child: forge()),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  // ── DETAIL ──

  Widget gunDetail({bool tall = false}) {
    final d = _front!;
    final p = DpsPreview(v);
    final b = p.breakdown(d), n = p.breakdown(DpsPreview.nextLevel(d));
    final type = DevType.byName(d.name)!;
    final c = _famColors[type.imgName] ?? t.accent;
    String hit(({double damage, double rate}) x) =>
        '${fmtNum(x.damage)} × ${x.rate.toStringAsFixed(1)}/s';
    final head = [
      txt(d.name, color: c, size: compact ? s.button : 20, bold: true),
      txt('${l.levelShort(d.level)} z ${Device.maxLevel}'),
    ];
    final now = [
      txt('Teď ${hit(b)}'),
      txt('Příkon ${d.pwrNeed.toStringAsFixed(0)} z ${v.genMax.round()}'),
    ];
    final next = [
      txt('${l.levelShort(d.level + 1)}  ${hit(n)}', color: t.success),
      txt('Cena ${fmtNum(d.price)}', color: t.upgrade),
    ];
    final mods = v.racks[RackKind.front]!.fitted;
    final racks = txt(
      'Mody: ${mods.isEmpty ? '—' : mods.map((i) => i.spec!.name).join(', ')}',
      color: Colors.white70,
      lines: 2,
    );
    return compact || tall
        ? stack([...head, ...now, ...next, racks])
        : cols([
            [...head, racks],
            now,
            next,
          ]);
  }

  Widget modDetail({bool tall = false}) {
    final spec = kMods.firstWhere((x) => x.id == m.candidate);
    final c = ModText.colorOf(spec);
    final lines = [
      for (final x in ModText.effectLines(spec.effects, l)) txt('· $x', lines: compact ? 2 : 1),
    ];
    final head = [
      txt(spec.name, color: c, size: compact ? s.button : 20, bold: true),
      txt(
        spec.curse
            ? '${ModText.rarity(spec.rarity, l)} · ${l.curse}'
            : ModText.rarity(spec.rarity, l),
        color: c,
      ),
    ];
    final fam = spec.families == null
        ? txt('Funguje se všemi zbraněmi', color: t.success, lines: 2)
        : txt(
            l.modNeeds(ModText.families(spec.families!)),
            color: t.upgrade,
            lines: 2,
          );
    return compact || tall
        ? stack([...head, ...lines.take(5), fam])
        : cols([
            [...head, fam],
            lines.take(4).toList(),
            [
              Row(children: [key_('A'), const SizedBox(width: 6), txt('nasadit do ${_rackLabel(m.rack)}')]),
              const SizedBox(height: 4),
              Row(children: [key_('X'), const SizedBox(width: 6), txt('sundat ze slotu')]),
            ],
          ]);
  }

  Widget skinDetail() => stack([
    txt(_skins[1].name, size: s.button, bold: true, lines: 2),
    txt('Použije se hned. Misi nespouští.', lines: 2, color: Colors.white70),
  ]);

  Widget stack(List<Widget> c) =>
      Column(crossAxisAlignment: CrossAxisAlignment.start, children: c);

  Widget cols(List<List<Widget>> c) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      for (final x in c)
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16),
            child: stack(x),
          ),
        ),
    ],
  );

  /// Variant B: the rack under the cursor, then the selected thing.
  Widget tallDetail() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (m.zone == MockZone.hangar) ...[
        modDetail(tall: true),
        const SizedBox(height: 8),
        Expanded(child: ClipRect(child: rackInfo())),
      ] else
        gunDetail(tall: true),
    ],
  );

  Widget detail() => switch (m.zone) {
    MockZone.loadout => gunDetail(),
    MockZone.hangar => modDetail(),
    MockZone.skins => skinDetail(),
  };

  // ── SKINS ──

  List<SkinInfo> get _skins {
    final cur = AssetLibrary.instance.skinId;
    return [
      ...kSkins.where((x) => x.id == cur),
      ...kSkins.where((x) => x.id != cur),
    ];
  }

  Widget skinCard(SkinInfo k, {bool left = false}) {
    final cur = k.id == AssetLibrary.instance.skinId;
    final img = m.previews[k.id];
    return cursor(
      Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: t.surfaceMid,
          border: Border.all(
            color: cur ? t.accentBright : Colors.white24,
            width: cur ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(t.cornerRadius),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: img == null
                  ? const SizedBox()
                  : RawImage(image: img, fit: BoxFit.cover),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: txt(
                k.name.split(' (').first,
                bold: cur,
                lines: compact ? 1 : 2,
              ),
            ),
          ],
        ),
      ),
      left: left,
    );
  }

  Widget skins(int columns, double cardH) => ClipRect(
    child: LayoutBuilder(
      builder: (context, b) {
        final w = (b.maxWidth - 12 - (columns - 1) * 8) / columns;
        return OverflowBox(
          alignment: Alignment.topLeft,
          maxHeight: double.infinity,
          child: Padding(
            padding: const EdgeInsets.only(top: 10, left: 6),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (i, k) in _skins.indexed)
                  SizedBox(
                    width: w,
                    height: cardH,
                    child: skinCard(k, left: m.zone == MockZone.skins && i == 1),
                  ),
              ],
            ),
          ),
        );
      },
    ),
  );

  // ── Frame ──

  List<(String, String)> get _hints => switch (m.zone) {
    MockZone.loadout => [('L', 'zbraň'), ('R', 'akce'), ('A', 'provést'), ('X', 'podržet = prodat')],
    MockZone.hangar => [('L', 'slot'), ('R', 'mod'), ('A', 'nasadit'), ('X', 'sundat'), ('Y', 'kovárna')],
    MockZone.skins => [('L', 'vzhled'), ('A', 'použít')],
  };

  Widget bottom() {
    final hints = compact ? _hints.take(4) : [..._hints, ('LB/RB', 'oblast')];
    Widget small(String x, Color c) => Container(
      height: compact ? 40 : 46,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: compact ? 7 : 14),
      decoration: BoxDecoration(
        border: Border.all(color: c.withAlpha(170)),
        borderRadius: BorderRadius.circular(t.cornerRadius),
      ),
      child: txt(x, color: c, size: compact ? s.text : s.label, bold: true),
    );
    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: compact ? 7 : 14,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final (k, what) in hints)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [key_(k), const SizedBox(width: 4), txt(what, color: Colors.white70)],
                ),
            ],
          ),
        ),
        small(l.host, t.accentBright),
        const SizedBox(width: 8),
        small(l.join, t.upgrade),
        const SizedBox(width: 8),
        Container(
          height: compact ? 40 : 46,
          padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 18),
          decoration: BoxDecoration(
            color: t.accent,
            borderRadius: BorderRadius.circular(t.cornerRadius),
          ),
          child: Row(
            children: [
              key_('☰'),
              SizedBox(width: compact ? 5 : 10),
              txt(
                l.launchMission,
                color: t.accent.computeLuminance() > 0.35 ? Colors.black : Colors.white,
                size: s.button,
                bold: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget credits() => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      sprite(AssetLibrary.instance.getIcon('icon_credit'), 18),
      const SizedBox(width: 5),
      txt(fmtNum(v.credit), color: t.upgrade, size: s.label, bold: true),
      const SizedBox(width: 14),
      txt(l.pointsValue(fmtNum(v.score)), size: s.label),
    ],
  );

  Widget full() {
    const g = 5.0;
    final skinsW = size.width * 0.2;
    final mainW = size.width - skinsW - 3 * g;
    // Below the 16:9 width the buttons give way before the chips do.
    final actionW = mainW < 960 ? 100.0 : 106.0;
    final statsW = mainW < 960 ? 224.0 : 252.0;
    return Padding(
      padding: const EdgeInsets.all(g),
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 32,
                        child: Row(
                          children: [
                            txt(l.commandCenter, size: 20, bold: true, color: t.accentBright),
                            const SizedBox(width: 18),
                            txt(v.pilotName, size: s.label, color: Colors.white70),
                            const Spacer(),
                            credits(),
                            const SizedBox(width: 6),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 216,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(width: statsW, child: panel(stats())),
                            const SizedBox(width: g),
                            Expanded(
                              child: panel(
                                loadout(labelW: 62, actionW: actionW),
                                active: m.zone == MockZone.loadout,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: g),
                      Expanded(
                        child: panel(
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(width: 210, child: hullInfo()),
                              Expanded(
                                child: LayoutBuilder(
                                  builder: (context, b) =>
                                      ship(b.maxWidth, b.maxHeight),
                                ),
                              ),
                              SizedBox(
                                width: m.detailBeside ? 300 : 210,
                                child: m.detailBeside ? tallDetail() : rackInfo(),
                              ),
                            ],
                          ),
                          active: m.zone == MockZone.hangar,
                        ),
                      ),
                      const SizedBox(height: g),
                      SizedBox(
                        height: 94,
                        child: panel(
                          vaultRow(),
                          active: m.zone == MockZone.hangar,
                        ),
                      ),
                      if (!m.detailBeside) ...[
                        const SizedBox(height: g),
                        SizedBox(height: 80, child: panel(detail())),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: g),
                SizedBox(
                  width: skinsW,
                  child: panel(
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [heading(l.skins), Expanded(child: skins(2, 150))],
                    ),
                    active: m.zone == MockZone.skins,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: g),
          SizedBox(height: 50, child: bottom()),
        ],
      ),
    );
  }

  Widget phonePage() {
    const g = 5.0;
    Widget tab(String x, MockZone z) => Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 3,
            color: z == m.zone ? t.accentBright : Colors.transparent,
          ),
        ),
      ),
      child: txt(
        x,
        size: s.button,
        bold: true,
        color: z == m.zone ? Colors.white : Colors.white54,
      ),
    );
    final side = size.width * 0.32;
    final page = switch (m.zone) {
      MockZone.loadout => loadout(
        labelW: 50,
        actionW: size.width < 780 ? 66 : 88,
      ),
      MockZone.hangar => LayoutBuilder(
        builder: (context, b) {
          final shipW = math.min(290.0, b.maxWidth * 0.57);
          final mods = _vault(m.rack);
          return Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                width: shipW,
                child: Column(
                  children: [
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, c) => ship(c.maxWidth, c.maxHeight - 8),
                      ),
                    ),
                    txt('‹ ${v.hull.name} ›', size: s.button, bold: true),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    heading('${l.sectionVault} · ${_rackLabel(m.rack)} ${mods.length}'),
                    const SizedBox(height: 10),
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, c) {
                          final n = math.max(2, (c.maxWidth / 92).floor());
                          final w = (c.maxWidth - (n - 1) * 6) / n;
                          return ClipRect(
                            clipper: const _Below(),
                            child: OverflowBox(
                              alignment: Alignment.topLeft,
                              maxHeight: double.infinity,
                              child: Wrap(
                                spacing: 6,
                                runSpacing: 6,
                                children: [
                                  for (final i in mods)
                                    SizedBox(width: w, height: 56, child: modCard(i)),
                                  SizedBox(width: w, height: 56, child: forge()),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
      MockZone.skins => skins(3, 118),
    };
    return Padding(
      padding: const EdgeInsets.all(g),
      child: Column(
        children: [
          SizedBox(
            height: 30,
            child: Row(
              children: [
                key_('LB'),
                tab(l.sectionLoadout, MockZone.loadout),
                tab(l.sectionHangar, MockZone.hangar),
                tab(l.skins, MockZone.skins),
                key_('RB'),
                const Spacer(),
                if (size.width > 780)
                  credits()
                else
                  txt(fmtNum(v.credit), color: t.upgrade, size: s.label, bold: true),
              ],
            ),
          ),
          const SizedBox(height: g),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: panel(page, active: true)),
                const SizedBox(width: g),
                SizedBox(
                  width: side,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      panel(stats()),
                      const SizedBox(height: g),
                      Expanded(child: panel(ClipRect(child: OverflowBox(
                        alignment: Alignment.topLeft,
                        maxHeight: double.infinity,
                        child: detail(),
                      )))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: g),
          SizedBox(height: 44, child: bottom()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bg = AssetLibrary.instance.getIcon('comcenter_bg');
    return Stack(
      children: [
        Positioned.fill(child: ColoredBox(color: t.surfaceDark)),
        if (bg != null)
          Positioned.fill(
            child: CustomPaint(painter: SpritePainter(bg, darkOverlay: 0.55)),
          ),
        Positioned.fill(child: compact ? phonePage() : full()),
      ],
    );
  }
}

/// Clips the scrolled grid's foot but lets the cursor's letter out on top.
class _Below extends CustomClipper<Rect> {
  const _Below();
  @override
  Rect getClip(Size size) => Rect.fromLTRB(-10, -10, size.width + 10, size.height);
  @override
  bool shouldReclip(_Below old) => false;
}

extension on UiTheme {
  /// Some accents (abadox's blood red) are too dark for text and cursors.
  Color get accentBright => accent.computeLuminance() > 0.25
      ? accent
      : Color.lerp(accent, Colors.white, 0.4)!;
}

/// A sprite at its own aspect, as large as its box allows.
class _FitPainter extends CustomPainter {
  final Sprite sprite;
  _FitPainter(this.sprite);

  @override
  void paint(Canvas canvas, Size size) {
    final src = Rect.fromLTWH(
      sprite.srcPosition.x,
      sprite.srcPosition.y,
      sprite.srcSize.x,
      sprite.srcSize.y,
    );
    final k = math.min(size.width / src.width, size.height / src.height);
    canvas.drawImageRect(
      sprite.image,
      src,
      Rect.fromCenter(
        center: size.center(Offset.zero),
        width: src.width * k,
        height: src.height * k,
      ),
      Paint()..filterQuality = FilterQuality.medium,
    );
  }

  @override
  bool shouldRepaint(_FitPainter old) => old.sprite != sprite;
}
