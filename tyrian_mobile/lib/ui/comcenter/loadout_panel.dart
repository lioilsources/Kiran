import 'package:flutter/material.dart';

import '../../entities/vessel.dart';
import '../../l10n/l10n.dart';
import '../../services/asset_library.dart';
import '../../systems/dev_type.dart';
import '../../systems/device.dart';
import '../../systems/dps_preview.dart';
import '../format.dart';
import '../skin_painter.dart';
import 'cc_style.dart';
import 'shake.dart';
import 'weapon_icon.dart';
import 'weapon_look.dart';

/// What can be done with the weapon a row points at.
enum CcAction { fit, buy, upgrade, sell }

/// What the LOADOUT rows ask of the ComCenter: the catalogue, the selection
/// and the purchases. The rules live in one place, whichever layout shows
/// them.
abstract interface class LoadoutHost {
  Vessel get vessel;
  List<DevType> catalogue(WeaponSlot slot);
  bool unlocked(int index);
  int unlockScore(int index);

  /// The weapon [slot]'s buttons act on: under the cursor in its row, else
  /// the one picked or fitted.
  DevType? target(WeaponSlot slot);
  List<CcAction> actionsFor(WeaponSlot slot);
  void runAction(WeaponSlot slot, CcAction action);
  void tapChip(WeaponSlot slot, int index);

  bool rowFocused(WeaponSlot slot);
  bool chipFocused(WeaponSlot slot, DevType type);
  bool actionFocused(WeaponSlot slot, CcAction action);

  /// 0 to 1 while the button that sells [slot]'s weapon is held.
  double sellProgress(WeaponSlot slot);

  /// How often [action] was refused for want of credits; growing shakes it.
  int refusals(WeaponSlot slot, CcAction action);

  /// The cursor is in [slot]'s row and a pad holds it: name the buttons.
  bool padRow(WeaponSlot slot);
}

/// FRONT / LEFT / RIGHT / GEN as four rows of chips and actions.
class LoadoutPanel extends StatelessWidget {
  final LoadoutHost host;
  final CcStyle s;
  final double labelWidth, actionWidth;

  /// The weapons' sprites on the chips; off where the numbers need the room.
  final bool icons;

  const LoadoutPanel({
    super.key,
    required this.host,
    required this.s,
    required this.labelWidth,
    required this.actionWidth,
    required this.icons,
  });

  static const _gap = 4.0;

  Vessel get v => host.vessel;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        _gun(l, l.slotFront, WeaponSlot.frontGun),
        const SizedBox(height: _gap),
        _gun(l, l.slotLeft, WeaponSlot.leftGun),
        const SizedBox(height: _gap),
        _gun(l, l.slotRight, WeaponSlot.rightGun),
        const SizedBox(height: _gap),
        _generator(l),
      ],
    );
  }

  Widget _row(String label, List<Widget> cells, List<Widget> actions) =>
      Expanded(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: labelWidth,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: s.txt(
                  label.toUpperCase(),
                  size: CcStyle.label,
                  bold: true,
                  color: Colors.white70,
                ),
              ),
            ),
            for (final c in cells)
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: _gap),
                  child: c,
                ),
              ),
            const SizedBox(width: _gap),
            // Room for two buttons always: BUY in place of UPG + SELL must
            // not move the chips.
            SizedBox(
              width: actionWidth * 2 + _gap,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, a) in actions.indexed) ...[
                    if (i > 0) const SizedBox(width: _gap),
                    SizedBox(width: actionWidth, child: a),
                  ],
                ],
              ),
            ),
          ],
        ),
      );

  Widget _gun(AppLocalizations l, String label, WeaponSlot slot) {
    final cat = host.catalogue(slot);
    return _row(label, [
      for (var i = 0; i < cat.length; i++) _chip(l, slot, i, cat[i]),
    ], _actions(l, slot));
  }

  List<Widget> _actions(AppLocalizations l, WeaponSlot slot) => [
    for (final a in host.actionsFor(slot)) _action(l, slot, a),
  ];

  Widget _action(AppLocalizations l, WeaponSlot slot, CcAction a) {
    final t = s.theme;
    final d = v.getDevice(slot);
    final atMax = d != null && d.level >= Device.maxLevel;
    final (String label, int? price, Color color) = switch (a) {
      CcAction.fit => (l.modFit, null, s.accent),
      CcAction.buy => (
        l.buy,
        host.target(slot)!.price,
        v.credit >= host.target(slot)!.price ? t.success : t.danger,
      ),
      CcAction.upgrade =>
        atMax
            ? (l.max, null, t.upgrade)
            : (l.upgradeShort, d!.price, t.upgrade),
      CcAction.sell => (l.sell, d!.price, t.danger),
    };
    final can = switch (a) {
      CcAction.fit || CcAction.sell => true,
      CcAction.upgrade => !atMax && v.credit >= price!,
      CcAction.buy => v.credit >= price!,
    };
    final focused = host.actionFocused(slot, a);
    final pad = host.padRow(slot);
    return Shake(
      count: host.refusals(slot, a),
      child: s.cursor(
        s.action(
          label,
          sub: price == null ? null : fmtNum(price),
          color: color,
          onTap: atMax && a == CcAction.upgrade
              ? null
              : () => host.runAction(slot, a),
          enabled: can,
          padKey: !pad
              ? null
              : a == CcAction.sell
              ? 'X'
              : focused && can
              ? 'A'
              : null,
          progress: a == CcAction.sell ? host.sellProgress(slot) : 0,
        ),
        right: focused,
        letter: pad,
      ),
    );
  }

  Widget _chip(AppLocalizations l, WeaponSlot slot, int i, DevType type) {
    final here = v.getDevice(slot);
    final fitted = here?.name == type.name ? here : null;
    final hangar = v.hangarEntry(type.name, slot);
    final owned = fitted ?? hangar;
    final unlocked = host.unlocked(i);
    final pending = owned == null && host.target(slot)?.name == type.name;
    final starved = fitted != null && !v.canPower(fitted);
    final c = WeaponLook.colorOf(type) ?? s.theme.accent;
    final delta = unlocked
        ? DpsPreview(v).chip(slot, type, fitted: fitted, hangar: hangar)
        : null;

    final (sub, subColor) = !unlocked
        ? (l.pointsValue(shortNum(host.unlockScore(i))), Colors.white60)
        : owned != null
        ? (l.levelShort(owned.level), Colors.white)
        : (
            shortNum(type.price),
            v.credit >= type.price ? s.theme.upgrade : s.theme.danger,
          );

    final frame = starved
        ? s.theme.danger
        : fitted != null
        ? c
        : pending
        ? s.theme.upgrade
        : hangar != null
        ? c.withAlpha(150)
        : Colors.white24;

    final icon = WeaponIcon(
      id: WeaponLook.familyOf(type)?.name,
      fallback: type.imgName,
      color: c,
      size: s.compact ? 30 : 40,
    );
    final held = fitted == null ? 0.0 : host.sellProgress(slot);
    return s.cursor(
      left: host.chipFocused(slot, type),
      letter: host.padRow(slot),
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => host.tapChip(slot, i),
        child: Opacity(
          opacity: unlocked ? 1 : 0.45,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            alignment: Alignment.center,
            decoration: s.frame(
              frame,
              fill: fitted != null ? c.withAlpha(55) : s.theme.surfaceMid,
              width: starved || fitted != null || pending ? 2 : 1,
            ),
            foregroundDecoration: held == 0
                ? null
                : s.holdFill(s.theme.danger, held),
            child: Row(
              children: [
                if (!unlocked && !s.compact) ...[
                  const Icon(Icons.lock, size: 18, color: Colors.white70),
                  const SizedBox(width: 4),
                ] else if (unlocked && icons && icon.drawable) ...[
                  icon,
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // The phone's cell is too narrow for a lock beside it.
                      if (!unlocked && s.compact)
                        const Icon(Icons.lock, size: 13, color: Colors.white70),
                      s.txt(WeaponLook.nameOf(type, l), color: c, bold: true),
                      Text.rich(
                        TextSpan(
                          text: sub,
                          children: [
                            if (delta != null)
                              TextSpan(
                                text: ' ${DeltaText.label(delta)}',
                                style: TextStyle(
                                  color: DeltaText.colorOf(delta, s),
                                ),
                              ),
                          ],
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: s.style(color: subColor),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _generator(AppLocalizations l) {
    final gen = v.getDevice(WeaponSlot.generator);
    final icon = AssetLibrary.instance.getIcon('icon_gen');
    final c = s.theme.upgrade;
    return _row(l.slotGen, [
      s.cursor(
        left: host.rowFocused(WeaponSlot.generator),
        letter: host.padRow(WeaponSlot.generator),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: s.frame(c.withAlpha(150), fill: c.withAlpha(35)),
          child: Row(
            children: [
              if (AssetLibrary.instance.weaponIcon('gen') != null) ...[
                WeaponIcon(
                  id: 'gen',
                  fallback: null,
                  color: c,
                  size: s.compact ? 30 : 40,
                ),
                const SizedBox(width: 8),
              ] else if (icon != null) ...[
                SizedBox.square(
                  dimension: 24,
                  child: CustomPaint(painter: SpritePainter(icon)),
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: s.txt(
                  gen == null
                      ? '—'
                      : '${gen.name} ${l.levelShort(gen.level)} · '
                            '${v.genMax.round()}',
                  bold: true,
                ),
              ),
            ],
          ),
        ),
      ),
    ], _actions(l, WeaponSlot.generator));
  }
}

/// `+48` green, `-12` red; red whatever the sign when the generator could
/// not power the gun.
class DeltaText extends StatelessWidget {
  final ChipDelta delta;
  final CcStyle s;
  const DeltaText(this.delta, {super.key, required this.s});

  static String label(ChipDelta d) =>
      d.value > 0 ? '+${shortNum(d.value)}' : shortNum(d.value);

  static Color colorOf(ChipDelta d, CcStyle s) => !d.powered || d.value < 0
      ? s.theme.danger
      : d.value > 0
      ? s.theme.success
      : Colors.white38;

  @override
  Widget build(BuildContext context) =>
      s.txt(label(delta), color: colorOf(delta, s));
}
