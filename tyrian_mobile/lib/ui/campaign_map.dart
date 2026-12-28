import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;
import '../game/tyrian_game.dart';
import '../input/gamepad_input.dart';
import '../input/last_input.dart';
import '../input/stick_repeater.dart';
import '../services/asset_library.dart';
import '../systems/campaign.dart';
import '../systems/campaign_curriculum.dart';
import 'campaign_backdrop.dart';
import 'campaign_result.dart';
import 'comcenter/cc_style.dart';
import 'sigil_glyph.dart';
import 'skin_selector.dart' show SkinShopSection, SkinShopSectionState;
import 'ui_theme.dart';
import '../l10n/l10n.dart';
import '../web/web_demo.dart' show openFullGame;

/// Vertical spacing between nodes on the route.
const double _nodeGap = 96;

/// Padding above the first node and below the last.
const double _routePad = 70;

/// Where node [i] sits on a canvas [size] wide and tall.
///
/// The route runs bottom to top: the first node is at the bottom of the
/// scroll, deep space is up. X serpentines so the line has somewhere to bend,
/// which is what makes it read as a route rather than a list.
Offset _nodeCenter(int i, Size size) {
  final y = size.height - _routePad - i * _nodeGap;
  final x = size.width / 2 + sin(i * 0.9) * (size.width * 0.27);
  return Offset(x, y);
}

double _routeHeight(int count) => _routePad * 2 + (count - 1) * _nodeGap;

/// The campaign route between missions: what is cleared, what is open, what
/// is still dark. Pick a node to read its briefing, then launch it through
/// the Com Center.
class CampaignMapScreen extends StatefulWidget {
  final TyrianGame game;
  final void Function(int nodeIndex) onLaunch;
  final VoidCallback onBack;

  /// Opens a sigil lesson that is due before the next node.
  final void Function(CurriculumStep step)? onLesson;

  /// Starts the campaign over from mission 1.
  final Future<void> Function()? onRestart;

  /// Where a mission beyond the demo leads instead.
  final VoidCallback onFullGame;

  const CampaignMapScreen({
    super.key,
    required this.game,
    required this.onLaunch,
    required this.onBack,
    this.onLesson,
    this.onRestart,
    this.onFullGame = openFullGame,
  });

  @override
  State<CampaignMapScreen> createState() => _CampaignMapScreenState();
}

class _CampaignMapScreenState extends State<CampaignMapScreen> {
  late UiTheme _theme;
  late int _focus;
  final _focusNode = FocusNode();
  final _scroll = ScrollController();

  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  bool _prevUp = false, _prevDown = false, _prevRight = true;
  // Start true so a button still held from the last mission is not a press.
  bool _prevConfirm = true, _prevBack = true, _prevSkin = true;
  bool _prevRestart = true;
  bool _prevAgain = true;

  /// The skins stand beside the map, as in the ComCenter (Prompts/38 §4.2):
  /// the map takes 80 % of a wide screen, the skins the rest. Right or Y
  /// takes the cursor over to them, left from the first column, B or Y back.
  bool _choosing = false;
  final _shop = GlobalKey<SkinShopSectionState>();
  final _skinScroll = ScrollController();
  late final StickRepeater _shopStick = StickRepeater(_moveInSkins);
  int _skinColumns = 2;

  /// A wide screen with a controller or a mouse: the map and its skins.
  bool _wide(Size size) =>
      platform.fullControls && size.width > size.height && size.width >= 600;

  void _openSkins() {
    if (!_wide(MediaQuery.sizeOf(context))) return;
    setState(() => _choosing = true);
    _shop.currentState?.focusActive();
  }

  void _closeSkins() {
    if (_shop.currentState?.switching ?? false) return;
    _shop.currentState?.setPadFocus(null);
    setState(() => _choosing = false);
  }

  void _moveInSkins(int dx, int dy) {
    final shop = _shop.currentState;
    if (shop == null || shop.switching) return;
    final col = shop.padFocusIndex % _skinColumns;
    if (dx < 0 && col == 0) return _closeSkins();
    if (dx > 0 && col == _skinColumns - 1) return;
    shop.movePadFocus(dx + dy * _skinColumns);
  }

  /// The skin in use needs no loading: back to the map with it.
  void _pickSkin() {
    final shop = _shop.currentState;
    if (shop == null || shop.switching) return;
    if (shop.focusedSkin.id == AssetLibrary.instance.skinId) {
      return _closeSkins();
    }
    shop.activatePadFocus();
  }

  CampaignState get _state => widget.game.campaign ?? CampaignState();

  @override
  void initState() {
    super.initState();
    _theme = UiTheme.forSkin(AssetLibrary.instance.skinId);
    _focus = _state.currentNode.clamp(0, kCampaignNodes.length - 1);
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
          const Duration(milliseconds: 16), (_) => _pollGamepad());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToFocus(false));
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _disarm?.cancel();
    _shopStick.dispose();
    _scroll.dispose();
    _skinScroll.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _moveFocus(int delta) {
    final next = (_focus + delta).clamp(0, kCampaignNodes.length - 1);
    if (next == _focus) return;
    setState(() => _focus = next);
    _scrollToFocus(true);
  }

  /// Keep the focused node near the middle of the viewport. The route is
  /// painted bottom-up, so node 0 sits at the far end of the scroll extent.
  void _scrollToFocus(bool animate) {
    if (!_scroll.hasClients) return;
    final viewport = _scroll.position.viewportDimension;
    final total = max(_routeHeight(kCampaignNodes.length), viewport);
    final target = (total - _routePad - _focus * _nodeGap - viewport / 2)
        .clamp(0.0, _scroll.position.maxScrollExtent);
    if (animate) {
      _scroll.animateTo(target,
          duration: const Duration(milliseconds: 180), curve: Curves.easeOut);
    } else {
      _scroll.jumpTo(target);
    }
  }

  /// The lesson that has to come before the focused node, or null. Cleared
  /// nodes can always be flown again.
  CurriculumStep? get _lessonFirst =>
      widget.onLesson == null || _state.isCompleted(_focus)
          ? null
          : widget.game.pendingLesson;

  /// The lesson of the focused node, once passed: it can be had again.
  CurriculumStep? get _lessonAgain {
    final s = CampaignCurriculum.after(_focus);
    return widget.onLesson != null &&
            widget.game.sigilsAvailable &&
            s != null &&
            _state.isCompleted(_focus) &&
            _state.lessons.contains(s.id)
        ? s
        : null;
  }

  void _repeatLesson() {
    final s = _lessonAgain;
    if (s != null) widget.onLesson!(s);
  }

  Widget _buildLessonAgain() => Align(
        alignment: AlignmentDirectional.centerEnd,
        child: InkWell(
          onTap: _repeatLesson,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ValueListenableBuilder(
              valueListenable: LastInput.device,
              builder: (context, device, _) => Text(
                '${switch (device) {
                  InputDevice.pad => '[LB] ',
                  InputDevice.keyboardMouse => '[L] ',
                  InputDevice.touch => '',
                }}${context.l10n.lessonAgain}: ${_lessonAgain!.title}',
                style: _theme.styled(TextStyle(
                  color: _theme.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                )),
              ),
            ),
          ),
        ),
      );

  /// Said once, on the first look at a campaign from before the lessons.
  late final bool _teachesNote =
      _state.upgraded && widget.game.sigilsAvailable;

  /// Starting over erases the campaign, so it takes two presses: the first
  /// arms the button for a few seconds.
  bool _restartArmed = false;
  Timer? _disarm;

  bool get _canRestart =>
      widget.onRestart != null && _state.completed.isNotEmpty;

  Future<void> _pressRestart() async {
    if (!_canRestart) return;
    _disarm?.cancel();
    if (!_restartArmed) {
      setState(() => _restartArmed = true);
      _disarm = Timer(const Duration(seconds: 4), () {
        if (mounted) setState(() => _restartArmed = false);
      });
      return;
    }
    _restartArmed = false;
    await widget.onRestart!();
    if (!mounted) return;
    setState(() => _focus = 0);
    _scrollToFocus(true);
  }

  Widget _buildRestart() {
    final col = _restartArmed ? _theme.danger : _theme.textSecondary;
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: InkWell(
        onTap: _pressRestart,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          child: ValueListenableBuilder(
            valueListenable: LastInput.device,
            builder: (context, device, _) {
              final key = switch (device) {
                InputDevice.pad => '[X] ',
                InputDevice.keyboardMouse => '[N] ',
                InputDevice.touch => '',
              };
              return Text(
                '$key${_restartArmed ? context.l10n.newCampaignConfirm : context.l10n.newCampaign}',
                style: _theme.styled(TextStyle(
                  color: col,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                )),
              );
            },
          ),
        ),
      ),
    );
  }

  void _launchFocused() {
    if (Campaign.beyondDemo(_focus)) return widget.onFullGame();
    if (!_state.isUnlocked(_focus)) return;
    final first = _lessonFirst;
    if (first != null) return widget.onLesson!(first);
    widget.onLaunch(_focus);
  }

  /// Focus whichever node was tapped. Launching stays on its own button so a
  /// stray tap on the route cannot throw the pilot into a mission.
  void _tapAt(Offset local, Size canvas) {
    for (var i = 0; i < kCampaignNodes.length; i++) {
      final c = _nodeCenter(i, canvas);
      if ((local - c).distance <= 30) {
        setState(() => _focus = i);
        return;
      }
    }
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final left = gp.dpadLeft || GamepadInput.deadzone(gp.leftStickX) < -0.5;
    final right = gp.dpadRight || GamepadInput.deadzone(gp.leftStickX) > 0.5;
    final confirm = gp.menuConfirm || gp.start;
    final back = gp.menuBack;
    final skin = gp.buttonY;
    if (_choosing) {
      _shopStick.update(
        (right ? 1 : 0) - (left ? 1 : 0),
        (down ? 1 : 0) - (up ? 1 : 0),
      );
      if (confirm && !_prevConfirm) _pickSkin();
      if ((back && !_prevBack) || (skin && !_prevSkin)) _closeSkins();
      _prevUp = up;
      _prevDown = down;
      _prevConfirm = confirm;
      _prevBack = back;
      _prevSkin = skin;
      _prevRight = right;
      return;
    }
    final restart = gp.buttonX;
    if (restart && !_prevRestart) _pressRestart();
    _prevRestart = restart;
    final again = gp.leftShoulder;
    if (again && !_prevAgain) _repeatLesson();
    _prevAgain = again;
    if (skin && !_prevSkin && platform.fullControls) _openSkins();
    if (right && !_prevRight) _openSkins();
    _prevSkin = skin;
    _prevRight = right;
    // Up the screen is forward along the route.
    if (up && !_prevUp) _moveFocus(1);
    if (down && !_prevDown) _moveFocus(-1);
    if (confirm && !_prevConfirm) _launchFocused();
    if (back && !_prevBack) widget.onBack();
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
    _prevBack = back;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    if (_choosing) {
      switch (k) {
        case LogicalKeyboardKey.arrowUp || LogicalKeyboardKey.keyW:
          _moveInSkins(0, -1);
        case LogicalKeyboardKey.arrowDown || LogicalKeyboardKey.keyS:
          _moveInSkins(0, 1);
        case LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.keyA:
          _moveInSkins(-1, 0);
        case LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.keyD:
          _moveInSkins(1, 0);
        case LogicalKeyboardKey.enter || LogicalKeyboardKey.space:
          _pickSkin();
        case LogicalKeyboardKey.escape || LogicalKeyboardKey.keyY:
          _closeSkins();
        default:
          return KeyEventResult.ignored;
      }
      return KeyEventResult.handled;
    }
    if ((k == LogicalKeyboardKey.keyY ||
            k == LogicalKeyboardKey.arrowRight ||
            k == LogicalKeyboardKey.keyD) &&
        platform.fullControls) {
      _openSkins();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyL) {
      _repeatLesson();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.keyN) {
      _pressRestart();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowUp || k == LogicalKeyboardKey.keyW) {
      _moveFocus(1);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowDown || k == LogicalKeyboardKey.keyS) {
      _moveFocus(-1);
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.space) {
      _launchFocused();
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.escape) {
      widget.onBack();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final state = _state;
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, _theme.surfaceDark],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CampaignBackdrop(nodeIndex: _focus),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, box) {
                  final map = _buildMap(state);
                  if (!_wide(box.biggest)) return map;
                  final side = (box.maxWidth * 0.2).clamp(170.0, 360.0);
                  _skinColumns = side >= 230 ? 2 : 1;
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: map),
                      SizedBox(width: side, child: _buildSkins()),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMap(CampaignState state) => Column(
            children: [
              _buildHeader(state),
              if (_canRestart && !_choosing) _buildRestart(),
              if (_teachesNote)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
                  child: Text(context.l10n.campaignTeaches,
                      style: _theme.styled(TextStyle(
                          color: _theme.accent, fontSize: 12))),
                ),
              Expanded(
                child: LayoutBuilder(
                  builder: (_, constraints) {
                    final canvas = Size(
                      constraints.maxWidth,
                      max(_routeHeight(kCampaignNodes.length),
                          constraints.maxHeight),
                    );
                    return SingleChildScrollView(
                      controller: _scroll,
                      child: GestureDetector(
                        onTapUp: (d) => _tapAt(d.localPosition, canvas),
                        child: CustomPaint(
                          size: canvas,
                          painter: _RoutePainter(
                            theme: _theme,
                            state: state,
                            focus: _focus,
                            teaches: widget.game.sigilsAvailable,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              _buildBriefing(state),
            ],
          );

  Widget _buildSkins() {
    final s = CcStyle(_theme);
    final pad = _choosing;
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 6, 6, 6),
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
      decoration: BoxDecoration(
        color: _theme.surfaceDark.withAlpha(215),
        border: Border.all(
          color: pad ? _theme.accent : _theme.accent.withAlpha(70),
          width: pad ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          s.heading(context.l10n.skins),
          const SizedBox(height: 6),
          Expanded(
            child: SingleChildScrollView(
              controller: _skinScroll,
              child: SkinShopSection(
                key: _shop,
                crossAxisCount: _skinColumns,
                dense: true,
                inMenu: true,
                onSkinChanged: (id) {
                  widget.game.refreshSprites();
                  setState(() => _theme = UiTheme.forSkin(id));
                },
              ),
            ),
          ),
          if (pad) ...[
            const SizedBox(height: 6),
            _hints([
              ('A', 'ENTER', context.l10n.hintConfirm),
              ('B', 'ESC', context.l10n.hintBack),
            ]),
          ],
        ],
      ),
    );
  }

  /// Button, key, meaning.
  Widget _hints(List<(String, String, String)> hints) =>
      ValueListenableBuilder(
        valueListenable: LastInput.device,
        builder: (_, device, _) {
          final pad = device == InputDevice.pad || platform.isMobile;
          return CcStyle(_theme).hints([
            for (final (button, key, what) in hints) (pad ? button : key, what),
          ]);
        },
      );

  Widget _buildHeader(CampaignState state) {
    final l = context.l10n;
    final controls =
        platform.fullControls && MediaQuery.sizeOf(context).width >= 700;
    var stars = 0;
    for (final s in state.stars.values) {
      stars += s.length;
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 4, 16, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: Icon(Icons.arrow_back, color: _theme.accent),
            tooltip: context.l10n.mainMenuTooltip,
          ),
          Expanded(
            child: Text(
              context.l10n.campaign,
              style: _theme.styled(TextStyle(
                color: _theme.accent,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              )),
            ),
          ),
          if (controls) ...[
            Expanded(
              flex: 2,
              child: _hints([
                ('A', 'ENTER', l.launch),
                ('Y', 'Y', l.skins),
                ('B', 'ESC', l.mainMenu),
              ]),
            ),
          ],
          Text(
            '${state.completed.length}/${kCampaignNodes.length}   ★ $stars',
            style: _theme.styled(TextStyle(
              color: _theme.textSecondary,
              fontSize: 12,
              letterSpacing: 1,
            )),
          ),
        ],
      ),
    );
  }

  Widget _buildBriefing(CampaignState state) {
    final node = kCampaignNodes[_focus];
    final open = state.isUnlocked(_focus);
    final beyond = Campaign.beyondDemo(_focus);
    final live = open || beyond;
    final done = state.isCompleted(_focus);
    final lesson = _lessonFirst;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: _theme.surfaceMid,
        border: Border(top: BorderSide(color: _theme.accent.withAlpha(90))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${_focus + 1}. ${node.caption}',
                  style: _theme.styled(TextStyle(
                    color: _theme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  )),
                ),
              ),
              Text(
                node.isBoss
                    ? context.l10n.nodeLevelBoss(node.level, 'I' * node.bossOrdinal!)
                    : context.l10n.nodeLevel(node.level),
                style: _theme.styled(TextStyle(
                  color: node.isBoss ? _theme.danger : _theme.textSecondary,
                  fontSize: 11,
                  letterSpacing: 1,
                )),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (open)
            ObjectiveLines.briefing(widget.game.objectivesFor(_focus),
                theme: _theme)
          else
            Text(
              beyond
                  ? context.l10n.demoFullGame
                  : context.l10n.nodeLockedHint,
              style: _theme.styled(TextStyle(
                color: _theme.textSecondary,
                fontSize: 12,
              )),
            ),
          const SizedBox(height: 10),
          if (_lessonAgain != null) _buildLessonAgain(),
          SizedBox(
            width: double.infinity,
            child: InkWell(
              onTap: live ? _launchFocused : null,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 11),
                decoration: BoxDecoration(
                  color: live ? _theme.surfaceLight : Colors.transparent,
                  borderRadius: BorderRadius.circular(_theme.cornerRadius),
                  border: Border.all(
                    color: live ? _theme.accent : _theme.accentDim,
                    width: live ? 2 : 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    open
                        ? (done
                            ? context.l10n.flyAgain
                            : lesson != null
                                ? context.l10n.lessonStart(lesson.title)
                                : context.l10n.launch)
                        : beyond
                            ? context.l10n.demoGetFull
                            : context.l10n.locked,
                    style: _theme.styled(TextStyle(
                      color: live ? _theme.accent : _theme.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    )),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Draws the route: the line between nodes, a marker per node, and a border
/// wherever the art zone changes.
class _RoutePainter extends CustomPainter {
  final UiTheme theme;
  final CampaignState state;
  final int focus;

  /// Show what each mission teaches.
  final bool teaches;

  _RoutePainter({
    required this.theme,
    required this.state,
    required this.focus,
    this.teaches = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _paintZoneBands(canvas, size);
    _paintRoute(canvas, size);
    for (var i = 0; i < kCampaignNodes.length; i++) {
      _paintNode(canvas, size, i);
    }
  }

  /// A hairline and a name where each art zone begins, so the route reads as
  /// passing through places. The sky behind shows the place itself.
  void _paintZoneBands(Canvas canvas, Size size) {
    var start = 0;
    for (var i = 1; i <= kCampaignNodes.length; i++) {
      final ends = i == kCampaignNodes.length ||
          kCampaignNodes[i].zone != kCampaignNodes[start].zone;
      if (!ends) continue;

      final top = _nodeCenter(i - 1, size).dy - _nodeGap * 0.5;
      final zone = kCampaignNodes[start].zone;
      canvas.drawLine(
        Offset(0, top),
        Offset(size.width, top),
        Paint()..color = theme.accent.withAlpha(40),
      );
      final label = TextPainter(
        text: TextSpan(
          text: L10n.current.zoneLabel(zone + 1),
          style: TextStyle(
            color: theme.accent.withAlpha(150),
            fontSize: 10,
            letterSpacing: 3,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: L10n.textDirection,
      )..layout();
      label.paint(canvas, Offset(10, top + 6));
      start = i;
    }
  }

  void _paintRoute(Canvas canvas, Size size) {
    for (var i = 0; i < kCampaignNodes.length - 1; i++) {
      final a = _nodeCenter(i, size);
      final b = _nodeCenter(i + 1, size);
      // Reached track is lit; the rest is the dark road ahead.
      final lit = state.isUnlocked(i + 1);
      final paint = Paint()
        ..color = lit ? theme.accent.withAlpha(140) : theme.accentDim
        ..strokeWidth = lit ? 3 : 2
        ..style = PaintingStyle.stroke;
      // Bend through the midpoint so consecutive segments meet smoothly
      // instead of showing the serpentine's corners.
      final path = Path()
        ..moveTo(a.dx, a.dy)
        ..quadraticBezierTo(a.dx, (a.dy + b.dy) / 2, (a.dx + b.dx) / 2,
            (a.dy + b.dy) / 2)
        ..quadraticBezierTo(b.dx, (a.dy + b.dy) / 2, b.dx, b.dy);
      canvas.drawPath(path, paint);
    }
  }

  void _paintNode(Canvas canvas, Size size, int i) {
    final node = kCampaignNodes[i];
    final c = _nodeCenter(i, size);
    final done = state.isCompleted(i);
    final open = state.isUnlocked(i);
    final focused = i == focus;
    final r = node.isBoss ? 26.0 : 19.0;

    // The focused boss already fills the sky behind the route.
    if (node.isBoss && !focused) _paintBossPortrait(canvas, size, c, open);

    // The sky moves behind the route: give the number a solid ground.
    canvas.drawCircle(
        c, r, Paint()..color = theme.surfaceDark.withAlpha(220));

    final Color edge;
    if (done) {
      edge = theme.success;
    } else if (open) {
      edge = theme.accent;
    } else {
      edge = theme.accentDim;
    }

    canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = done
              ? theme.success.withAlpha(45)
              : (open ? theme.surfaceLight : theme.surfaceDark));
    canvas.drawCircle(
        c,
        r,
        Paint()
          ..color = edge
          ..strokeWidth = focused ? 3 : 2
          ..style = PaintingStyle.stroke);

    // A boss wears a second ring, so the four of them stand out down the
    // whole route.
    if (node.isBoss) {
      canvas.drawCircle(
          c,
          r + 5,
          Paint()
            ..color = (open ? theme.danger : theme.accentDim).withAlpha(160)
            ..strokeWidth = 1.5
            ..style = PaintingStyle.stroke);
    }

    if (focused) {
      canvas.drawCircle(
          c,
          r + 10,
          Paint()
            ..color = theme.accent.withAlpha(60)
            ..strokeWidth = 1
            ..style = PaintingStyle.stroke);
    }

    _text(canvas, c, open ? '${i + 1}' : '🔒',
        color: open ? theme.textPrimary : theme.textSecondary,
        size: open ? 15 : 12);

    if (teaches) _paintLesson(canvas, size, c, r, i);

    // Stars sit under the marker, as many pips as the node awards.
    final earned = state.starsFor(i);
    final total = node.starObjectives.length;
    if (done && total > 0) {
      _text(canvas, Offset(c.dx, c.dy + r + 10),
          // A trick's star comes on top of the node's own.
          '${'★' * earned}${'·' * max(0, total - earned)}',
          color: earned > 0 ? theme.upgrade : theme.textSecondary, size: 11);
    }
  }

  /// What the mission teaches, on the side the boss leaves free: bright once
  /// learned, gold while its lesson waits, dark ahead.
  void _paintLesson(Canvas canvas, Size size, Offset c, double r, int i) {
    final s = CampaignCurriculum.after(i);
    if (s == null || !s.opens) return;
    final learned = state.lessons.contains(s.id);
    final due = !learned && state.isCompleted(i);
    final side = c.dx < size.width / 2 ? -1.0 : 1.0;
    final at = Offset(c.dx + side * (r + 22), c.dy);
    final spec = s.spec;
    if (spec != null && s.opensShape) {
      paintSigilGlyph(canvas, at, 30, spec, dim: !learned && !due);
    } else {
      _text(canvas, at, switch (s.id) { 'arms' => 'LB', 'wing' => 'RB', _ => '✦' },
          color: learned
              ? theme.textPrimary
              : (due ? theme.upgrade : theme.accentDim),
          size: 13);
    }
    if (due) {
      canvas.drawCircle(
          at,
          18,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = theme.upgrade);
    }
  }

  /// The boss beside its marker, on the side the route leaves free. Only a
  /// silhouette until the node is open.
  void _paintBossPortrait(Canvas canvas, Size size, Offset c, bool open) {
    final sprite = AssetLibrary.instance.getSprite('rododendron');
    if (sprite == null) return;
    final side = c.dx < size.width / 2 ? 1.0 : -1.0;
    final paint = Paint()..filterQuality = FilterQuality.medium;
    if (!open) {
      paint.colorFilter =
          ColorFilter.mode(theme.accentDim, BlendMode.srcIn);
    }
    canvas.save();
    canvas.translate(c.dx + side * 76, c.dy);
    canvas.rotate(pi);
    canvas.drawImageRect(sprite.image, sprite.src,
        Rect.fromCenter(center: Offset.zero, width: 72, height: 72), paint);
    canvas.restore();
  }

  void _text(Canvas canvas, Offset center, String s,
      {required Color color, required double size}) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(
            color: color, fontSize: size, fontWeight: FontWeight.bold),
      ),
      textDirection: L10n.textDirection,
    )..layout();
    tp.paint(canvas, center - Offset(tp.width / 2, tp.height / 2));
  }

  @override
  bool shouldRepaint(_RoutePainter old) =>
      old.focus != focus ||
      old.teaches != teaches ||
      old.state.lessons.length != state.lessons.length ||
      old.state.currentNode != state.currentNode ||
      old.state.completed.length != state.completed.length;
}
