import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../services/asset_library.dart';
import 'bg_zones.dart';

/// Vertically scrolling parallax background from skin layer images.
///
/// Each layer is a strip (Prompts/39 §3): its tiles follow one another
/// upright, never mirrored, and neighbouring tiles overlap by [overlap] of a
/// tile's height and crossfade there. Layers scroll at different speeds for
/// depth. Falls back gracefully when no layers are available.
class ParallaxBackground extends Component with HasGameReference<TyrianGame> {
  // Scroll speeds in VB6-frame units (multiplied by dt * originalFps)
  static const _speeds = [0.5, 1.0, 2.0, 3.5];

  /// Share of a tile's height over which it crossfades into the next one.
  static const overlap = 0.12;

  /// The background's brightness: every layer is drawn at 60 % over black so
  /// the entities stand out. Layer 0 gets it as colour, the overlays as alpha.
  static const dim = 0x99 / 255;

  // Layers are overscanned horizontally by the max banking shift on each side
  // so the world-shift translate never exposes a bare strip at the edges.
  static const _pad = config.bankParallaxShift;

  final List<_Lane> _lanes = [];
  int _version = -1;
  int _generation = -1;
  int _sectorIndex = -1;

  /// Start every strip afresh at the current sector: its part picks the
  /// scene the sky opens on. Used when the player is not watching (coming
  /// from the ComCenter, the map or the pause screen) and on a skin change.
  void loadLayers() {
    final lib = AssetLibrary.instance;
    if (_tintLevel > 0) setLevel(_tintLevel);
    _version = lib.bgVersion;
    _generation = lib.generation;
    _sectorIndex = _currentIndex;
    final strips = lib.bgStrips;
    _lanes
      ..clear()
      ..addAll([
        for (var i = 0; i < strips.lanes.length; i++)
          _Lane(i, strips.lanes[i],
              start: _partOf(_sectorIndex), seed: _sectorIndex),
      ]);
    for (final l in _lanes) {
      l.fill(_scaleOf);
    }
  }

  /// The tiles each layer has placed, bottom first, for tests.
  @visibleForTesting
  List<List<ui.Image>> get debugTiles => [
        for (final l in _lanes) [for (final t in l.tiles) t.image]
      ];

  int get _currentIndex {
    try {
      return game.currentSectorIndex;
    } catch (_) {
      return 0;
    }
  }

  int _partOf(int index) {
    try {
      return game.partForIndex(index);
    } catch (_) {
      return 0;
    }
  }

  bool get _inFlight {
    try {
      return game.state == GameState.playing;
    } catch (_) {
      return false;
    }
  }

  /// Re-derive the escalating background tint for [level] (1-based). Idempotent
  /// and cheap; call it whenever the sector changes.
  void setLevel(int level) {
    final skin = AssetLibrary.instance.skinId;
    if (level == _tintLevel && skin == _tintSkin) return;
    _tintLevel = level;
    _tintSkin = skin;
    final c = BgZones.tintFor(level, skin);
    _tint = c == null ? const [1.0, 1.0, 1.0] : [c.r, c.g, c.b];
  }

  int _tintLevel = -1;
  String? _tintSkin;
  List<double> _tint = const [1.0, 1.0, 1.0];

  double _scaleOf(ui.Image img) => (config.gameWidth + 2 * _pad) / img.width;

  /// Follow what the asset library holds. A skin change disposes every image,
  /// so the strips restart; a new zone in flight joins the strips from the
  /// top, and one that loads while the player is not watching cuts to it.
  void _sync() {
    final lib = AssetLibrary.instance;
    if (lib.generation != _generation) {
      _lanes.clear();
      _generation = lib.generation;
    }
    if (lib.bgStrips.isEmpty) {
      _lanes.clear();
      return;
    }
    final moved = _currentIndex != _sectorIndex;
    if (_lanes.isEmpty || ((lib.bgVersion != _version || moved) && !_inFlight)) {
      loadLayers();
      return;
    }
    if (lib.bgVersion != _version) {
      _version = lib.bgVersion;
      final strips = lib.bgStrips;
      for (var i = 0; i < _lanes.length && i < strips.lanes.length; i++) {
        _lanes[i].joinFromTop(strips.lanes[i]);
      }
    }
    _sectorIndex = _currentIndex;
  }

  @override
  void update(double dt) {
    _sync();
    if (_lanes.isEmpty) return;
    final scaledDt = dt * config.originalFps * game.duel.bgSpeed;
    for (final l in _lanes) {
      l.scroll(_speeds[min(l.layer, _speeds.length - 1)] * scaledDt, _scaleOf);
    }
    final lib = AssetLibrary.instance;
    lib.releaseRetiredBackgrounds({
      for (final l in _lanes)
        for (final t in l.tiles) t.image,
    });
  }

  @override
  void render(ui.Canvas canvas) {
    _sync();
    if (_lanes.isEmpty) return;
    final angle = game.duel.frameAngle;
    if (angle != 0) return _renderTurned(canvas, angle);
    // Banking world shift, scaled by layer depth (slower = farther = less)
    final t = game.worldShiftX / config.bankWorldShift;
    final w = config.gameWidth + 2 * _pad;
    for (final l in _lanes) {
      final xShift = t *
          config.bankParallaxShift *
          (_speeds[min(l.layer, _speeds.length - 1)] / _speeds.last);
      // Bottom tile first: each tile's feathered bottom lies over the one
      // below it.
      for (final tile in l.tiles) {
        final h = tile.image.height * _scaleOf(tile.image);
        _drawTile(canvas, tile.image, l.layer, -_pad + xShift, tile.top, w, h);
      }
    }
  }

  /// One tile with its crossfade edges, its dim and the level tint, in one
  /// draw: the vertex colours fade the alpha at the edges and carry the
  /// colour, the image rides the paint's shader. No offscreen layer and no
  /// feathered copy of the image.
  ///
  /// Layer 0 is opaque and fades only at the bottom, over the tile below it,
  /// which is opaque there. Its dim is a colour, not an alpha: two 60 %
  /// tiles crossfading over black would leave a darker band (0.51) across
  /// the join. The overlays fade at both ends and carry the dim as alpha.
  void _drawTile(ui.Canvas canvas, ui.Image img, int layer, double x, double y,
      double w, double h,
      {bool flipX = false}) {
    final iw = img.width.toDouble(), ih = img.height.toDouble();
    final ys = [0.0, overlap, 1 - overlap, 1.0];
    final alpha = layer == 0 ? [1.0, 1.0, 1.0, 0.0] : [0.0, 1.0, 1.0, 0.0];
    final rgb = layer == 0 ? dim : 1.0;
    final a = layer == 0 ? 1.0 : dim;
    final pos = Float32List(16);
    final tex = Float32List(16);
    final col = Int32List(8);
    for (var r = 0; r < 4; r++) {
      final c = ui.Color.from(
        alpha: alpha[r] * a,
        red: (rgb * _tint[0]).clamp(0.0, 1.0),
        green: (rgb * _tint[1]).clamp(0.0, 1.0),
        blue: (rgb * _tint[2]).clamp(0.0, 1.0),
      ).toARGB32();
      for (var k = 0; k < 2; k++) {
        final v = r * 2 + k;
        final left = (k == 0) != flipX;
        pos[v * 2] = x + (k == 0 ? 0 : w);
        pos[v * 2 + 1] = y + ys[r] * h;
        tex[v * 2] = left ? 0 : iw;
        tex[v * 2 + 1] = ys[r] * ih;
        col[v] = c;
      }
    }
    final verts = ui.Vertices.raw(ui.VertexMode.triangles, pos,
        textureCoordinates: tex,
        colors: col,
        indices: Uint16List.fromList(
            const [0, 1, 2, 1, 3, 2, 2, 3, 4, 3, 5, 4, 4, 5, 6, 5, 7, 6]));
    final paint = ui.Paint()
      ..shader = ui.ImageShader(img, ui.TileMode.clamp, ui.TileMode.clamp,
          Float64List.fromList(const [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]),
          filterQuality: ui.FilterQuality.low);
    canvas.drawVertices(verts, ui.BlendMode.modulate, paint);
    verts.dispose();
  }

  /// The rows of the turned frame, bottom first: tile index and top edge.
  /// Tile 0's top is [anchor]; tile m sits above tile m-1 and is
  /// [heightOf] (m) tall. Rows cover [lo]..[hi]. Tile 0 may itself lie
  /// below [hi] (its lane has scrolled), so the climb starts from the anchor
  /// and not from the last row placed.
  @visibleForTesting
  static List<(int, double)> turnedRows(
      double anchor, double Function(int m) heightOf, double lo, double hi) {
    final rows = <(int, double)>[];
    var y = anchor;
    for (var m = 0; y < hi; m--) {
      rows.insert(0, (m, y));
      y += heightOf(m) * (1 - overlap);
    }
    y = anchor;
    for (var m = 1; y > lo; m++) {
      y -= heightOf(m) * (1 - overlap);
      rows.add((m, y));
    }
    return rows;
  }

  /// The duel's frame (Prompts/30 §8.3): the layers turned about the field's
  /// centre with the ship. Upright, the field is as wide as it is long, so
  /// each layer is enlarged to span it in one piece; mid-turn the corners are
  /// filled with neighbouring tiles. Rows come from the strip, columns are
  /// mirrored so they meet without a seam.
  void _renderTurned(ui.Canvas canvas, double angle) {
    final w = config.gameWidth, h = config.gameHeight;
    final r = sqrt(w * w + h * h) / 2;
    final enlarge = (h + 2 * _pad) / (w + 2 * _pad);
    canvas.save();
    canvas.translate(w / 2, h / 2);
    canvas.rotate(angle);
    canvas.translate(-w / 2, -h / 2);
    for (final l in _lanes) {
      if (l.tiles.isEmpty) continue;
      // Tile m sits above tile m-1; the tiles on screen repeat in both
      // directions to fill the turned square. Anchored on the bottom tile.
      final n = l.tiles.length;
      ui.Image at(int m) => l.tiles[((m % n) + n) % n].image;
      double hOf(int m) => at(m).height * _scaleOf(at(m)) * enlarge;
      final rows = [
        for (final (m, y) in turnedRows(
            h / 2 + (l.tiles.first.top - h / 2) * enlarge,
            hOf,
            h / 2 - r,
            h / 2 + r))
          (at(m), y),
      ];
      final tileW = (w + 2 * _pad) * enlarge;
      final x0 = w / 2 - tileW / 2;
      final cols = ((r - w / 2) / tileW).ceil() + 1;
      for (final (img, ty) in rows) {
        final th = img.height * _scaleOf(img) * enlarge;
        for (var c = -cols; c <= cols; c++) {
          _drawTile(canvas, img, l.layer, x0 + c * tileW, ty, tileW, th,
              flipX: c.isOdd);
        }
      }
    }
    canvas.restore();
  }
}

/// A tile placed in a lane, its top edge in field coordinates.
class _Placed {
  final ui.Image image;
  double top;
  _Placed(this.image, this.top);
}

/// One parallax layer: the tiles on screen, bottom first, and where the next
/// one comes from.
class _Lane {
  final int layer;
  List<ui.Image> _source;
  final Random _rng;
  int _next;
  int _last = -1;
  final List<_Placed> tiles = [];

  /// Layers 0 and 1 run their scenes in order from [start]; layers 2 and 3
  /// draw from their pool in an order fixed by [seed], never the same tile
  /// twice running.
  _Lane(this.layer, List<ui.Image> source, {required int start, required int seed})
      : _source = source,
        _rng = Random(seed * 31 + layer),
        _next = start;

  ui.Image _take() {
    final n = _source.length;
    int i;
    if (layer < 2 || n < 2) {
      i = _next % n;
      _next++;
    } else {
      i = _rng.nextInt(n - 1);
      if (i >= _last && _last >= 0) i++;
      if (_last < 0) i = _rng.nextInt(n);
    }
    _last = i;
    return _source[i];
  }

  /// New tiles come from [source] from now on; the ones on screen scroll out.
  void joinFromTop(List<ui.Image> source) {
    _source = source;
    _next = 0;
    _last = -1;
  }

  double _height(ui.Image img, double Function(ui.Image) scaleOf) =>
      img.height * scaleOf(img);

  /// Cover the field: the first tile's feathered bottom sits below it, and
  /// new tiles are stacked on top until the top edge is covered with room
  /// for the fade.
  void fill(double Function(ui.Image) scaleOf) {
    if (_source.isEmpty) return;
    if (tiles.isEmpty) {
      final img = _take();
      final h = _height(img, scaleOf);
      tiles.add(_Placed(img, config.gameHeight - h * (1 - ParallaxBackground.overlap)));
    }
    while (true) {
      final up = tiles.last;
      if (up.top <= -_height(up.image, scaleOf) * ParallaxBackground.overlap - 1) break;
      final img = _take();
      final h = _height(img, scaleOf);
      tiles.add(_Placed(img, up.top - h * (1 - ParallaxBackground.overlap)));
    }
  }

  void scroll(double dy, double Function(ui.Image) scaleOf) {
    for (final t in tiles) {
      t.top += dy;
    }
    // A tile is gone once its top edge has left the bottom of the field; the
    // feathered bottom of the tile above it has left with it.
    while (tiles.length > 1 && tiles.first.top >= config.gameHeight) {
      tiles.removeAt(0);
    }
    fill(scaleOf);
  }
}
