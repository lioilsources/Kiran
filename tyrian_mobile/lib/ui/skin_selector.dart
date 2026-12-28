import 'dart:async';
import 'dart:io' show exit;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:window_manager/window_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/asset_library.dart';
import '../services/sound_service.dart';
import '../services/music_service.dart';
import '../services/skin_registry.dart';
import '../services/skin_store_service.dart';
import '../services/telemetry_service.dart';
import '../game/challenge.dart';
import '../game/demo.dart';
import '../game/platform_config.dart' as platform;
import '../game/telemetry_probe.dart';
import '../input/gamepad_input.dart';
import '../input/last_input.dart';
import '../l10n/l10n.dart';
import '../l10n/language_choice.dart';
import 'comcenter/cc_style.dart';
import 'skin_reveal.dart';
import 'ui_theme.dart';

/// Full-screen skin selection overlay (dark gradient, cyan accents).
class SkinSelector extends StatefulWidget {
  final VoidCallback onPlay;
  final VoidCallback? onDiscard;

  /// Adds a CAMPAIGN entry under the grid — the main menu's way into the
  /// campaign with whatever skin is currently loaded. Absent in the pause-time
  /// selector.
  final VoidCallback? onCampaign;

  /// Adds an ARENA entry: the sigil training arena (Prompts/29). The main
  /// menu passes it only where sigils exist (desktop, sigil scheme).
  final VoidCallback? onArena;

  /// Show a QUIT entry under the grid. Only the desktop main menu sets this:
  /// phones have a home button, and the pause-time selector must not offer a
  /// second, confusing exit.
  final bool showQuit;

  const SkinSelector(
      {super.key,
      required this.onPlay,
      this.onDiscard,
      this.onCampaign,
      this.onArena,
      this.showQuit = false});

  @override
  State<SkinSelector> createState() => _SkinSelectorState();
}

class _SkinSelectorState extends State<SkinSelector> {
  int _focusIndex = 0;
  Map<String, ui.Image> _previews = {};
  bool _loading = true;

  // Gamepad polling for menu navigation
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  bool _prevLeft = false;
  bool _prevRight = false;
  bool _prevUp = false;
  bool _prevDown = false;
  // Start true so the first poll ignores any button held at the time the selector opens.
  bool _prevConfirm = true;
  bool _prevDiscard = true;

  final FocusNode _focusNode = FocusNode();
  final ScrollController _gridScroll = ScrollController();
  final Map<String, GlobalKey> _cardKeys = {
    for (final s in kSkins) s.id: GlobalKey(),
  };

  /// The grid's order: owned skins first (plan 32 Q2). [_focusIndex] points
  /// into this list, and [_reorder] keeps it on the same skin when a
  /// purchase moves cards around.
  List<SkinInfo> _skins = SkinStoreService.instance.orderedSkins;

  void _reorder() {
    final focused =
        _focusIndex < _skins.length ? _skins[_focusIndex].id : null;
    _skins = SkinStoreService.instance.orderedSkins;
    if (focused == null) return;
    final i = _skins.indexWhere((s) => s.id == focused);
    if (i >= 0 && i != _focusIndex) {
      _focusIndex = i;
      _scrollToFocus();
    }
  }

  @override
  void initState() {
    super.initState();
    _loadState();
    SkinStoreService.instance.addListener(_onStoreChanged);
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
        const Duration(milliseconds: 16),
        (_) => _pollGamepad(),
      );
    }
  }

  @override
  void dispose() {
    SkinStoreService.instance.removeListener(_onStoreChanged);
    _pollTimer?.cancel();
    _focusNode.dispose();
    _gridScroll.dispose();
    super.dispose();
  }

  void _onStoreChanged() {
    if (!mounted) return;
    // A purchase started from this selector just completed — jump straight
    // into the freshly bought skin.
    final purchased = SkinStoreService.instance.takeJustPurchased();
    _reorder(); // a skin may have just become owned
    if (purchased != null) {
      _selectAndPlay(purchased);
      return;
    }
    setState(() {}); // prices arrived / pending state changed
  }

  Future<void> _loadState() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('selected_skin') ?? 'default';
    final previews = await AssetLibrary.instance.loadPreviews();
    if (mounted) {
      _skins = SkinStoreService.instance.orderedSkins;
      final idx = _skins.indexWhere((s) => s.id == saved);
      setState(() {
        _focusIndex = idx >= 0 ? idx : 0;
        _previews = previews;
        _loading = false;
      });
    }
  }

  Future<void> _selectAndPlay(String id) async {
    if (_loading) return;
    // Locked skin: every input path (tap, keyboard, gamepad) converges here,
    // so this one gate turns "select" into "buy" for skins not yet owned.
    if (!SkinStoreService.instance.isUnlocked(id)) {
      _trackTap(id, owned: false, loadMs: 0);
      SkinStoreService.instance.buy(id);
      return;
    }
    final loadTime = Stopwatch()..start();
    final reveal =
        platform.fullControls && id != AssetLibrary.instance.skinId
        ? SkinReveal.show(context, id)
        : null;
    setState(() => _loading = true);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_skin', id);
    // loadSkin re-points the game's live entities itself (see
    // AssetLibrary.onSkinAssetsChanged) — it must not wait for the audio
    // below, which can spend tens of seconds in setAsset timeouts.
    await AssetLibrary.instance.loadSkin(id);
    await SoundService.instance.loadSkin(id);
    await MusicService.instance.loadSkin(id);
    _trackTap(id, owned: true, loadMs: loadTime.elapsedMilliseconds);
    // The flight resumes only once the boss's head is off the screen.
    await reveal?.finish();
    widget.onPlay();
  }

  void _trackTap(String id, {required bool owned, required int loadMs}) =>
      TelemetryService.instance.track('skin_tap', {
        'target': id,
        'owned': owned,
        'result': owned ? 'play' : 'purchase',
        'load_ms': loadMs.clamp(0, 3600000),
        'where': widget.onDiscard == null ? 'menu' : 'pause',
      });

  /// Over a paused flight with full controls: say that picking goes on with it.
  bool get _pausedPick => widget.onDiscard != null && platform.fullControls;

  Widget _pauseHints(BuildContext context) => ValueListenableBuilder(
    valueListenable: LastInput.device,
    builder: (context, device, _) {
      final pad = device == InputDevice.pad || platform.isMobile;
      return CcStyle(UiTheme.forSkin(AssetLibrary.instance.skinId)).hints([
        (pad ? 'A' : 'ENTER', context.l10n.hintApplyResume),
        if (pad) ('B', context.l10n.hintBack),
      ]);
    },
  );

  bool get _hasQuit => widget.showQuit && platform.canQuit;
  bool get _hasCampaign => widget.onCampaign != null;
  bool get _hasArena => widget.onArena != null;

  /// Pseudo focus indices for the entries under the grid: DIFFICULTY first,
  /// then LANGUAGE, CAMPAIGN, ARENA and QUIT, each one past the last.
  int get _challengeIndex => _skins.length;
  int get _languageIndex => _skins.length + 1;
  int get _campaignIndex => _skins.length + 2;
  int get _arenaIndex => _skins.length + 2 + (_hasCampaign ? 1 : 0);
  int get _quitIndex =>
      _skins.length + 2 + (_hasCampaign ? 1 : 0) + (_hasArena ? 1 : 0);

  /// The entries below the grid, top to bottom.
  List<int> get _footer => [
        _challengeIndex,
        _languageIndex,
        if (_hasCampaign) _campaignIndex,
        if (_hasArena) _arenaIndex,
        if (_hasQuit) _quitIndex,
      ];

  /// The difficulty row is a stepper, not a button: confirm and tap step
  /// forward, left/right step either way. Persisted immediately so PLAY and
  /// CAMPAIGN both see it without any plumbing.
  void _stepChallenge(int dir) {
    final c = dir < 0 ? Challenge.selected.previous : Challenge.selected.next;
    Challenge.select(c);
    setState(() {});
  }

  /// LANGUAGE is a stepper like DIFFICULTY: AUTO, then every shipped locale.
  /// The whole app rebuilds in the new language right away.
  void _stepLanguage(int dir) {
    LanguageChoice.step(dir);
    setState(() {});
  }

  /// The hidden tier joins the stepper once it has been found — same gesture
  /// as the ComCenter cheat panel, on purpose.
  void _unlockLord() {
    if (Challenge.lordUnlocked) return;
    Challenge.unlockLord();
    Challenge.select(Challenge.lord);
    setState(() {});
  }

  Future<void> _quit() async {
    await TelemetryProbe.quit('menu');
    await windowManager.destroy();
    exit(0);
  }

  /// Confirm on whatever has focus: a skin card plays, the footer entries
  /// do their own thing.
  void _activateFocus() {
    if (_focusIndex == _challengeIndex) {
      _stepChallenge(1);
    } else if (_focusIndex == _languageIndex) {
      _stepLanguage(1);
    } else if (_hasQuit && _focusIndex == _quitIndex) {
      _quit();
    } else if (_hasCampaign && _focusIndex == _campaignIndex) {
      widget.onCampaign!();
    } else if (_hasArena && _focusIndex == _arenaIndex) {
      widget.onArena!();
    } else {
      _selectAndPlay(_skins[_focusIndex].id);
    }
  }

  void _moveFocus(int dx, int dy) {
    if (_loading) return;
    final cols = platform.isLandscape ? 4 : 2;
    final count = _skins.length;
    final footer = _footer;

    // The footer is a vertical list below the grid: down from the last row
    // lands on its first entry, up from that entry returns to the last row.
    // Left/right stay put, except on the difficulty row, where they step it.
    final fi = footer.indexOf(_focusIndex);
    if (fi >= 0) {
      if (dx != 0 && _focusIndex == _challengeIndex) {
        _stepChallenge(dx);
      } else if (dx != 0 && _focusIndex == _languageIndex) {
        _stepLanguage(dx);
      } else if (dy < 0) {
        setState(() => _focusIndex = fi == 0 ? count - 1 : footer[fi - 1]);
        if (fi == 0) _scrollToFocus();
      } else if (dy > 0 && fi + 1 < footer.length) {
        setState(() => _focusIndex = footer[fi + 1]);
      }
      return;
    }

    int row = _focusIndex ~/ cols;
    int col = _focusIndex % cols;
    final maxRow = (count - 1) ~/ cols;
    if (footer.isNotEmpty && dy > 0 && row == maxRow) {
      setState(() => _focusIndex = footer.first);
      return;
    }
    col += dx;
    row += dy;
    col = col.clamp(0, cols - 1);
    row = row.clamp(0, maxRow);
    final newIndex = (row * cols + col).clamp(0, count - 1);
    if (newIndex != _focusIndex) {
      setState(() {
        _focusIndex = newIndex;
      });
      _scrollToFocus();
    }
  }

  void _scrollToFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_focusIndex >= _skins.length) return; // footer entries have no card
      final ctx = _cardKeys[_skins[_focusIndex].id]?.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(ctx,
            alignment: 0.5,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut);
        return;
      }
      // The grid builds lazily: a card far off screen has no context yet, so
      // ensureVisible cannot find it and the cursor would leave the viewport
      // (Steam review, Full Controller Support). Scroll by row geometry
      // instead; once the card exists the next move refines it.
      if (!_gridScroll.hasClients) return;
      final pos = _gridScroll.position;
      final cols = platform.isLandscape ? 4 : 2;
      final rows = (_skins.length + cols - 1) ~/ cols;
      final rowExtent = (pos.maxScrollExtent + pos.viewportDimension) / rows;
      final row = _focusIndex ~/ cols;
      final target = (row * rowExtent - (pos.viewportDimension - rowExtent) / 2)
          .clamp(0.0, pos.maxScrollExtent);
      _gridScroll.animateTo(target,
          duration: const Duration(milliseconds: 150), curve: Curves.easeOut);
    });
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    // Don't consume edges while loading — otherwise edge detection
    // is "spent" before the UI is ready to act on it.
    if (_loading) return;
    final gp = _gamepad.primary;

    // D-pad navigation (edge-triggered)
    final left = gp.dpadLeft || GamepadInput.deadzone(gp.leftStickX) < -0.5;
    final right = gp.dpadRight || GamepadInput.deadzone(gp.leftStickX) > 0.5;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final confirm = gp.menuConfirm || gp.start;
    final discard = gp.menuBack;

    if (left && !_prevLeft) _moveFocus(-1, 0);
    if (right && !_prevRight) _moveFocus(1, 0);
    if (up && !_prevUp) _moveFocus(0, -1);
    if (down && !_prevDown) _moveFocus(0, 1);
    if (confirm && !_prevConfirm) _activateFocus();
    if (discard && !_prevDiscard) widget.onDiscard?.call();

    _prevLeft = left;
    _prevRight = right;
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
    _prevDiscard = discard;
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.keyA) {
      _moveFocus(-1, 0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight || key == LogicalKeyboardKey.keyD) {
      _moveFocus(1, 0);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.keyW) {
      _moveFocus(0, -1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown || key == LogicalKeyboardKey.keyS) {
      _moveFocus(0, 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      _activateFocus();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape && _hasQuit) {
      _quit();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0a0a2e), Color(0xFF000010)],
          ),
        ),
        child: SafeArea(
          // A phone held sideways is too short for the grid and the footer
          // stacked: the footer moves to a column on the right.
          child: LayoutBuilder(builder: (context, box) {
            final side = platform.isLandscape && box.maxHeight < 560;
            final title = Text(
                  _pausedPick ? context.l10n.changeSkin : context.l10n.selectSkin,
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                );
            final grid = Expanded(
                  child: _loading
                      ? const Center(
                          child: CircularProgressIndicator(color: Colors.cyanAccent),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: GridView.count(
                            controller: _gridScroll,
                            crossAxisCount: platform.isLandscape ? 4 : 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: platform.isLandscape ? 1.0 : 0.85,
                            children: List.generate(_skins.length, (i) => _buildSkinCard(i)),
                          ),
                        ),
                );
            final footer = <Widget>[
                SkinsAllCredit(offer: SkinStoreService.instance.skinsAllOffer),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: InkWell(
                    onTap: () => _stepChallenge(1),
                    onLongPress: _unlockLord,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _focusIndex == _challengeIndex
                              ? Colors.cyanAccent
                              : Colors.cyanAccent.withAlpha(110),
                          width: _focusIndex == _challengeIndex ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.difficulty,
                            style: TextStyle(
                              color: Colors.cyanAccent.withAlpha(140),
                              fontSize: 11,
                              letterSpacing: 3,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Text(
                            '‹ ${Challenge.selected.localizedLabel(context.l10n)} ›',
                            style: TextStyle(
                              color: Challenge.selected.isHidden
                                  ? Colors.purpleAccent
                                  : (_focusIndex == _challengeIndex
                                      ? Colors.cyanAccent
                                      : Colors.cyanAccent.withAlpha(200)),
                              fontSize: 14,
                              letterSpacing: 4,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: InkWell(
                    onTap: () => _stepLanguage(1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: _focusIndex == _languageIndex
                              ? Colors.cyanAccent
                              : Colors.cyanAccent.withAlpha(110),
                          width: _focusIndex == _languageIndex ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            context.l10n.language,
                            style: TextStyle(
                              color: Colors.cyanAccent.withAlpha(140),
                              fontSize: 11,
                              letterSpacing: 3,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Text(
                            '‹ ${_languageLabel(context)} ›',
                            style: TextStyle(
                              color: _focusIndex == _languageIndex
                                  ? Colors.cyanAccent
                                  : Colors.cyanAccent.withAlpha(200),
                              fontSize: 14,
                              letterSpacing: 2,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_hasCampaign)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: InkWell(
                      onTap: () => widget.onCampaign!(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _focusIndex == _campaignIndex
                                ? Colors.cyanAccent
                                : Colors.cyanAccent.withAlpha(110),
                            width: _focusIndex == _campaignIndex ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          context.l10n.campaign,
                          style: TextStyle(
                            color: _focusIndex == _campaignIndex
                                ? Colors.cyanAccent
                                : Colors.cyanAccent.withAlpha(200),
                            fontSize: 14,
                            letterSpacing: 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_hasArena)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: InkWell(
                      onTap: () => widget.onArena!(),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _focusIndex == _arenaIndex
                                ? const Color(0xFFFFB84D)
                                : const Color(0xFFFFB84D).withAlpha(110),
                            width: _focusIndex == _arenaIndex ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          context.l10n.arena,
                          style: TextStyle(
                            color: _focusIndex == _arenaIndex
                                ? const Color(0xFFFFB84D)
                                : const Color(0xFFFFB84D).withAlpha(200),
                            fontSize: 14,
                            letterSpacing: 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                if (_hasQuit)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: InkWell(
                      onTap: _quit,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 40, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _focusIndex == _quitIndex
                                ? Colors.cyanAccent
                                : Colors.white24,
                            width: _focusIndex == _quitIndex ? 2 : 1,
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          context.l10n.quit,
                          style: TextStyle(
                            color: _focusIndex == _quitIndex
                                ? Colors.cyanAccent
                                : Colors.white54,
                            fontSize: 14,
                            letterSpacing: 4,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                        if (SkinStoreService.instance.supported)
                  TextButton(
                    onPressed: SkinStoreService.instance.restore,
                    child: Text(
                      context.l10n.restorePurchases,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 12,
                        letterSpacing: 2,
                      ),
                    ),
                  ),
            ];
            if (side) {
              return Row(
                children: [
                  Expanded(
                    child: Column(children: [
                      const SizedBox(height: 8),
                      title,
                      if (_pausedPick) _pauseHints(context),
                      const SizedBox(height: 8),
                      grid,
                    ]),
                  ),
                  SizedBox(
                    width: 320,
                    child: Center(
                      child: SingleChildScrollView(
                        child: Column(
                            mainAxisSize: MainAxisSize.min, children: footer),
                      ),
                    ),
                  ),
                ],
              );
            }
            return Column(
              children: [
                const SizedBox(height: 24),
                title,
                if (_pausedPick) ...[
                  const SizedBox(height: 6),
                  _pauseHints(context),
                ],
                const SizedBox(height: 20),
                grid,
                ...footer,
                const SizedBox(height: 20),
              ],
            );
          }),
        ),
      ),
    );
  }

  String _languageLabel(BuildContext context) {
    final l = LanguageChoice.current.value;
    return l == null ? context.l10n.languageAuto : LanguageChoice.nativeName(l);
  }

  Widget _buildSkinCard(int index) {
    final skin = _skins[index];
    final store = SkinStoreService.instance;
    return SkinCard(
      key: _cardKeys[skin.id],
      skin: skin,
      preview: _previews[skin.id],
      highlighted: index == _focusIndex,
      unlocked: store.isUnlocked(skin.id),
      buying: store.pendingSkinId == skin.id,
      price: store.priceFor(skin.id),
      allOffer: store.skinsAllOffer,
      allBuying: store.bundlePending,
      onBuyAll: store.buyAllSkins,
      onTap: () {
        setState(() {
          _focusIndex = index;
        });
        _selectAndPlay(skin.id);
      },
    );
  }
}

/// One skin card — preview, name, lock/price state. Shared between the
/// full-screen [SkinSelector] and the embeddable [SkinShopSection].
class SkinCard extends StatelessWidget {
  final SkinInfo skin;
  final ui.Image? preview;

  /// Focused (selector) or currently active (shop section).
  final bool highlighted;

  /// The gamepad cursor is on this card. Separate from [highlighted] because in
  /// the shop section that already means "this is the skin you are wearing" —
  /// the pad has to be able to point at a card without claiming it is active.
  final bool padFocused;
  final bool unlocked;
  final bool buying;
  final String? price;
  final VoidCallback onTap;

  /// The "All skins" step on offer, shown on locked cards beside the skin's
  /// own price. Null hides it.
  final SkinsAllOffer? allOffer;
  final bool allBuying;
  final VoidCallback? onBuyAll;

  /// On the ComCenter's canvas (Prompts/38): nothing under 14 units, and the
  /// name without its year on up to two lines.
  final bool dense;

  /// Say on the picture that this skin is the one in use.
  final bool active;

  const SkinCard({
    super.key,
    required this.skin,
    required this.preview,
    required this.highlighted,
    this.padFocused = false,
    required this.unlocked,
    required this.buying,
    required this.price,
    required this.onTap,
    this.allOffer,
    this.allBuying = false,
    this.onBuyAll,
    this.dense = false,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: highlighted ? const Color(0xFF1a1a4e) : const Color(0xFF0d0d20),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: padFocused
                ? Colors.white
                : (highlighted ? Colors.cyanAccent : Colors.white24),
            width: padFocused ? 3 : (highlighted ? 2 : 1),
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(9)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Opacity(
                      opacity: unlocked ? 1.0 : 0.35,
                      child: preview != null
                          ? RawImage(
                              image: preview,
                              fit: BoxFit.cover,
                              width: double.infinity,
                            )
                          : Container(
                              color: Colors.black26,
                              child: const Center(
                                child: Icon(Icons.image_not_supported,
                                    color: Colors.white24, size: 40),
                              ),
                            ),
                    ),
                    if (active)
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          color: Colors.cyanAccent,
                          child: Text(
                            context.l10n.skinActive,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    if (!unlocked)
                      Center(
                        child: buying
                            ? const CircularProgressIndicator(
                                color: Colors.amberAccent)
                            : const Icon(Icons.lock,
                                color: Colors.amberAccent, size: 36),
                      ),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: dense
                  ? const EdgeInsets.symmetric(horizontal: 3, vertical: 3)
                  : const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: highlighted
                        ? Colors.cyanAccent.withAlpha(80)
                        : Colors.white10,
                  ),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    dense ? skin.name.split(' (').first : skin.name,
                    textAlign: TextAlign.center,
                    maxLines: dense ? 2 : null,
                    overflow: dense ? TextOverflow.ellipsis : null,
                    style: TextStyle(
                      color: highlighted ? Colors.cyanAccent : Colors.white70,
                      fontSize: dense ? 14 : 13,
                      height: dense ? 1.1 : null,
                      fontWeight:
                          highlighted ? FontWeight.bold : FontWeight.normal,
                      letterSpacing: dense ? 0 : 1,
                    ),
                  ),
                  if (!unlocked)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        price ??
                            (demo != null
                                ? context.l10n.demoLocked
                                : context.l10n.locked),
                        textAlign: TextAlign.center,
                        maxLines: dense ? 1 : null,
                        style: TextStyle(
                          color: Colors.amberAccent,
                          fontSize: dense ? 14 : 11,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  if (!unlocked && allOffer != null)
                    SkinsAllChip(
                      offer: allOffer!,
                      buying: allBuying,
                      onTap: onBuyAll,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The "All skins" offer on a locked card: the offered step's store price
/// and, on a credited step, step 0's store price struck through. Its own tap
/// target, so it buys the bundle instead of the card's skin.
class SkinsAllChip extends StatelessWidget {
  final SkinsAllOffer offer;
  final bool buying;
  final VoidCallback? onTap;

  final double fontSize;

  const SkinsAllChip(
      {super.key,
      required this.offer,
      required this.buying,
      this.onTap,
      this.fontSize = 10});

  static const _color = Colors.cyanAccent;

  @override
  Widget build(BuildContext context) {
    final full = offer.fullPrice;
    return GestureDetector(
      onTap: buying ? null : onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 4),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          border: Border.all(color: _color.withAlpha(140)),
          borderRadius: BorderRadius.circular(3),
        ),
        child: buying
            ? const SizedBox(
                width: 12,
                height: 12,
                child: CircularProgressIndicator(strokeWidth: 2, color: _color),
              )
            : Text.rich(
                TextSpan(children: [
                  TextSpan(text: '${context.l10n.allSkins} ${offer.price}'),
                  if (full != null)
                    TextSpan(
                      text: ' $full',
                      style: TextStyle(
                        color: _color.withAlpha(120),
                        decoration: TextDecoration.lineThrough,
                        decorationColor: _color.withAlpha(160),
                      ),
                    ),
                ]),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _color,
                  fontSize: fontSize,
                  letterSpacing: 1,
                ),
              ),
      ),
    );
  }
}

/// One line under the grid when the "All skins" offer credits skins already
/// bought. Nothing on step 0 or without an offer.
class SkinsAllCredit extends StatelessWidget {
  final SkinsAllOffer? offer;

  final double fontSize;

  const SkinsAllCredit({super.key, required this.offer, this.fontSize = 11});

  @override
  Widget build(BuildContext context) {
    final o = offer;
    if (o == null || o.step == 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 16, right: 16),
      child: Text(
        context.l10n.allSkinsCredited(o.owned),
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Colors.cyanAccent.withAlpha(180),
          fontSize: fontSize,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

/// Embeddable version of the selector's skin grid for hosting inside other
/// scrollable screens — currently the bottom of the ComCenter page. Same
/// cards and buy/unlock behaviour as [SkinSelector], but switching a skin
/// only reloads assets and reports back via [onSkinChanged]; the caller
/// decides when the player actually returns to the game.
class SkinShopSection extends StatefulWidget {
  final int crossAxisCount;
  final ValueChanged<String> onSkinChanged;

  /// Two narrow columns on the ComCenter's canvas, see [SkinCard.dense].
  final bool dense;

  /// In a menu: the skin in use is marked on its card and picks are counted
  /// as the selector's are.
  final bool inMenu;

  const SkinShopSection({
    super.key,
    required this.crossAxisCount,
    required this.onSkinChanged,
    this.dense = false,
    this.inMenu = false,
  });

  @override
  SkinShopSectionState createState() => SkinShopSectionState();
}

/// Public so the embedding screen can drive the pad cursor through a
/// GlobalKey. The grid owns its own scroll-into-view and buy/select rules, so
/// the host only says "move", "activate" or "the pad went somewhere else"
/// rather than reimplementing any of it — see ComCenter's _PadRegion.skins.
class SkinShopSectionState extends State<SkinShopSection> {
  Map<String, ui.Image> _previews = {};
  bool _switching = false;
  final Map<String, GlobalKey> _cardKeys = {
    for (final s in kSkins) s.id: GlobalKey(),
  };

  /// The grid's order: owned skins first (plan 32 Q2).
  List<SkinInfo> _skins = SkinStoreService.instance.orderedSkins;

  /// Index into [_skins] of the pad cursor, or null while the pad is in
  /// another region.
  int? _padFocus;

  /// Where the cursor sits (or would sit), regardless of whether it is shown.
  int get padFocusIndex => _padFocus ?? 0;

  /// The pad's cursor is on the grid.
  bool get hasPadFocus => _padFocus != null;

  int get cardCount => _skins.length;

  /// A skin is loading; nothing should start meanwhile.
  bool get switching => _switching;
  SkinReveal? _reveal;

  /// The skin under the cursor.
  SkinInfo get focusedSkin => _skins[padFocusIndex];

  /// Show the cursor at [index], or hide it with null.
  void setPadFocus(int? index) {
    if (!mounted) return;
    setState(() => _padFocus = index?.clamp(0, _skins.length - 1));
    if (index != null) _scrollPadFocusIntoView();
  }

  /// Show the cursor on the skin in use.
  void focusActive() {
    final i = _skins.indexWhere((s) => s.id == AssetLibrary.instance.skinId);
    setPadFocus(i < 0 ? 0 : i);
  }

  /// Step the cursor by [delta] cards. Returns false when the move would run
  /// off the grid, which is the host's cue to hand focus to another region.
  bool movePadFocus(int delta) {
    if (!mounted) return false;
    final next = padFocusIndex + delta;
    if (next < 0 || next >= _skins.length) return false;
    setState(() => _padFocus = next);
    _scrollPadFocusIntoView();
    return true;
  }

  /// Select (or buy) the card under the cursor.
  void activatePadFocus() {
    final i = _padFocus;
    if (i == null) return;
    _select(_skins[i].id);
  }

  void _scrollPadFocusIntoView() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final i = _padFocus;
      if (i == null) return;
      final ctx = _cardKeys[_skins[i].id]?.currentContext;
      if (ctx == null) return;
      Scrollable.ensureVisible(ctx,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOut,
          alignment: 0.5);
    });
  }

  @override
  void initState() {
    super.initState();
    SkinStoreService.instance.addListener(_onStoreChanged);
    AssetLibrary.instance.loadPreviews().then((p) {
      if (mounted) setState(() => _previews = p);
    });
  }

  @override
  void dispose() {
    SkinStoreService.instance.removeListener(_onStoreChanged);
    _reveal?.cancel();
    super.dispose();
  }

  void _onStoreChanged() {
    if (!mounted) return;
    // A purchase started from this section just completed — switch straight
    // into the freshly bought skin.
    final purchased = SkinStoreService.instance.takeJustPurchased();
    // A skin may have just become owned: re-sort, cursor stays on its card.
    final focused = _padFocus == null ? null : _skins[_padFocus!].id;
    _skins = SkinStoreService.instance.orderedSkins;
    if (focused != null) {
      _padFocus = _skins.indexWhere((s) => s.id == focused);
      _scrollPadFocusIntoView();
    }
    if (purchased != null) {
      _select(purchased);
      return;
    }
    setState(() {}); // prices arrived / pending state changed
  }

  Future<void> _select(String id) async {
    if (_switching) return;
    // Same gate as the selector: "select" becomes "buy" for skins not owned.
    if (!SkinStoreService.instance.isUnlocked(id)) {
      _track(id, 'purchase', 0);
      SkinStoreService.instance.buy(id);
      return;
    }
    if (id == AssetLibrary.instance.skinId) return;
    final clock = Stopwatch()..start();
    // Previews live outside Flame's image cache (see loadPreviews), so they
    // survive the loadSkin cache clear and the cards never flicker.
    setState(() => _switching = true);
    final reveal = _reveal = platform.fullControls
        ? SkinReveal.show(context, id)
        : null;
    try {
      await _load(id);
    } finally {
      if (!mounted) reveal?.cancel();
    }
    if (!mounted) return;
    _track(id, 'select', clock.elapsedMilliseconds);
    // Re-themed under the cover of the boss's head.
    widget.onSkinChanged(id);
    await reveal?.finish();
    _reveal = null;
    if (!mounted) return;
    setState(() => _switching = false);
    // The host re-themes on the callback above and the sections above this
    // grid change height with the new skin's fonts, dragging the cards away
    // from where the user just tapped. Re-anchor the switched card once the
    // re-themed layout is done.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final ctx = _cardKeys[id]?.currentContext;
      if (ctx == null) return;
      Scrollable.ensureVisible(ctx, alignment: 0.5);
    });
  }

  void _track(String id, String result, int loadMs) {
    if (!widget.inMenu) return;
    TelemetryService.instance.track('skin_tap', {
      'target': id,
      'owned': result != 'purchase',
      'result': result,
      'load_ms': loadMs.clamp(0, 3600000),
      'where': 'menu',
    });
  }

  Future<void> _load(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('selected_skin', id);
    // As in _selectAndPlay: the graphics swap re-points the game on its own.
    // onSkinChanged below is only the ComCenter's re-theme, so it is safe for
    // it to sit behind the audio and the mounted check — the ship is not.
    await AssetLibrary.instance.loadSkin(id);
    await SoundService.instance.loadSkin(id);
    await MusicService.instance.loadSkin(id);
  }

  @override
  Widget build(BuildContext context) {
    final store = SkinStoreService.instance;
    final active = AssetLibrary.instance.skinId;
    final dense = widget.dense;
    return Column(
      children: [
        // A narrow card has no room for the offer, so it stands once on top.
        if (dense && store.skinsAllOffer != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SkinsAllChip(
              offer: store.skinsAllOffer!,
              buying: store.bundlePending,
              onTap: store.buyAllSkins,
              fontSize: 14,
            ),
          ),
        GridView.count(
          crossAxisCount: widget.crossAxisCount,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: dense ? 8 : 12,
          crossAxisSpacing: dense ? 8 : 12,
          childAspectRatio: dense
              ? 0.7
              : (widget.crossAxisCount >= 4 ? 1.0 : 0.85),
          children: [
            for (final (i, skin) in _skins.indexed)
              SkinCard(
                key: _cardKeys[skin.id],
                skin: skin,
                preview: _previews[skin.id],
                highlighted: skin.id == active,
                padFocused: _padFocus == i,
                unlocked: store.isUnlocked(skin.id),
                buying: store.pendingSkinId == skin.id,
                price: store.priceFor(skin.id),
                allOffer: dense ? null : store.skinsAllOffer,
                allBuying: store.bundlePending,
                onBuyAll: store.buyAllSkins,
                dense: dense,
                active: widget.inMenu && skin.id == active,
                onTap: () => _select(skin.id),
              ),
          ],
        ),
        SkinsAllCredit(
          offer: store.skinsAllOffer,
          fontSize: dense ? 14 : 11,
        ),
        if (store.supported)
          TextButton(
            onPressed: store.restore,
            child: Text(
              context.l10n.restorePurchases,
              style: TextStyle(
                color: Colors.white38,
                fontSize: dense ? 14 : 12,
                letterSpacing: dense ? 0 : 2,
              ),
            ),
          ),
      ],
    );
  }
}
