import 'package:flutter/material.dart';

import 'canvas.dart';
import 'cc_style.dart';
import 'zone_cursor.dart';

/// The phone with a controller (Prompts/38 §3.8): one zone at a time on the
/// left, LB and RB turn the pages, STATS and the description always stand on
/// the right. The parts are the wide layout's own.
class CompactLayout extends StatelessWidget {
  final CcStyle s;

  /// The page shown; on the bar it is the one the cursor came from.
  final CcZone page;

  /// The page holds the pad's cursor.
  final bool active;
  final Map<CcZone, String> tabs;
  final ValueChanged<CcZone> onTab;
  final Widget Function(bool narrow) info;
  final Widget stats, detail, bottom;
  final Widget Function(CcZone page, bool narrow) content;
  final Widget? overlay;

  const CompactLayout({
    super.key,
    required this.s,
    required this.page,
    required this.active,
    required this.tabs,
    required this.onTab,
    required this.info,
    required this.stats,
    required this.detail,
    required this.bottom,
    required this.content,
    this.overlay,
  });

  static const _g = 5.0;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    child: ComCenterCanvasView(
      minSize: ComCenterCanvas.compactSize,
      builder: _build,
    ),
  );

  Widget _build(BuildContext context, Size size) {
    final narrow = size.width < 780;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(_g),
            child: Column(
              children: [
                SizedBox(
                  height: 32,
                  child: Row(
                    children: [
                      s.keyCap('LB', Colors.white),
                      for (final MapEntry(key: zone, value: name)
                          in tabs.entries)
                        Flexible(flex: 2, child: _tab(zone, name)),
                      s.keyCap('RB', Colors.white),
                      const SizedBox(width: 8),
                      Expanded(flex: 5, child: info(narrow)),
                    ],
                  ),
                ),
                const SizedBox(height: _g),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: s.panel(content(page, narrow), active: active),
                      ),
                      const SizedBox(width: _g),
                      SizedBox(
                        width: size.width * 0.32,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            s.panel(stats),
                            const SizedBox(height: _g),
                            Expanded(child: s.panel(detail)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: _g),
                SizedBox(height: 44, child: bottom),
              ],
            ),
          ),
        ),
        if (overlay != null)
          Positioned(left: _g, top: 40, width: 440, child: overlay!),
      ],
    );
  }

  Widget _tab(CcZone zone, String name) => GestureDetector(
    key: ValueKey('tab_${zone.name}'),
    behavior: HitTestBehavior.opaque,
    onTap: () => onTab(zone),
    child: Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 3,
            color: zone == page ? s.accent : Colors.transparent,
          ),
        ),
      ),
      child: s.txt(
        name,
        size: CcStyle.button,
        bold: true,
        color: zone == page ? Colors.white : Colors.white54,
      ),
    ),
  );
}
