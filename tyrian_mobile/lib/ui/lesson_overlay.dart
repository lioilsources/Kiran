import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;
import '../game/tyrian_game.dart';
import '../input/gamepad_input.dart';
import '../input/last_input.dart';
import '../l10n/l10n.dart';
import '../rendering/sigil_hud.dart';
import '../systems/training/campaign_lesson.dart';
import 'guide_cast.dart';
import 'sigil_glyph.dart';

/// The campaign's sigil lesson over the field (Prompts/40 §3.5): a big grid
/// the sigil is drawn on — by the ghost, then by the player — and JAX and
/// MIRA talking under it.
class LessonOverlay extends StatefulWidget {
  final TyrianGame game;
  final VoidCallback onFinished;
  const LessonOverlay({super.key, required this.game, required this.onFinished});

  @override
  State<LessonOverlay> createState() => _LessonOverlayState();
}

class _LessonOverlayState extends State<LessonOverlay> {
  static const _tick = Duration(milliseconds: 16);

  /// Characters a second the talk types out.
  static const double _typing = 45;

  final GamepadInput _gamepad = GamepadInput();
  Timer? _timer;
  bool _prevConfirm = true;
  bool _closed = false;

  GuideLine? _shown;
  int _shownCount = 0;
  final Stopwatch _since = Stopwatch()..start();

  CampaignLesson? get _run => widget.game.lessonRun;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    _timer = Timer.periodic(_tick, (_) => _step());
  }

  @override
  void dispose() {
    _timer?.cancel();
    HardwareKeyboard.instance.removeHandler(_onKey);
    super.dispose();
  }

  /// Enter only: space is the trigger.
  bool _onKey(KeyEvent e) {
    if (e is! KeyDownEvent) return false;
    if (e.logicalKey != LogicalKeyboardKey.enter &&
        e.logicalKey != LogicalKeyboardKey.numpadEnter) {
      return false;
    }
    _confirm();
    return true;
  }

  void _step() async {
    if (platform.padCapable) {
      await _gamepad.poll();
      if (!mounted) return;
      final now = _gamepad.primary.buttonA;
      if (now && !_prevConfirm) _confirm();
      _prevConfirm = now;
    }
    if (mounted) setState(() {});
  }

  String _text(CampaignLesson run) => guideText(run.line, context.l10n,
      keys: !LastInput.pad, count: run.streak.count);

  int _typed(String text) =>
      math.min(text.length, (_since.elapsedMilliseconds * _typing / 1000).floor());

  /// The first press finishes the sentence, the next moves the talk on.
  void _confirm() {
    final run = _run;
    if (run == null || _closed || !run.waitsForConfirm) return;
    if (!_full && _typed(_text(run)) < _text(run).length) {
      _full = true;
      return;
    }
    widget.game.confirmLesson();
    if (run.finished) {
      _closed = true;
      widget.onFinished();
    }
  }

  bool _full = false;

  @override
  Widget build(BuildContext context) {
    final run = _run;
    if (run == null) return const SizedBox.shrink();
    if (run.line != _shown || run.streak.count != _shownCount) {
      _shown = run.line;
      _shownCount = run.streak.count;
      _full = false;
      _since.reset();
    }
    final live = run.phase == CampaignLessonPhase.live;
    return Positioned.fill(
      child: LayoutBuilder(builder: (context, box) {
        final side = math.min(box.maxHeight * 0.42, 260.0);
        return Stack(children: [
          // The grid stands clear of the talk; live it shrinks out of the way.
          Align(
            alignment: live ? const Alignment(0, -0.92) : const Alignment(0, -0.45),
            child: IgnorePointer(child: _grid(run, live ? side * 0.4 : side)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, box.maxHeight < 500 ? 56 : 96),
              child: _talk(run),
            ),
          ),
        ]);
      }),
    );
  }

  Widget _grid(CampaignLesson run, double side) {
    final hue = SigilHud.layerColors[run.spec.layer]!;
    final rec = widget.game.vessel.caster.recognizer;
    final counting = run.phase == CampaignLessonPhase.live ||
        run.phase == CampaignLessonPhase.done;
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(
        key: const ValueKey('lesson-grid'),
        width: side,
        height: side,
        decoration: BoxDecoration(
          color: const Color(0xA0050A14),
          borderRadius: BorderRadius.circular(side * 0.08),
          border: Border.all(color: hue.withValues(alpha: 0.5)),
        ),
        child: Stack(children: [
          SigilGlyph(spec: run.spec, size: side, dim: true),
          CustomPaint(
            size: Size.square(side),
            painter: _StrokePainter(
                rec.drawing ? List.of(rec.trail) : const [], hue),
          ),
        ]),
      ),
      if (counting)
        Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Text('${run.streak.count}/${run.streak.needed}',
              style: const TextStyle(
                  color: Color(0xFFFFE070),
                  fontSize: 40,
                  fontWeight: FontWeight.w900)),
        ),
    ]);
  }

  Widget _talk(CampaignLesson run) {
    final who = run.line.speaker;
    final text = _text(run);
    final n = _full ? text.length : _typed(text);
    final jax = who == GuideSpeaker.jax;
    final name = Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: who.color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(who.label,
          style: const TextStyle(
              color: Color(0xFF0A0E18),
              fontSize: 14,
              fontWeight: FontWeight.w900,
              letterSpacing: 2)),
    );
    return GestureDetector(
      onTap: _confirm,
      child: Container(
        key: const ValueKey('lesson-talk'),
        constraints: const BoxConstraints(maxWidth: 640),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xE0080C16),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: who.color.withValues(alpha: 0.7)),
        ),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            if (jax) ...[name, const SizedBox(width: 12)],
            // The whole line lays out from the start, so the box never jumps.
            Expanded(
              child: Text.rich(
                TextSpan(children: [
                  TextSpan(text: text.substring(0, n)),
                  TextSpan(
                      text: text.substring(n),
                      style: const TextStyle(color: Colors.transparent)),
                ]),
                textAlign: jax ? TextAlign.start : TextAlign.end,
                style: const TextStyle(
                    color: Colors.white, fontSize: 17, height: 1.25),
              ),
            ),
            if (!jax) ...[const SizedBox(width: 12), name],
          ]),
          if (run.waitsForConfirm)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                  '${LastInput.pad ? 'A' : '⏎'}  ${context.l10n.lessonNext}',
                  style: TextStyle(
                      color: who.color.withValues(alpha: 0.9),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5)),
            ),
        ]),
      ),
    );
  }
}

/// The stroke being drawn, on the same grid as [SigilGlyph].
class _StrokePainter extends CustomPainter {
  final List<(double, double)> trail;
  final Color hue;
  _StrokePainter(this.trail, this.hue);

  @override
  void paint(Canvas canvas, Size s) {
    if (trail.length < 2) return;
    final path = Path();
    for (var i = 0; i < trail.length; i++) {
      final (sx, sy) = platform.gameToScreen(trail[i].$1, trail[i].$2);
      final r = s.width * 0.4;
      final p = Offset(s.width / 2 + sx * r, s.height / 2 + sy * r);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = s.width * 0.05
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = hue);
  }

  @override
  bool shouldRepaint(_StrokePainter old) => true;
}
