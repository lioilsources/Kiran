import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;
import '../input/gamepad_input.dart';
import '../l10n/l10n.dart';
import '../systems/training/boss_rush.dart';
import 'hangar_panel.dart';
import 'mod_text.dart';

/// Which of the three lent ships flies the boss fight (Prompts/44). One
/// press starts it; each ship shows its own best time.
class RushPicker extends StatefulWidget {
  final RushShip initial;
  final Map<RushShip, double> best;
  final void Function(RushShip) onPick;
  final VoidCallback onBack;

  const RushPicker({
    super.key,
    this.initial = RushShip.dynamo,
    this.best = const {},
    required this.onPick,
    required this.onBack,
  });

  @override
  State<RushPicker> createState() => _RushPickerState();
}

class _RushPickerState extends State<RushPicker> {
  static const _gold = Color(0xFFFFE070);

  final _focusNode = FocusNode();
  final _gamepad = GamepadInput();
  Timer? _poll;
  late int _index = widget.initial.index;
  bool _picked = false;
  // True until the first poll: a button still held is no press.
  bool _prevLeft = true, _prevRight = true, _prevConfirm = true, _prevBack = true;

  @override
  void initState() {
    super.initState();
    // Autofocus gives way to whatever screen had the keys before this one.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
    if (platform.padCapable) {
      _poll = Timer.periodic(
          const Duration(milliseconds: 16), (_) => _pollGamepad());
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _move(int d) => setState(
      () => _index = (_index + d).clamp(0, RushShip.values.length - 1));

  void _pick(int i) {
    if (_picked) return;
    _picked = true;
    widget.onPick(RushShip.values[i]);
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final left = gp.dpadLeft || GamepadInput.deadzone(gp.leftStickX) < -0.5;
    final right = gp.dpadRight || GamepadInput.deadzone(gp.leftStickX) > 0.5;
    final confirm = gp.menuConfirm || gp.start;
    final back = gp.menuBack;
    if (left && !_prevLeft) _move(-1);
    if (right && !_prevRight) _move(1);
    if (confirm && !_prevConfirm) {
      _pick(_index);
    } else if (back && !_prevBack) {
      widget.onBack();
    }
    _prevLeft = left;
    _prevRight = right;
    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.keyA:
        _move(-1);
      case LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.keyD:
        _move(1);
      case LogicalKeyboardKey.enter ||
            LogicalKeyboardKey.numpadEnter ||
            LogicalKeyboardKey.space:
        _pick(_index);
      case LogicalKeyboardKey.escape:
        widget.onBack();
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: _onKey,
        child: Container(
          color: const Color(0xE6050A14),
          alignment: Alignment.center,
          child: LayoutBuilder(builder: (context, box) {
            final w = math.min(300.0, (box.maxWidth - 64) / 3);
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(
                  context.l10n.bossFight,
                  style: const TextStyle(
                      color: _gold,
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3),
                ),
                const SizedBox(height: 16),
                IntrinsicHeight(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final s in RushShip.values)
                        SizedBox(width: w, child: _card(s)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: widget.onBack,
                  child: Text(context.l10n.hintBack,
                      style: const TextStyle(color: Colors.white70)),
                ),
              ]),
            );
          }),
        ),
      );

  Widget _card(RushShip s) {
    final l = context.l10n;
    final on = s.index == _index;
    final best = widget.best[s];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: MouseRegion(
        onEnter: (_) => setState(() => _index = s.index),
        child: GestureDetector(
          key: ValueKey('rush-${s.name}'),
          onTap: () => _pick(s.index),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: on ? const Color(0xFF14233A) : const Color(0xFF0A1220),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: on ? Colors.white : Color(s.hull.tint).withValues(alpha: 0.5),
                  width: on ? 3 : 1),
            ),
            child: Column(children: [
              SizedBox(
                height: 110,
                width: double.infinity,
                child: CustomPaint(painter: HullPainter(s.hull)),
              ),
              const SizedBox(height: 10),
              Text(s.hull.name,
                  style: TextStyle(
                      color: Color(s.hull.tint),
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2)),
              const SizedBox(height: 8),
              for (final m in s.highlights) ...[
                Text(m.name,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: ModText.colorOf(m),
                        fontSize: 15,
                        fontWeight: FontWeight.bold)),
                // What the mod is for, a boss first; the rest is price.
                Text(
                    m.effects.bossCritMul > 0
                        ? l.fxBossCrit('${m.effects.bossCritMul}')
                        : ModText.effectLines(m.effects, l).first,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
              ],
              const Spacer(),
              Text(
                  best == null
                      ? '—'
                      : '${l.arenaColTime} ${BossRush.clock(best)}',
                  style: const TextStyle(
                      color: _gold, fontSize: 14, fontWeight: FontWeight.bold)),
            ]),
          ),
        ),
      ),
    );
  }
}
