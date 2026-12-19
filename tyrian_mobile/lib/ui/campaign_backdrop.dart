import 'dart:math';
import 'dart:ui' as ui;

import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../entities/boss.dart';
import '../entities/hostile.dart';
import '../game/game_config.dart' as config;
import '../services/asset_library.dart';
import '../systems/campaign.dart';

/// One sprite of a node's preview, in game-field coordinates.
class PreviewActor {
  final String sprite;
  final double x, y, angle, alpha;
  const PreviewActor(this.sprite, this.x, this.y, this.angle, this.alpha);
}

/// What waits in a campaign node, as a short silent loop: its own fleets on
/// their own paths, its own asteroids, and its boss with the pieces it wears.
///
/// Built from the node's real content, so the map cannot drift away from the
/// level. The waves are packed closer together and thinned out — this is a
/// trailer playing behind a menu, not the fight.
class NodePreview {
  final CampaignNode node;
  final List<_Wave> _waves = [];
  final List<_Rock> _rocks = [];

  /// Seconds before the preview repeats.
  late final double length;

  /// Ships shown per fleet, rocks per node, and seconds between fleets.
  static const int maxPerWave = 5, maxRocks = 5;
  static const double waveGap = 5;

  /// A rock's time from the top of the field to the bottom.
  static const double _rockFall = 20;

  NodePreview(int index) : node = kCampaignNodes[index] {
    final s = Campaign.buildNodeContent(index);
    var end = 1.0;
    for (final f in s.fleets) {
      final w = _Wave(
        Hostile.spriteNameFor(f.hostType),
        [for (final n in f.path.nodes) Offset(n.x, n.y)],
        start: _waves.length * waveGap,
        every: max(f.triggerInterval, 0.35),
        count: min(f.count, maxPerWave),
      );
      if (w.nodes.isEmpty) continue;
      _waves.add(w);
      end = max(end, w.end);
    }
    length = end;
    for (final r in s.structures.take(maxRocks)) {
      _rocks.add(
        _Rock(
          r.imgName,
          r.trace?.current?.x ?? r.position.x,
          _rocks.length / maxRocks,
        ),
      );
    }
  }

  Set<String> get enemySprites => {for (final w in _waves) w.sprite};
  bool get hasAsteroids => _rocks.isNotEmpty;
  List<PartKind> get bossParts =>
      node.isBoss ? bossPartsForOrdinal(node.bossOrdinal!) : const [];

  /// Every ship and rock on the field [t] seconds in.
  Iterable<PreviewActor> actorsAt(double t) sync* {
    for (final (i, r) in _rocks.indexed) {
      final k = (t / _rockFall + r.phase) % 1.0;
      yield PreviewActor(
        r.sprite,
        r.x,
        -80 + k * (config.gameHeight + 160),
        t * (i.isEven ? 0.25 : -0.2) + i,
        1,
      );
    }
    final loop = t % length;
    for (final w in _waves) {
      for (var i = 0; i < w.count; i++) {
        final age = loop - w.start - i * w.every;
        if (age < 0 || age >= w.duration) continue;
        final at = age * config.originalFps;
        final a = w.nodes[min(at.floor(), w.nodes.length - 1)];
        final b = w.nodes[min(at.floor() + 1, w.nodes.length - 1)];
        final p = Offset.lerp(a, b, at - at.floor())!;
        // A parked formation ends mid-field: fade it out instead of popping.
        final alpha = min(1.0, min(age, w.duration - age) / 0.5);
        yield PreviewActor(w.sprite, p.dx, p.dy, pi, alpha);
      }
    }
  }
}

class _Wave {
  final String sprite;
  final List<Offset> nodes;
  final double start, every;
  final int count;
  _Wave(
    this.sprite,
    this.nodes, {
    required this.start,
    required this.every,
    required this.count,
  });

  double get duration => nodes.length / config.originalFps;
  double get end => start + (count - 1) * every + duration;
}

class _Rock {
  final String sprite;
  final double x, phase;
  _Rock(this.sprite, this.x, this.phase);
}

/// The living sky behind the campaign route: the focused node's art zone with
/// its [NodePreview] flying through it. A locked node shows silhouettes.
class CampaignBackdrop extends StatefulWidget {
  final int nodeIndex;
  final bool locked;

  const CampaignBackdrop({
    super.key,
    required this.nodeIndex,
    required this.locked,
  });

  @override
  State<CampaignBackdrop> createState() => _CampaignBackdropState();
}

class _CampaignBackdropState extends State<CampaignBackdrop>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _scene = _Scene();
  final Map<int, NodePreview> _previews = {};
  Duration _last = Duration.zero;
  int _loadSeq = 0;
  int? _zone;
  bool _still = false;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick);
    _showNode();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _still = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    _syncTicker();
  }

  @override
  void didUpdateWidget(CampaignBackdrop old) {
    super.didUpdateWidget(old);
    if (old.nodeIndex != widget.nodeIndex || old.locked != widget.locked) {
      _showNode();
    }
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scene.dispose();
    super.dispose();
  }

  void _showNode() {
    _scene.show(
      _previews[widget.nodeIndex] ??= NodePreview(widget.nodeIndex),
      locked: widget.locked,
    );
    _loadZone(kCampaignNodes[widget.nodeIndex].zone);
  }

  Future<void> _loadZone(int zone) async {
    if (zone == _zone) return;
    _zone = zone;
    final seq = ++_loadSeq;
    final layers = await AssetLibrary.instance.decodeZoneLayers(zone);
    if (!mounted || seq != _loadSeq) {
      for (final l in layers) {
        l.dispose();
      }
      return;
    }
    if (layers.isEmpty) return;
    _scene.setLayers(layers, fade: !_still);
    _syncTicker();
  }

  /// Runs only while there is something to move — and not at all for a
  /// player who asked the system for less motion.
  void _syncTicker() {
    final run =
        !_still &&
        (_scene.hasLayers || AssetLibrary.instance.atlasImage != null);
    if (run && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    } else if (!run && _ticker.isActive) {
      _ticker.stop();
    }
  }

  void _tick(Duration now) {
    final dt = (now - _last).inMicroseconds / 1e6;
    _last = now;
    _scene.step(min(dt, 0.1));
  }

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(painter: _BackdropPainter(_scene), size: Size.infinite),
  );
}

/// Clock, layers and preview the painter reads. Owns the layer images.
class _Scene extends ChangeNotifier {
  /// Start a preview with its first ships already on the field.
  static const double _headStart = 4;
  static const double _zoneFade = 0.45, _actorFade = 0.5;

  List<ui.Image> layers = const [];
  List<ui.Image> _leaving = const [];
  double _fade = 1;
  double scroll = 0;
  double time = _headStart;
  NodePreview? preview;
  bool locked = false;

  bool get hasLayers => layers.isNotEmpty;
  List<ui.Image> get leaving => _leaving;
  double get fade => _fade;
  double get actorAlpha =>
      ((time - _headStart) / _actorFade + 0.15).clamp(0.0, 1.0);

  void show(NodePreview next, {required bool locked}) {
    preview = next;
    this.locked = locked;
    time = _headStart;
    notifyListeners();
  }

  void setLayers(List<ui.Image> next, {required bool fade}) {
    _drop(_leaving);
    _leaving = const [];
    if (fade && hasLayers) {
      _leaving = layers;
      _fade = 0;
    } else {
      _drop(layers);
      _fade = 1;
    }
    layers = next;
    notifyListeners();
  }

  void step(double dt) {
    time += dt;
    scroll += dt;
    if (_fade < 1) {
      _fade = min(1, _fade + dt / _zoneFade);
      if (_fade == 1) {
        _drop(_leaving);
        _leaving = const [];
      }
    }
    notifyListeners();
  }

  static void _drop(List<ui.Image> images) {
    for (final i in images) {
      i.dispose();
    }
  }

  @override
  void dispose() {
    _drop(layers);
    _drop(_leaving);
    super.dispose();
  }
}

class _BackdropPainter extends CustomPainter {
  final _Scene scene;
  _BackdropPainter(this.scene) : super(repaint: scene);

  /// Layer speeds in game pixels a second: the flight's ratios, slower.
  static const _speeds = [8.0, 16.0, 32.0, 56.0];

  /// How strongly the cast shows behind the route.
  static const double _cast = 0.8;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.clipRect(Offset.zero & size);
    if (scene.leaving.isNotEmpty) _paintLayers(canvas, size, scene.leaving);
    if (scene.fade < 1) {
      // Fade the new sky in as one picture: its layers are see-through, so
      // fading them one by one would flash the old sky at the end.
      canvas.saveLayer(
        Offset.zero & size,
        Paint()..color = Colors.white.withValues(alpha: scene.fade),
      );
      canvas.drawRect(Offset.zero & size, Paint()..color = Colors.black);
      _paintLayers(canvas, size, scene.layers);
      canvas.restore();
    } else {
      _paintLayers(canvas, size, scene.layers);
    }
    _paintCast(canvas, size);
  }

  void _paintLayers(Canvas canvas, Size size, List<ui.Image> layers) {
    // The same 60% the flight dims its backgrounds to.
    final paint = Paint()
      ..color = const Color(0x99FFFFFF)
      ..filterQuality = FilterQuality.low;
    for (final (i, img) in layers.indexed) {
      final h = img.height * size.width / img.width;
      final speed = _speeds[min(i, _speeds.length - 1)];
      final scroll = scene.scroll * speed * size.width / config.gameWidth;
      final src = Rect.fromLTWH(
        0,
        0,
        img.width.toDouble(),
        img.height.toDouble(),
      );
      // Every other tile is mirrored, so the art meets itself without a seam.
      // At the flight's speed the cut goes by unseen; here the sky lingers.
      for (var n = (-scroll / h).floor(); n * h + scroll < size.height; n++) {
        canvas.save();
        canvas.translate(0, n * h + scroll);
        if (n.isOdd) {
          canvas.translate(0, h);
          canvas.scale(1, -1);
        }
        canvas.drawImageRect(
          img,
          src,
          Rect.fromLTWH(0, 0, size.width, h),
          paint,
        );
        canvas.restore();
      }
    }
  }

  void _paintCast(Canvas canvas, Size size) {
    final preview = scene.preview;
    if (preview == null) return;
    final lib = AssetLibrary.instance;
    final sx = size.width / config.gameWidth;
    final sy = size.height / config.gameHeight;
    // Positions stretch to the window, sprites keep their shape.
    final unit = min(sx, sy);

    for (final a in preview.actorsAt(scene.time)) {
      // Looked up every frame, never kept: a skin change disposes the atlas.
      final sprite = lib.getSprite(a.sprite);
      if (sprite == null) continue;
      _draw(
        canvas,
        sprite,
        Offset(a.x * sx, a.y * sy),
        config.spriteScale * unit,
        a.angle,
        a.alpha,
      );
    }
    if (preview.node.isBoss) _paintBoss(canvas, size, preview, unit);
  }

  void _paintBoss(Canvas canvas, Size size, NodePreview preview, double unit) {
    final lib = AssetLibrary.instance;
    final core = lib.getSprite('rododendron') ?? lib.getSprite('bouncer');
    if (core == null) return;
    final t = scene.time;
    final c = Offset(
      size.width * (0.5 + 0.12 * sin(t * 0.7)),
      size.height * (0.30 + 0.015 * sin(t * 1.3)),
    );
    final w = core.srcSize.x * config.spriteScale * unit;
    final h = core.srcSize.y * config.spriteScale * unit;

    final loop = lib.bossLoop;
    if (loop != null) {
      _drawImage(
        canvas,
        loop.image,
        loop.frameAt(t),
        c,
        w * loop.pad / loop.cell,
        pi,
        1,
      );
    } else {
      _draw(canvas, core, c, config.spriteScale * unit, pi, 1);
    }
    for (final kind in preview.bossParts) {
      final part = lib.getSprite(BossPart.spriteNameFor(kind));
      if (part == null) continue;
      final f = BossPart.offsetFor(kind);
      _draw(
        canvas,
        part,
        c + Offset(f.x * w, f.y * h),
        config.spriteScale * unit,
        pi,
        1,
      );
    }
  }

  void _draw(
    Canvas canvas,
    Sprite s,
    Offset at,
    double scale,
    double angle,
    double alpha,
  ) => _drawImage(canvas, s.image, s.src, at, scale, angle, alpha);

  void _drawImage(
    Canvas canvas,
    ui.Image image,
    Rect src,
    Offset at,
    double scale,
    double angle,
    double alpha,
  ) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: alpha * _cast * scene.actorAlpha)
      ..filterQuality = config.spriteFilterQuality;
    if (scene.locked) {
      paint.colorFilter = const ColorFilter.mode(
        Color(0xFF05070C),
        BlendMode.srcIn,
      );
    }
    canvas.save();
    canvas.translate(at.dx, at.dy);
    canvas.rotate(angle);
    canvas.drawImageRect(
      image,
      src,
      Rect.fromCenter(
        center: Offset.zero,
        width: src.width * scale,
        height: src.height * scale,
      ),
      paint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BackdropPainter old) => old.scene != scene;
}
