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
import '../services/guide_voice.dart';
import '../systems/campaign_curriculum.dart';
import '../systems/sigils/sigil_spec.dart';
import '../systems/training/campaign_lesson.dart';
import 'guide_cast.dart';
import 'pad_picture.dart';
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
  SigilKind? _shownAbout;
  int _shownCount = 0;
  final Stopwatch _since = Stopwatch()..start();

  CampaignLesson? get _run => widget.game.talk;

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onKey);
    _timer = Timer.periodic(_tick, (_) => _step());
  }

  @override
  void dispose() {
    _timer?.cancel();
    GuideVoice.instance.stop();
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
      keys: !LastInput.pad,
      count: run.streak?.count ?? 0,
      about: run.about,
      layer: run.step.layer);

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
    final count = run.streak?.count ?? 0;
    if (run.line != _shown || run.about != _shownAbout || count != _shownCount) {
      _shown = run.line;
      _shownAbout = run.about;
      _shownCount = count;
      _full = false;
      _since.reset();
      GuideVoice.instance.speak(
          context.l10n.localeName,
          guideVoice(run.line,
              keys: !LastInput.pad,
              count: count,
              about: run.about,
              layer: run.step.layer));
    }
    final live = run.phase == CampaignLessonPhase.live;
    return Positioned.fill(
      child: LayoutBuilder(builder: (context, box) {
        final side = math.min(box.maxHeight * 0.42, 260.0);
        return Stack(children: [
          // The grid stands clear of the talk; live it shrinks out of the way.
          Align(
            alignment:
                Alignment(0, live ? -0.92 : (box.maxHeight < 400 ? -0.88 : -0.45)),
            child: IgnorePointer(
                child: run.talkOnly
                    ? _talkPad(run, side)
                    : _withPad(run, live ? side * 0.4 : side, box.maxWidth)),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, box.maxHeight < 500 ? 56 : 96),
              child: _talk(run, box.maxHeight < 500 ? 54 : 84),
            ),
          ),
        ]);
      }),
    );
  }

  /// The duel's door: what to hold there, once JAX names it.
  Widget _talkPad(CampaignLesson run, double side) =>
      LastInput.pad && run.line == GuideLine.duelDraw
          ? PadPicture(held: GuideButtons.stance, width: side * 1.2)
          : const SizedBox.shrink();

  /// The grid, and beside it the pad with the buttons this drawing takes.
  Widget _withPad(CampaignLesson run, double side, double room) {
    final grid = _grid(run, side);
    final w = math.max(side * 0.95, 120.0);
    // Symmetrical, so the grid itself stays in the middle.
    if (!LastInput.pad || room < side + 2 * (w + 24)) return grid;
    final spec = run.shown;
    final sys = run.step.system;
    final held = spec != null
        ? GuideButtons.layer(spec.layer, keys: false)
        : (sys == null ? '' : GuideButtons.system(sys, keys: false));
    return Stack(clipBehavior: Clip.none, children: [
      grid,
      Positioned(
        right: -(w + 20),
        top: 0,
        child: PadPicture(
          held: held,
          draws: spec != null || sys == CampaignSystem.mega,
          width: w,
        ),
      ),
    ]);
  }

  Widget _grid(CampaignLesson run, double side) {
    final spec = run.shown;
    final hue = spec == null
        ? const Color(0xFFFFE070)
        : SigilHud.layerColors[spec.layer]!;
    final rec = widget.game.vessel.caster.recognizer;
    final counting = run.phase == CampaignLessonPhase.live ||
        run.phase == CampaignLessonPhase.done;
    final row = Row(mainAxisSize: MainAxisSize.min, children: [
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
          if (spec == null)
            _button(run, side)
          else
            SigilGlyph(
                spec: spec,
                size: side,
                dim: true,
                keys: !LastInput.pad && platform.isDesktop),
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
          child: Text('${run.streak!.count}/${run.streak!.needed}',
              style: const TextStyle(
                  color: Color(0xFFFFE070),
                  fontSize: 40,
                  fontWeight: FontWeight.w900)),
        ),
    ]);
    if (counting) return row;
    // Its name, and what to hold for it: the grid alone does not say which
    // layer it is on.
    final hold = spec == null
        ? ''
        : GuideButtons.layer(spec.layer, keys: !LastInput.pad);
    return Column(mainAxisSize: MainAxisSize.min, children: [
      row,
      const SizedBox(height: 4),
      Text(
        '${hold.isEmpty ? '' : '$hold + '}${spec?.name ?? run.step.title}',
        key: const ValueKey('lesson-name'),
        style: TextStyle(
            color: hue,
            fontSize: 15,
            fontWeight: FontWeight.w900,
            letterSpacing: 2),
      ),
    ]);
  }

  /// A system has no shape: the button it lives on stands in the grid.
  Widget _button(CampaignLesson run, double side) {
    final sys = run.step.system;
    final keys = !LastInput.pad;
    // FLOW has no button of its own, only the one that breaks a sigil off.
    final text = sys == null || sys == CampaignSystem.flow
        ? run.step.title
        : (keys && sys == CampaignSystem.overstream
            ? 'Q / E'
            : GuideButtons.system(sys, keys: keys));
    return Center(
      child: Padding(
        padding: EdgeInsets.all(side * 0.12),
        child: FittedBox(
          child: Text(text.replaceAll(' + ', '\n+\n'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                  color: Color(0xFFFFE070),
                  fontSize: 64,
                  height: 1,
                  fontWeight: FontWeight.w900)),
        ),
      ),
    );
  }

  /// [face]: the side of the speaker's portrait.
  Widget _talk(CampaignLesson run, double face) {
    final who = run.line.speaker;
    final text = _text(run);
    final n = _full ? text.length : _typed(text);
    final jax = who == GuideSpeaker.jax;
    final name = Container(
      width: face,
      height: face + 15,
      clipBehavior: Clip.antiAlias,
      foregroundDecoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: who.color, width: 1.5),
      ),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
      child: Column(children: [
        Expanded(
          child: Image.asset(who.portrait,
              width: face,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true),
        ),
        Container(
          width: double.infinity,
          height: 15,
          alignment: Alignment.center,
          color: who.color,
          child: Text(who.label,
              textScaler: TextScaler.noScaling,
              style: const TextStyle(
                  color: Color(0xFF0A0E18),
                  fontSize: 11,
                  height: 1.1,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2)),
        ),
      ]),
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
