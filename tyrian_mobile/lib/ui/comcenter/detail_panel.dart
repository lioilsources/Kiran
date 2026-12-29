import 'package:flutter/material.dart';

import '../../entities/vessel.dart';
import '../../game/game_config.dart' as config;
import '../../l10n/l10n.dart';
import '../../services/asset_library.dart';
import '../../services/skin_registry.dart';
import '../../services/skin_store_service.dart';
import '../../systems/dev_type.dart';
import '../../systems/device.dart';
import '../../systems/dps_preview.dart';
import '../../systems/mods/hull_spec.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mod_spec.dart';
import '../format.dart';
import '../mod_text.dart';
import '../skin_painter.dart';
import 'cc_style.dart';
import 'hangar_controller.dart';
import 'loadout_panel.dart' show DeltaText, LoadoutHost;
import 'rack_text.dart';
import 'weapon_look.dart';

/// The thing the player last pointed at.
sealed class CcDetail {
  const CcDetail();
}

/// A loadout row; [type] is the chip, null for the generator or a bare slot.
class GunDetail extends CcDetail {
  final WeaponSlot slot;
  final DevType? type;
  const GunDetail(this.slot, [this.type]);
}

/// The hull or the shield, sold beside the generator.
class PartDetail extends CcDetail {
  final Defence part;
  const PartDetail(this.part);
}

/// The selected socket or ship and what the vault's cursor stands on.
class HangarDetail extends CcDetail {
  const HangarDetail();
}

/// The skin's card under the cursor.
class SkinDetail extends CcDetail {
  final SkinInfo skin;
  const SkinDetail(this.skin);
}

/// The launch button: [title], then what is about to be flown.
class LaunchDetail extends CcDetail {
  final String title;
  final List<String> lines;
  const LaunchDetail(this.title, this.lines);
}

/// The description beside the ship, with the actions a mouse needs under it.
class DetailPanel extends StatelessWidget {
  final CcDetail detail;
  final LoadoutHost host;
  final HangarController c;
  final CcStyle s;
  final void Function(ModInstance, RackKind) onFit;
  final ValueChanged<HullSpec> onFly;

  /// A pad drives the hangar: name the buttons.
  final bool pad;

  const DetailPanel({
    super.key,
    required this.detail,
    required this.host,
    required this.c,
    required this.s,
    required this.onFit,
    required this.onFly,
    required this.pad,
  });

  Vessel get v => host.vessel;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final (text, actions) = switch (detail) {
      GunDetail(slot: WeaponSlot.generator) => (_generator(l), <Widget>[]),
      GunDetail(:final slot, :final type) => (_gun(l, slot, type), <Widget>[]),
      PartDetail(:final part) => (_part(l, part), <Widget>[]),
      HangarDetail() => _hangar(l),
      SkinDetail(:final skin) => (_skin(l, skin), <Widget>[]),
      LaunchDetail(:final title, :final lines) => (
        [
          s.txt(
            title,
            size: CcStyle.title,
            bold: true,
            color: s.accent,
            lines: 2,
          ),
          for (final x in lines) s.txt(x, lines: 2),
        ],
        <Widget>[],
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: text,
            ),
          ),
        ),
        if (actions.isNotEmpty)
          SizedBox(
            height: s.compact ? 40 : 50,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, a) in actions.indexed) ...[
                  if (i > 0) const SizedBox(width: 5),
                  Expanded(child: a),
                ],
              ],
            ),
          ),
      ],
    );
  }

  List<Widget> _skin(AppLocalizations l, SkinInfo k) {
    final store = SkinStoreService.instance;
    final active = k.id == AssetLibrary.instance.skinId;
    return [
      s.txt(k.name, size: CcStyle.title, bold: true, color: s.accent, lines: 2),
      if (store.isUnlocked(k.id))
        s.txt(
          active ? l.skinActive : l.skinOwned,
          color: active ? s.theme.success : Colors.white,
        )
      else
        s.txt([l.buy, ?store.priceFor(k.id)].join(' '), color: s.theme.upgrade),
    ];
  }

  (List<Widget>, List<Widget>) _hangar(AppLocalizations l) {
    final r = c.spot?.rack;
    final socket = r == null ? const <Widget>[] : _rack(l, r);
    return switch (c.current) {
      HullItem(:final hull) => (_hull(l, hull), _hullActions(l, hull)),
      ModItem(:final mod) => (
        [
          ..._mod(l, mod, r),
          if (socket.isNotEmpty) const SizedBox(height: 10),
          ...socket,
        ],
        _modActions(l, mod),
      ),
      ForgeItem() => (
        [
          s.txt(
            '${l.modForge} ${c.forgeSet.length}/3',
            size: CcStyle.title,
            bold: true,
            color: s.theme.upgrade,
          ),
          s.txt(l.forgeHint, lines: 3, color: Colors.white70),
          for (final i in c.forgeSet)
            s.txt(i.spec!.name, color: ModText.colorOf(i.spec!)),
          const SizedBox(height: 10),
          ...socket,
        ],
        const [],
      ),
    };
  }

  List<Widget> _hull(AppLocalizations l, HullSpec h) => [
    s.txt(h.name, size: CcStyle.title, bold: true, color: s.accent),
    s.txt(ModText.perk(h.perk, l), lines: 3),
    if (!c.isUnlocked(h))
      s.txt(ModText.hullUnlock(h.id, l), lines: 3, color: s.theme.danger),
    const SizedBox(height: 4),
    // The wide layout says these beside the ship.
    if (s.compact) ...[
      s.txt('${l.hudHp} ×${h.hpMul}  ${l.hudShield} ×${h.shieldMul}'),
      s.txt('${l.hudGen} ×${h.genMaxMul}  ${l.statAgility} ×${h.agility}'),
      s.txt('${l.statHitbox} ×${h.hitbox}'),
    ],
    for (final r in RackKind.values)
      s.txt('${rackLabel(r, l).toUpperCase()} ${h.socketsFor(r)}'),
  ];

  List<Widget> _hullActions(AppLocalizations l, HullSpec h) => [
    if (h.id != v.hull.id)
      s.action(
        l.modFit,
        color: s.theme.success,
        onTap: c.isUnlocked(h) ? () => onFly(h) : null,
        padKey: pad && c.isUnlocked(h) ? 'A' : null,
      ),
  ];

  List<Widget> _generator(AppLocalizations l) {
    final d = v.getDevice(WeaponSlot.generator);
    if (d == null) return [s.txt('—')];
    final load = v.generatorLoad;
    return [
      s.txt(d.name, size: CcStyle.title, bold: true, color: s.theme.upgrade),
      _level(l, d),
      s.txt(
        '${l.hudGen} ${v.genMax.round()}  +${(v.genPower * config.originalFps).round()}/s',
      ),
      s.txt(
        '${l.power} ${load.round()} %${load > 100 ? ' · ${l.overload}' : ''}',
        color: load > 100 ? s.theme.danger : Colors.white,
      ),
      if (d.level < Device.maxLevel) ..._price(l, d.price),
    ];
  }

  List<Widget> _part(AppLocalizations l, Defence part) {
    final hull = part == Defence.hull;
    final c = hull ? s.theme.danger : s.accent;
    final max = v.defenceAtMax(part);
    const step = config.defenceStep;
    String next(num now, num then, [String unit = '']) =>
        max ? '$now$unit' : '$now → $then$unit';
    final regen = v.shieldRegen * config.originalFps;
    return [
      s.txt(
        hull ? l.rackHull : l.slotShield,
        size: CcStyle.title,
        bold: true,
        color: c,
      ),
      s.txt('${l.levelShort(v.defence[part]!)} / ${Device.maxLevel}'),
      if (hull)
        s.txt('${l.hudHp} ${next(v.hpMax, (v.hpMax * step).round())}')
      else ...[
        s.txt(
          '${l.hudShield} '
          '${next(v.shieldMax.round(), (v.shieldMax * step).round())}',
        ),
        s.txt(
          '+${next(num.parse(regen.toStringAsFixed(1)), num.parse((regen * step).toStringAsFixed(1)), '/s')}',
        ),
      ],
      if (!max) ..._price(l, v.defencePrice(part)),
    ];
  }

  Widget _level(AppLocalizations l, Device d) =>
      s.txt('${l.levelShort(d.level)} / ${Device.maxLevel}');

  /// The price, and how much of it is missing.
  List<Widget> _price(AppLocalizations l, int price) {
    final icon = AssetLibrary.instance.getIcon('icon_credit');
    return [
      Row(
        children: [
          if (icon != null) ...[
            SizedBox.square(
              dimension: 16,
              child: CustomPaint(painter: SpritePainter(icon)),
            ),
            const SizedBox(width: 5),
          ],
          Flexible(
            child: s.txt(
              fmtNum(price),
              color: v.credit >= price ? s.theme.upgrade : s.theme.danger,
            ),
          ),
        ],
      ),
      if (v.credit < price)
        s.txt(
          l.missingCredits(fmtNum(price - v.credit)),
          color: s.theme.danger,
          lines: 2,
        ),
    ];
  }

  List<Widget> _gun(AppLocalizations l, WeaponSlot slot, DevType? chip) {
    final fitted = v.getDevice(slot);
    final type = chip ?? (fitted == null ? null : DevType.byName(fitted.name));
    if (type == null) return [s.txt('—')];
    final here = fitted?.name == type.name ? fitted : null;
    final stored = v.hangarEntry(type.name, slot);
    final d = here ?? stored ?? Device.fromType(type, slot);
    final index = host.catalogue(slot).indexWhere((t) => t.name == type.name);
    final open = index >= 0 && host.unlocked(index);
    final preview = DpsPreview(v);
    String hit(Device d) {
      final b = preview.breakdown(d);
      return '${fmtNum(b.damage)} × ${b.rate.toStringAsFixed(1)}/s'
          ' = ${fmtNum(b.damage * b.rate)}';
    }

    final rack = slot == WeaponSlot.frontGun ? RackKind.front : RackKind.side;
    final mods = [
      for (final i in v.racks[rack]!.fitted)
        if (i.spec case final m?) m,
    ];
    return [
      s.txt(
        type.name,
        size: CcStyle.title,
        bold: true,
        color: WeaponLook.colorOf(type) ?? s.accent,
        lines: 2,
      ),
      if (!open)
        s.txt(
          l.unlocksAt(fmtNum(host.unlockScore(index))),
          color: s.theme.danger,
          lines: 2,
        )
      else if (here != null || stored != null)
        _level(l, d),
      const SizedBox(height: 4),
      s.txt(hit(d)),
      s.txt(
        '${l.power} ${d.pwrNeed.round()} / ${v.genMax.round()}',
        color: v.canPower(d) ? Colors.white : s.theme.danger,
      ),
      if (!v.canPower(d))
        s.txt(
          l.weaponOff(WeaponLook.nameOf(type, l)),
          color: s.theme.danger,
          bold: true,
          lines: 2,
        ),
      if (open) ...[
        const SizedBox(height: 4),
        if (here != null && here.level < Device.maxLevel) ...[
          s.txt(
            '${l.levelShort(here.level + 1)}  '
            '${hit(DpsPreview.nextLevel(here))}',
            color: s.theme.success,
          ),
          ..._price(l, here.price),
        ] else if (here == null && stored == null)
          ..._price(l, type.price),
        if (preview.chip(slot, type, fitted: here, hangar: stored)
            case final delta?)
          Row(
            children: [
              s.txt('${l.dps} '),
              Flexible(child: DeltaText(delta, s: s)),
            ],
          ),
        if (here != null)
          s.txt('${l.sell} +${fmtNum(here.price)}', color: Colors.white70),
      ],
      if (mods.isNotEmpty) ...[
        const SizedBox(height: 4),
        for (final m in mods)
          s.txt(
            m.name,
            color: m.worksWith(WeaponLook.familyOf(type))
                ? ModText.colorOf(m)
                : Colors.white38,
          ),
      ],
    ];
  }

  List<Widget> _mod(AppLocalizations l, ModInstance i, RackKind? r) {
    final spec = i.spec!;
    final color = ModText.colorOf(spec);
    final rarity = ModText.rarity(spec.rarity, l);
    return [
      s.txt(spec.name, size: CcStyle.title, bold: true, color: color),
      s.txt(spec.curse ? '$rarity · ${l.curse}' : rarity, color: color),
      const SizedBox(height: 4),
      for (final x in ModText.effectLines(spec.effects, l))
        s.txt('· $x', lines: 2),
      if (spec.families case final f?)
        s.txt(
          l.modNeeds(ModText.families(f)),
          color: r == null || c.worksHere(i, r)
              ? s.theme.upgrade
              : s.theme.danger,
          lines: 3,
        ),
      if (r != null)
        if (c.refusal(i, r) case final why?)
          s.txt(refusalText(why, l), color: s.theme.danger, lines: 2),
    ];
  }

  List<Widget> _modActions(AppLocalizations l, ModInstance i) => [
    for (final r in RackKind.values)
      if (i.spec!.fitsRack(r) && (c.spot?.rack ?? r) == r)
        s.action(
          l.modFit,
          sub: rackLabel(r, l).toUpperCase(),
          color: s.theme.success,
          onTap: c.refusal(i, r) == null ? () => onFit(i, r) : null,
          padKey: pad && c.refusal(i, r) == null ? 'A' : null,
        ),
    s.action(
      l.modForge,
      sub: '${c.forgeSet.length}/3',
      color: s.theme.upgrade,
      onTap: () => c.markForForge(i),
      padKey: pad ? 'Y' : null,
    ),
  ];

  List<Widget> _rack(AppLocalizations l, RackKind r) {
    final rack = v.racks[r]!;
    return [
      s.heading(
        '${rackLabel(r, l).toUpperCase()} '
        '${rack.fitted.length}/${rack.sockets}',
      ),
      const SizedBox(height: 4),
      for (final i in rack.fitted) ...[
        Row(
          children: [
            Expanded(
              child: s.txt(
                i.spec!.name,
                size: CcStyle.label,
                bold: true,
                color: ModText.colorOf(i.spec!),
              ),
            ),
            SizedBox(
              width: 110,
              height: s.compact ? 30 : 34,
              child: s.action(
                l.modUnfit,
                color: s.theme.danger,
                onTap: () => c.unfit(i),
                padKey: pad && c.inSpot == i ? 'X' : null,
              ),
            ),
          ],
        ),
        for (final x in ModText.effectLines(i.spec!.effects, l))
          s.txt('· $x', lines: 2),
        const SizedBox(height: 6),
      ],
      if (!rack.isFull)
        s.txt(
          '${l.sectionVault} ${c.vaultFor(r).length}',
          color: s.theme.upgrade,
        ),
    ];
  }
}
