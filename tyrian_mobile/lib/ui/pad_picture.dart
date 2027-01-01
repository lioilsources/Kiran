import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../input/pad_scheme.dart';

/// A gamepad with the buttons to hold lit up. LB and LT are easily taken for
/// one another, so the four are drawn the way the fingers find them: the
/// shoulders above, thin; the triggers under them, deep. Both makers' names
/// stand on each. Drawn, not an image: it is the same in every skin.
class PadPicture extends StatelessWidget {
  /// What to hold, as the texts name it: 'RT', 'LB + RB', 'A', or ''.
  final String held;

  /// The sigil stick is lit, with the flick's arrows round it.
  final bool draws;
  final double width;
  final Color color;

  const PadPicture({
    super.key,
    this.held = '',
    this.draws = true,
    this.width = 200,
    this.color = const Color(0xFFFFE070),
  });

  /// Height for a width of 1.
  static const double aspect = 0.78;

  @override
  Widget build(BuildContext context) => Semantics(
        label: held,
        child: CustomPaint(
          size: Size(width, width * aspect),
          painter: _PadPainter(
              held.split(' + ').where((s) => s.isNotEmpty).toSet(),
              draws,
              PadSettings.southpaw,
              color,
              DefaultTextStyle.of(context).style.fontFamily),
        ),
      );
}

class _PadPainter extends CustomPainter {
  final Set<String> held;
  final bool draws, southpaw;
  final Color color;
  final String? font;
  _PadPainter(this.held, this.draws, this.southpaw, this.color, this.font);

  static const _line = Color(0xFF8FA3BF);
  static const _fill = Color(0xFF1A2536);

  @override
  void paint(Canvas canvas, Size size) {
    // Laid out on a 200 × 156 sheet.
    canvas.save();
    canvas.scale(size.width / 200);

    // The top edge as the fingers see it.
    _button(canvas, 'LB', 'L1', const Rect.fromLTWH(14, 2, 62, 17), 7);
    _button(canvas, 'RB', 'R1', const Rect.fromLTWH(124, 2, 62, 17), 7);
    _button(canvas, 'LT', 'L2', const Rect.fromLTWH(20, 22, 50, 30), 12);
    _button(canvas, 'RT', 'R2', const Rect.fromLTWH(130, 22, 50, 30), 12);

    // The body from above.
    final body = Path()
      ..moveTo(46, 60)
      ..lineTo(154, 60)
      ..cubicTo(184, 60, 196, 104, 194, 134)
      ..cubicTo(193, 154, 172, 156, 160, 140)
      ..cubicTo(152, 129, 146, 124, 134, 124)
      ..lineTo(66, 124)
      ..cubicTo(54, 124, 48, 129, 40, 140)
      ..cubicTo(28, 156, 7, 154, 6, 134)
      ..cubicTo(4, 104, 16, 60, 46, 60)
      ..close();
    canvas.drawPath(body, Paint()..color = _fill);
    canvas.drawPath(body, _stroke(_line, 2));

    // D-pad and the two sticks.
    final cross = Paint()..color = _line.withValues(alpha: 0.6);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(64, 101, 22, 7), const Radius.circular(2)),
        cross);
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            const Rect.fromLTWH(71.5, 93.5, 7, 22), const Radius.circular(2)),
        cross);
    _stick(canvas, const Offset(45, 82), draws && southpaw);
    _stick(canvas, const Offset(125, 104), draws && !southpaw);

    for (final (name, at) in const [
      ('Y', Offset(156, 70)),
      ('X', Offset(144, 82)),
      ('B', Offset(168, 82)),
      ('A', Offset(156, 94)),
    ]) {
      final on = held.contains(name);
      canvas.drawCircle(at, on ? 8.5 : 6, Paint()..color = on ? color : _fill);
      canvas.drawCircle(at, on ? 8.5 : 6, _stroke(on ? color : _line, 1.5));
      _text(canvas, name, at, on ? 11 : 7, on ? _fill : _line);
    }
    canvas.restore();
  }

  static Paint _stroke(Color c, double w) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = w
    ..strokeCap = StrokeCap.round
    ..color = c;

  void _button(Canvas canvas, String name, String other, Rect r, double round) {
    final on = held.contains(name);
    final box = RRect.fromRectAndRadius(r, Radius.circular(round));
    if (on) {
      canvas.drawRRect(box.inflate(4), Paint()..color = color.withValues(alpha: 0.3));
    }
    canvas.drawRRect(box, Paint()..color = on ? color : _fill);
    canvas.drawRRect(box, _stroke(on ? color : _line, 1.5));
    _text(canvas, '$name · $other', r.center, 12, on ? _fill : _line);
  }

  void _stick(Canvas canvas, Offset c, bool on) {
    canvas.drawCircle(c, 13, Paint()..color = const Color(0xFF0B1320));
    canvas.drawCircle(c, 13, _stroke(on ? color : _line, on ? 2.5 : 1.5));
    canvas.drawCircle(
        c, 7, Paint()..color = on ? color : _line.withValues(alpha: 0.5));
    if (!on) return;
    for (var i = 0; i < 4; i++) {
      final a = i * math.pi / 2;
      final d = Offset(math.cos(a), math.sin(a)), n = Offset(-d.dy, d.dx);
      final tip = c + d * 21;
      canvas.drawPath(
          Path()
            ..moveTo(tip.dx, tip.dy)
            ..lineTo((c + d * 16 + n * 4).dx, (c + d * 16 + n * 4).dy)
            ..lineTo((c + d * 16 - n * 4).dx, (c + d * 16 - n * 4).dy)
            ..close(),
          Paint()..color = color);
    }
  }

  void _text(Canvas canvas, String s, Offset c, double size, Color col) {
    final t = TextPainter(
      text: TextSpan(
          text: s,
          style: TextStyle(
              color: col,
              fontFamily: font,
              fontSize: size,
              height: 1,
              fontWeight: FontWeight.w900)),
      textDirection: TextDirection.ltr,
    )..layout();
    t.paint(canvas, c - Offset(t.width / 2, t.height / 2));
    t.dispose();
  }

  @override
  bool shouldRepaint(_PadPainter old) =>
      old.held.length != held.length ||
      !old.held.containsAll(held) ||
      old.draws != draws ||
      old.southpaw != southpaw ||
      old.color != color;
}
