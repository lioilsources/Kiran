import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';

import '../entities/vessel.dart';
import '../l10n/l10n.dart';
import '../services/asset_library.dart';
import '../systems/mods/hull_spec.dart';
import '../systems/mods/mod_rack.dart';
import '../systems/mods/mod_spec.dart';
import '../systems/mods/mods_state.dart';
import 'comcenter/hangar_controller.dart';
import 'comcenter/rack_text.dart';
import 'mod_text.dart';
import 'ui_theme.dart';

/// The ComCenter's HANGAR and VAULT (Prompts/27 §6): the hull picker with the
/// ship drawn large, the four racks as rows of sockets, and the vault of
/// unfitted mods below with the forge.
///
/// Tap-first. A filled socket unfits on tap; an empty one filters the vault
/// to mods that fit it. A vault chip opens its card with a FIT button per
/// rack it can go in; long-press marks it for the forge.
class HangarPanel extends StatefulWidget {
  /// The rules and the selection; owned by the ComCenter.
  final HangarController controller;
  final UiTheme theme;
  final double Function(double) fs;
  final void Function(String) toast;

  /// The ComCenter's section header, for the VAULT heading between the two.
  final Widget Function(String) sectionHeader;

  const HangarPanel({
    required this.sectionHeader,
    super.key,
    required this.controller,
    required this.theme,
    required this.fs,
    required this.toast,
  });

  @override
  State<HangarPanel> createState() => HangarPanelState();
}

class HangarPanelState extends State<HangarPanel> {
  HangarController get c => widget.controller;
  Vessel get v => c.vessel;
  UiTheme get t => widget.theme;
  AppLocalizations get _l => context.l10n;

  @override
  void initState() {
    super.initState();
    c.addListener(_rebuild);
  }

  @override
  void dispose() {
    c.removeListener(_rebuild);
    super.dispose();
  }

  void _rebuild() => setState(() {});

  void _browseHull(int delta) {
    final spilled = c.browseHull(delta);
    if (spilled > 0) widget.toast(_l.modsSpilled(spilled));
  }

  void _fit(ModInstance i, RackKind r) {
    final why = c.fit(i, r);
    if (why != null) widget.toast(refusalText(why, _l));
  }

  void _forge() {
    final made = c.forge();
    if (made != null) widget.toast('+ ${made.spec?.name ?? ''}');
  }

  TextStyle _text(Color c, double size, {bool bold = false}) => t.styled(
    TextStyle(
      color: c,
      fontSize: widget.fs(size),
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _hullPicker(),
              const SizedBox(height: 6),
              for (final r in RackKind.values) _rackRow(r),
            ],
          ),
        ),
        widget.sectionHeader(_l.sectionVault),
        _VaultSection(state: this),
      ],
    );
  }

  Widget _hullPicker() {
    final h = c.browsed;
    final unlocked = c.isUnlocked(h);
    final flying = h.id == v.hull.id;
    return Row(
      children: [
        _arrow(Icons.chevron_left, () => _browseHull(-1)),
        Expanded(
          child: Column(
            children: [
              SizedBox(
                height: 92,
                child: Opacity(
                  opacity: unlocked ? 1 : 0.35,
                  child: CustomPaint(
                    size: const Size(double.infinity, 92),
                    painter: HullPainter(h),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (!unlocked)
                    const Padding(
                      padding: EdgeInsetsDirectional.only(end: 4),
                      child: Icon(Icons.lock, size: 12, color: Colors.white54),
                    ),
                  Text(
                    h.name,
                    style: _text(
                      flying ? t.accent : Colors.white,
                      11,
                      bold: true,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                unlocked
                    ? ModText.perk(h.perk, _l)
                    : ModText.hullUnlock(h.id, _l),
                textAlign: TextAlign.center,
                style: _text(unlocked ? Colors.white70 : t.danger, 8),
              ),
              const SizedBox(height: 2),
              Text(
                '${_l.hudHp} ×${h.hpMul}  ${_l.hudShield} ×${h.shieldMul}  '
                '${_l.hudGen} ×${h.genMaxMul}  ${_l.statAgility} ×${h.agility}  '
                '${_l.statHitbox} ×${h.hitbox}',
                textAlign: TextAlign.center,
                style: _text(Colors.white54, 7),
              ),
            ],
          ),
        ),
        _arrow(Icons.chevron_right, () => _browseHull(1)),
      ],
    );
  }

  Widget _arrow(IconData icon, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 40,
      height: 92,
      alignment: Alignment.center,
      child: Icon(icon, color: t.accent, size: 28),
    ),
  );

  Widget _rackRow(RackKind r) {
    final rack = v.racks[r]!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                rackLabel(r, _l).toUpperCase(),
                maxLines: 1,
                style: _text(Colors.white70, 10, bold: true),
              ),
            ),
          ),
          if (rack.sockets == 0)
            Text('—', style: _text(Colors.white30, 10))
          else
            for (var s = 0; s < rack.sockets; s++)
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.only(end: 3),
                  child: s < rack.fitted.length
                      ? _modChip(
                          rack.fitted[s],
                          onTap: () => c.unfit(rack.fitted[s]),
                          inactive: !c.worksHere(rack.fitted[s], r),
                        )
                      : _emptySocket(r),
                ),
              ),
        ],
      ),
    );
  }

  Widget _emptySocket(RackKind r) {
    final selected = c.filter == r;
    return GestureDetector(
      onTap: () => c.filter = selected ? null : r,
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: t.surfaceDark.withAlpha(150),
          border: Border.all(
            color: selected ? t.accent : Colors.white24,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(t.cornerRadius),
        ),
        child: Text('+', style: _text(Colors.white38, 12, bold: true)),
      ),
    );
  }

  Widget _modChip(
    ModInstance i, {
    required VoidCallback onTap,
    VoidCallback? onLongPress,
    bool inactive = false,
    bool marked = false,
  }) {
    final spec = i.spec!;
    final c = ModText.colorOf(spec);
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Opacity(
        opacity: inactive ? 0.45 : 1,
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 3),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: c.withAlpha(marked ? 90 : 35),
            border: Border.all(
              color: marked ? Colors.white : c,
              width: spec.rarity == ModRarity.mythic || marked ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(t.cornerRadius),
          ),
          child: _chipFace(spec, c),
        ),
      ),
    );
  }

  /// The skin's icon for the mod beside its name; the name alone when the
  /// skin (and default) has no icon sheet.
  Widget _chipFace(ModSpec spec, Color c) {
    final name = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(spec.name, maxLines: 1, style: _text(c, 9, bold: true)),
    );
    if (AssetLibrary.instance.modIcon(spec.id) == null) return name;
    return Row(
      children: [
        SizedBox.square(
          dimension: 32,
          child: CustomPaint(painter: ModIconPainter(spec.id)),
        ),
        const SizedBox(width: 2),
        Expanded(child: name),
      ],
    );
  }

  Future<void> _showCard(ModInstance i) async {
    final spec = i.spec!;
    final c = ModText.colorOf(spec);
    final lines = ModText.effectLines(spec.effects, _l);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.surfaceDark,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: c, width: 2),
          borderRadius: BorderRadius.circular(t.cornerRadius + 2),
        ),
        title: Text(spec.name, style: _text(c, 14, bold: true)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              spec.curse
                  ? '${ModText.rarity(spec.rarity, _l)} · ${_l.curse}'
                  : ModText.rarity(spec.rarity, _l),
              style: _text(c, 9, bold: true),
            ),
            const SizedBox(height: 8),
            for (final line in lines)
              Padding(
                padding: const EdgeInsets.only(bottom: 3),
                child: Text('• $line', style: _text(Colors.white, 9)),
              ),
            if (spec.families != null)
              Text(
                _l.modNeeds(ModText.families(spec.families!)),
                style: _text(t.upgrade, 9),
              ),
          ],
        ),
        actions: [
          for (final r in RackKind.values)
            if (spec.fitsRack(r))
              TextButton(
                onPressed: v.racks[r]!.refusal(spec) == null
                    ? () {
                        Navigator.of(ctx).pop();
                        _fit(i, r);
                      }
                    : null,
                child: Text(
                  '${_l.modFit} → ${rackLabel(r, _l).toUpperCase()}',
                  style: _text(
                    v.racks[r]!.refusal(spec) == null
                        ? t.success
                        : Colors.white30,
                    9,
                    bold: true,
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

/// The VAULT: a filter row and the grid of unfitted mods, with the forge.
/// Built as its own section so the ComCenter can place it under LOADOUT.
class _VaultSection extends StatelessWidget {
  final HangarPanelState state;
  const _VaultSection({required this.state});

  @override
  Widget build(BuildContext context) {
    final s = state;
    final l = context.l10n;
    final all = ModsState.instance.vault;
    final shown = s.c.shown;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 4,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _filterChip(s, null, l.vaultAll),
              for (final r in RackKind.values)
                _filterChip(s, r, rackLabel(r, l).toUpperCase()),
              Text('  ${all.length}', style: s._text(Colors.white54, 9)),
            ],
          ),
          const SizedBox(height: 6),
          if (all.isEmpty)
            Text(l.vaultEmpty, style: s._text(Colors.white54, 8))
          else
            LayoutBuilder(
              builder: (context, c) {
                final w = (c.maxWidth - 4 * 3) / 4;
                return Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (final i in shown)
                      SizedBox(
                        width: w,
                        child: s._modChip(
                          i,
                          onTap: () => s._showCard(i),
                          onLongPress: () => s.c.toggleForge(i),
                          marked: s.c.forgeSet.contains(i),
                        ),
                      ),
                  ],
                );
              },
            ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: Text(l.forgeHint, style: s._text(Colors.white38, 7)),
              ),
              GestureDetector(
                onTap: s.c.canForge ? s._forge : null,
                child: Container(
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: s.t.upgrade.withAlpha(s.c.canForge ? 50 : 12),
                    border: Border.all(
                      color: s.t.upgrade.withAlpha(s.c.canForge ? 160 : 50),
                    ),
                    borderRadius: BorderRadius.circular(s.t.cornerRadius),
                  ),
                  child: Text(
                    '${l.modForge} ${s.c.forgeSet.length}/3',
                    style: s._text(
                      s.c.canForge ? s.t.upgrade : Colors.white30,
                      9,
                      bold: true,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _filterChip(HangarPanelState s, RackKind? r, String label) {
    final on = s.c.filter == r;
    return GestureDetector(
      onTap: () => s.c.filter = r,
      child: Container(
        height: 32,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on ? s.t.accent.withAlpha(50) : Colors.transparent,
          border: Border.all(color: on ? s.t.accent : Colors.white24),
          borderRadius: BorderRadius.circular(s.t.cornerRadius),
        ),
        child: Text(label, style: s._text(on ? s.t.accent : Colors.white60, 8)),
      ),
    );
  }
}

/// The hull in the current skin, large; tinted when the skin has no art for
/// it yet, as in the game.
class HullPainter extends CustomPainter {
  final HullSpec hull;
  final int generation;

  /// As large as the box allows; else the hulls keep their relative size.
  final bool fill;

  HullPainter(this.hull, {this.fill = false}) : generation = AssetLibrary.instance.generation;

  @override
  void paint(Canvas canvas, Size size) {
    if (AssetLibrary.instance.generation != generation) return;
    final frames = AssetLibrary.instance.vesselFramesFor(hull.id);
    final Sprite? sprite = frames.isNotEmpty
        ? frames.first
        : AssetLibrary.instance.getSprite('vessel');
    if (sprite == null) return;
    final src = Rect.fromLTWH(
      sprite.srcPosition.x,
      sprite.srcPosition.y,
      sprite.srcSize.x,
      sprite.srcSize.y,
    );
    final scale =
        (size.height / src.height).clamp(0.0, size.width / src.width) *
        (fill ? 1 : hull.hitbox.clamp(0.7, 1.3) / 1.3);
    final w = src.width * scale, h = src.height * scale;
    final dst = Rect.fromLTWH(
      (size.width - w) / 2,
      (size.height - h) / 2,
      w,
      h,
    );
    final paint = Paint()..filterQuality = FilterQuality.medium;
    if (!AssetLibrary.instance.hasHullArt(hull.id)) {
      paint.colorFilter = ColorFilter.mode(
        Color(hull.tint),
        BlendMode.modulate,
      );
    }
    canvas.drawImageRect(sprite.image, src, dst, paint);
  }

  @override
  bool shouldRepaint(HullPainter old) =>
      old.hull != hull || old.generation != generation;
}

/// One mod icon from the skin's sheet, fitted into its box.
class ModIconPainter extends CustomPainter {
  final String id;
  final int generation;

  /// Whether the skin, or the default one, has an icon for [id].
  static bool has(String id) => AssetLibrary.instance.modIcon(id) != null;

  ModIconPainter(this.id) : generation = AssetLibrary.instance.generation;

  @override
  void paint(Canvas canvas, Size size) {
    // A skin switch disposes the sheet; the next build brings the new one.
    if (AssetLibrary.instance.generation != generation) return;
    final sprite = AssetLibrary.instance.modIcon(id);
    if (sprite == null) return;
    final src = Rect.fromLTWH(
      sprite.srcPosition.x,
      sprite.srcPosition.y,
      sprite.srcSize.x,
      sprite.srcSize.y,
    );
    canvas.drawImageRect(
      sprite.image,
      src,
      Offset.zero & size,
      Paint()..filterQuality = FilterQuality.medium,
    );
  }

  @override
  bool shouldRepaint(ModIconPainter old) =>
      old.id != id || old.generation != generation;
}
