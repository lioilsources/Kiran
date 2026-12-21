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
import 'weapon_look.dart';

/// What the LOADOUT rows ask of the ComCenter: the catalogue, the selection
/// and the purchases. The rules live in one place, whichever layout shows
/// them.
abstract interface class LoadoutHost {
  Vessel get vessel;
  List<DevType> catalogue(WeaponSlot slot);
  bool unlocked(int index);
  int unlockScore(int index);

  /// The unowned weapon the player is looking at in [slot], if any.
  DevType? pending(WeaponSlot slot);

  void tapChip(WeaponSlot slot, int index);

  /// BUY the pending weapon, else upgrade the fitted one.
  void activateAction(WeaponSlot slot);
  void sellSlot(WeaponSlot slot);

  bool chipFocused(WeaponSlot slot, DevType type);
  bool actionFocused(WeaponSlot slot);
  bool sellFocused(WeaponSlot slot);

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
    final fitted = v.getDevice(slot);
    final pending = host.pending(slot);
    final pad = host.padRow(slot);
    return _row(
      label,
      [for (var i = 0; i < cat.length; i++) _chip(l, slot, i, cat[i])],
      [
        if (pending != null)
          s.action(
            l.buy,
            sub: fmtNum(pending.price),
            color: v.credit >= pending.price
                ? s.theme.success
                : s.theme.danger,
            onTap: v.credit >= pending.price
                ? () => host.activateAction(slot)
                : null,
            focused: host.actionFocused(slot),
            padKey: pad ? 'A' : null,
          )
        else if (fitted != null) ...[
          _upgrade(l, slot, fitted, pad),
          s.action(
            l.sell,
            sub: fmtNum(fitted.price),
            color: s.theme.danger,
            onTap: () => host.sellSlot(slot),
            focused: host.sellFocused(slot),
            padKey: pad ? 'X' : null,
          ),
        ],
      ],
    );
  }

  Widget _upgrade(AppLocalizations l, WeaponSlot slot, Device d, bool pad) {
    final atMax = d.level >= Device.maxLevel;
    return s.action(
      atMax ? l.max : l.upgradeShort,
      sub: atMax ? null : fmtNum(d.price),
      color: s.theme.upgrade,
      onTap: atMax || v.credit < d.price
          ? null
          : () => host.activateAction(slot),
      focused: host.actionFocused(slot),
      padKey: pad && !atMax ? 'A' : null,
    );
  }

  Widget _chip(AppLocalizations l, WeaponSlot slot, int i, DevType type) {
    final here = v.getDevice(slot);
    final fitted = here?.name == type.name ? here : null;
    final hangar = v.hangarEntry(type.name, slot);
    final owned = fitted ?? hangar;
    final unlocked = host.unlocked(i);
    final pending = host.pending(slot)?.name == type.name;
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

    final sprite = AssetLibrary.instance.getSprite(type.imgName);
    return GestureDetector(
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
            focused: host.chipFocused(slot, type),
          ),
          child: Row(
            children: [
              if (!unlocked) ...[
                const Icon(Icons.lock, size: 18, color: Colors.white70),
                const SizedBox(width: 4),
              ] else if (icons && sprite != null) ...[
                SizedBox.square(
                  dimension: 18,
                  child: CustomPaint(painter: SpritePainter(sprite, fit: true)),
                ),
                const SizedBox(width: 4),
              ],
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
    );
  }

  Widget _generator(AppLocalizations l) {
    final gen = v.getDevice(WeaponSlot.generator);
    final icon = AssetLibrary.instance.getIcon('icon_gen');
    final c = s.theme.upgrade;
    return _row(
      l.slotGen,
      [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: s.frame(c.withAlpha(150), fill: c.withAlpha(35)),
          child: Row(
            children: [
              if (icon != null) ...[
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
      ],
      [
        if (gen != null)
          _upgrade(
            l,
            WeaponSlot.generator,
            gen,
            host.padRow(WeaponSlot.generator),
          ),
      ],
    );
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

  static Color colorOf(ChipDelta d, CcStyle s) =>
      !d.powered || d.value < 0
      ? s.theme.danger
      : d.value > 0
      ? s.theme.success
      : Colors.white38;

  @override
  Widget build(BuildContext context) =>
      s.txt(label(delta), color: colorOf(delta, s));
}
