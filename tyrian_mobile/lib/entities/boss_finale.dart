import 'dart:math';
import 'dart:ui' as ui;

import 'package:flame/components.dart';

import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../services/asset_library.dart';
import '../services/sound_service.dart';
import 'boss.dart';

/// One fragment's flight, from where it broke off toward the camera.
class FinalePiece {
  FinalePiece({
    required this.sprite,
    required this.sx,
    required this.sy,
    required this.ex,
    required this.ey,
    required this.start,
    required this.dur,
    required this.angle,
    required this.spin,
    required this.scale,
  });

  final Sprite sprite;
  final double sx, sy, ex, ey;
  final double start, dur;
  final double angle, spin, scale;

  /// 0 at the break, 1 as it leaves past the camera; null when not flying.
  double? progress(double t) {
    final f = (t - start) / dur;
    return f < 0 || f > 1 ? null : f;
  }

  /// Where it is and how big at [f]: it accelerates as it nears the camera,
  /// and grows faster still — the pseudo-3D of the shatter.
  (double x, double y, double scale) at(double f) {
    final m = pow(f, 1.7).toDouble();
    final z = pow(f, 2.2).toDouble();
    return (
      sx + (ex - sx) * m,
      sy + (ey - sy) * m,
      scale * (1 + (config.finaleZoom - 1) * z),
    );
  }
}

/// A boss's death: the world drops into bullet time, the boss breaks into
/// its atlas fragments and they fly at the camera, past the ship; then more
/// bursts go off across the screen and throw more of it. Visual only — no
/// fragment hurts anyone. The sector waits for it ([TyrianGame.finales]).
class BossFinale extends Component with HasGameReference<TyrianGame> {
  BossFinale(Boss boss)
      : _cx = boss.position.x + boss.size.x / 2,
        _cy = boss.position.y + boss.size.y / 2,
        _w = boss.size.x,
        _h = boss.size.y,
        _angle = boss.drawAngle,
        _sprite = boss.sprite,
        _rng = Random(boss.spec.ordinal * 7919 + boss.id),
        super(priority: 20);

  final double _cx, _cy, _w, _h, _angle;
  final Sprite? _sprite;
  final Random _rng;
  final List<FinalePiece> pieces = [];
  double t = 0;
  int _wave = 0;
  List<Sprite> _frags = const [];

  @override
  Future<void> onLoad() async {
    game.finales++;
    game.bulletTime.start();
    final lib = AssetLibrary.instance;
    final infos = lib.fragments['rododendron'] ?? const [];
    _frags = [
      for (final f in infos)
        if (lib.getSprite(f.name) case final s?) s,
    ];
    final src = _sprite?.srcSize;
    final scale = src == null ? 1.0 : _w / src.x;
    // Wave 0: every fragment from where it sat on the boss.
    for (var i = 0; i < infos.length && i < _frags.length; i++) {
      final ox = (infos[i].seedX - (src?.x ?? 0) / 2) * scale;
      final oy = (infos[i].seedY - (src?.y ?? 0) / 2) * scale;
      final sx = _cx + ox * cos(_angle) - oy * sin(_angle);
      final sy = _cy + ox * sin(_angle) + oy * cos(_angle);
      _throw(_frags[i], sx, sy, 0, scale, aimed: _rng.nextDouble() < 0.6);
    }
    if (_frags.isEmpty && _sprite != null) {
      // A skin without fragments: the whole boss comes at the camera.
      _throw(_sprite, _cx, _cy, 0, scale, aimed: true);
    }
    SoundService.instance.play(SfxEvent.explosionLarge);
    game.addExplosion(_cx, _cy, 7);
  }

  /// Send [s] from (sx, sy): past a ship when [aimed], else out to the side.
  void _throw(Sprite s, double sx, double sy, double start, double scale,
      {required bool aimed}) {
    final ships = [for (final v in game.allVessels) if (v.visible) v];
    double tx, ty;
    if (aimed && ships.isNotEmpty) {
      final v = ships[_rng.nextInt(ships.length)];
      final a = _rng.nextDouble() * 2 * pi;
      final r = 30 + _rng.nextDouble() * 110;
      tx = v.position.x + cos(a) * r;
      ty = v.position.y + sin(a) * r;
    } else {
      final a = _rng.nextDouble() * 2 * pi;
      final r = max(_w, _h) * (1.5 + _rng.nextDouble() * 2);
      tx = sx + cos(a) * r;
      ty = sy + sin(a) * r;
    }
    // Carry on past the mark: it is still coming when it reaches the ship.
    final ex = sx + (tx - sx) * 1.6, ey = sy + (ty - sy) * 1.6;
    pieces.add(FinalePiece(
      sprite: s,
      sx: sx,
      sy: sy,
      ex: ex,
      ey: ey,
      start: start + _rng.nextDouble() * 0.08,
      dur: 1.1 + _rng.nextDouble() * 0.5,
      angle: _angle,
      spin: (_rng.nextDouble() - 0.5) * 9,
      scale: scale,
    ));
  }

  @override
  void update(double dt) {
    t += dt;
    final waves = config.finaleWaves;
    while (_wave < waves.length && t >= waves[_wave]) {
      _burst(_wave + 1);
      _wave++;
    }
    if (t >= config.finaleEnd) removeFromParent();
  }

  /// A further burst: first on the boss's body, then anywhere on screen.
  void _burst(int k) {
    final double x, y;
    if (k == 1) {
      x = _cx + (_rng.nextDouble() - 0.5) * _w;
      y = _cy + (_rng.nextDouble() - 0.5) * _h;
    } else {
      x = config.gameWidth * (0.1 + _rng.nextDouble() * 0.8);
      y = config.gameHeight * (0.1 + _rng.nextDouble() * 0.7);
    }
    game.addExplosion(x, y, 5);
    game.addExplosion(x + (_rng.nextDouble() - 0.5) * 60,
        y + (_rng.nextDouble() - 0.5) * 60, 3);
    SoundService.instance.play(SfxEvent.explosionLarge);
    final pool = _frags.isEmpty ? [if (_sprite != null) _sprite] : _frags;
    if (pool.isEmpty) return;
    final src = _sprite?.srcSize;
    final scale = (src == null ? 1.0 : _w / src.x) * 0.7;
    for (var i = 0; i < config.finaleWavePieces; i++) {
      _throw(pool[_rng.nextInt(pool.length)], x, y, t, scale,
          aimed: _rng.nextDouble() < 0.5);
    }
  }

  final List<ui.RSTransform> _xf = [];
  final List<ui.Rect> _src = [];
  final List<ui.Color> _col = [];
  final ui.Paint _paint = ui.Paint();

  @override
  void render(ui.Canvas canvas) {
    if (pieces.isEmpty) return;
    final shift = game.worldShiftX;
    if (shift != 0) {
      canvas.save();
      canvas.translate(shift, 0);
    }
    // Far ones first: a piece nearer the camera covers the rest.
    final live = <(FinalePiece, double)>[
      for (final p in pieces)
        if (p.progress(t) case final f?) (p, f),
    ]..sort((a, b) => a.$2.compareTo(b.$2));
    ui.Image? image;
    void flush() {
      if (image != null && _xf.isNotEmpty) {
        canvas.drawAtlas(image, _xf, _src, _col, ui.BlendMode.modulate, null, _paint);
      }
      _xf.clear();
      _src.clear();
      _col.clear();
    }

    for (final (p, f) in live) {
      if (!identical(p.sprite.image, image)) {
        flush();
        image = p.sprite.image;
      }
      // A streak behind it, fainter the further back.
      for (final (lag, a) in const [(0.06, 0.18), (0.03, 0.35), (0.0, 1.0)]) {
        final g = f - lag;
        if (g < 0) continue;
        final (x, y, s) = p.at(g);
        final fade = f > 0.75 ? (1 - f) / 0.25 : 1.0;
        final src = p.sprite.src;
        _xf.add(ui.RSTransform.fromComponents(
          rotation: p.angle + p.spin * g,
          scale: s,
          anchorX: src.width / 2,
          anchorY: src.height / 2,
          translateX: x,
          translateY: y,
        ));
        _src.add(src);
        _col.add(ui.Color.fromRGBO(255, 255, 255, (a * fade).clamp(0.0, 1.0)));
      }
    }
    flush();
    if (shift != 0) canvas.restore();
  }

  @override
  void onRemove() {
    game.finales--;
    super.onRemove();
  }
}
