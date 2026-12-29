import 'dart:async';
import 'package:flame/components.dart' show Sprite;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../rendering/health_bar.dart';
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../game/telemetry_probe.dart';
import '../services/telemetry_service.dart' show ComCenterAction;
import 'credits_wave.dart';
import 'format.dart';
import '../game/platform_config.dart' as platform;
import '../systems/dev_type.dart';
import '../systems/device.dart';
import '../entities/vessel.dart';
import '../input/gamepad_input.dart';
import '../input/last_input.dart';
import '../input/pad_scheme.dart';
import '../input/stick_repeater.dart';
import '../services/asset_library.dart';
import '../services/comcenter_gate.dart';
import '../services/sound_service.dart';
import '../systems/campaign.dart';
import '../systems/sector.dart';
import '../systems/ship_preview.dart';
import '../systems/dps_preview.dart';
import '../systems/mods/hull_spec.dart';
import '../systems/mods/mod_rack.dart';
import '../systems/mods/mod_spec.dart';
import '../systems/mods/mods_state.dart';
import '../systems/weapon_family.dart';
import 'comcenter/canvas.dart';
import 'comcenter/boss_backdrop.dart';
import 'comcenter/cc_style.dart';
import 'comcenter/compact_layout.dart';
import 'comcenter/detail_panel.dart';
import 'comcenter/full_layout.dart';
import 'comcenter/hangar_controller.dart';
import 'comcenter/loadout_panel.dart';
import 'comcenter/rack_text.dart';
import 'comcenter/ship_panel.dart';
import 'comcenter/stats_panel.dart';
import 'comcenter/vault_strip.dart';
import 'comcenter/weapon_look.dart';
import 'comcenter/zone_cursor.dart';
import 'hangar_panel.dart';
import 'loadout_cursor.dart';
import 'ui_theme.dart';
import 'skin_painter.dart';
import 'skin_selector.dart' show SkinShopSection, SkinShopSectionState;
import '../l10n/l10n.dart';

/// Plan 32 Q3: the second-finger swap is explained here and nowhere else —
/// on touch screens only, and only once some slot has two weapons to swap
/// between.
bool swapHintVisible(Vessel v, {bool? touch}) =>
    (touch ?? !(platform.isDesktop || LastInput.pad)) && _hasAlternate(v);

/// The same hint for the mouse and keys (Prompts/36 §3.1): the classic
/// scheme on desktop holds the second set on the right button or Shift.
bool swapHintMouseVisible(Vessel v) =>
    platform.isDesktop &&
    PadSettings.scheme == PadScheme.classic &&
    LastInput.keyboardMouse &&
    _hasAlternate(v);

bool _hasAlternate(Vessel v) => const [
  WeaponSlot.frontGun,
  WeaponSlot.leftGun,
  WeaponSlot.rightGun,
].any((s) => v.alternateFor(s) != null);

/// Ported from ComCenter.cls — the between-sector equipment screen.
///
/// Loadout-first: there is no separate shop. Each of the four LOADOUT rows
/// (FRONT / LEFT / RIGHT / GEN) shows the weapon catalogue for that slot as
/// chips; the UPG/BUY and SELL buttons act on the selected chip. Owned
/// weapons that are not fitted wait in [Vessel.hangar] with their level, so
/// switching between them is a tap and costs nothing.
class ComCenterScreen extends StatefulWidget {
  final TyrianGame game;
  final VoidCallback onStart;
  final VoidCallback? onJoin;

  /// Start hosting a co-op game. Hosting is opt-in from here — it used to
  /// start on every PLAY, spamming the LAN and popping the Windows firewall
  /// prompt behind the fullscreen window for purely solo players.
  final VoidCallback? onHost;

  const ComCenterScreen({
    super.key,
    required this.game,
    required this.onStart,
    this.onJoin,
    this.onHost,
  });

  @override
  State<ComCenterScreen> createState() => _ComCenterScreenState();
}

/// Which arrangement shows (Prompts/38 §3.1).
enum _Layout { column, full, compact }

/// One focusable cell of a loadout row, in left-to-right order.
sealed class _Cell {
  const _Cell();
}

class _ChipCell extends _Cell {
  final DevType type;
  const _ChipCell(this.type);
}

class _ActionCell extends _Cell {
  const _ActionCell();
}

class _SellCell extends _Cell {
  const _SellCell();
}

class _ComCenterScreenState extends State<ComCenterScreen>
    with TickerProviderStateMixin
    implements LoadoutHost {
  TyrianGame get game => widget.game;
  @override
  Vessel get vessel => game.vessel;
  AppLocalizations get _l => context.l10n;

  static const _rows = [
    WeaponSlot.frontGun,
    WeaponSlot.leftGun,
    WeaponSlot.rightGun,
    WeaponSlot.generator,
  ];

  /// A not-yet-owned chip the player tapped to see its BUY price, per slot.
  /// Null means the buttons act on the fitted weapon.
  final Map<WeaponSlot, DevType?> _pending = {};

  final LoadoutCursor _cursor = LoadoutCursor();

  /// The wide layout's two cursors. The hangar's live in [_hangar]; the
  /// skins' grid owns its focus, scroll and buy rules.
  late final ZoneCursor _zones = ZoneCursor(
    zones: CcZone.values,
    chipsIn: (row) =>
        _rows[row] == WeaponSlot.generator
        ? 1 + Defence.values.length
        : catalogue(_rows[row]).length,
  );
  late final StickRepeater _leftStick = StickRepeater(_moveLeft);
  late final StickRepeater _rightStick = StickRepeater(_moveRight);
  final ScrollController _skinScroll = ScrollController();

  /// Selling with a pad is a hold, so a slip of the thumb sells nothing. The
  /// slot being sold and whether A (else X) holds it.
  late final AnimationController _sellHold;
  (WeaponSlot, bool)? _selling;

  final GlobalKey<SkinShopSectionState> _skinShopKey =
      GlobalKey<SkinShopSectionState>();
  int get _skinColumns => _layout == _Layout.compact ? 3 : 2;

  /// A desktop window large enough to read the canvas, a tablet or a phone
  /// turned by its controller; everything else keeps the column.
  _Layout _layout = _Layout.column;
  bool get _wide => _layout != _Layout.column;

  _Layout _layoutFor(Size size) {
    if (platform.isMobile) {
      if (!platform.mobileLandscape || size.width <= size.height) {
        return _Layout.column;
      }
      return size.shortestSide >= 700 ? _Layout.full : _Layout.compact;
    }
    return platform.isDesktop && ComCenterCanvas.fits(size)
        ? _Layout.full
        : _Layout.column;
  }

  /// A controller was connected or taken away, or the window changed: the
  /// half-made choice moves along to the other arrangement.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final before = _layout;
    _layout = _layoutFor(MediaQuery.sizeOf(context));
    _zones.paged = _layout == _Layout.compact;
    if ((before == _Layout.column) == (_layout == _Layout.column)) return;
    if (_wide) {
      for (final (row, slot) in _rows.indexed) {
        final t = _pending[slot];
        if (t == null) continue;
        _zones.pointAt(row, catalogue(slot).indexOf(t));
        _describeZone();
        break;
      }
      return;
    }
    _selling = null;
    _sellHold.stop();
    final t = _zoneType;
    if (t != null &&
        actionsFor(_zoneSlot).contains(CcAction.buy) &&
        _zones.page == CcZone.loadout) {
      _pending[_zoneSlot] = t;
    }
    _hangar.release();
  }

  /// The boss behind the wide and the phone's layouts.
  final _backdrop = GlobalKey<BossBackdropState>();

  /// The HANGAR's rules and selection. Here and not in the panels, so it
  /// outlives a change of layout.
  late final HangarController _hangar = HangarController(
    () => game.vessel,
    onShipChanged: () {
      if (mounted) setState(() {});
      game.saveProgress();
    },
  )..addListener(_rebuild);

  void _rebuild() {
    if (mounted) setState(() {});
  }

  /// What the description shows: the last thing pointed at.
  CcDetail _detail = const GunDetail(WeaponSlot.frontGun);

  WeaponSlot get _zoneSlot => _rows[_zones.row];

  /// The part of the ship last picked in the GEN row of a wide layout.
  Defence? _part;

  @override
  Defence? get part =>
      rowFocused(WeaponSlot.generator) ? _partAt(_zones.chip) : _part;

  static Defence? _partAt(int chip) =>
      chip == 0 ? null : Defence.values[chip - 1];

  @override
  bool partFocused(Defence? part) =>
      rowFocused(WeaponSlot.generator) && this.part == part;

  @override
  void tapPart(Defence? part) => setState(() {
    _part = part;
    _pointLoadout(
      _rows.indexOf(WeaponSlot.generator),
      part == null ? 0 : part.index + 1,
    );
    _describeZone();
  });

  DevType? get _zoneType => _zoneSlot == WeaponSlot.generator
      ? null
      : catalogue(_zoneSlot)[_zones.chip];

  /// The pad cursor and button hints show on desktop, and on a phone once
  /// a controller is the thing in the player's hands.
  bool get _padUi => platform.isDesktop || LastInput.pad;

  // Pilot name field (persistent controller so the cursor doesn't reset)
  late final TextEditingController _pilotController;

  // Easter-egg cheats panel (toggled by long-pressing the title)
  bool _cheatsEnabled = false;

  // Animated background
  late AnimationController _bgAnim;
  int _bgPhase = 0;

  // Per-skin visual theme
  late UiTheme _theme;

  // Credit change animation
  int _creditDelta = 0;
  bool _showCreditDelta = false;

  // "Unlocks at …" toast throttle, so mashing a locked chip doesn't stack.
  DateTime _lastLockedToast = DateTime.fromMillisecondsSinceEpoch(0);

  // Gamepad polling
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  bool _prevUp = false, _prevDown = false;
  bool _prevLeft = false, _prevRight = false;
  // True until the first poll: a button still held from the flight is no press.
  bool _prevConfirm = true, _prevStart = true, _prevBack = true;
  bool _prevSell = true, _prevToStart = true, _prevY = true;
  bool _prevLb = true, _prevRb = true;
  final FocusNode _focusNode = FocusNode();
  final FocusNode _pilotFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    ComCenterGate.markSeen(); // plan 32 Q1: from now on PLAY shows the shop
    _pilotController = TextEditingController(text: vessel.pilotName);
    _theme = UiTheme.forSkin(AssetLibrary.instance.skinId);
    _openCursor();
    _sellHold =
        AnimationController(
            vsync: this,
            duration: const Duration(milliseconds: 400),
          )
          ..addListener(_rebuild)
          ..addStatusListener((status) {
            final slot = _selling?.$1;
            if (status != AnimationStatus.completed || slot == null) return;
            _cancelSell();
            sellSlot(slot);
          });
    _bgAnim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // 12 phases × ~67ms
    )..repeat();
    _bgAnim.addListener(() {
      final newPhase = (_bgAnim.value * 12).floor() % 12;
      if (newPhase != _bgPhase) {
        setState(() => _bgPhase = newPhase);
      }
    });
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
        const Duration(milliseconds: 16),
        (_) => _pollGamepad(),
      );
    }
    TelemetryProbe.comCenterOpened(game);
  }

  @override
  void dispose() {
    TelemetryProbe.comCenterClosed();
    ModsState.instance.markSeen();
    _hangar.dispose();
    _bgAnim.dispose();
    _pollTimer?.cancel();
    _sellHold.dispose();
    _leftStick.dispose();
    _rightStick.dispose();
    _skinScroll.dispose();
    _focusNode.dispose();
    _pilotFocus.dispose();
    _pilotController.dispose();
    super.dispose();
  }

  // ── Loadout model ──

  /// The catalogue shown in a weapon row, locked tiers included.
  @override
  List<DevType> catalogue(WeaponSlot slot) =>
      slot == WeaponSlot.frontGun ? DevType.frontWeapons : DevType.sideWeapons;

  /// Tier i is offered once the score passed wepLevScores[i - 1] — the same
  /// rule as the old `sublist(0, nextWeaponLevel + 1)`.
  @override
  bool unlocked(int index) => index <= vessel.nextWeaponLevel;

  /// Score that unlocks catalogue tier [index] (index ≥ 1).
  @override
  int unlockScore(int index) =>
      Vessel.wepLevScores[(index - 1).clamp(0, Vessel.wepLevScores.length - 1)];

  /// The chip the buttons act on: a pending purchase, else the fitted weapon.
  DevType? _selected(WeaponSlot slot) {
    final pending = _pending[slot];
    if (pending != null) return pending;
    final fitted = vessel.getDevice(slot);
    if (fitted == null) return null;
    return DevType.byName(fitted.name);
  }

  List<_Cell> _cells(WeaponSlot slot) {
    if (slot == WeaponSlot.generator) {
      return vessel.getDevice(slot) == null ? const [] : const [_ActionCell()];
    }
    final cat = catalogue(slot);
    final cells = <_Cell>[
      for (var i = 0; i < cat.length; i++)
        if (unlocked(i)) _ChipCell(cat[i]),
    ];
    if (_selected(slot) != null) cells.add(const _ActionCell());
    if (_pending[slot] == null && vessel.getDevice(slot) != null) {
      cells.add(const _SellCell());
    }
    return cells;
  }

  /// The column's rows: the slots, then the hull and the shield with one
  /// button each.
  List<int> get _cellCounts => [
    for (final s in _rows) _cells(s).length,
    for (final _ in Defence.values) 1,
  ];

  /// The part of the ship under the column's cursor, below the slots.
  Defence? get _cursorPart =>
      _cursor.region == LoadoutRegion.loadout && _cursor.row >= _rows.length
      ? Defence.values[_cursor.row - _rows.length]
      : null;

  /// Bottom-bar buttons in the order _buildBottomBar lays them out.
  List<String> get _bottomActions => [
    if (widget.onHost != null &&
        game.coopRole == CoopRole.none &&
        game.vessel2 == null)
      'host',
    if (widget.onJoin != null &&
        game.coopRole != CoopRole.client &&
        game.vessel2 == null)
      'join',
    'start',
  ];

  bool _cellFocused(WeaponSlot slot, _Cell cell) {
    if (!_padUi) return false;
    if (_cursor.region != LoadoutRegion.loadout) return false;
    if (_cursorPart != null || _rows[_cursor.row] != slot) return false;
    final cells = _cells(slot);
    if (_cursor.cell >= cells.length) return false;
    final c = cells[_cursor.cell];
    return switch ((c, cell)) {
      (_ChipCell a, _ChipCell b) => a.type.name == b.type.name,
      (_ActionCell _, _ActionCell _) => true,
      (_SellCell _, _SellCell _) => true,
      _ => false,
    };
  }

  // ── The wide layout's loadout ──

  @override
  bool rowFocused(WeaponSlot slot) =>
      _padUi && _zones.zone == CcZone.loadout && _zoneSlot == slot;

  @override
  bool padRow(WeaponSlot slot) => LastInput.pad && rowFocused(slot);

  @override
  bool chipFocused(WeaponSlot slot, DevType type) =>
      rowFocused(slot) && _zoneType?.name == type.name;

  @override
  bool actionFocused(WeaponSlot slot, CcAction action) =>
      rowFocused(slot) && _zoneAction == action;

  @override
  double sellProgress(WeaponSlot slot) =>
      _selling?.$1 == slot ? _sellHold.value : 0;

  @override
  DevType? target(WeaponSlot slot) =>
      rowFocused(slot) ? _zoneType : _selected(slot);

  @override
  List<CcAction> actionsFor(WeaponSlot slot) {
    final fitted = vessel.getDevice(slot);
    if (slot == WeaponSlot.generator) {
      return fitted == null ? const [] : const [CcAction.upgrade];
    }
    final t = target(slot);
    if (t == null || !unlocked(catalogue(slot).indexOf(t))) return const [];
    if (fitted?.name == t.name) return const [CcAction.upgrade, CcAction.sell];
    return vessel.hangarEntry(t.name, slot) != null
        ? const [CcAction.fit]
        : const [CcAction.buy];
  }

  /// What the right cursor stands on.
  CcAction? get _zoneAction {
    final a = actionsFor(_zoneSlot);
    return a.isEmpty ? null : a[_zones.action.clamp(0, a.length - 1)];
  }

  @override
  void runAction(WeaponSlot slot, CcAction action) {
    final t = target(slot);
    final part = slot == WeaponSlot.generator ? this.part : null;
    final price = switch (action) {
      CcAction.buy => t!.price,
      CcAction.upgrade when part != null => vessel.defencePrice(part),
      CcAction.upgrade => vessel.getDevice(slot)!.price,
      CcAction.fit || CcAction.sell => 0,
    };
    if (price > vessel.credit) {
      _refusals[(slot, action)] = refusals(slot, action) + 1;
    } else {
      _soundYes();
    }
    switch (action) {
      case CcAction.fit:
        tapChip(slot, catalogue(slot).indexOf(t!));
      case CcAction.buy:
        _buy(t!, slot);
      case CcAction.upgrade:
        part == null ? _upgradeSlot(slot) : _upgradePart(part);
      case CcAction.sell:
        sellSlot(slot);
    }
    setState(() {
      _pointLoadout(
        _rows.indexOf(slot),
        t != null
            ? catalogue(slot).indexOf(t)
            : part == null
            ? 0
            : part.index + 1,
      );
      _describeZone();
    });
  }

  /// A tap in the loadout brings the cursor there.
  void _pointLoadout(int row, int chip) {
    final before = _zones.zone;
    _zones.pointAt(row, chip);
    if (before == CcZone.hangar) _leaveHangar();
    if (before == CcZone.skins) _skinShopKey.currentState?.setPadFocus(null);
  }

  /// The shop opens on the first gun the credits can upgrade, or on the
  /// launch button when there is none (Prompts/38 §3.7).
  void _openCursor() {
    for (final slot in _rows) {
      final d = vessel.getDevice(slot);
      if (slot == WeaponSlot.generator || d == null) continue;
      if (d.level >= Device.maxLevel || d.price > vessel.credit) continue;
      final i = catalogue(slot).indexWhere((t) => t.name == d.name);
      if (i < 0) continue;
      _zones.pointAt(_rows.indexOf(slot), i);
      _describeZone();
      return;
    }
    _pointAtFitted();
    _zones.toBar(_bottomActions.length - 1);
  }

  /// The cursor starts on the gun that flies, so its buttons upgrade it.
  void _pointAtFitted() {
    final fitted = vessel.getDevice(_rows.first)?.name;
    final i = catalogue(_rows.first).indexWhere((t) => t.name == fitted);
    _zones.pointAt(0, i < 0 ? 0 : i);
    _describeZone();
  }

  void _describeZone() {
    _detail = switch (_zones.zone) {
      CcZone.loadout => _rowDetail,
      CcZone.hangar => const HangarDetail(),
      // Built with the screen: they read the translations and the grid.
      CcZone.skins || CcZone.bar => _detail,
    };
  }

  CcDetail get _rowDetail {
    final part = _zoneSlot == WeaponSlot.generator
        ? _partAt(_zones.chip)
        : null;
    return part == null ? GunDetail(_zoneSlot, _zoneType) : PartDetail(part);
  }

  CcDetail get _shownDetail {
    if (!_padUi) return _detail;
    if (_zones.zone == CcZone.skins) {
      final shop = _skinShopKey.currentState;
      if (shop != null) return SkinDetail(shop.focusedSkin);
    }
    if (_zones.zone == CcZone.bar) {
      final campaign = game.mode == GameMode.campaign;
      final node = campaign ? kCampaignNodes[game.currentSectorIndex] : null;
      return LaunchDetail(_startLabel, [
        if (campaign) _l.campaign,
        if (node?.bossOrdinal case final boss?)
          _l.nodeLevelBoss(node!.level, 'I' * boss)
        else
          _l.nodeLevel(
            node?.level ?? Sector.levelForIndex(game.currentSectorIndex),
          ),
        '${_l.difficulty}: ${game.challenge.localizedLabel(_l)}',
      ]);
    }
    return _detail;
  }

  /// What the right cursor's action, mod or hull would do to the ship.
  ShipDelta? get _zoneDelta {
    if (!_padUi) return null;
    final p = ShipPreview(vessel);
    switch (_zones.zone) {
      case CcZone.loadout:
        final slot = _zoneSlot;
        if (part case final part?) {
          return vessel.defenceAtMax(part) ? null : p.defence(part);
        }
        final atMax = (vessel.getDevice(slot)?.level ?? 0) >= Device.maxLevel;
        return switch (_zoneAction) {
          CcAction.fit || CcAction.buy => p.fit(slot, _zoneType!),
          CcAction.upgrade => atMax ? null : p.upgrade(slot),
          CcAction.sell => p.sell(slot),
          null => null,
        };
      case CcZone.hangar:
        switch (_hangar.current) {
          case ModItem(:final mod):
            final r = _rackFor(mod);
            if (_hangar.refusal(mod, r) != null) return null;
            return p.mod(mod, r, replaces: _hangar.inSpot);
          case HullItem(:final hull):
            return hull.id == vessel.hull.id ? null : p.hull(hull);
          case ForgeItem():
            return null;
        }
      case CcZone.skins || CcZone.bar:
        return null;
    }
  }

  // ── Answers to an action ──

  final Map<(WeaponSlot, CcAction), int> _refusals = {};

  @override
  int refusals(WeaponSlot slot, CcAction action) =>
      _refusals[(slot, action)] ?? 0;

  /// The skins have no menu sounds; the pickup's is the nearest to a yes.
  void _soundYes() => SoundService.instance.play(SfxEvent.pickup);

  void _moveLeft(int dx, int dy) {
    _cancelSell();
    if (_zones.zone == CcZone.skins) return _moveInSkins(dx, dy);
    if (_zones.zone == CcZone.hangar) {
      if (_hangar.moveSpot(dx, dy)) return;
      if (_zones.paged && dy <= 0) return;
      if (dy < 0) return _changeZone(() => _zones.enter(CcZone.loadout));
      if (dy > 0) return _zoneStart();
      if (dx > 0) _changeZone(() => _zones.enter(CcZone.skins));
      return;
    }
    _changeZone(() {
      if (dx != 0 && _zones.zone == CcZone.loadout) _pending[_zoneSlot] = null;
      _zones.move(dx, dy, barCount: _bottomActions.length);
    });
  }

  void _moveRight(int delta, [int dy = 0]) {
    if (_zones.zone == CcZone.hangar) return _hangar.moveItem(delta, dy);
    if (_zones.zone != CcZone.loadout || delta == 0) return;
    _cancelSell();
    setState(() => _zones.moveAction(delta, actionsFor(_zoneSlot).length));
  }

  void _moveInSkins(int dx, int dy) {
    final shop = _skinShopKey.currentState;
    if (shop == null) return;
    final col = shop.padFocusIndex % _skinColumns;
    if (dx < 0 && col == 0) {
      if (_zones.paged) return;
      _changeZone(() => _zones.leaveSkins(down: false));
    } else if (dx > 0 && col == _skinColumns - 1) {
      return;
    } else if (shop.movePadFocus(dx + dy * _skinColumns)) {
      setState(() {});
    } else if (dy > 0) {
      _changeZone(() => _zones.leaveSkins(down: true));
    }
  }

  /// Run [move] and hand the skins' grid its cursor when the zone changed.
  void _changeZone(VoidCallback move, {bool selectSpot = true}) {
    final before = _zones.zone;
    _cancelSell();
    setState(() {
      move();
      _describeZone();
    });
    if (_zones.zone == before) return;
    if (before == CcZone.hangar) _leaveHangar();
    if (_zones.zone == CcZone.hangar && selectSpot) _hangar.enter();
    final shop = _skinShopKey.currentState;
    if (_zones.zone == CcZone.skins) {
      // The phone's page is only being built now.
      shop == null
          ? WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted && _zones.zone == CcZone.skins) {
                _skinShopKey.currentState?.focusActive();
                setState(() {});
              }
            })
          : shop.focusActive();
    }
    if (before == CcZone.skins) shop?.setPadFocus(null);
    setState(() {}); // the description reads the grid's cursor
  }

  /// Nothing in the hangar is selected any more.
  void _leaveHangar() {
    _hangar.leave();
    if (_detail is HangarDetail) _detail = _rowDetail;
  }

  void _cycleZone(int delta) => _changeZone(() {
    _zones.cycle(delta);
    if (_zones.zone == CcZone.bar) _zones.bar = _bottomActions.length - 1;
  });

  void _holdSell({required bool withA}) {
    if (_zones.zone != CcZone.loadout ||
        _zoneSlot == WeaponSlot.generator ||
        vessel.getDevice(_zoneSlot) == null) {
      return;
    }
    _selling = (_zoneSlot, withA);
    _sellHold.forward(from: 0);
  }

  void _cancelSell() {
    if (_selling == null) return;
    _selling = null;
    _sellHold.stop();
    _sellHold.value = 0;
  }

  void _confirmZone() {
    switch (_zones.zone) {
      case CcZone.skins:
        _skinShopKey.currentState?.activatePadFocus();
      case CcZone.bar:
        _pressBar(_zones.bar);
      case CcZone.loadout:
        final a = _zoneAction;
        if (a != null) {
          runAction(_zoneSlot, a);
        } else if (_zoneType != null) {
          tapChip(_zoneSlot, _zones.chip); // locked: says when it opens
        }
      case CcZone.hangar:
        _confirmHangar();
    }
  }

  bool _bottomFocused(String action) {
    if (!_padUi) return false;
    final bar = _wide
        ? _zones.zone == CcZone.bar
        : _cursor.region == LoadoutRegion.bottomBar;
    if (!bar) return false;
    final actions = _bottomActions;
    final i = _wide ? _zones.bar : _cursor.bottomIndex;
    return actions[i.clamp(0, actions.length - 1)] == action;
  }

  // ── Actions ──

  @override
  void tapChip(WeaponSlot slot, int index) {
    final type = catalogue(slot)[index];
    setState(() {
      _detail = GunDetail(slot, type);
      if (_wide) _pointLoadout(_rows.indexOf(slot), index);
    });
    if (!unlocked(index)) {
      TelemetryProbe.comCenterAction(ComCenterAction.unavailable);
      final now = DateTime.now();
      if (now.difference(_lastLockedToast) > const Duration(seconds: 2)) {
        _lastLockedToast = now;
        game.showMessage(_l.unlocksAt(fmtNum(unlockScore(index))));
      }
      return;
    }
    final fitted = vessel.getDevice(slot);
    setState(() {
      if (fitted?.name == type.name) {
        _pending[slot] = null;
      } else if (vessel.hangarEntry(type.name, slot) != null) {
        // Owned: switching is free and keeps the level.
        vessel.fitWeapon(type, slot);
        TelemetryProbe.comCenterAction(ComCenterAction.switchWeapon);
        _pending[slot] = null;
        game.saveProgress();
      } else {
        _pending[slot] = type;
      }
    });
  }

  void _activateAction(WeaponSlot slot) {
    final pending = _pending[slot];
    if (pending != null) {
      _buy(pending, slot);
    } else {
      _upgradeSlot(slot);
    }
  }

  void _buy(DevType type, WeaponSlot slot) {
    if (vessel.credit < type.price) {
      return TelemetryProbe.comCenterAction(ComCenterAction.unavailable);
    }
    TelemetryProbe.comCenterAction(ComCenterAction.buy);
    vessel.credit -= type.price;
    vessel.fitWeapon(type, slot);
    _pending[slot] = null;
    _animateCreditChange(-type.price);
    game.saveProgress();
  }

  void _upgradeSlot(WeaponSlot slot) {
    final device = vessel.getDevice(slot);
    if (device == null || device.level >= Device.maxLevel) return;
    final cost = device.price;
    if (vessel.credit < cost) {
      return TelemetryProbe.comCenterAction(ComCenterAction.unavailable);
    }
    TelemetryProbe.comCenterAction(ComCenterAction.upgrade);
    vessel.credit -= cost;
    device.upgrade();
    _animateCreditChange(-cost);
    game.saveProgress();
  }

  void _upgradePart(Defence part) {
    if (vessel.defenceAtMax(part)) return;
    final cost = vessel.defencePrice(part);
    if (vessel.credit < cost) {
      return TelemetryProbe.comCenterAction(ComCenterAction.unavailable);
    }
    TelemetryProbe.comCenterAction(ComCenterAction.upgrade);
    vessel.credit -= cost;
    vessel.upgradeDefence(part);
    _animateCreditChange(-cost);
    game.saveProgress();
  }

  /// Sell the fitted weapon. The slot stays empty even when the hangar holds
  /// something for it: switching is the player's call.
  void sellSlot(WeaponSlot slot) {
    final gained = vessel.sellFitted(slot);
    if (gained == 0) return;
    TelemetryProbe.comCenterAction(ComCenterAction.sell);
    _pending[slot] = null;
    _animateCreditChange(gained);
    game.saveProgress();
  }

  void _animateCreditChange(int delta) {
    setState(() {
      _creditDelta = delta;
      _showCreditDelta = true;
    });
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (mounted) setState(() => _showCreditDelta = false);
    });
  }

  // ── Pad / keyboard ──

  /// B: straight to the launch button from anywhere, skins included.
  void _focusStart() {
    setState(() {
      _cursor.region = LoadoutRegion.bottomBar;
      _cursor.bottomIndex = _bottomActions.length - 1;
    });
  }

  void _moveRow(int delta) => setState(
    () => _cursor.moveRow(delta, _cellCounts, _bottomActions.length),
  );

  void _cycleRow(int delta) =>
      setState(() => _cursor.cycle(delta, _cellCounts, _bottomActions.length));

  void _moveCell(int delta) => setState(
    () => _cursor.moveCell(delta, _cellCounts, _bottomActions.length),
  );

  void _pressBar(int index) {
    final actions = _bottomActions;
    switch (actions[index.clamp(0, actions.length - 1)]) {
      case 'host':
        widget.onHost?.call();
        setState(() {});
      case 'join':
        widget.onJoin?.call();
      default:
        widget.onStart();
    }
  }

  void _confirm() {
    if (_cursor.region == LoadoutRegion.bottomBar) {
      return _pressBar(_cursor.bottomIndex);
    }
    if (_cursorPart case final part?) return _upgradePart(part);
    final slot = _rows[_cursor.row];
    final cells = _cells(slot);
    if (cells.isEmpty) return;
    switch (cells[_cursor.cell.clamp(0, cells.length - 1)]) {
      case _ChipCell(:final type):
        tapChip(slot, catalogue(slot).indexOf(type));
      case _ActionCell():
        _activateAction(slot);
      case _SellCell():
        sellSlot(slot);
    }
    setState(() => _cursor.clamp(_cells(slot).length));
  }

  /// X/Y / Delete: sell the fitted weapon of the cursor's row, wherever in the
  /// row the cursor sits.
  void _sellShortcut() {
    if (_cursor.region != LoadoutRegion.loadout || _cursorPart != null) return;
    final slot = _rows[_cursor.row];
    sellSlot(slot);
    setState(() => _cursor.clamp(_cells(slot).length));
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;

    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final left = gp.dpadLeft || GamepadInput.deadzone(gp.leftStickX) < -0.5;
    final right = gp.dpadRight || GamepadInput.deadzone(gp.leftStickX) > 0.5;
    final confirm = gp.menuConfirm;
    final toStart = gp.buttonB;
    // Y belongs to the forge on the wide layout.
    final sell = gp.buttonX || (gp.buttonY && !_wide);
    final start = gp.start;
    final back = gp.back;
    final lb = gp.leftShoulder;
    final rb = gp.rightShoulder;

    // The boss is looking at the player: a fresh press skips the entrance and
    // does nothing else.
    final boss = _backdrop.currentState;
    final entrance = boss != null && boss.intro;
    if (entrance) {
      final fresh = [
        (up, _prevUp),
        (down, _prevDown),
        (left, _prevLeft),
        (right, _prevRight),
        (confirm, _prevConfirm),
        (sell, _prevSell),
        (toStart, _prevToStart),
        (start, _prevStart),
        (back, _prevBack),
        (lb, _prevLb),
        (rb, _prevRb),
      ].any((p) => p.$1 && !p.$2);
      if (fresh) boss.settle();
    } else if (_wide) {
      _padWide(gp);
    } else {
      if (up && !_prevUp) _moveRow(-1);
      if (down && !_prevDown) _moveRow(1);
      if (left && !_prevLeft) _moveCell(-1);
      if (right && !_prevRight) _moveCell(1);
      if (confirm && !_prevConfirm) _confirm();
      if (toStart && !_prevToStart) _focusStart();
      // X/Y = sell — a pad-only Steam Deck player must be able to sell.
      if (sell && !_prevSell) _sellShortcut();
      if (lb && !_prevLb) _moveRow(-1);
      if (rb && !_prevRb) _moveRow(1);
    }
    if (!entrance && ((start && !_prevStart) || (back && !_prevBack))) {
      widget.onStart();
    }

    _prevUp = up;
    _prevDown = down;
    _prevLeft = left;
    _prevRight = right;
    _prevConfirm = confirm;
    _prevSell = sell;
    _prevToStart = toStart;
    _prevStart = start;
    _prevBack = back;
    _prevLb = lb;
    _prevRb = rb;
  }

  static int _sign(double v) {
    final d = GamepadInput.deadzone(v);
    return d > 0.5 ? 1 : (d < -0.5 ? -1 : 0);
  }

  /// One poll of the pad on the wide layout.
  void _padWide(GamepadState gp) {
    if (_skinShopKey.currentState?.switching ?? false) return;
    final dpadX = (gp.dpadRight ? 1 : 0) - (gp.dpadLeft ? 1 : 0);
    final dpadY = (gp.dpadDown ? 1 : 0) - (gp.dpadUp ? 1 : 0);
    _leftStick.update(
      dpadX != 0 ? dpadX : _sign(gp.leftStickX),
      dpadY != 0 ? dpadY : _sign(gp.leftStickY),
    );
    _rightStick.update(_sign(gp.rightStickX), _sign(gp.rightStickY));
    if (_zones.zone == CcZone.skins && _skinScroll.hasClients) {
      final d = GamepadInput.deadzone(gp.rightStickY) * 16;
      if (d != 0) {
        _skinScroll.jumpTo(
          (_skinScroll.offset + d).clamp(
            0.0,
            _skinScroll.position.maxScrollExtent,
          ),
        );
      }
    }
    if (_selling case (_, final withA)) {
      if (!(withA ? gp.menuConfirm : gp.buttonX)) _cancelSell();
    }
    if (gp.menuConfirm && !_prevConfirm) {
      if (_zones.zone == CcZone.loadout && _zoneAction == CcAction.sell) {
        _holdSell(withA: true);
      } else {
        _confirmZone();
      }
    }
    if (gp.buttonX && !_prevSell) {
      _zones.zone == CcZone.hangar ? _unfitSpot() : _holdSell(withA: false);
    }
    if (gp.buttonY && !_prevY) _markForForge();
    _prevY = gp.buttonY;
    if (gp.buttonB && !_prevToStart) _zoneStart();
    if (gp.leftShoulder && !_prevLb) _cycleZone(-1);
    if (gp.rightShoulder && !_prevRb) _cycleZone(1);
  }

  void _zoneStart() =>
      _changeZone(() => _zones.toBar(_bottomActions.length - 1));

  /// The keyboard on the wide layout: the same two cursors.
  bool _keyWide(LogicalKeyboardKey key) {
    final shift = HardwareKeyboard.instance.isShiftPressed;
    if (_skinShopKey.currentState?.switching ?? false) return true;
    switch (key) {
      case LogicalKeyboardKey.arrowUp || LogicalKeyboardKey.keyW:
        _moveLeft(0, -1);
      case LogicalKeyboardKey.arrowDown || LogicalKeyboardKey.keyS:
        _moveLeft(0, 1);
      case LogicalKeyboardKey.arrowLeft || LogicalKeyboardKey.keyA:
        _moveLeft(-1, 0);
      case LogicalKeyboardKey.arrowRight || LogicalKeyboardKey.keyD:
        _moveLeft(1, 0);
      case LogicalKeyboardKey.keyQ || LogicalKeyboardKey.bracketLeft:
        _moveRight(-1);
      case LogicalKeyboardKey.keyE || LogicalKeyboardKey.bracketRight:
        _moveRight(1);
      case LogicalKeyboardKey.tab:
        _cycleZone(shift ? -1 : 1);
      case LogicalKeyboardKey.enter || LogicalKeyboardKey.space:
        _confirmZone();
      case LogicalKeyboardKey.escape:
        widget.onStart();
      case LogicalKeyboardKey.delete || LogicalKeyboardKey.backspace:
        if (_zones.zone == CcZone.loadout) sellSlot(_zoneSlot);
        if (_zones.zone == CcZone.hangar) _unfitSpot();
      case LogicalKeyboardKey.keyF:
        _markForForge();
      default:
        return false;
    }
    return true;
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    final boss = _backdrop.currentState;
    if (boss != null && boss.intro) {
      boss.settle();
      return KeyEventResult.handled;
    }

    // The pilot is writing their name: w, a, s and d are letters.
    if (_pilotFocus.hasFocus) {
      if (key != LogicalKeyboardKey.escape) return KeyEventResult.ignored;
      _focusNode.requestFocus();
      return KeyEventResult.handled;
    }
    if (_wide) {
      return _keyWide(key) ? KeyEventResult.handled : KeyEventResult.ignored;
    }

    // Same cursor model as the pad — the two must not disagree.
    if (key == LogicalKeyboardKey.arrowUp || key == LogicalKeyboardKey.keyW) {
      _moveRow(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown || key == LogicalKeyboardKey.keyS) {
      _moveRow(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft || key == LogicalKeyboardKey.keyA) {
      _moveCell(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.keyD) {
      _moveCell(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.tab) {
      _cycleRow(HardwareKeyboard.instance.isShiftPressed ? -1 : 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      _confirm();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      widget.onStart();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.delete ||
        key == LogicalKeyboardKey.backspace) {
      _sellShortcut();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  // ── Easter-egg cheats ──

  void _cheatMod(ModRarity r) {
    final m = ModsState.instance.dropRarity(r, fitted: vessel.fittedMods);
    ModsState.instance.save();
    _toast('+ ${m.spec?.name ?? ''}');
    setState(() {});
  }

  void _cheatHulls() {
    ModsState.instance.unlockedHulls.addAll([for (final h in kHulls) h.id]);
    ModsState.instance.save();
    setState(() {});
  }

  void _cheatMaxCredits() {
    vessel.credit = 999999999;
    // Unlock all weapon tiers so everything is buyable/upgradable.
    vessel.nextWeaponLevel = DevType.frontWeapons.length - 1;
    setState(() {});
    game.showMessage(_l.cheatsMaxed);
    game.saveProgress();
  }

  void _cheatJumpSector(int delta) {
    final target = game.currentSectorIndex + delta;
    if (target < 0) return;
    game.jumpToSector(target);
    setState(() {});
    game.saveProgress();
  }

  // ── Build ──

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: _wide
          ? BossBackdrop(
              key: _backdrop,
              skinId: AssetLibrary.instance.skinId,
              child: SafeArea(child: _buildWide()),
            )
          : Stack(
              children: [
                _SkinBackground(phase: _bgPhase, theme: _theme),
                SafeArea(
                  child: Column(
                    children: [
                      _buildHeader(),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_cheatsEnabled) _buildCheatBar(),
                              _sectionHeader(_l.sectionStats),
                              _buildStats(),
                              _sectionHeader(_l.sectionLoadout),
                              _buildLoadout(),
                              _sectionHeader(_l.sectionHangar),
                              _buildHangar(),
                              _sectionHeader(_l.skins),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: SkinShopSection(
                                  crossAxisCount: 2,
                                  onSkinChanged: _onSkinChanged,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      _buildBottomBar(),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  // ── The wide layout (Prompts/38) ──

  Widget _buildWide() {
    final compact = _layout == _Layout.compact;
    final s = CcStyle(_theme, compact: compact);
    final inHangar = _padUi && _zones.zone == CcZone.hangar;
    if (compact) return _buildCompact(s, inHangar);
    return FullLayout(
      s: s,
      zone: _padUi ? _zones.zone : null,
      header: _wideHeader(s),
      stats: StatsPanel(v: vessel, s: s, delta: _zoneDelta),
      loadout: (actionWidth, icons) => _loadout(s, 62, actionWidth, icons),
      hangar: _ship(
        s,
        inHangar,
        info: HullInfo(c: _hangar, s: s, onBrowse: _browseHull),
      ),
      detail: _describe(s, inHangar),
      vault: _vault(s, inHangar),
      skins: _skinGrid(),
      bottom: _wideBottom(s),
      overlay: _cheatsEnabled ? _buildCheatBar() : null,
    );
  }

  /// The phone with a controller: the same parts, a page at a time.
  Widget _buildCompact(CcStyle s, bool inHangar) => CompactLayout(
    s: s,
    page: _zones.page,
    active: _padUi && _zones.zone != CcZone.bar,
    tabs: {
      CcZone.loadout: _l.sectionLoadout,
      CcZone.hangar: _l.sectionHangar,
      CcZone.skins: _l.skins,
    },
    onTab: (z) => _changeZone(() => _zones.enter(z)),
    info: (narrow) => Row(
      children: [
        Expanded(child: _buildPilotName()),
        const SizedBox(width: 8),
        GestureDetector(
          onLongPress: _toggleCheats,
          child: CreditsWave(
            value: vessel.credit,
            textAlign: TextAlign.end,
            style: s.style(
              color: _theme.upgrade,
              size: CcStyle.label,
              bold: true,
            ),
          ),
        ),
        if (!narrow) ...[
          const SizedBox(width: 10),
          Flexible(child: s.txt(_l.pointsValue(shortNum(vessel.score)))),
        ],
      ],
    ),
    stats: StatsPanel(v: vessel, s: s, delta: _zoneDelta),
    detail: _describe(s, inHangar),
    bottom: _wideBottom(s),
    overlay: _cheatsEnabled ? _buildCheatBar() : null,
    content: (page, narrow) => switch (page) {
      CcZone.hangar => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            flex: 11,
            child: Column(
              children: [
                Expanded(child: _ship(s, inHangar)),
                const SizedBox(height: 4),
                HullName(c: _hangar, s: s, onBrowse: _browseHull),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(flex: 9, child: _vault(s, inHangar, grid: true)),
        ],
      ),
      CcZone.skins => _skinGrid(),
      CcZone.loadout || CcZone.bar => _loadout(s, 50, narrow ? 66 : 88, false),
    },
  );

  Widget _loadout(CcStyle s, double label, double action, bool icons) =>
      LoadoutPanel(
        host: this,
        s: s,
        labelWidth: label,
        actionWidth: action,
        icons: icons,
      );

  Widget _ship(CcStyle s, bool active, {Widget? info}) => ShipPanel(
    c: _hangar,
    s: s,
    info: info,
    active: active,
    letter: LastInput.pad,
    onSpot: (spot) => _useHangar(() => _hangar.select(spot)),
  );

  Widget _describe(CcStyle s, bool inHangar) => DetailPanel(
    detail: _shownDetail,
    host: this,
    c: _hangar,
    s: s,
    onFit: _fitMod,
    onFly: _flyHull,
    pad: inHangar && LastInput.pad,
  );

  Widget _vault(CcStyle s, bool active, {bool grid = false}) => VaultStrip(
    c: _hangar,
    s: s,
    active: active,
    letter: LastInput.pad,
    onItem: (i) => _useHangar(() => _hangar.pointItem(i)),
    onForge: _forge,
    grid: grid,
  );

  Widget _skinGrid() => SingleChildScrollView(
    controller: _skinScroll,
    child: SkinShopSection(
      key: _skinShopKey,
      crossAxisCount: _skinColumns,
      dense: true,
      onSkinChanged: _onSkinChanged,
    ),
  );

  void _browseHull(int delta) {
    final spilled = _hangar.browseHull(delta);
    if (spilled > 0) _toast(_l.modsSpilled(spilled));
  }

  void _fitMod(ModInstance i, RackKind r) {
    final why = _hangar.fit(i, r);
    why == null ? _soundYes() : _toast(refusalText(why, _l));
  }

  void _flyHull(HullSpec h) {
    if (_hangar.isUnlocked(h) && h.id != vessel.hull.id) _soundYes();
    final spilled = _hangar.fly(h);
    if (spilled > 0) _toast(_l.modsSpilled(spilled));
  }

  /// A tap in the hangar brings the cursors there; unlike the pad's way in,
  /// it selects no socket the player did not touch.
  void _useHangar(VoidCallback change) {
    if (_zones.zone != CcZone.hangar) {
      _changeZone(() => _zones.enter(CcZone.hangar), selectSpot: false);
    }
    change();
  }

  /// The selected socket's rack, else the first that takes [mod].
  RackKind _rackFor(ModInstance mod) =>
      _hangar.spot?.rack ??
      RackKind.values.firstWhere(
        (r) => _hangar.refusal(mod, r) == null,
        orElse: () => RackKind.values.firstWhere(mod.spec!.fitsRack),
      );

  /// A in the hangar: fit the mod, fly the hull, or forge.
  void _confirmHangar() {
    switch (_hangar.current) {
      case ModItem(:final mod):
        _fitMod(mod, _rackFor(mod));
      case HullItem(:final hull):
        _flyHull(hull);
      case ForgeItem():
        if (_hangar.canForge) _forge();
    }
  }

  void _markForForge() {
    if (_zones.zone != CcZone.hangar) return;
    if (_hangar.current case ModItem(:final mod)) _hangar.markForForge(mod);
  }

  void _unfitSpot() {
    if (_hangar.inSpot case final mod?) _hangar.unfit(mod);
  }

  void _forge() {
    final made = _hangar.forge();
    if (made == null) return;
    _soundYes();
    _toast('+ ${made.spec?.name ?? ''}');
  }

  void _toggleCheats() {
    setState(() => _cheatsEnabled = !_cheatsEnabled);
    game.showMessage(_cheatsEnabled ? _l.cheatsEnabled : _l.cheatsDisabled);
  }

  Widget _wideHeader(CcStyle s) {
    final icon = AssetLibrary.instance.getIcon('icon_credit');
    return Row(
      children: [
        Flexible(
          flex: 6,
          child: GestureDetector(
            onLongPress: _toggleCheats,
            child: s.txt(
              _l.commandCenter,
              size: CcStyle.title,
              bold: true,
              color: s.accent,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          flex: 3,
          child: s.txt(
            game.challenge.localizedLabel(_l),
            color: game.challenge.isHidden
                ? Colors.purpleAccent
                : Colors.white60,
            bold: true,
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(width: 150, child: _buildPilotName(hintSize: 15)),
        const SizedBox(width: 12),
        if (game.isCoop && game.vessel2 != null)
          Flexible(
            child: s.txt(
              'P2: ${game.vessel2!.pilotName}',
              color: const Color(0xFF00FF80),
            ),
          )
        else if (game.coopRole == CoopRole.host && game.hostIp != null)
          Flexible(child: s.txt('IP: ${game.hostIp}', color: Colors.white60)),
        const Spacer(),
        if (_showCreditDelta)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: s.txt(
              _creditDelta >= 0
                  ? '+${fmtNum(_creditDelta)}'
                  : fmtNum(_creditDelta),
              bold: true,
              color: _creditDelta >= 0 ? _theme.success : _theme.danger,
            ),
          ),
        if (icon != null)
          SizedBox.square(
            dimension: 18,
            child: CustomPaint(painter: SpritePainter(icon)),
          ),
        const SizedBox(width: 5),
        CreditsWave(
          value: vessel.credit,
          textAlign: TextAlign.left,
          style: s.style(
            color: _theme.upgrade,
            size: CcStyle.label,
            bold: true,
          ),
        ),
        const SizedBox(width: 14),
        Flexible(
          flex: 4,
          child: s.txt(
            _l.pointsValue(fmtNum(vessel.score)),
            size: CcStyle.label,
          ),
        ),
        const SizedBox(width: 6),
      ],
    );
  }

  Widget _wideBottom(CcStyle s) {
    Widget small(String label, String action, Color c, VoidCallback onTap) =>
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: GestureDetector(
            onTap: onTap,
            child: Container(
              constraints: BoxConstraints(maxWidth: s.compact ? 110 : 170),
              padding: s.compact
                  ? const EdgeInsets.symmetric(horizontal: 8, vertical: 11)
                  : const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              decoration: s.frame(
                c.withAlpha(170),
                fill: s.theme.surfaceDark.withAlpha(150),
                focused: _bottomFocused(action),
              ),
              child: s.txt(label, color: c, size: CcStyle.label, bold: true),
            ),
          ),
        );
    final actions = _bottomActions;
    final ink = _theme.accent.computeLuminance() > 0.35
        ? Colors.black
        : Colors.white;
    return Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<InputDevice>(
            valueListenable: LastInput.device,
            builder: (context, device, _) => _wideHints(
              s,
              pad: device == InputDevice.pad || platform.isMobile,
            ),
          ),
        ),
        const SizedBox(width: 12),
        if (game.coopRole == CoopRole.host && game.vessel2 == null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: s.compact ? 120 : 220),
              child: s.txt(
                _l.hostingAs(vessel.pilotName),
                color: Colors.white60,
              ),
            ),
          ),
        if (actions.contains('host'))
          small(_l.host, 'host', s.accent, () {
            widget.onHost!();
            setState(() {});
          }),
        if (actions.contains('join'))
          small(_l.join, 'join', _theme.upgrade, widget.onJoin!),
        GestureDetector(
          key: const ValueKey('launch'),
          onTap: widget.onStart,
          child: Container(
            constraints: BoxConstraints(maxWidth: s.compact ? 200 : 380),
            padding: EdgeInsets.symmetric(
              horizontal: s.compact ? 9 : 18,
              vertical: s.compact ? 10 : 12,
            ),
            decoration: s.frame(
              _theme.accent,
              fill: _theme.accent,
              focused: _bottomFocused('start'),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _startKey(ink, size: CcStyle.text),
                Flexible(
                  child: s.txt(
                    _startLabel,
                    color: ink,
                    size: CcStyle.button,
                    bold: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// What the buttons do in this zone, and the second set's reminder.
  Widget _wideHints(CcStyle s, {required bool pad}) {
    final select = pad ? 'L' : '←↑↓→';
    final confirm = (pad ? 'A' : 'ENTER', _l.hintConfirm);
    final hints = [
      ...switch (_zones.zone) {
        CcZone.loadout => [
          (select, _l.hintWeapon),
          (pad ? 'R' : 'Q E', _l.hintAction),
          confirm,
          pad ? ('X', '${_l.sell} (${_l.hintHold})') : ('DEL', _l.sell),
        ],
        CcZone.skins => [
          (select, _l.skins),
          if (pad) ('R', _l.hintScroll),
          confirm,
        ],
        CcZone.hangar => [
          (select, _l.sectionHangar),
          (pad ? 'R' : 'Q E', _l.sectionVault),
          (confirm.$1, _l.modFit),
          if (!_hangar.showsHulls) ...[
            (pad ? 'X' : 'DEL', _l.modUnfit),
            (pad ? 'Y' : 'F', _l.modForge),
          ],
        ],
        CcZone.bar => [(select, _l.hintAction), confirm],
      },
      // The phone's tabs already stand between LB and RB.
      if (!s.compact) (pad ? 'LB/RB' : 'TAB', _l.hintArea),
    ];
    final swap = swapHintVisible(vessel)
        ? _l.swapHint
        : swapHintMouseVisible(vessel)
        ? _l.swapHintMouse
        : null;
    return s.hints(hints, more: swap);
  }

  String get _startLabel => game.mode == GameMode.campaign
      ? _l.launchMission
      : (game.currentSectorIndex == 0 ? _l.startMission : _l.continueMission);

  /// Section label — a short accent bar and near-white caps.
  Widget _sectionHeader(String label) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      child: Row(
        children: [
          Container(width: 4, height: 12, color: _theme.accent),
          const SizedBox(width: 6),
          Text(
            label,
            style: _theme.styled(
              TextStyle(
                color: Colors.white.withAlpha(165),
                fontSize: _fs(10),
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Container(height: 1, color: _theme.accent.withAlpha(50)),
          ),
        ],
      ),
    );
  }

  double _fs(double mobile) => platform.isDesktop ? mobile + 4 : mobile + 2;

  /// A skin was switched (or bought) from the SKINS section. The new skin's
  /// assets are already loaded; restyle this screen (chip icons come from the
  /// new atlas on the next build) and the game behind it.
  void _onSkinChanged(String id) {
    TelemetryProbe.comCenterAction(ComCenterAction.skin);
    game.refreshSprites();
    setState(() => _theme = UiTheme.forSkin(AssetLibrary.instance.skinId));
  }

  // ── Header: title + pilot / credits + score ──

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: _theme.accent.withAlpha(60))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              // Title + challenge shrink together before they push the pilot
              // name off a narrow phone.
              Flexible(
                flex: 3,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.bottomLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Long-press the title to toggle the hidden cheats panel.
                      GestureDetector(
                        onLongPress: _toggleCheats,
                        child: Text(
                          _l.commandCenter,
                          style: _theme.styled(
                            TextStyle(
                              color: _theme.accent,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                      // Which challenge this mission flies at. Campaign: fixed for the
                      // run. Endless: whatever the main menu says right now.
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: 10,
                          bottom: 2,
                        ),
                        child: Text(
                          game.challenge.localizedLabel(_l),
                          style: TextStyle(
                            color: game.challenge.isHidden
                                ? Colors.purpleAccent
                                : _theme.accentDim,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(flex: 2, child: _buildPilotName()),
            ],
          ),
          if (game.isCoop && game.vessel2 != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                'P2: ${game.vessel2!.pilotName}',
                style: const TextStyle(color: Color(0xFF00FF80), fontSize: 12),
              ),
            ),
          const SizedBox(height: 4),
          Row(
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CreditsWave(
                        prefix: _l.creditsPrefix,
                        value: vessel.credit,
                        textAlign: TextAlign.left,
                        style: _theme.styled(
                          TextStyle(
                            color: _theme.success,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if (_showCreditDelta)
                        Positioned(
                          top: -16,
                          left: 0,
                          child: AnimatedOpacity(
                            opacity: _showCreditDelta ? 1.0 : 0.0,
                            duration: const Duration(milliseconds: 600),
                            child: Text(
                              _creditDelta >= 0
                                  ? '+${fmtNum(_creditDelta)} cr'
                                  : '${fmtNum(_creditDelta)} cr',
                              style: TextStyle(
                                color: _creditDelta >= 0
                                    ? _theme.success
                                    : _theme.danger,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              // Score survives death and never resets: it is the weapon unlock
              // track and the leaderboard value.
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    _l.scoreValue(fmtNum(vessel.score)),
                    style: _theme.styled(
                      TextStyle(
                        color: _theme.accent,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (game.coopRole == CoopRole.host && game.hostIp != null)
            Text(
              'IP: ${game.hostIp}',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withAlpha(110),
                fontSize: 10,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPilotName({double hintSize = 13}) {
    return TextField(
      controller: _pilotController,
      focusNode: _pilotFocus,
      textAlign: TextAlign.end,
      style: const TextStyle(color: Colors.white, fontSize: 15),
      decoration: InputDecoration(
        hintText: _l.pilot,
        hintStyle: TextStyle(color: _theme.accentDim, fontSize: hintSize),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 4),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: _theme.accentDim.withAlpha(120)),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: _theme.accent),
        ),
      ),
      onChanged: (v) {
        vessel.pilotName = v;
        game.saveProgress();
      },
      // Hand the keyboard back to the cursor model when editing ends.
      onSubmitted: (_) => _focusNode.requestFocus(),
    );
  }

  // ── STATS: HP / SH / GEN / PWR / DPS / NEXT WEAPON ──

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShipPreview(),
          const SizedBox(width: 12),
          Expanded(child: _buildStatValues()),
        ],
      ),
    );
  }

  Widget? _statIcon(String key, {double size = 16}) {
    final sprite = AssetLibrary.instance.getIcon(key);
    return sprite == null
        ? null
        : SizedBox(
            width: size,
            height: size,
            child: CustomPaint(painter: SpritePainter(sprite)),
          );
  }

  TextStyle _labelStyle(Color c) => _theme.styled(
    TextStyle(color: c, fontSize: 12, fontWeight: FontWeight.bold),
  );

  /// Fitted weapons that draw more per shot than the generator can hold —
  /// they never fire. Before the loadout rewrite nothing on screen said so.
  List<Device> get _starved => [
    for (final d in vessel.devices)
      if (d.slot != WeaponSlot.generator && !vessel.canPower(d)) d,
  ];

  Widget _buildStatValues() {
    final load = vessel.generatorLoad;
    final overload = load > 100;
    final pwrColor = overload
        ? _theme.danger
        : (load > 70 ? _theme.upgrade : _theme.success);
    final starved = _starved;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HealthBar(
          label: _l.hudHp,
          value: vessel.hp.toDouble(),
          maxValue: vessel.hpMax.toDouble(),
          color: _theme.danger,
          height: 12,
          icon: _statIcon('icon_life'),
          labelStyle: _labelStyle(_theme.danger),
        ),
        const SizedBox(height: 5),
        HealthBar(
          label: _l.hudShield,
          value: vessel.shield,
          maxValue: vessel.shieldMax,
          color: _theme.accent,
          height: 12,
          icon: _statIcon('icon_shield'),
          labelStyle: _labelStyle(_theme.accent),
        ),
        const SizedBox(height: 5),
        HealthBar(
          label: _l.hudGen,
          value: vessel.genValue,
          maxValue: vessel.genMax,
          color: _theme.upgrade,
          height: 12,
          icon: _statIcon('icon_gen'),
          labelStyle: _labelStyle(_theme.upgrade),
        ),
        const SizedBox(height: 5),
        _buildPowerRow(load, pwrColor, overload),
        for (final d in starved)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              _l.weaponOff(_familyLabel(DevType.byName(d.name)) ?? d.name),
              style: _theme.styled(
                TextStyle(
                  color: _theme.danger,
                  fontSize: _fs(9),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        const SizedBox(height: 5),
        Row(
          children: [
            Text('${_l.dps} ', style: _labelStyle(_theme.accent)),
            Text(
              fmtNum(DpsPreview.powered(vessel)),
              style: _theme.styled(
                TextStyle(color: Colors.white70, fontSize: _fs(10)),
              ),
            ),
          ],
        ),
        ..._buildNextWeapon(),
      ],
    );
  }

  /// PWR = generator load. Above 100 % the weapons outdraw the generator and
  /// fire slower than their cooldown — red, full bar, OVERLOAD.
  Widget _buildPowerRow(double load, Color color, bool overload) {
    return Row(
      children: [
        SizedBox(
          width: 44,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(_l.power, style: _labelStyle(color)),
          ),
        ),
        Expanded(
          child: SizedBox(
            height: 12,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(2),
              child: Stack(
                children: [
                  Container(color: Colors.black45),
                  FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: (load / 100).clamp(0.0, 1.0),
                    child: Container(color: color),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerEnd,
            child: Text(
              overload
                  ? '${load.round()}%  ${_l.overload}'
                  : '${load.round()}%',
              style: _theme.styled(
                TextStyle(
                  color: color,
                  fontSize: _fs(9),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// NEXT WEAPON: which family the next score threshold unlocks, how far off
  /// it is, and a bar from the previous threshold. Hidden once all is open.
  List<Widget> _buildNextWeapon() {
    final tier = vessel.nextWeaponLevel;
    final nextIndex = tier + 1;
    if (tier >= Vessel.wepLevScores.length ||
        nextIndex >= DevType.frontWeapons.length) {
      return const [];
    }
    final threshold = Vessel.wepLevScores[tier];
    final prev = tier > 0 ? Vessel.wepLevScores[tier - 1] : 0;
    final span = (threshold - prev).clamp(1, 1 << 62);
    final progress = ((vessel.score - prev) / span).clamp(0.0, 1.0);
    final front = DevType.frontWeapons[nextIndex];
    final side = DevType.sideWeapons[nextIndex];
    final families = {
      WeaponLook.familyOf(front),
      WeaponLook.familyOf(side),
    }.whereType<WeaponFamily>();
    return [
      const SizedBox(height: 5),
      Row(
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${_l.nextWeapon} ', style: _labelStyle(_theme.upgrade)),
                  for (final f in families) ...[
                    _familyIcon(
                      f == WeaponLook.familyOf(front) ? front : side,
                      14,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      WeaponLook.familyName(f, _l),
                      style: _theme.styled(
                        TextStyle(
                          color: WeaponLook.familyColor(f),
                          fontSize: _fs(9),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                  ],
                ],
              ),
            ),
          ),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerEnd,
              child: Text(
                _l.pointsValue(fmtNum(threshold - vessel.score)),
                style: _theme.styled(
                  TextStyle(color: Colors.white54, fontSize: _fs(9)),
                ),
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 3),
      SizedBox(
        height: 4,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.black45,
            valueColor: AlwaysStoppedAnimation(_theme.upgrade),
          ),
        ),
      ),
    ];
  }

  // ── LOADOUT ──

  String? _familyLabel(DevType? t) {
    final f = t == null ? null : WeaponLook.familyOf(t);
    return f == null ? null : WeaponLook.familyName(f, _l);
  }

  Widget _familyIcon(DevType t, double size) {
    final sprite = AssetLibrary.instance.getSprite(t.imgName);
    return SizedBox(
      width: size,
      height: size,
      child: sprite == null
          ? Icon(Icons.circle, size: size * 0.6, color: WeaponLook.colorOf(t))
          : CustomPaint(painter: SpritePainter(sprite)),
    );
  }

  Widget _buildLoadout() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildWeaponRow(_l.slotFront, WeaponSlot.frontGun),
          _buildWeaponRow(_l.slotLeft, WeaponSlot.leftGun),
          _buildWeaponRow(_l.slotRight, WeaponSlot.rightGun),
          _buildGeneratorRow(),
          _buildPartRow(Defence.hull),
          _buildPartRow(Defence.shield),
          if (swapHintVisible(vessel) || swapHintMouseVisible(vessel))
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                swapHintVisible(vessel) ? _l.swapHint : _l.swapHintMouse,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: _theme.styled(
                  TextStyle(color: Colors.white60, fontSize: _fs(8)),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _rowLabel(String label) => SizedBox(
    width: 56,
    // FittedBox, not wrap: Press Start 2P rendered labels as a
    // one-character-per-line ladder in narrow columns.
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        label.toUpperCase(),
        maxLines: 1,
        style: _theme.styled(
          TextStyle(
            color: Colors.white.withAlpha(170),
            fontSize: _fs(10),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    ),
  );

  Widget _buildWeaponRow(String label, WeaponSlot slot) {
    final cat = catalogue(slot);
    final fitted = vessel.getDevice(slot);
    final pending = _pending[slot];
    final starved = _starved;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              _rowLabel(label),
              for (var i = 0; i < cat.length; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(end: 3),
                    child: _buildChip(
                      slot: slot,
                      index: i,
                      fitted: fitted?.name == cat[i].name ? fitted : null,
                      hangar: vessel.hangarEntry(cat[i].name, slot),
                      pending: pending?.name == cat[i].name,
                      starved:
                          fitted?.name == cat[i].name &&
                          starved.contains(fitted),
                    ),
                  ),
                ),
              const SizedBox(width: 3),
              _buildRowButtons(slot, fitted, pending),
            ],
          ),
          _buildRateLine(slot, fitted, pending),
        ],
      ),
    );
  }

  Widget _buildChip({
    required WeaponSlot slot,
    required int index,
    required Device? fitted,
    required Device? hangar,
    required bool pending,
    required bool starved,
  }) {
    final type = catalogue(slot)[index];
    final family = WeaponLook.familyOf(type);
    final famColor = WeaponLook.colorOf(type) ?? _theme.accent;
    final unlocked = this.unlocked(index);
    final owned = fitted ?? hangar;
    final affordable = vessel.credit >= type.price;
    final focused = _cellFocused(slot, _ChipCell(type));

    // Plan 32 Q4: what fitting / upgrading this chip does to STATS' DPS.
    final delta = unlocked
        ? _preview.chip(slot, type, fitted: fitted, hangar: hangar)
        : null;

    final String sub;
    Color subColor = Colors.white60;
    if (!unlocked) {
      sub = _l.pointsValue(fmtNum(unlockScore(index)));
    } else if (owned != null) {
      sub = _l.levelShort(owned.level);
      subColor = fitted != null ? Colors.white : Colors.white70;
    } else {
      sub = fmtNum(type.price);
      subColor = affordable ? _theme.upgrade : _theme.danger;
    }

    final Color border;
    final double borderWidth;
    if (starved) {
      border = _theme.danger;
      borderWidth = 2;
    } else if (fitted != null) {
      border = famColor;
      borderWidth = 2;
    } else if (pending) {
      border = _theme.upgrade;
      borderWidth = 2;
    } else if (hangar != null) {
      border = famColor.withAlpha(150);
      borderWidth = 1;
    } else {
      border = Colors.white24;
      borderWidth = 1;
    }

    return GestureDetector(
      onTap: () => tapChip(slot, index),
      child: Opacity(
        opacity: unlocked ? 1.0 : 0.35,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
          decoration: BoxDecoration(
            color: fitted != null
                ? famColor.withAlpha(45)
                : _theme.surfaceDark.withAlpha(170),
            border: Border.all(
              color: focused ? Colors.white : border,
              width: focused ? 2.5 : borderWidth,
            ),
            borderRadius: BorderRadius.circular(_theme.cornerRadius),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (unlocked)
                    _familyIcon(type, 14)
                  else
                    const Icon(Icons.lock, size: 12, color: Colors.white54),
                  const SizedBox(width: 2),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        family == null
                            ? type.name
                            : WeaponLook.familyName(family, _l),
                        maxLines: 1,
                        style: _theme.styled(
                          TextStyle(
                            color: famColor,
                            fontSize: _fs(8),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  sub,
                  maxLines: 1,
                  style: _theme.styled(
                    TextStyle(color: subColor, fontSize: _fs(8)),
                  ),
                ),
              ),
              if (delta != null) _deltaText(delta),
              // Fitted marker — the line under the weapon that flies.
              Container(
                margin: const EdgeInsets.only(top: 2),
                height: 2,
                width: 24,
                color: fitted != null ? famColor : Colors.transparent,
              ),
            ],
          ),
        ),
      ),
    );
  }

  DpsPreview get _preview => DpsPreview(vessel);

  /// `+48` green, `-12` red, `0` grey; red whatever the sign when the
  /// generator could not power the gun.
  Widget _deltaText(ChipDelta d) {
    final v = d.value;
    final text = v > 0 ? '+${fmtNum(v)}' : fmtNum(v);
    final color = !d.powered
        ? _theme.danger
        : (v > 0 ? _theme.success : (v < 0 ? _theme.danger : Colors.white38));
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: 1,
        style: _theme.styled(TextStyle(color: color, fontSize: _fs(7))),
      ),
    );
  }

  /// Under a weapon row: the selected gun (pending purchase, else fitted)
  /// as damage × rate, e.g. `12 × 4.0/s`.
  Widget _buildRateLine(WeaponSlot slot, Device? fitted, DevType? pending) {
    final d = pending != null ? Device.fromType(pending, slot) : fitted;
    if (d == null) return const SizedBox.shrink();
    final b = _preview.breakdown(d);
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 56),
      child: Text(
        '${fmtNum(b.damage)} × ${b.rate.toStringAsFixed(1)}/s',
        maxLines: 1,
        style: _theme.styled(
          TextStyle(color: Colors.white54, fontSize: _fs(7)),
        ),
      ),
    );
  }

  Widget _button({
    required String label,
    required Color color,
    required VoidCallback? onTap,
    required bool focused,
    String? hint,
  }) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // 44pt-class touch target (iPhone 12 mini is the floor). Fixed width
        // so the chips keep their size whichever buttons the row shows.
        width: _buttonWidth,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        margin: const EdgeInsetsDirectional.only(start: 3),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color.withAlpha(enabled ? 45 : 15),
          border: Border.all(
            color: focused ? Colors.white : color.withAlpha(enabled ? 140 : 50),
            width: focused ? 2.5 : 1,
          ),
          borderRadius: BorderRadius.circular(_theme.cornerRadius),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            hint == null ? label : '$label$hint',
            textAlign: TextAlign.center,
            style: _theme.styled(
              TextStyle(
                color: enabled ? color : color.withAlpha(90),
                fontSize: _fs(9),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  static const double _buttonWidth = 60;

  String? _padHint(String button) => _padUi ? ' [$button]' : null;

  Widget _buildRowButtons(WeaponSlot slot, Device? fitted, DevType? pending) {
    final List<Widget> buttons = [];
    if (pending != null) {
      final affordable = vessel.credit >= pending.price;
      buttons.add(
        _button(
          label: '${_l.buy}\n${fmtNum(pending.price)}',
          color: affordable ? _theme.success : _theme.danger,
          onTap: affordable ? () => _buy(pending, slot) : null,
          focused: _cellFocused(slot, const _ActionCell()),
          hint: _padHint('A'),
        ),
      );
    } else if (fitted != null) {
      buttons.add(_upgradeButton(slot, fitted));
      buttons.add(
        _button(
          label: '${_l.sell}\n${fmtNum(fitted.price)}',
          color: _theme.danger,
          onTap: () => sellSlot(slot),
          focused: _cellFocused(slot, const _SellCell()),
          hint: _padHint('X'),
        ),
      );
    }
    // Always reserve room for two buttons: selecting an unowned chip swaps
    // UPG+SELL for a single BUY and the chips must not jump.
    return SizedBox(
      width: 2 * (_buttonWidth + 3),
      child: Row(mainAxisAlignment: MainAxisAlignment.end, children: buttons),
    );
  }

  Widget _upgradeButton(WeaponSlot slot, Device device) {
    final atMax = device.level >= Device.maxLevel;
    final affordable = vessel.credit >= device.price;
    return _button(
      label: atMax ? _l.max : '${_l.upgradeShort}\n${fmtNum(device.price)}',
      color: _theme.upgrade,
      onTap: atMax || !affordable ? null : () => _upgradeSlot(slot),
      focused: _cellFocused(slot, const _ActionCell()),
      hint: atMax ? null : _padHint('A'),
    );
  }

  Widget _buildGeneratorRow() {
    final gen = vessel.getDevice(WeaponSlot.generator);
    return _shipRow(
      label: _l.slotGen,
      color: _theme.upgrade,
      icon: 'icon_gen',
      text: gen == null
          ? '---'
          : '${gen.name} ${_l.levelShort(gen.level)} · ${vessel.genMax.toInt()}',
      button: gen == null ? null : _upgradeButton(WeaponSlot.generator, gen),
    );
  }

  /// The hull or the shield: its level, what it holds and what the next step
  /// makes of it.
  Widget _buildPartRow(Defence part) {
    final hull = part == Defence.hull;
    final now = hull ? vessel.hpMax : vessel.shieldMax;
    final atMax = vessel.defenceAtMax(part);
    final price = vessel.defencePrice(part);
    final next = atMax ? '' : ' → ${(now * config.defenceStep).round()}';
    return _shipRow(
      label: hull ? _l.rackHull : _l.slotShield,
      color: hull ? _theme.danger : _theme.accent,
      icon: hull ? 'icon_life' : 'icon_shield',
      text: '${_l.levelShort(vessel.defence[part]!)} · ${now.round()}$next',
      button: _button(
        label: atMax ? _l.max : '${_l.upgradeShort}\n${fmtNum(price)}',
        color: _theme.upgrade,
        onTap: atMax || vessel.credit < price ? null : () => _upgradePart(part),
        focused: _padUi && _cursorPart == part,
        hint: atMax ? null : _padHint('A'),
      ),
    );
  }

  Widget _shipRow({
    required String label,
    required Color color,
    required String icon,
    required String text,
    required Widget? button,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          _rowLabel(label),
          Expanded(
            child: Container(
              constraints: const BoxConstraints(minHeight: 48),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              alignment: AlignmentDirectional.centerStart,
              decoration: BoxDecoration(
                color: color.withAlpha(30),
                border: Border.all(color: color.withAlpha(140)),
                borderRadius: BorderRadius.circular(_theme.cornerRadius),
              ),
              child: Row(
                children: [
                  _statIcon(icon, size: 18) ?? const SizedBox(width: 18),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      text,
                      overflow: TextOverflow.ellipsis,
                      style: _theme.styled(
                        TextStyle(
                          color: Colors.white,
                          fontSize: _fs(9),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 3),
          SizedBox(
            width: 2 * (_buttonWidth + 3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [?button],
            ),
          ),
        ],
      ),
    );
  }

  void _toast(String msg) {
    final m = ScaffoldMessenger.maybeOf(context);
    if (m == null) {
      game.showMessage(msg);
      return;
    }
    m
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            msg,
            style: _theme.styled(const TextStyle(fontSize: 11)),
          ),
          duration: const Duration(seconds: 2),
          backgroundColor: _theme.surfaceMid,
        ),
      );
  }

  /// HANGAR + VAULT (Prompts/27 §6). The panel owns its own state; a change
  /// there rebuilds the stats above and saves the run.
  Widget _buildHangar() => HangarPanel(
    controller: _hangar,
    theme: _theme,
    fs: _fs,
    sectionHeader: _sectionHeader,
    toast: _toast,
  );

  Widget _buildShipPreview() {
    final sprite = AssetLibrary.instance.vesselFrames.isNotEmpty
        ? AssetLibrary.instance.vesselFrames.first
        : AssetLibrary.instance.getSprite('vessel');
    return Container(
      width: platform.isDesktop ? 110 : 72,
      height: platform.isDesktop ? 85 : 56,
      decoration: BoxDecoration(
        border: Border.all(color: _theme.accent.withAlpha(40)),
        borderRadius: BorderRadius.circular(_theme.cornerRadius),
        color: _theme.surfaceDark,
      ),
      padding: const EdgeInsets.all(4),
      child: sprite != null
          ? CustomPaint(painter: _ShipPreviewPainter(sprite))
          : Center(
              child: Text(
                _l.levelShort(game.levelForIndex(game.currentSectorIndex)),
                style: _theme.styled(
                  TextStyle(
                    color: _theme.accent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
    );
  }

  Widget _buildCheatBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      color: Colors.deepPurple.withAlpha(70),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                _l.cheats,
                style: const TextStyle(
                  color: Colors.purpleAccent,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: _cheatMaxCredits,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.withAlpha(60),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Text(
                    _l.maxCredits,
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const Spacer(),
              // Sector jump stepper
              _cheatStepButton('◀', () => _cheatJumpSector(-1)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  _l.levelShort(game.levelForIndex(game.currentSectorIndex)),
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              _cheatStepButton('▶', () => _cheatJumpSector(1)),
            ],
          ),
          const SizedBox(height: 6),
          // Mod cheats for tuning on a device: one drop of each rarity, and
          // every hull unlocked.
          Row(
            children: [
              _cheatStepButton('+C', () => _cheatMod(ModRarity.common)),
              const SizedBox(width: 6),
              _cheatStepButton('+R', () => _cheatMod(ModRarity.rare)),
              const SizedBox(width: 6),
              _cheatStepButton('+M', () => _cheatMod(ModRarity.mythic)),
              const SizedBox(width: 6),
              _cheatStepButton('+H', _cheatHulls),
            ],
          ),
        ],
      ),
    );
  }

  Widget _cheatStepButton(String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.blue.withAlpha(60),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.lightBlueAccent,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildStartButton(String label) {
    final btnSprite = AssetLibrary.instance.getIcon('ui_button');
    final focused = _bottomFocused('start');
    return GestureDetector(
      onTap: widget.onStart,
      child: spriteBox(
        sprite: btnSprite,
        child: Container(
          height: 48,
          // The sprite-backed button draws its own body, so the cursor there is
          // an added outline rather than a different fill.
          decoration: btnSprite == null
              ? BoxDecoration(
                  color: _theme.accent,
                  borderRadius: BorderRadius.circular(_theme.cornerRadius),
                  border: focused
                      ? Border.all(color: Colors.white, width: 2)
                      : null,
                )
              : (focused
                    ? BoxDecoration(
                        border: Border.all(color: _theme.accent, width: 2),
                        borderRadius: BorderRadius.circular(
                          _theme.cornerRadius,
                        ),
                      )
                    : null),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _startKey(btnSprite != null ? _theme.accent : Colors.black),
                    Text(
                      label,
                      style: _theme.styled(
                        TextStyle(
                          color: btnSprite != null
                              ? _theme.accent
                              : Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The button that launches from anywhere, drawn on the launch button: the
  /// three lines printed on an Xbox Menu and a PlayStation Options button, or
  /// ESC for the keyboard. Nothing under a finger.
  Widget _startKey(Color color, {double size = 12}) =>
      ValueListenableBuilder<InputDevice>(
        valueListenable: LastInput.device,
        builder: (context, device, _) {
          if (!platform.padCapable ||
              device == InputDevice.touch ||
              (!platform.isDesktop && device != InputDevice.pad)) {
            return const SizedBox.shrink();
          }
          return Container(
            margin: const EdgeInsetsDirectional.only(end: 10),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 1.5),
              borderRadius: BorderRadius.circular(6),
            ),
            child: device == InputDevice.pad
                ? Icon(Icons.menu, size: 18, color: color)
                : Text(
                    'ESC',
                    style: TextStyle(
                      color: color,
                      fontSize: size,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          );
        },
      );

  // ── Bottom bar ──

  BoxDecoration _bottomDecoration(String action, Color color) => BoxDecoration(
    color: _bottomFocused(action) ? color.withAlpha(35) : null,
    border: Border.all(
      color: _bottomFocused(action) ? Colors.white : color.withAlpha(150),
      width: _bottomFocused(action) ? 2 : 1,
    ),
    borderRadius: BorderRadius.circular(_theme.cornerRadius),
  );

  Widget _buildBottomBar() {
    final showJoin =
        widget.onJoin != null &&
        game.coopRole != CoopRole.client &&
        game.vessel2 == null;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: _theme.accent.withAlpha(60))),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (platform.padCapable)
            // What the player holds now (Prompts/36 §3.7): the pad's
            // buttons or the keys, switching the moment the other is used.
            // A phone shows it only once a controller is in use.
            ValueListenableBuilder<InputDevice>(
              valueListenable: LastInput.device,
              builder: (context, device, _) =>
                  !platform.isDesktop && device != InputDevice.pad
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        device == InputDevice.pad
                            ? _l.padControlsHint
                            : _l.keysControlsHint,
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                    ),
            ),
          Row(
            children: [
              if (widget.onHost != null &&
                  game.coopRole == CoopRole.none &&
                  game.vessel2 == null) ...[
                GestureDetector(
                  onTap: () {
                    widget.onHost!();
                    setState(() {});
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: _bottomDecoration('host', _theme.accent),
                    child: Text(
                      _l.host,
                      style: _theme.styled(
                        TextStyle(
                          color: _theme.accent,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              if (game.coopRole == CoopRole.host && game.vessel2 == null) ...[
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 12),
                  child: Text(
                    _l.hostingAs(game.vessel.pilotName),
                    style: _theme.styled(
                      TextStyle(
                        color: _theme.accentDim,
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
              if (showJoin) ...[
                GestureDetector(
                  onTap: widget.onJoin,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: _bottomDecoration('join', _theme.upgrade),
                    child: Text(
                      _l.join,
                      style: _theme.styled(
                        TextStyle(
                          color: _theme.upgrade,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              // The start button draws its own pad focus on this line.
              Expanded(child: _buildStartButton(_startLabel)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Skin-aware background ──

/// Shows the skin's ComCenter background sprite when available,
/// otherwise falls back to a theme-coloured animated gradient.
class _SkinBackground extends StatelessWidget {
  final int phase;
  final UiTheme theme;
  const _SkinBackground({required this.phase, required this.theme});

  @override
  Widget build(BuildContext context) {
    final bgSprite = AssetLibrary.instance.getIcon('comcenter_bg');
    if (bgSprite != null) {
      return Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: SpritePainter(bgSprite, darkOverlay: 0.55),
            ),
          ),
          CustomPaint(
            painter: _GridPainter(phase: phase, color: theme.accent),
            size: Size.infinite,
          ),
        ],
      );
    }

    // Fallback: animated gradient in skin's hue range
    final hue = HSLColor.fromColor(theme.accent).hue;
    final t = phase / 12.0;
    final c1 = HSLColor.fromAHSL(1, (hue + t * 20) % 360, 0.6, 0.08).toColor();
    final c2 = HSLColor.fromAHSL(
      1,
      (hue + 30 + t * 20) % 360,
      0.5,
      0.03,
    ).toColor();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c1, c2],
        ),
      ),
      child: CustomPaint(
        painter: _GridPainter(phase: phase, color: theme.accent),
        size: Size.infinite,
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  final int phase;
  final Color color;
  _GridPainter({required this.phase, this.color = Colors.white});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withAlpha(8 + (phase % 3) * 2)
      ..strokeWidth = 0.5;

    const spacing = 40.0;
    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) =>
      old.phase != phase || old.color != color;
}

// Renders the current skin's vessel sprite into the ComCenter ship preview box.
class _ShipPreviewPainter extends CustomPainter {
  final Sprite sprite;

  /// The AssetLibrary generation [sprite] was taken from.
  ///
  /// A skin switch disposes the atlas behind every live Sprite while the
  /// ComCenter stays on screen and keeps repainting, so a Sprite captured
  /// before the switch is backed by a dead ui.Image by the time the next frame
  /// lands. Drawing one throws out of drawImageRect and takes the entire
  /// ComCenter paint with it. Skipping leaves the box empty for the handful of
  /// frames before the rebuild arrives with the new atlas.
  final int generation;

  _ShipPreviewPainter(this.sprite)
    : generation = AssetLibrary.instance.generation;

  @override
  void paint(Canvas canvas, Size size) {
    if (AssetLibrary.instance.generation != generation) return;
    final src = Rect.fromLTWH(
      sprite.srcPosition.x,
      sprite.srcPosition.y,
      sprite.srcSize.x,
      sprite.srcSize.y,
    );
    // Fit the sprite into the box preserving aspect ratio.
    final scale = (size.width / src.width).clamp(0.0, size.height / src.height);
    final w = src.width * scale;
    final h = src.height * scale;
    final dst = Rect.fromLTWH(
      (size.width - w) / 2,
      (size.height - h) / 2,
      w,
      h,
    );
    canvas.drawImageRect(
      sprite.image,
      src,
      dst,
      Paint()..filterQuality = FilterQuality.none,
    );
  }

  @override
  bool shouldRepaint(_ShipPreviewPainter old) =>
      old.sprite != sprite || old.generation != generation;
}
