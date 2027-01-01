import 'dart:async';
import 'dart:io' show exit;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:window_manager/window_manager.dart';

import '../game/challenge.dart';
import '../game/platform_config.dart' as platform;
import '../game/telemetry_probe.dart';
import '../input/gamepad_input.dart';
import '../input/last_input.dart';
import '../input/stick_repeater.dart';
import '../l10n/l10n.dart';
import '../l10n/language_choice.dart';
import '../services/asset_library.dart';
import '../services/save_service.dart';
import '../systems/campaign.dart';
import '../systems/sector.dart';
import 'comcenter/canvas.dart';
import 'comcenter/cc_style.dart';
import 'skin_selector.dart' show SkinShopSection, SkinShopSectionState;
import 'ui_theme.dart';

enum MenuMode { campaign, bossFight, endless, arena }

enum _Zone { modes, skins, options }

enum _Option { difficulty, language, quit }

/// The main menu with full controls (Prompts/38 §4.1): the modes are buttons
/// and a skin is only a look, so picking one starts nothing. A phone without
/// a controller keeps [SkinSelector], where a tap on a skin plays.
class MainMenu extends StatefulWidget {
  final VoidCallback onEndless;
  final VoidCallback? onCampaign, onArena;

  /// The Steam demo's boss fight; null everywhere else.
  final VoidCallback? onBossFight;

  /// The skin was switched and its art is in.
  final VoidCallback onSkinChanged;

  const MainMenu({
    super.key,
    required this.onEndless,
    required this.onCampaign,
    required this.onArena,
    this.onBossFight,
    required this.onSkinChanged,
  });

  static const modeKey = 'last_mode';

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  _Zone _zone = _Zone.modes;
  MenuMode _mode = MenuMode.campaign;
  int _option = 0;

  /// The modes' column and the options stand beside the grid, not around it.
  bool _side = false;

  String _campaignStatus = '1/${kCampaignNodes.length}';
  int _endlessLevel = 1;

  final _shop = GlobalKey<SkinShopSectionState>();
  final _scroll = ScrollController();
  final _focusNode = FocusNode();
  final _gamepad = GamepadInput();
  late final StickRepeater _stick = StickRepeater(_move);
  Timer? _poll;
  // True until the first poll: a button still held is no press.
  bool _prevConfirm = true, _prevStart = true, _prevBack = true;
  bool _prevLb = true, _prevRb = true;

  int get _columns => _side ? 4 : 6;
  bool get _busy => _shop.currentState?.switching ?? false;

  List<MenuMode> get _modes => [
    if (widget.onCampaign != null) MenuMode.campaign,
    if (widget.onBossFight != null) MenuMode.bossFight,
    MenuMode.endless,
    if (widget.onArena != null) MenuMode.arena,
  ];

  List<_Option> get _options => [
    _Option.difficulty,
    _Option.language,
    if (platform.canQuit) _Option.quit,
  ];

  @override
  void initState() {
    super.initState();
    _loadStatus();
    _poll = Timer.periodic(
      const Duration(milliseconds: 16),
      (_) => _pollGamepad(),
    );
  }

  @override
  void dispose() {
    _poll?.cancel();
    _stick.dispose();
    _scroll.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _loadStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final last = prefs.getString(MainMenu.modeKey);
    final campaign = await SaveService.loadCampaignState();
    final run = await SaveService.loadGameState();
    if (!mounted) return;
    setState(() {
      _mode = _modes.firstWhere(
        (m) => m.name == last,
        orElse: () => _modes.first,
      );
      if (campaign != null) {
        final node = CampaignState.fromJson(campaign).currentNode;
        _campaignStatus =
            '${(node + 1).clamp(1, kCampaignNodes.length)}'
            '/${kCampaignNodes.length}';
      }
      if (run != null) {
        final raw = (run['level'] as num?)?.toInt() ?? 0;
        final version = (run['saveVersion'] as num?)?.toInt() ?? 1;
        _endlessLevel = Sector.levelForIndex(
          version >= SaveService.saveVersion
              ? raw
              : Sector.migrateLegacyIndex(raw),
        );
      }
    });
  }

  // ── Actions ──

  Future<void> _run(MenuMode m) async {
    if (_busy) return;
    final start = switch (m) {
      MenuMode.campaign => widget.onCampaign!,
      MenuMode.bossFight => widget.onBossFight!,
      MenuMode.endless => widget.onEndless,
      MenuMode.arena => widget.onArena!,
    };
    setState(() => _mode = m);
    start();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(MainMenu.modeKey, m.name);
  }

  Future<void> _quit() async {
    await TelemetryProbe.quit('menu');
    await windowManager.destroy();
    exit(0);
  }

  /// DIFFICULTY and LANGUAGE are steppers, saved at once.
  void _step(_Option o, int dir) {
    switch (o) {
      case _Option.difficulty:
        Challenge.select(
          dir < 0 ? Challenge.selected.previous : Challenge.selected.next,
        );
      case _Option.language:
        LanguageChoice.step(dir);
      case _Option.quit:
        return;
    }
    setState(() {});
  }

  /// The hidden tier, found by a long press as in [SkinSelector].
  void _unlockLord() {
    if (Challenge.lordUnlocked) return;
    Challenge.unlockLord();
    Challenge.select(Challenge.lord);
    setState(() {});
  }

  void _confirm() {
    if (_busy) return;
    switch (_zone) {
      case _Zone.modes:
        _run(_mode);
      case _Zone.skins:
        _shop.currentState?.activatePadFocus();
      case _Zone.options:
        final o = _options[_option];
        o == _Option.quit ? _quit() : _step(o, 1);
    }
  }

  // ── The cursor ──

  void _enter(_Zone z) {
    final shop = _shop.currentState;
    setState(() => _zone = z);
    z == _Zone.skins ? shop?.focusActive() : shop?.setPadFocus(null);
  }

  void _cycleMode(int delta) {
    final i = (_modes.indexOf(_mode) + delta) % _modes.length;
    setState(() => _mode = _modes[i]);
  }

  void _move(int dx, int dy) {
    if (_busy) return;
    switch (_zone) {
      case _Zone.modes:
        final along = _side ? dy : dx;
        final i = _modes.indexOf(_mode) + along;
        if (along != 0 && i >= 0 && i < _modes.length) {
          setState(() => _mode = _modes[i]);
        } else if (_side) {
          if (dx < 0) _enter(_Zone.skins);
          if (dy > 0) {
            _option = 0;
            _enter(_Zone.options);
          }
        } else if (dy > 0) {
          _enter(_Zone.skins);
        }
      case _Zone.skins:
        _moveInSkins(dx, dy);
      case _Zone.options:
        if (dx != 0 && _options[_option] != _Option.quit) {
          return _step(_options[_option], dx);
        }
        if (dx < 0 && _side) return _enter(_Zone.skins);
        final i = _option + dy;
        if (i < 0) return _enter(_side ? _Zone.modes : _Zone.skins);
        if (i < _options.length) setState(() => _option = i);
    }
  }

  void _moveInSkins(int dx, int dy) {
    final shop = _shop.currentState;
    if (shop == null) return;
    final i = shop.padFocusIndex, col = i % _columns;
    if (dx < 0 && col == 0) return;
    if (dx > 0 && (col == _columns - 1 || i == shop.cardCount - 1)) {
      if (_side) _enter(_Zone.modes);
      return;
    }
    if (shop.movePadFocus(dx + dy * _columns) || dy == 0 || _side) return;
    _option = 0;
    _enter(dy < 0 ? _Zone.modes : _Zone.options);
  }

  static int _sign(double v) {
    final d = GamepadInput.deadzone(v);
    return d > 0.5 ? 1 : (d < -0.5 ? -1 : 0);
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final dpadX = (gp.dpadRight ? 1 : 0) - (gp.dpadLeft ? 1 : 0);
    final dpadY = (gp.dpadDown ? 1 : 0) - (gp.dpadUp ? 1 : 0);
    _stick.update(
      dpadX != 0 ? dpadX : _sign(gp.leftStickX),
      dpadY != 0 ? dpadY : _sign(gp.leftStickY),
    );
    final confirm = gp.menuConfirm, back = gp.menuBack, start = gp.start;
    final lb = gp.leftShoulder, rb = gp.rightShoulder;
    if (confirm && !_prevConfirm) _confirm();
    if (start && !_prevStart) _run(_mode);
    if (back && !_prevBack && !_busy) _enter(_Zone.modes);
    if (lb && !_prevLb) _cycleMode(-1);
    if (rb && !_prevRb) _cycleMode(1);
    _prevConfirm = confirm;
    _prevBack = back;
    _prevStart = start;
    _prevLb = lb;
    _prevRb = rb;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.keyA:
        _move(-1, 0);
      case LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.keyD:
        _move(1, 0);
      case LogicalKeyboardKey.arrowUp || LogicalKeyboardKey.keyW:
        _move(0, -1);
      case LogicalKeyboardKey.arrowDown || LogicalKeyboardKey.keyS:
        _move(0, 1);
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.space:
        _confirm();
      case LogicalKeyboardKey.tab:
        // The keyboard has no Start, so Tab also brings the cursor along.
        _cycleMode(HardwareKeyboard.instance.isShiftPressed ? -1 : 1);
        _enter(_Zone.modes);
      case LogicalKeyboardKey.escape when platform.canQuit:
        _quit();
      default:
        return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  // ── Drawing ──

  @override
  Widget build(BuildContext context) {
    final s = CcStyle(UiTheme.forSkin(AssetLibrary.instance.skinId));
    final window = MediaQuery.sizeOf(context);
    final canvas = platform.isDesktop && ComCenterCanvas.fits(window);
    _side = window.height < 560;
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _onKey,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(s.theme.surfaceDark, s.theme.accent, 0.12)!,
              const Color(0xFF000010),
            ],
          ),
        ),
        child: SafeArea(
          child: MediaQuery.withNoTextScaling(
            child: canvas
                ? ComCenterCanvasView(builder: (context, _) => _layout(s))
                : _layout(s),
          ),
        ),
      ),
    );
  }

  Widget _layout(CcStyle s) {
    final l = context.l10n;
    final modes = [for (final m in _modes) _modeButton(s, l, m)];
    final options = [
      for (final (i, o) in _options.indexed) _optionRow(s, l, i, o),
    ];
    final skins = s.panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          s.heading(l.skins),
          const SizedBox(height: 4),
          Expanded(
            child: SingleChildScrollView(
              controller: _scroll,
              child: SkinShopSection(
                key: _shop,
                crossAxisCount: _columns,
                dense: true,
                inMenu: true,
                onSkinChanged: (_) {
                  widget.onSkinChanged();
                  setState(() {});
                },
              ),
            ),
          ),
        ],
      ),
      active: _zone == _Zone.skins,
    );
    final hints = ValueListenableBuilder<InputDevice>(
      valueListenable: LastInput.device,
      builder: (_, device, _) =>
          _hints(s, l, pad: device == InputDevice.pad || platform.isMobile),
    );
    if (_side) {
      return Padding(
        padding: const EdgeInsets.all(6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: skins),
                  const SizedBox(height: 6),
                  hints,
                ],
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 250,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final m in modes)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: SizedBox(height: 62, child: m),
                      ),
                    const SizedBox(height: 4),
                    ...options,
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 92,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, m) in modes.indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(child: m),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(child: skins),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: hints),
              const SizedBox(width: 16),
              SizedBox(
                width: 440,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: options,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _modeButton(CcStyle s, AppLocalizations l, MenuMode m) {
    final on = m == _mode;
    final (name, status) = switch (m) {
      MenuMode.campaign => (l.campaign, _campaignStatus),
      MenuMode.endless => (l.modeEndless, l.nodeLevel(_endlessLevel)),
      MenuMode.bossFight => (l.bossFight, null),
      MenuMode.arena => (l.arena, null),
    };
    final color = m == MenuMode.arena || m == MenuMode.bossFight
        ? const Color(0xFFFFB84D) : s.accent;
    return GestureDetector(
      key: ValueKey('mode_${m.name}'),
      behavior: HitTestBehavior.opaque,
      onTap: () => _run(m),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: s.frame(
          color.withAlpha(on ? 255 : 110),
          fill: color.withAlpha(on ? 70 : 20),
          width: on ? 2 : 1,
          focused: on && _zone == _Zone.modes,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            s.txt(name, size: _side ? 18 : 24, bold: true, color: color),
            if (status != null) s.txt(status, size: CcStyle.label),
          ],
        ),
      ),
    );
  }

  Widget _optionRow(CcStyle s, AppLocalizations l, int i, _Option o) {
    final on = _zone == _Zone.options && i == _option;
    final (name, value) = switch (o) {
      _Option.difficulty => (
        l.difficulty,
        Challenge.selected.localizedLabel(l),
      ),
      _Option.language => (
        l.language,
        switch (LanguageChoice.current.value) {
          final c? => LanguageChoice.nativeName(c),
          null => l.languageAuto,
        },
      ),
      _Option.quit => (l.quit, null),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => o == _Option.quit ? _quit() : _step(o, 1),
        onLongPress: o == _Option.difficulty ? _unlockLord : null,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: s.frame(s.accent.withAlpha(90), focused: on),
          child: Row(
            children: [
              Expanded(child: s.txt(name, color: Colors.white70, bold: true)),
              if (value != null)
                Flexible(
                  child: s.txt(
                    '‹ $value ›',
                    bold: true,
                    color: o == _Option.difficulty &&
                            Challenge.selected.isHidden
                        ? Colors.purpleAccent
                        : s.accent,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _hints(CcStyle s, AppLocalizations l, {required bool pad}) =>
      s.hints([
        (pad ? 'A' : 'ENTER', l.hintConfirm),
        if (pad)
          (
            'START',
            switch (_mode) {
              MenuMode.campaign => l.campaign,
              MenuMode.bossFight => l.bossFight,
              MenuMode.endless => l.modeEndless,
              MenuMode.arena => l.arena,
            },
          ),
        if (_modes.length > 1) (pad ? 'LB/RB' : 'TAB', l.hintMode),
      ]);
}
