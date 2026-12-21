import 'package:flutter/material.dart';

import 'boss_backdrop.dart';

import '../ui_theme.dart';

/// Text sizes, panels and buttons of the canvas layouts (Prompts/38 §3.1).
/// Sizes are canvas units; nothing on the canvas is smaller than [text].
class CcStyle {
  final UiTheme theme;

  /// On the phone's canvas (§3.8) every size is the smaller one of §3.1.
  final bool compact;
  const CcStyle(this.theme, {this.compact = false});

  double px(double size) => !compact
      ? size
      : size <= text
      ? 12
      : size <= label
      ? 13
      : size <= button
      ? 14
      : 15;

  static const text = 14.0, label = 16.0, button = 18.0, title = 20.0;

  /// Some accents (abadox's blood red) are too dark for text and frames.
  Color get accent => theme.accent.computeLuminance() > 0.25
      ? theme.accent
      : Color.lerp(theme.accent, Colors.white, 0.4)!;

  BorderRadius get radius => BorderRadius.circular(theme.cornerRadius);

  /// Press Start 2P is as wide as it is tall: its capitals fill the
  /// line, so it reads at less of the size, and only there fits the chips.
  TextStyle style({
    Color color = Colors.white,
    double size = text,
    bool bold = false,
  }) => theme.styled(
    TextStyle(
      color: color,
      fontSize: theme.fontScale < 1 ? px(size) * 0.72 : px(size),
      // VT323 carries its own leading; with more the rows do not fit.
      height: theme.fontScale > 1 ? 1.0 : (theme.fontScale < 1 ? 1.5 : 1.15),
      fontWeight: bold ? FontWeight.bold : FontWeight.normal,
    ),
  );

  Widget txt(
    String s, {
    Color color = Colors.white,
    double size = text,
    bool bold = false,
    int lines = 1,
    TextAlign align = TextAlign.start,
  }) => Text(
    s,
    maxLines: lines,
    overflow: TextOverflow.ellipsis,
    textAlign: align,
    style: style(color: color, size: size, bold: bold),
  );

  Widget heading(String s) => txt(
    s,
    color: Color.lerp(theme.accent, Colors.white, 0.35)!,
    size: label,
    bold: true,
  );

  /// The two cursors: white for the left stick, the accent for the right.
  /// [letter] names the stick, once a pad holds them.
  Widget cursor(
    Widget child, {
    bool left = false,
    bool right = false,
    bool letter = false,
  }) {
    if (!left && !right) return child;
    final c = left ? Colors.white : accent;
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: c, width: 3),
                borderRadius: radius,
              ),
            ),
          ),
        ),
        if (letter)
          Positioned(
            top: -8,
            left: -7,
            child: IgnorePointer(
              child: Container(
                width: 20,
                height: 20,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                child: txt(left ? 'L' : 'R', color: Colors.black, bold: true),
              ),
            ),
          ),
      ],
    );
  }

  Widget panel(
    Widget child, {
    bool active = false,
    EdgeInsets pad = const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
  }) => Container(
    padding: pad,
    decoration: BoxDecoration(
      // The boss shows through (BossBackdrop).
      color: theme.surfaceDark.withAlpha(BossBackdrop.panelAlpha),
      border: Border.all(color: active ? accent : theme.accent.withAlpha(70)),
      borderRadius: radius,
    ),
    child: child,
  );

  /// The frame of a chip, socket or button; [focused] is the pad's cursor.
  BoxDecoration frame(
    Color color, {
    Color? fill,
    double width = 1,
    bool focused = false,
  }) => BoxDecoration(
    color: fill,
    border: Border.all(
      color: focused ? Colors.white : color,
      width: focused ? 3 : width,
    ),
    borderRadius: radius,
  );

  /// How far a held button is: the control fills from the left.
  BoxDecoration holdFill(Color color, double progress) => BoxDecoration(
    borderRadius: radius,
    gradient: LinearGradient(
      colors: [color.withAlpha(150), color.withAlpha(0)],
      stops: [progress, progress],
    ),
  );

  /// A pad button's name on the control it presses.
  Widget keyCap(String k, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 5),
    decoration: BoxDecoration(
      color: Colors.black54,
      border: Border.all(color: color.withAlpha(200)),
      borderRadius: BorderRadius.circular(9),
    ),
    child: txt(k, color: color, bold: true),
  );

  /// What the buttons do, in one line or two.
  Widget hints(Iterable<(String, String)> hints, {String? more}) => Text.rich(
    TextSpan(
      children: [
        for (final (k, what) in hints) ...[
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: keyCap(k, Colors.white),
          ),
          TextSpan(text: ' $what    '),
        ],
        if (more != null) TextSpan(text: more),
      ],
    ),
    maxLines: 2,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(color: Colors.white70, fontSize: px(text)),
  );

  /// An action with an optional second line (a price, a rack).
  Widget action(
    String label, {
    String? sub,
    required Color color,
    required VoidCallback? onTap,
    String? padKey,
    double progress = 0,
    // Off looks off, but still answers a tap: it says why not.
    bool enabled = true,
  }) {
    final off = onTap == null || !enabled;
    final c = off ? color.withAlpha(110) : color;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 2),
        decoration: frame(
          color.withAlpha(off ? 60 : 170),
          fill: color.withAlpha(off ? 15 : 40),
        ),
        foregroundDecoration: progress == 0 ? null : holdFill(color, progress),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (padKey != null) ...[
                  keyCap(padKey, c),
                  const SizedBox(width: 5),
                ],
                Flexible(
                  child: txt(label, color: c, size: button, bold: true),
                ),
              ],
            ),
            if (sub != null) txt(sub, color: off ? c : Colors.white),
          ],
        ),
      ),
    );
  }
}

/// `60k`, `1.1k`, `4M`: chips have room for a glance, the buttons and the
/// description carry the exact number.
String shortNum(int n) {
  final a = n.abs();
  if (a < 1000) return '$n';
  final (div, unit) = a < 1000000 ? (1000, 'k') : (1000000, 'M');
  final x = n / div;
  return a < 10 * div && a % div >= div ~/ 10
      ? '${x.toStringAsFixed(1)}$unit'
      : '${x.round()}$unit';
}
