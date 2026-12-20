import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The reference canvas of Prompts/38 §3.1: the wide ComCenter is laid out at
/// least 1152×720 units and scaled to the window as a whole, so a chip is as
/// readable on a 4K television as on a 720p one.
class ComCenterCanvas {
  static const minWidth = 1152.0;
  static const minHeight = 720.0;

  /// Below this a 14-unit text is under 10.5 px: the window gets the
  /// one-column layout instead.
  static const minScale = 0.75;

  static const fullSize = Size(minWidth, minHeight);

  /// The phone with a controller: units are about points there.
  static const compactSize = Size(700, 400);

  static double scaleFor(Size window, [Size min = fullSize]) =>
      math.min(window.width / min.width, window.height / min.height);

  static bool fits(Size window) => scaleFor(window) >= minScale;
}

/// Lays [builder] out on the canvas and scales it to fill its box.
class ComCenterCanvasView extends StatelessWidget {
  final Widget Function(BuildContext context, Size canvas) builder;
  final Size minSize;
  const ComCenterCanvasView({
    super.key,
    required this.builder,
    this.minSize = ComCenterCanvas.fullSize,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final canvas =
          box.biggest / ComCenterCanvas.scaleFor(box.biggest, minSize);
      // Without the expand a FittedBox under loose constraints takes the
      // canvas's own size and never scales.
      return SizedBox.expand(
        child: FittedBox(
          child: SizedBox.fromSize(
            size: canvas,
            child: builder(context, canvas),
          ),
        ),
      );
    },
  );
}
