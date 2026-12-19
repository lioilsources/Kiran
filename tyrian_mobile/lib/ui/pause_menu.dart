import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';

import '../game/platform_config.dart' as platform;
import '../game/tyrian_game.dart';
import '../input/gamepad_input.dart';
import '../l10n/l10n.dart';
import '../services/music_service.dart';
import '../services/save_service.dart';
import '../services/sound_service.dart';
import '../services/telemetry_service.dart';
import '../systems/dev_type.dart';
import '../systems/tutor.dart';
import '../systems/weapon_family.dart';

/// Pause overlay: Resume / weapons / Skins / sound toggles / Quit, navigable by pad and
/// keyboard, tappable on touch. Replaces the bare dim Container — a pad-only
/// player previously had nothing to interact with while paused (Steam Fix 6);
/// the OSD strip stays for touch muscle memory.
class PauseMenu extends StatefulWidget {
  final TyrianGame game;
  final VoidCallback onResume;
  final VoidCallback onSkins;
  final Future<void> Function()? onQuit;

  const PauseMenu({
    super.key,
    required this.game,
    required this.onResume,
    required this.onSkins,
    this.onQuit,
  });

  @override
  State<PauseMenu> createState() => _PauseMenuState();
}

class _PauseMenuState extends State<PauseMenu> {
  final _focusNode = FocusNode();
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  int _index = 0;
  bool _prevUp = false, _prevDown = false, _prevConfirm = false, _prevBack = false;

  List<(String, VoidCallback)> get _items => [
        (context.l10n.resume, widget.onResume),
        for (final slot in _switchable) (_weaponLabel(slot), () => _cycle(slot)),
        (context.l10n.skins, widget.onSkins),
        (SoundService.instance.muted ? context.l10n.soundOff : context.l10n.soundOn,
            () => setState(SoundService.instance.toggleMute)),
        (MusicService.instance.muted ? context.l10n.musicOff : context.l10n.musicOn,
            () => setState(MusicService.instance.toggleMute)),
        // Anonymous statistics (Prompts/33): off takes effect at once. Only
        // a build that can send anything (key and host set) shows it.
        if (TelemetryService.instance.active)
          (TelemetryService.instance.enabled ? context.l10n.statsOn : context.l10n.statsOff,
              () => setState(() => TelemetryService.instance
                  .setEnabled(!TelemetryService.instance.enabled))),
        // Store page, never the native sheet (store rules forbid a button
        // that calls it). Desktop has no store listing to rate.
        if (!platform.isDesktop)
          (context.l10n.rateApp, Ol1nLiveOps.review.openStorePage),
        if (widget.onQuit != null) (context.l10n.quitToDesktop, () => widget.onQuit!()),
      ];

  /// Slots with another owned weapon to switch to. Buying and upgrading stay
  /// in the ComCenter after the level (plan 35).
  List<WeaponSlot> get _switchable => [
        for (final slot in const [
          WeaponSlot.frontGun,
          WeaponSlot.leftGun,
          WeaponSlot.rightGun,
        ])
          if (_owned(slot) > (widget.game.vessel.getDevice(slot) == null ? 0 : 1))
            slot,
      ];

  int _owned(WeaponSlot slot) => widget.game.vessel.ownedFor(slot).length;

  String _weaponLabel(WeaponSlot slot) {
    final l = context.l10n;
    final name = switch (slot) {
      WeaponSlot.leftGun => l.slotLeft,
      WeaponSlot.rightGun => l.slotRight,
      _ => l.slotFront,
    };
    final d = widget.game.vessel.getDevice(slot);
    if (d == null) return '${name.toUpperCase()}: –';
    final family = weaponFamilyFromImgName(d.imgName);
    final weapon = family == null ? d.name : Tutor.familyName(family, l);
    return '${name.toUpperCase()}: ${weapon.toUpperCase()} ${d.level}';
  }

  void _cycle(WeaponSlot slot) {
    final fitted = widget.game.vessel.cycleWeapon(slot);
    if (fitted == null) return;
    unawaited(SaveService.saveFitted(slot.index, fitted.name));
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    if (platform.isDesktop) {
      _pollTimer = Timer.periodic(
          const Duration(milliseconds: 16), (_) => _pollGamepad());
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final confirm = gp.buttonB;
    final back = gp.buttonA || gp.back;
    if (up && !_prevUp) setState(() => _index = (_index - 1).clamp(0, _items.length - 1));
    if (down && !_prevDown) setState(() => _index = (_index + 1).clamp(0, _items.length - 1));
    if (confirm && !_prevConfirm) _items[_index].$2();
    if (back && !_prevBack) widget.onResume();
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (k == LogicalKeyboardKey.arrowUp) {
      setState(() => _index = (_index - 1).clamp(0, _items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowDown) {
      setState(() => _index = (_index + 1).clamp(0, _items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.space) {
      _items[_index].$2();
      return KeyEventResult.handled;
    }
    // Escape reaches TyrianGame's own handler, which resumes — don't eat it.
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final items = _items;
    return Positioned.fill(
      child: Focus(
        focusNode: _focusNode,
        autofocus: true,
        onKeyEvent: _onKey,
        child: Container(
          color: Colors.black54,
          alignment: Alignment.center,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 32),
            decoration: BoxDecoration(
              color: const Color(0xEE0a0a1e),
              border: Border.all(color: Colors.cyanAccent.withAlpha(120)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(context.l10n.paused,
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 6,
                    )),
                const SizedBox(height: 24),
                for (int i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: InkWell(
                      onTap: items[i].$2,
                      child: Text(
                        items[i].$1,
                        style: TextStyle(
                          color: i == _index ? Colors.cyanAccent : Colors.white70,
                          fontSize: 18,
                          fontWeight:
                              i == _index ? FontWeight.bold : FontWeight.normal,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
