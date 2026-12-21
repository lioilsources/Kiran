import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mod_spec.dart';
import '../../systems/mods/mods_state.dart';
import '../mod_text.dart';
import 'cc_style.dart';
import 'hangar_controller.dart';
import 'rack_text.dart';
import 'ship_panel.dart' show ModIcon;

/// The VAULT as one scrolling row of cards, with its filters above and the
/// forge at the end.
class VaultStrip extends StatefulWidget {
  final HangarController c;
  final CcStyle s;
  final ModInstance? selected;
  final ValueChanged<ModInstance> onMod;
  final VoidCallback onForge;

  const VaultStrip({
    super.key,
    required this.c,
    required this.s,
    required this.selected,
    required this.onMod,
    required this.onForge,
  });

  @override
  State<VaultStrip> createState() => _VaultStripState();
}

class _VaultStripState extends State<VaultStrip> {
  final _scroll = ScrollController();
  CcStyle get s => widget.s;
  HangarController get c => widget.c;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// The wheel turns the row: a mouse has no other way along it.
  void _wheel(PointerSignalEvent e) {
    if (e is! PointerScrollEvent || !_scroll.hasClients) return;
    final d = e.scrollDelta.dx != 0 ? e.scrollDelta.dx : e.scrollDelta.dy;
    _scroll.jumpTo(
      (_scroll.offset + d).clamp(0, _scroll.position.maxScrollExtent),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final mods = c.shown;
    final canForge = c.canForge;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(child: s.heading('${l.sectionVault} ${mods.length}')),
            const SizedBox(width: 10),
            for (final r in <RackKind?>[null, ...RackKind.values])
              Flexible(child: _filter(l, r)),
          ],
        ),
        const SizedBox(height: 3),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: ModsState.instance.vault.isEmpty
                    ? s.txt(l.vaultEmpty, lines: 3, color: Colors.white70)
                    : Listener(
                        onPointerSignal: _wheel,
                        child: ScrollConfiguration(
                          behavior: ScrollConfiguration.of(context).copyWith(
                            dragDevices: PointerDeviceKind.values.toSet(),
                            scrollbars: false,
                          ),
                          child: ListView.builder(
                            controller: _scroll,
                            scrollDirection: Axis.horizontal,
                            itemExtent: 110,
                            itemCount: mods.length,
                            itemBuilder: (_, i) => _card(mods[i]),
                          ),
                        ),
                      ),
              ),
              SizedBox(
                width: 110,
                child: s.action(
                  l.modForge,
                  sub: '${c.forgeSet.length}/3',
                  color: s.theme.upgrade,
                  onTap: canForge ? widget.onForge : null,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _filter(AppLocalizations l, RackKind? r) {
    final on = c.filter == r;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => c.filter = r,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: s.txt(
          r == null ? l.vaultAll : rackLabel(r, l).toUpperCase(),
          color: on ? s.accent : Colors.white54,
          bold: on,
        ),
      ),
    );
  }

  Widget _card(ModInstance i) {
    final spec = i.spec!;
    final color = ModText.colorOf(spec);
    final marked = c.forgeSet.contains(i);
    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 6),
      child: GestureDetector(
        key: ValueKey('vault_${i.uid}'),
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onMod(i),
        onLongPress: () => c.toggleForge(i),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: s.frame(
            marked ? s.theme.upgrade : color,
            fill: color.withAlpha(marked ? 90 : 35),
            width: marked ? 3 : 1,
            focused: widget.selected == i,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Center(child: ModIcon(spec, s: s, size: 32)),
                ),
              ),
              s.txt(spec.name, color: color, bold: true),
            ],
          ),
        ),
      ),
    );
  }
}
