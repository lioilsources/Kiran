import 'package:flutter/material.dart';

import '../../entities/vessel.dart';
import '../../l10n/l10n.dart';
import '../../systems/dev_type.dart';
import '../../systems/dps_preview.dart';
import '../../systems/ship_preview.dart';
import '../format.dart';
import 'cc_style.dart';
import 'weapon_look.dart';

/// HP / SH / GEN / PWR, DPS, and what comes next: a warning for guns the
/// generator cannot feed, else the next weapon to unlock.
class StatsPanel extends StatelessWidget {
  final Vessel v;
  final CcStyle s;

  /// What the action or mod under the cursor would change.
  final ShipDelta? delta;
  const StatsPanel({super.key, required this.v, required this.s, this.delta});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = s.theme;
    final load = v.generatorLoad;
    final d = delta;
    final gap = SizedBox(height: s.compact ? 2 : 6);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        s.heading(l.sectionStats),
        gap,
        _bar(l.hudHp, '${v.hp}/${v.hpMax}', v.hp / v.hpMax, t.danger, d?.hp),
        gap,
        _bar(
          l.hudShield,
          '${v.shield.round()}/${v.shieldMax.round()}',
          v.shield / v.shieldMax,
          s.accent,
          d?.shield,
        ),
        gap,
        _bar(
          l.hudGen,
          '${v.genValue.round()}/${v.genMax.round()}',
          v.genValue / v.genMax,
          t.upgrade,
          d?.gen,
        ),
        gap,
        // Above 100 % the guns outdraw the generator and fire slower.
        _bar(
          l.power,
          '${load.round()} %',
          load / 100,
          load > 100 ? t.danger : (load > 70 ? t.upgrade : t.success),
          d?.load,
          lessIsBetter: true,
        ),
        SizedBox(height: s.compact ? 2 : 8),
        Row(
          children: [
            Flexible(
              child: s.txt(
                '${l.dps} ${fmtNum(DpsPreview.powered(v))}',
                size: CcStyle.title,
                bold: true,
              ),
            ),
            const SizedBox(width: 8),
            if ((d?.dps ?? 0) != 0) _change(d!.dps, size: CcStyle.title),
          ],
        ),
        if (!s.compact) const SizedBox(height: 4),
        ..._foot(l),
      ],
    );
  }

  List<Widget> _foot(AppLocalizations l) {
    final starved = [
      for (final d in v.devices)
        if (d.slot != WeaponSlot.generator && !v.canPower(d))
          if (DevType.byName(d.name) case final t?) WeaponLook.nameOf(t, l),
    ];
    if (starved.isNotEmpty) {
      return [
        s.txt(
          l.weaponOff(starved.join(', ')),
          color: s.theme.danger,
          bold: true,
          lines: 2,
        ),
      ];
    }
    // The phone has room for the warning only.
    if (s.compact) return const [];
    final tier = v.nextWeaponLevel;
    if (tier >= Vessel.wepLevScores.length ||
        tier + 1 >= DevType.frontWeapons.length) {
      return const [];
    }
    final families = {
      WeaponLook.nameOf(DevType.frontWeapons[tier + 1], l),
      WeaponLook.nameOf(DevType.sideWeapons[tier + 1], l),
    };
    return [
      s.txt('${l.nextWeapon} ${families.join(' / ')}', color: s.theme.upgrade),
      s.txt(
        l.pointsValue(
          '${fmtNum(v.score)} / ${shortNum(Vessel.wepLevScores[tier])}',
        ),
        color: Colors.white70,
      ),
    ];
  }

  Widget _change(
    int by, {
    bool lessIsBetter = false,
    double size = CcStyle.text,
  }) => s.txt(
    '${by > 0 ? '+' : ''}${shortNum(by)}',
    color: (by > 0) == lessIsBetter ? s.theme.danger : s.theme.success,
    size: size,
    bold: true,
    align: TextAlign.end,
  );

  Widget _bar(
    String name,
    String value,
    double k,
    Color c,
    int? by, {
    bool lessIsBetter = false,
  }) => Row(
    children: [
      SizedBox(width: 44, child: s.txt(name, color: c, bold: true)),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: k.isFinite ? k.clamp(0.0, 1.0) : 0,
            minHeight: s.compact ? 9 : 12,
            color: c,
            backgroundColor: Colors.black54,
          ),
        ),
      ),
      SizedBox(width: 80, child: s.txt(value, align: TextAlign.end)),
      // On every row at once, so the bars stay comparable.
      if (delta != null)
        SizedBox(
          width: 50,
          child: (by ?? 0) == 0
              ? null
              : _change(by!, lessIsBetter: lessIsBetter),
        ),
    ],
  );
}
