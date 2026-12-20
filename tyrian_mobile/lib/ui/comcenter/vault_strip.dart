import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../systems/mods/hull_spec.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mods_state.dart';
import '../../systems/mods/mod_spec.dart';
import '../hangar_panel.dart' show HullPainter;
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

  /// The right cursor shows here, held by a pad ([letter]) or not.
  final bool active, letter;

  /// A tap on a card or a filter, and on the forge.
  final ValueChanged<int> onItem;
  final VoidCallback onForge;

  /// A grid that scrolls down (the phone) instead of one long row.
  final bool grid;

  const VaultStrip({
    super.key,
    required this.c,
    required this.s,
    required this.active,
    required this.letter,
    required this.onItem,
    required this.onForge,
    this.grid = false,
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

  int _shown = 0;

  /// Keep the cursor's card in view, with a neighbour on either side.
  void _follow() {
    final i = c.item;
    if (i == _shown) return;
    _shown = i;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scroll.hasClients) return;
      final p = _scroll.position;
      if (widget.grid) {
        final row = c.item ~/ c.columns;
        final top = row * _rowHeight;
        final to = p.pixels
            .clamp(math.min(top + _rowHeight - p.viewportDimension, top), top)
            .clamp(0.0, p.maxScrollExtent);
        _scroll.animateTo(
          to.toDouble(),
          duration: const Duration(milliseconds: 120),
          curve: Curves.easeOut,
        );
        return;
      }
      final low = (i + 2) * _cardWidth - p.viewportDimension;
      final high = math.max(low, (i - 1) * _cardWidth);
      final to = p.pixels.clamp(low, high).clamp(0.0, p.maxScrollExtent);
      _scroll.animateTo(
        to.toDouble(),
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
      );
    });
  }

  static const _cardWidth = 110.0, _rowHeight = 62.0;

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
    final hulls = c.showsHulls;
    final items = c.items;
    final cards = [...items.where((i) => i is! ForgeItem)];
    _follow();
    if (widget.grid) return _buildGrid(l, items);
    c.columns = 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Flexible(child: s.heading('${l.sectionVault} ${c.shown.length}')),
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
                child: cards.isEmpty
                    ? s.txt(l.vaultEmpty, lines: 3, color: Colors.white70)
                    : Listener(
                        onPointerSignal: _wheel,
                        child: ClipRect(
                          clipper: const _CursorRoom(),
                          child: ScrollConfiguration(
                            behavior: ScrollConfiguration.of(context).copyWith(
                              dragDevices: PointerDeviceKind.values.toSet(),
                              scrollbars: false,
                            ),
                            child: ListView.builder(
                              clipBehavior: Clip.none,
                              controller: _scroll,
                              scrollDirection: Axis.horizontal,
                              itemExtent: _cardWidth,
                              itemCount: cards.length,
                              itemBuilder: (_, i) => _cell(i, cards[i]),
                            ),
                          ),
                        ),
                      ),
              ),
              if (!hulls) SizedBox(width: _cardWidth, child: _forgeCell(l)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(AppLocalizations l, List<VaultItem> items) {
    final what = c.showsHulls
        ? l.sectionHangar
        : '${c.filter == null ? l.vaultAll : rackLabel(c.filter!, l).toUpperCase()}'
              ' ${c.shown.length}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          key: const ValueKey('vault_all'),
          behavior: HitTestBehavior.opaque,
          onTap: () => c.filter = null,
          child: s.heading('${l.sectionVault} · $what'),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              final n = c.columns = math.max(2, box.maxWidth ~/ 90);
              return ClipRect(
                clipper: const _CursorRoom(),
                child: GridView.builder(
                  controller: _scroll,
                  clipBehavior: Clip.none,
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: n,
                    mainAxisExtent: _rowHeight,
                  ),
                  itemCount: items.length,
                  itemBuilder: (_, i) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: items[i] is ForgeItem
                        ? Padding(
                            padding: const EdgeInsetsDirectional.only(end: 6),
                            child: _forgeCell(l),
                          )
                        : _cell(i, items[i]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _forgeCell(AppLocalizations l) {
    final here = widget.active && c.current is ForgeItem;
    return s.cursor(
      right: here,
      letter: widget.letter,
      s.action(
        l.modForge,
        sub: '${c.forgeSet.length}/3',
        color: s.theme.upgrade,
        onTap: c.canForge ? widget.onForge : null,
        padKey: widget.letter && here && c.canForge ? 'A' : null,
      ),
    );
  }

  Widget _filter(AppLocalizations l, RackKind? r) {
    final on = c.filter == r && !c.showsHulls;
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

  Widget _cell(int i, VaultItem item) => Padding(
    padding: const EdgeInsetsDirectional.only(end: 6),
    child: s.cursor(
      right: widget.active && c.item == i,
      letter: widget.letter,
      switch (item) {
        ModItem(:final mod) => _card(i, mod),
        HullItem(:final hull) => _hullCard(i, hull),
        ForgeItem() => const SizedBox(),
      },
    ),
  );

  Widget _hullCard(int i, HullSpec h) {
    final open = c.isUnlocked(h);
    final flown = h.id == c.vessel.hull.id;
    return GestureDetector(
      key: ValueKey('hull_${h.id}'),
      behavior: HitTestBehavior.opaque,
      onTap: () => widget.onItem(i),
      child: Container(
        padding: const EdgeInsets.all(2),
        decoration: s.frame(
          flown ? s.accent : Colors.white38,
          fill: s.theme.surfaceMid,
          width: flown ? 2 : 1,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Opacity(
                opacity: open ? 1 : 0.35,
                child: CustomPaint(painter: HullPainter(h, fill: true)),
              ),
            ),
            s.txt(
              h.name,
              bold: true,
              align: TextAlign.center,
              color: open ? Colors.white : Colors.white54,
            ),
          ],
        ),
      ),
    );
  }

  Widget _card(int at, ModInstance i) {
    final spec = i.spec!;
    final color = ModText.colorOf(spec);
    final marked = c.forgeSet.contains(i);
    final fresh = ModsState.instance.fresh.contains(i.uid);
    final r = c.spot?.rack;
    return Opacity(
      // The selected socket will not take it; the description says why.
      opacity: r == null || c.refusal(i, r) == null ? 1 : 0.45,
      child: GestureDetector(
        key: ValueKey('vault_${i.uid}'),
        behavior: HitTestBehavior.opaque,
        onTap: () => widget.onItem(at),
        onLongPress: () => c.markForForge(i),
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: s.frame(
            marked ? s.theme.upgrade : color,
            fill: color.withAlpha(marked ? 90 : 35),
            width: marked ? 3 : 1,
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: Center(
                        child: ModIcon(spec, s: s, size: s.compact ? 26 : 32),
                      ),
                    ),
                  ),
                  s.txt(spec.name, color: color, bold: true),
                ],
              ),
              if (fresh)
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: ColoredBox(
                    color: s.theme.success,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: s.txt(
                        context.l10n.newBadge,
                        color: Colors.black,
                        bold: true,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Clips the scrolled row but lets the cursor's letter out on top.
class _CursorRoom extends CustomClipper<Rect> {
  const _CursorRoom();
  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(-9, -10, size.width, size.height + 4);
  @override
  bool shouldReclip(_CursorRoom old) => false;
}
