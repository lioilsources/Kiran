import 'dart:async';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;
import '../input/gamepad_input.dart';
import '../l10n/l10n.dart';
import '../web/web_demo.dart';

/// End of a demo (lib/game/demo.dart): what the full game has and the way to
/// it, then the way back into the demo.
class DemoEnd extends StatefulWidget {
  /// The way back in: its label and where it leads. Null when the save is
  /// already past the demo, where going back would rewind the full game.
  final (String, VoidCallback)? again;

  /// A title and a line of its own, for an end that was won: the boss fight.
  final (String, String)? result;
  final VoidCallback onMainMenu;
  final VoidCallback onFullGame;

  const DemoEnd({
    super.key,
    required this.again,
    this.result,
    required this.onMainMenu,
    this.onFullGame = openFullGame,
  });

  @override
  State<DemoEnd> createState() => _DemoEndState();
}

class _DemoEndState extends State<DemoEnd> {
  final _focusNode = FocusNode();
  final _gamepad = GamepadInput();
  Timer? _poll;
  int _index = 0;
  // True until the first poll: a button still held is no press.
  bool _prevUp = true, _prevDown = true, _prevConfirm = true, _prevBack = true;

  List<(String, VoidCallback)> get _items {
    final l = context.l10n;
    return [
      if (kIsWeb) ...[
        (l.webDemoGetApp, widget.onFullGame),
        ('App Store', () => openUrl(appStoreUrl)),
        ('Google Play', () => openUrl(playStoreUrl)),
      ] else
        (l.demoGetFull, widget.onFullGame),
      ?widget.again,
      (l.mainMenu, widget.onMainMenu),
    ];
  }

  @override
  void initState() {
    super.initState();
    if (platform.padCapable) {
      _poll = Timer.periodic(
        const Duration(milliseconds: 16),
        (_) => _pollGamepad(),
      );
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _move(int d) =>
      setState(() => _index = (_index + d).clamp(0, _items.length - 1));

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final confirm = gp.menuConfirm || gp.start;
    final back = gp.menuBack;
    if (up && !_prevUp) _move(-1);
    if (down && !_prevDown) _move(1);
    if (confirm && !_prevConfirm) {
      _items[_index].$2();
    } else if (back && !_prevBack) {
      widget.onMainMenu();
    }
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowUp || LogicalKeyboardKey.keyW:
        _move(-1);
      case LogicalKeyboardKey.arrowDown || LogicalKeyboardKey.keyS:
        _move(1);
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.space:
        _items[_index].$2();
      case LogicalKeyboardKey.escape:
        widget.onMainMenu();
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Container(
        color: Colors.black87,
        alignment: Alignment.center,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.result?.$1 ??
                      (kIsWeb ? l.webDemoEndTitle : l.demoEndTitle),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                if (widget.result case (_, final line)) ...[
                  const SizedBox(height: 8),
                  Text(
                    line,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Color(0xFFFFE070),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  kIsWeb ? l.webDemoEndBody : l.demoFullGame,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 12),
                for (final (i, item) in _items.indexed) _button(i, item),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The full game's button is filled, the cursor is the white frame.
  Widget _button(int i, (String, VoidCallback) item) {
    final primary = i == 0;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: InkWell(
        onTap: item.$2,
        canRequestFocus: false,
        child: Container(
          width: 340,
          constraints: const BoxConstraints(minHeight: 48),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: primary ? Colors.cyanAccent : Colors.black,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: i == _index ? Colors.white : Colors.cyanAccent,
              width: i == _index ? 4 : 1,
            ),
          ),
          child: Text(
            item.$1,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: primary ? Colors.black : Colors.cyanAccent,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
