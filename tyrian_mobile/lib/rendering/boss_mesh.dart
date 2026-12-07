import 'dart:typed_data';
import 'dart:ui' as ui;

import '../entities/boss_rig.dart';

/// Draws a rigged boss sprite as a bent grid: the texture stays where the
/// art put it, only the grid's corners move ([BossRig.displace]).
class BossMesh {
  BossMesh({this.cells = 48}) {
    final n = cells + 1;
    _uv = Float32List(n * n * 2);
    for (var j = 0; j < n; j++) {
      for (var i = 0; i < n; i++) {
        _uv[(j * n + i) * 2] = i / cells;
        _uv[(j * n + i) * 2 + 1] = j / cells;
      }
    }
    _indices = Uint16List(cells * cells * 6);
    var k = 0;
    for (var j = 0; j < cells; j++) {
      for (var i = 0; i < cells; i++) {
        final a = j * n + i, b = a + 1, c = a + n, d = c + 1;
        _indices
          ..[k++] = a
          ..[k++] = b
          ..[k++] = c
          ..[k++] = b
          ..[k++] = d
          ..[k++] = c;
      }
    }
    _pos = Float32List(n * n * 2);
    _tex = Float32List(n * n * 2);
    _colors = Int32List(n * n);
  }

  final int cells;
  late final Float32List _uv;
  late final Uint16List _indices;
  late final Float32List _pos;
  late final Float32List _tex;
  late final Int32List _colors;

  final Map<ui.Image, ui.ImageShader> _shaders = {};
  final ui.Paint _paint = ui.Paint();

  /// The grid's corners for [pose], in sprite pixels about the centre.
  /// Exposed for tests: same rig and pose, same corners.
  Float32List bend(BossRig rig, BossPose pose, double w, double h) {
    final count = _uv.length ~/ 2;
    for (var k = 0; k < count; k++) {
      final u = _uv[k * 2], v = _uv[k * 2 + 1];
      final (dx, dy) = rig.displace(u, v, pose);
      _pos[k * 2] = (u + dx - 0.5) * w;
      _pos[k * 2 + 1] = (v + dy - 0.5) * h;
    }
    return _pos;
  }

  /// Draw [src] of [image] centred at ([x], [y]), turned by [angle] and
  /// scaled by [scale] (sprite pixels to world), tinted by [tint].
  void draw(ui.Canvas canvas, ui.Image image, ui.Rect src, BossRig rig,
      BossPose pose,
      {required double x,
      required double y,
      required double angle,
      required double scale,
      ui.Color tint = const ui.Color(0xFFFFFFFF),
      ui.FilterQuality quality = ui.FilterQuality.medium}) {
    bend(rig, pose, src.width, src.height);
    final count = _uv.length ~/ 2;
    for (var k = 0; k < count; k++) {
      _tex[k * 2] = src.left + _uv[k * 2] * src.width;
      _tex[k * 2 + 1] = src.top + _uv[k * 2 + 1] * src.height;
    }
    final shader = _shaders.putIfAbsent(
        image,
        () => ui.ImageShader(image, ui.TileMode.clamp, ui.TileMode.clamp,
            _identity, filterQuality: quality));
    final tinted = tint.toARGB32() != 0xFFFFFFFF;
    if (tinted) _colors.fillRange(0, count, tint.toARGB32());
    final vertices = ui.Vertices.raw(ui.VertexMode.triangles, _pos,
        textureCoordinates: _tex,
        colors: tinted ? _colors : null,
        indices: _indices);
    _paint.shader = shader;
    canvas
      ..save()
      ..translate(x, y)
      ..rotate(angle)
      ..scale(scale);
    canvas.drawVertices(vertices, ui.BlendMode.modulate, _paint);
    canvas.restore();
    vertices.dispose();
  }

  /// Forget the shaders of an atlas that was swapped out with its skin.
  void clear() => _shaders.clear();

  static final Float64List _identity = Float64List.fromList(
      [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]);
}
