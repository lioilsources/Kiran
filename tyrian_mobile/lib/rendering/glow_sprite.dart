import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

/// One soft round glow, white, drawn once and tinted per use: under enemy
/// shots and pickups so they read on any background, the way the ship's own
/// glow frames make it read.
///
/// Every use draws two layers: a dark halo first, so a glow still shows on a
/// pale ground, then the colour added on top (BlendMode.plus), so it shines
/// on a dark one.
abstract final class GlowSprite {
  static const int _side = 64;
  static ui.Image? _image;

  static ui.Image get image => _image ??= _paint();

  static Rect get src => const Rect.fromLTWH(0, 0, _side + 0.0, _side + 0.0);

  static ui.Image _paint() {
    final rec = ui.PictureRecorder();
    final c = Canvas(rec);
    const r = _side / 2;
    final rect = Rect.fromCircle(center: const Offset(r, r), radius: r);
    c.drawCircle(
      const Offset(r, r),
      r,
      Paint()
        ..shader = const RadialGradient(
          colors: [
            Color(0xFFFFFFFF),
            Color(0xB0FFFFFF),
            Color(0x40FFFFFF),
            Color(0x00FFFFFF),
          ],
          stops: [0.0, 0.3, 0.65, 1.0],
        ).createShader(rect),
    );
    return rec.endRecording().toImageSync(_side, _side);
  }

  static final _under = Paint()..filterQuality = FilterQuality.low;
  static final _over = Paint()
    ..filterQuality = FilterQuality.low
    ..blendMode = BlendMode.plus;

  /// One glow of [radius] around [centre] in [color], [strength] 0..1.
  static void draw(
    Canvas canvas,
    Offset centre,
    double radius,
    Color color, {
    double strength = 1,
  }) {
    final dst = Rect.fromCircle(center: centre, radius: radius);
    _under.colorFilter = ColorFilter.mode(
      Color.fromARGB((170 * strength).round(), 0, 0, 0),
      BlendMode.modulate,
    );
    canvas.drawImageRect(image, src, dst.inflate(radius * 0.35), _under);
    _over.colorFilter = ColorFilter.mode(
      color.withValues(alpha: math.min(1, strength)),
      BlendMode.modulate,
    );
    canvas.drawImageRect(image, src, dst, _over);
  }
}

/// A batch of glows drawn in two atlas calls: dark halos, then colour.
class GlowBatch {
  final List<ui.RSTransform> _xf = [];
  final List<ui.RSTransform> _xfUnder = [];
  final List<Rect> _src = [];
  final List<Color> _col = [];
  final List<Color> _dark = [];

  void clear() {
    _xf.clear();
    _xfUnder.clear();
    _src.clear();
    _col.clear();
    _dark.clear();
  }

  bool get isEmpty => _xf.isEmpty;

  void add(double cx, double cy, double radius, Color color) {
    final s = radius * 2 / 64;
    _xf.add(ui.RSTransform(s, 0, cx - radius, cy - radius));
    final su = s * 1.35;
    _xfUnder.add(ui.RSTransform(su, 0, cx - radius * 1.35, cy - radius * 1.35));
    _src.add(GlowSprite.src);
    _col.add(color);
    _dark.add(const Color(0xB0000000));
  }

  static final _under = Paint()..filterQuality = FilterQuality.low;
  static final _over = Paint()
    ..filterQuality = FilterQuality.low
    ..blendMode = BlendMode.plus;

  void render(Canvas canvas) {
    if (isEmpty) return;
    final img = GlowSprite.image;
    canvas.drawAtlas(
      img,
      _xfUnder,
      _src,
      _dark,
      BlendMode.modulate,
      null,
      _under,
    );
    canvas.drawAtlas(img, _xf, _src, _col, BlendMode.modulate, null, _over);
  }
}
