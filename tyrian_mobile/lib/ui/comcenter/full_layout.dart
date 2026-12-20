import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import 'canvas.dart';
import 'cc_style.dart';
import 'zone_cursor.dart';

/// Where everything stands on the wide screen (Prompts/38 §3.2, variant B):
/// the ship and its guns on 80 % of the width, the skins on the rest, and the
/// description beside the ship.
class FullLayout extends StatelessWidget {
  final CcStyle s;

  /// The zone the pad's cursor is in.
  final CcZone? zone;
  final Widget header, stats, hangar, detail, vault, skins, bottom;

  /// Gets the width of an action button and whether chips carry icons.
  final Widget Function(double actionWidth, bool icons) loadout;

  /// Drawn over the panels under the header: the hidden cheats.
  final Widget? overlay;

  const FullLayout({
    super.key,
    required this.s,
    this.zone,
    required this.header,
    required this.stats,
    required this.loadout,
    required this.hangar,
    required this.detail,
    required this.vault,
    required this.skins,
    required this.bottom,
    this.overlay,
  });

  static const _g = 5.0;

  @override
  Widget build(BuildContext context) => MediaQuery.withNoTextScaling(
    // The canvas already scales with the screen.
    child: ComCenterCanvasView(builder: _build),
  );

  Widget _build(BuildContext context, Size size) {
    final skinsW = size.width * 0.2;
    // Narrower than 16:9 (the Steam Deck): the buttons and the icons give way
    // before the numbers on the chips do.
    final narrow = size.width < 1200;
    return Stack(
      children: [
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.all(_g),
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _main(narrow)),
                      const SizedBox(width: _g),
                      SizedBox(
                        width: skinsW,
                        child: s.panel(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              s.heading(context.l10n.skins),
                              const SizedBox(height: 4),
                              Expanded(child: skins),
                            ],
                          ),
                          active: zone == CcZone.skins,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: _g),
                SizedBox(height: 50, child: bottom),
              ],
            ),
          ),
        ),
        if (overlay != null)
          Positioned(left: _g, top: 38, width: 480, child: overlay!),
      ],
    );
  }

  Widget _main(bool narrow) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      SizedBox(height: 32, child: header),
      SizedBox(
        height: 216,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: narrow ? 224 : 252, child: s.panel(stats)),
            const SizedBox(width: _g),
            Expanded(
              child: s.panel(
                loadout(narrow ? 100 : 106, !narrow),
                active: zone == CcZone.loadout,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: _g),
      Expanded(
        child: s.panel(
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: hangar),
              const SizedBox(width: 8),
              SizedBox(width: narrow ? 270 : 300, child: detail),
            ],
          ),
        ),
      ),
      const SizedBox(height: _g),
      SizedBox(height: 94, child: s.panel(vault)),
    ],
  );
}
