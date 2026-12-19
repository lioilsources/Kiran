import 'dart:io';
import 'dart:math';

import 'package:image/image.dart';

/// Builds the Android adaptive icon layers from assets/icon/icon.png:
///
///     dart run tool/make_adaptive_icon.dart
///     dart run flutter_launcher_icons
///
/// A launcher shows at most the middle 72 of the 108 dp canvas, cut to its
/// own mask. The art is shrunk until the star's tips clear the round mask; it
/// still covers everything a mask can show, and its edge pixels run on to the
/// border for launchers that slide the layers.
const _scale = 0.78;

/// The star's outline in icon.png, for the themed (one-colour) layer.
const _star = [
  (512, 156), (625, 378), (892, 430), (714, 577), (803, 802), (595, 717), //
  (513, 785), (432, 717), (220, 802), (312, 577), (133, 430), (399, 378),
];

void main() {
  const dir = 'assets/icon';
  final art = decodePng(File('$dir/icon.png').readAsBytesSync())!;
  final size = art.width;
  final small = copyResize(
    art,
    width: (size * _scale).round(),
    interpolation: Interpolation.average,
  );
  final pad = (size - small.width) ~/ 2;

  final foreground = Image(width: size, height: size);
  for (final p in foreground) {
    final x = (p.x - pad).clamp(0, small.width - 1);
    final y = (p.y - pad).clamp(0, small.height - 1);
    final s = small.getPixel(x, y);
    p.setRgb(s.r, s.g, s.b);
  }
  File('$dir/icon_foreground.png').writeAsBytesSync(encodePng(foreground));

  // The launcher keeps only the alpha: the facets' light becomes opacity.
  final mask = fillPolygon(
    Image(width: size, height: size),
    vertices: [for (final (x, y) in _star) Point(x, y)],
    color: ColorRgb8(255, 255, 255),
  );
  final cut = Image(width: size, height: size, numChannels: 4);
  for (final p in cut) {
    if (mask.getPixel(p.x, p.y).r == 0) continue;
    final light = art.getPixel(p.x, p.y).luminanceNormalized;
    p.setRgba(255, 255, 255, 255 * min(1, 0.25 + light));
  }
  final mono = compositeImage(
    Image(width: size, height: size, numChannels: 4),
    copyResize(
      cut,
      width: small.width,
      interpolation: Interpolation.average,
    ),
    dstX: pad,
    dstY: pad,
  );
  File('$dir/icon_monochrome.png').writeAsBytesSync(encodePng(mono));
}
