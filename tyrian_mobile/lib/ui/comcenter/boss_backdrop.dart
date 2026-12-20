import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// The skin's boss behind the ComCenter (Prompts/38 phase 7). On the way in
/// it fills the screen and blinks once, then steps back, darkens and the
/// panels come up over it; afterwards it stays as a still. Any input skips
/// the entrance.
class BossBackdrop extends StatefulWidget {
  final String skinId;

  /// Play the entrance: once per visit to the ComCenter.
  final bool intro;

  /// The ComCenter itself, hidden while the boss looks at the player.
  final Widget child;

  const BossBackdrop({
    super.key,
    required this.skinId,
    required this.child,
    this.intro = true,
  });

  /// Off for pictures from tests, which want the panels at once.
  static bool introEnabled = true;

  /// The blink clip, an animated WebP played once.
  static String clipOf(String skinId) =>
      'assets/skins/$skinId/ui/boss_blink.webp';

  /// The still for a skin without a clip.
  static String stillOf(String skinId) =>
      'assets/skins/$skinId/ui/boss_head.webp';

  /// How light the boss stays behind the panels.
  static const settledLight = 0.6;
  static const _settle = Duration(milliseconds: 800);
  static const _zoom = 1.18;

  /// The skins' panels stay this opaque over the boss (of 255).
  static const panelAlpha = 150;

  @override
  State<BossBackdrop> createState() => BossBackdropState();
}

class BossBackdropState extends State<BossBackdrop>
    with SingleTickerProviderStateMixin {
  ui.Image? _frame;

  /// 0 while the boss blinks, 1 once it sits behind the panels.
  late final AnimationController _settle = AnimationController(
    vsync: this,
    duration: BossBackdrop._settle,
  );
  int _load = 0;

  /// The clip is on screen and running.
  bool _playing = false;

  /// The player skipped, or nothing can be shown: no clip runs any more.
  bool _skipped = false;
  Timer? _next, _late;

  /// The entrance is running: input skips it instead of acting.
  bool get intro => _playing || (_settle.isAnimating && _settle.value < 0.5);

  @override
  void initState() {
    super.initState();
    final animate = widget.intro && BossBackdrop.introEnabled;
    _settle.value = animate ? 0 : 1;
    _open(widget.skinId, animate: animate);
  }

  @override
  void didUpdateWidget(BossBackdrop old) {
    super.didUpdateWidget(old);
    if (old.skinId != widget.skinId) {
      settle();
      _open(widget.skinId, animate: false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) settle();
  }

  /// The entrance as if its clip were on screen: tests of the screens
  /// around it, which cannot wait for a real decoder.
  @visibleForTesting
  void debugHoldIntro() {
    _late?.cancel();
    setState(() {
      _playing = true;
      _settle.value = 0;
    });
  }

  /// Skip the entrance: the panels, now.
  void settle() {
    _skipped = true;
    _late?.cancel();
    if (_settle.value >= 1 && !_playing) return;
    _playing = false;
    _settle.value = 1;
    setState(() {});
  }

  Future<void> _open(String skinId, {required bool animate}) async {
    final load = ++_load;
    _next?.cancel();
    _playing = false;
    _skipped = !animate;
    // The panels wait for the boss, but not long.
    if (animate) _late = Timer(const Duration(milliseconds: 400), settle);
    ui.Codec? codec;
    try {
      final data = await rootBundle.load(BossBackdrop.clipOf(skinId));
      codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
    } catch (_) {
      // No clip: the still, without an entrance.
      try {
        final data = await rootBundle.load(BossBackdrop.stillOf(skinId));
        final still = await ui.instantiateImageCodec(data.buffer.asUint8List());
        if (!mounted || load != _load) return;
        _show((await still.getNextFrame()).image);
      } catch (_) {
        // Nothing of this skin's boss: the panels on their own.
      }
      if (mounted && load == _load) settle();
      return;
    }
    // A clip plays from its first frame to its last, which then stays.
    for (var i = 0; i < codec.frameCount; i++) {
      final f = await codec.getNextFrame();
      if (!mounted || load != _load) {
        f.image.dispose();
        return;
      }
      final last = i == codec.frameCount - 1;
      if (i == 0 && !_skipped && !last) {
        _late?.cancel();
        _playing = true;
      }
      if (!_playing && !last) {
        f.image.dispose();
        continue;
      }
      _show(f.image);
      if (_playing && !last) {
        final wait = Completer<void>();
        _next = Timer(f.duration, wait.complete);
        await wait.future;
      }
    }
    codec.dispose();
    if (!mounted || load != _load) return;
    if (_playing) {
      _playing = false;
      _settle.forward();
    }
    setState(() {});
  }

  void _show(ui.Image image) {
    if (!mounted) return image.dispose();
    setState(() {
      _frame?.dispose();
      _frame = image;
    });
  }

  @override
  void dispose() {
    _load++;
    _next?.cancel();
    _late?.cancel();
    _settle.dispose();
    _frame?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) {
      if (intro) settle();
    },
    child: AnimatedBuilder(
      animation: _settle,
      builder: (context, child) {
        final t = Curves.easeInOut.transform(_settle.value);
        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Colors.black),
            if (_frame != null)
              CustomPaint(
                painter: _HeadPainter(
                  _frame!,
                  zoom: BossBackdrop._zoom - (BossBackdrop._zoom - 1) * t,
                  light: 1 - (1 - BossBackdrop.settledLight) * t,
                ),
              ),
            Opacity(opacity: t, child: child),
          ],
        );
      },
      child: widget.child,
    ),
  );
}

class _HeadPainter extends CustomPainter {
  final ui.Image image;
  final double zoom, light;
  _HeadPainter(this.image, {required this.zoom, required this.light});

  @override
  void paint(Canvas canvas, Size size) {
    final w = image.width.toDouble(), h = image.height.toDouble();
    final k = math.max(size.width / w, size.height / h) * zoom;
    final dst = Rect.fromCenter(
      center: size.center(Offset.zero),
      width: w * k,
      height: h * k,
    );
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, w, h),
      dst,
      Paint()..filterQuality = FilterQuality.medium,
    );
    if (light < 1) {
      canvas.drawRect(
        Offset.zero & size,
        Paint()..color = Colors.black.withValues(alpha: 1 - light),
      );
    }
  }

  @override
  bool shouldRepaint(_HeadPainter old) =>
      old.image != image || old.zoom != zoom || old.light != light;
}
