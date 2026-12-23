import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flame/components.dart' show Vector2;

import '../entities/boss.dart';
import 'duel_space.dart';
import '../entities/hostile.dart';
import '../entities/ship_frame.dart';
import '../entities/vessel.dart';
import '../input/pad_scheme.dart';
import '../rendering/bg_zones.dart';
import '../services/asset_library.dart';
import '../systems/dev_type.dart';
import '../systems/device.dart';
import '../systems/mods/mod_rack.dart';
import '../systems/mods/mod_spec.dart';
import '../systems/sigils/sigil_catalog.dart';
import '../systems/sigils/sigil_hints.dart';
import '../systems/sigils/sigil_spec.dart';
import '../systems/training/arena_ghost.dart';
import '../services/skin_registry.dart';
import '../services/sound_service.dart';
import '../systems/tutor.dart';
import 'game_config.dart' as config;
import 'platform_config.dart' as platform;
import 'tyrian_game.dart';

/// Films promo footage off real time (`--dart-define=PROMO=<scenario>`):
/// the game advances one fixed 1/60 s step, every second step is rendered to
/// PNG (30 fps on disk), and the next step waits until the file is written.
///
/// What makes it a promo rather than a lesson: the skin changes mid-run.
/// A skin swap is a full stall in the live game (atlas decode); here the
/// world simply holds still until the new atlas is in, so the film cuts
/// from one skin to the next on the very same moment of play.
///
/// The ship flies itself (a smooth weave, always firing, never dies). In the
/// `*coop*` scenarios a second ship joins locally — the same Vessel the co-op
/// host creates for a client, steered here instead of by the network.
///
/// Scenarios: `skins` (a dense mid-game sector), `zones` (per skin, the
/// backgrounds of zone 0..6 in turn), `boss` (straight to the
/// first boss's doors), `coop-boss` (the same, two ships). Dart-defines:
/// `PROMO_DIR` output root (default: temp, inside the sandbox container),
/// `PROMO_SWITCH` seconds per skin, `PROMO_SECONDS` length cap,
/// `PROMO_SKINS` comma list of skin ids, `PROMO_LEVEL` starting level.
class PromoDirector {
  PromoDirector(this.game);

  static const String scenario = String.fromEnvironment('PROMO');
  static bool get requested => scenario.isNotEmpty;

  /// Output frames are rendered at this multiple of the window's logical
  /// size, so a 1280×720 window films 1920×1080 and a vertical 432×768 one
  /// 1080×1920.
  static const double renderScale = platform.promoPortrait ? 2.5 : 1.5;

  /// The frame size bin/promo_run.sh tells ffmpeg to expect.
  static const int filmW = platform.promoPortrait ? 1080 : 1920;
  static const int filmH = platform.promoPortrait ? 1920 : 1080;

  /// `PROMO_SLOW=n`: the world runs n times finer, film still at 30 fps —
  /// slow motion straight from the game, no frame blending.
  static final int slow =
      int.tryParse(const String.fromEnvironment('PROMO_SLOW')) ?? 1;
  static final double step = 1 / 60 / slow;
  static final double filmFrom =
      double.tryParse(const String.fromEnvironment('PROMO_FILM_FROM')) ?? 0;

  final TyrianGame game;

  bool busy = false;
  bool finished = false;

  bool get coop => scenario.contains('coop');

  /// `ui`: the normal app on a 16:9 window for screen recording (the menus
  /// are Flutter widgets, not in the game canvas). Nothing is filmed or
  /// stepped here; in flight the ship weaves and fires on its own, and a
  /// driver ([kill]) can end the run on cue.
  bool get uiScene => scenario == 'ui';
  bool _mortal = false;

  /// The live director, for the driver extension of `ui` takes.
  static PromoDirector? current;

  /// End the run on camera: the hull takes a lethal hit.
  void kill() {
    _mortal = true;
    final v = game.vessel;
    v.shield = 0;
    v.takeDamage(v.hpMax.round() * 10);
  }

  /// The ship survives every hit (a ram included) unless a driver [kill]s it.
  bool get immortal => !_mortal;

  /// Back to an invulnerable autopilot for the next flight.
  void revive() => _mortal = false;

  /// `PROMO_KIT=true`: both ships carry mods (3.x only — 2.x has none), and
  /// the wingman flies a different gun set from the leader.
  static const bool kit = bool.fromEnvironment('PROMO_KIT');
  bool get bossScene => scenario.contains('boss');

  /// `zones`: each skin walks its parallax art from zone 0 to the last, the
  /// background thickening level by level while the fight goes on.
  bool get zoneScene => scenario.contains('zones');
  int _zone = 0;

  late final Directory _root;
  late final List<String> _skins;
  late final double _switchEvery;
  late final double _maxSeconds;

  int _step = 0;
  int _frame = 0;
  double _t = 0;
  double _sinceSwitch = 0;
  int _skinIdx = 0;
  bool _bossSeen = false;
  double _afterBoss = 0;
  final List<Map<String, dynamic>> _cuts = [];
  final List<Map<String, dynamic>> _sfx = [];
  final List<List<int>> _crowd = [];

  Future<void> start() async {
    current = this;
    if (uiScene) {
      Tutor.silent = true;
      PadSettings.scheme = PadScheme.classic;
      // ignore: avoid_print
      print('[PROMO] ui: driver-controlled');
      return;
    }
    const base = String.fromEnvironment('PROMO_DIR');
    _root = Directory(base.isNotEmpty
        ? base
        : '${Directory.systemTemp.path}/kirian_promo/$scenario')
      ..createSync(recursive: true);
    _switchEvery =
        double.tryParse(const String.fromEnvironment('PROMO_SWITCH')) ?? 1.0;
    _maxSeconds =
        double.tryParse(const String.fromEnvironment('PROMO_SECONDS')) ?? 40;
    const wanted = String.fromEnvironment('PROMO_SKINS');
    _skins = wanted.isNotEmpty
        ? wanted.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList()
        : [for (final s in kSkins) s.id];
    // ignore: avoid_print
    print('[PROMO] $scenario → ${_root.path} (${_skins.length} skins, '
        'switch ${_switchEvery}s, cap ${_maxSeconds}s)');
    // A clean frame: no coaching lines, no sigil pad on the right.
    Tutor.silent = true;
    game.clearMessagesForPromo();
    PadSettings.scheme = PadScheme.classic;
    SoundService.onPlay = (e) => _sfx.add({'f': _frame, 's': e.name});
    busy = true;
    try {
      if (coop) await _addWingman();
      if (kit) {
        _fitMods(game.vessel, const {
          RackKind.front: ['triple', 'rate_plus'],
          RackKind.side: ['crossfire'],
          RackKind.gen: ['reactor'],
          RackKind.hull: ['satellite'],
        });
      }
      _fitGuns(game.vessel);
      if (_modPlan.isNotEmpty) _fitSegment();
      if (sigilScene) _startGhost();
      await _setSkin(0);
      _report();
    } finally {
      busy = false;
    }
    // Step the world ourselves instead of on the display's vsync: an
    // occluded window, another Space or a sleeping display stops Flutter's
    // frames, and a take that waits on them stalls for good.
    game.pauseEngine();
    unawaited(_drive());
  }

  Future<void> _drive() async {
    while (!finished) {
      // The boss fell and the sector closed (or the run ended): the take is
      // over — the game would sit in the ComCenter and film nothing more.
      if (!busy && game.state != GameState.playing) {
        await _finish();
        return;
      }
      if (busy) {
        await Future<void>.delayed(const Duration(milliseconds: 1));
        continue;
      }
      game.update(step);
      await Future<void>.delayed(Duration.zero);
    }
  }

  Future<void> _addWingman() async {
    if (game.vessel2 != null) return;
    final v2 = Vessel(playerIndex: 1)..pilotName = 'WINGMAN';
    await v2.init();
    game.world.add(v2);
    game.vessel2 = v2;
    game.cloneVesselStatsForPromo(game.vessel, v2);
    // Its own guns: a Vulcan up front and Small Lasers on the wings, at the
    // leader's level, so the two ships read apart on screen.
    final lvl = game.vessel.devices
        .where((d) => d.slot == WeaponSlot.frontGun)
        .map((d) => d.level)
        .fold<int>(1, (a, b) => b > a ? b : a);
    for (final (t, slot) in const [
      (DevType.vulcanCannon, WeaponSlot.frontGun),
      (DevType.smallLaser, WeaponSlot.leftGun),
      (DevType.smallLaser, WeaponSlot.rightGun),
    ]) {
      final d = v2.equipWeapon(t, slot);
      for (var i = 1; i < lvl; i++) {
        d.upgrade();
      }
    }
    v2.genMax = game.vessel.genMax;
    v2.genPower = game.vessel.genPower;
    v2.genValue = v2.genMax;
    if (kit) {
      _fitMods(v2, const {
        RackKind.front: ['chain', 'double'],
        RackKind.side: ['rearguard'],
        RackKind.gen: ['coil_plus'],
        RackKind.hull: ['nova'],
      });
    }
    v2.visible = true;
    v2.resetPosition();
  }

  /// `PROMO_GUNS=Laser,Small Laser` (DevType names): the leader's guns for the take, front
  /// weapons on the nose, side weapons on both wings, at the seeded level.
  /// `PROMO_GUNS` may hold several loadouts split by `;`: the take cycles
  /// through them every `PROMO_GUN_EVERY` seconds (the elemental montage).
  static const String _gunPlan = String.fromEnvironment('PROMO_GUNS');
  static final List<String> _loadouts =
      _gunPlan.isEmpty ? const [] : _gunPlan.split(';');
  static final double _gunEvery =
      double.tryParse(const String.fromEnvironment('PROMO_GUN_EVERY')) ?? 4;
  int _loadout = 0;
  double _sinceGuns = 0;

  void _fitGuns(Vessel v) {
    _levelGuns(v);
    if (_loadouts.isEmpty) return;
    final wanted = _loadouts[_loadout % _loadouts.length];
    // ignore: avoid_print
    print('[PROMO] frame $_frame guns $wanted');
    final lvl = v.devices
        .where((d) => d.slot == WeaponSlot.frontGun)
        .map((d) => d.level)
        .fold<int>(1, (a, b) => b > a ? b : a);
    for (final name in wanted.split(',')) {
      final t = DevType.byName(name.trim());
      if (t == null) {
        // ignore: avoid_print
        print('[PROMO] unknown gun $name');
        continue;
      }
      final slots = DevType.frontWeapons.contains(t)
          ? const [WeaponSlot.frontGun]
          : const [WeaponSlot.leftGun, WeaponSlot.rightGun];
      for (final slot in slots) {
        final d = v.equipWeapon(t, slot);
        for (var i = 1; i < lvl; i++) {
          d.upgrade();
        }
      }
    }
    _levelGuns(v);
  }

  /// `PROMO_GUN_LEVEL=n`: every gun brought up to level n (a boss take
  /// that should see the boss fall within the minute).
  ///
  /// `PROMO_DAMAGE=f`: every gun's damage scaled by f. At full strength the
  /// autopilot clears each wave the moment it enters, and the footage shows
  /// an empty field; weaker guns keep the hostiles on screen long enough to
  /// be seen, and the kills still land.
  void _levelGuns(Vessel v) {
    const n = int.fromEnvironment('PROMO_GUN_LEVEL');
    final f = double.tryParse(const String.fromEnvironment('PROMO_DAMAGE')) ?? 1;
    for (final d in v.devices) {
      if (d.slot == WeaponSlot.generator) continue;
      while (d.level < n && d.level < Device.maxLevel) {
        d.upgrade();
      }
      if (f != 1) d.damage = math.max(1, (d.damage * f).round());
    }
  }

  int _uid = 0;

  void _fitMods(Vessel v, Map<RackKind, List<String>> plan) {
    plan.forEach((rack, ids) {
      for (final id in ids) {
        final why = v.fitMod(ModInstance('promo${_uid++}', id), rack);
        // ignore: avoid_print
        if (why != null) print('[PROMO] mod $id refused: ${why.name}');
      }
    });
  }

  // ── Guide footage (sigils and mods, one at a time) ──

  /// `PROMO_SIGILS=strike,volley,…` (SigilKind names): the arena ghost
  /// draws these in turn in the live run, on the sigil pad, with an endless
  /// charge, `PROMO_SIGIL_REST` seconds apart. Each drawing is logged to
  /// events.json (`sigils`) for the captions.
  static const String _sigilPlan = String.fromEnvironment('PROMO_SIGILS');
  static bool get sigilScene => _sigilPlan.isNotEmpty;
  static final double _sigilRest =
      double.tryParse(const String.fromEnvironment('PROMO_SIGIL_REST')) ?? 2.5;
  /// `PROMO_SIGIL_LEAD`: seconds of plain fighting before the first one.
  static final double _sigilLead =
      double.tryParse(const String.fromEnvironment('PROMO_SIGIL_LEAD')) ?? 1.5;
  final List<Map<String, dynamic>> _sigilLog = [];
  SigilSpec? _lastSigil;

  void _startGhost() {
    final specs = <SigilSpec>[];
    for (final name in _sigilPlan.split(',')) {
      final k = SigilKind.values.where((k) => k.name == name.trim()).firstOrNull;
      if (k == null) {
        // ignore: avoid_print
        print('[PROMO] unknown sigil $name');
        continue;
      }
      specs.add(SigilCatalog.of(k));
    }
    PadSettings.scheme = PadScheme.sigil;
    SigilHints.silent = true;
    game.vessel.caster.meter.infinite = true;
    game.promoGhost = true;
    game.ghost = ArenaGhost(specs, rest: _sigilRest, lead: _sigilLead);
  }

  void _logSigil() {
    final cur = game.ghost?.current;
    if (cur != null && !identical(cur, _lastSigil)) {
      _sigilLog.add({
        'frame': _frame,
        't': _t,
        'kind': cur.kind.name,
        'layer': cur.layer.name,
      });
      // ignore: avoid_print
      print('[PROMO] frame $_frame sigil ${cur.kind.name}');
    }
    _lastSigil = cur;
  }

  /// `PROMO_MODS=front:triple;front:hydra|Bubble Gun,Small Bubble;…`: one
  /// loadout of mods per segment (`rack:id+id,rack:id`), optionally with the
  /// guns it needs after `|`, swapped every `PROMO_MOD_EVERY` seconds. The
  /// racks hold only the segment's mods, so each one is seen alone.
  static const String _modsDefine = String.fromEnvironment('PROMO_MODS');
  static final List<String> _modPlan =
      _modsDefine.isEmpty ? const [] : _modsDefine.split(';');
  static final double _modEvery =
      double.tryParse(const String.fromEnvironment('PROMO_MOD_EVERY')) ?? 5;
  int _segment = 0;
  double _sinceMods = 0;
  final List<Map<String, dynamic>> _modLog = [];

  void _fitSegment() {
    final seg = _modPlan[_segment % _modPlan.length];
    final parts = seg.split('|');
    final v = game.vessel;
    for (final r in v.racks.values) {
      r.fitted.clear();
    }
    v.refreshMods();
    if (parts.length > 1) _equip(v, parts[1]);
    final ids = <String>[];
    for (final entry in parts[0].split(',')) {
      final kv = entry.split(':');
      if (kv.length != 2) continue;
      final rack =
          RackKind.values.where((r) => r.name == kv[0].trim()).firstOrNull;
      if (rack == null) continue;
      for (final id in kv[1].split('+')) {
        ids.add(id.trim());
        _fitMods(v, {rack: [id.trim()]});
      }
    }
    _modLog.add({'frame': _frame, 't': _t, 'mods': ids, 'guns': parts.length > 1 ? parts[1] : null});
    // ignore: avoid_print
    print('[PROMO] frame $_frame mods $seg');
  }

  void _equip(Vessel v, String guns) {
    final lvl = v.devices
        .where((d) => d.slot == WeaponSlot.frontGun)
        .map((d) => d.level)
        .fold<int>(1, (a, b) => b > a ? b : a);
    for (final name in guns.split(',')) {
      final t = DevType.byName(name.trim());
      if (t == null) continue;
      final slots = DevType.frontWeapons.contains(t)
          ? const [WeaponSlot.frontGun]
          : const [WeaponSlot.leftGun, WeaponSlot.rightGun];
      for (final slot in slots) {
        final d = v.equipWeapon(t, slot);
        for (var i = 1; i < lvl; i++) {
          d.upgrade();
        }
      }
    }
    _levelGuns(v);
  }

  void _report() {
    final b = _bossCentre();
    if (b != null) {
      // ignore: avoid_print
      print('[PROMO] aim ship=${game.vessel.position.x.toStringAsFixed(0)},${game.vessel.position.y.toStringAsFixed(0)} h=${game.vessel.heading.toStringAsFixed(2)} '
          'boss=${b.x.toStringAsFixed(0)},${b.y.toStringAsFixed(0)} gh=${config.gameHeight.toStringAsFixed(0)} w=${config.gameWidth}');
    }
    for (final v in [game.vessel, if (game.vessel2 != null) game.vessel2!]) {
      // ignore: avoid_print
      print('[PROMO] P${v.playerIndex + 1} guns='
          '${v.devices.map((d) => '${d.name}:${d.level}:${d.slot.name}').join(',')} '
          'gen=${v.genValue.toStringAsFixed(0)}/${v.genMax.toStringAsFixed(0)} '
          '+${v.genPower.toStringAsFixed(2)} '
          'shots=${v.devices.fold<int>(0, (a, d) => a + d.projectiles.length)} '
          'fire=${v.fire} visible=${v.visible}');
    }
  }

  Future<void> _setSkin(int i) async {
    _skinIdx = i % _skins.length;
    final id = _skins[_skinIdx];
    if (AssetLibrary.instance.skinId != id) {
      await AssetLibrary.instance.loadSkin(id);
    }
    if (zoneScene) {
      await _setZone(0);
      return;
    }
    _cuts.add({'frame': _frame, 't': _t, 'skin': id, 'name': _nameOf(id)});
    // ignore: avoid_print
    print('[PROMO] frame $_frame skin $id');
  }

  Future<void> _setZone(int z) async {
    _zone = z;
    await AssetLibrary.instance.loadZoneBackgrounds(z);
    // Levels 1..7 carry zones 0..6 (BgZones.forLevel), untinted.
    game.parallaxBg.setLevel(z + 1);
    final id = _skins[_skinIdx];
    _cuts.add({
      'frame': _frame,
      't': _t,
      'skin': id,
      'name': _nameOf(id),
      'zone': z,
      'level': z + 1,
    });
    // ignore: avoid_print
    print('[PROMO] frame $_frame skin $id zone $z');
  }

  String _nameOf(String id) =>
      kSkins.firstWhere((s) => s.id == id, orElse: () => kSkins.last).name;

  /// Before a step is simulated: steer both ships.
  void beforeStep() {
    if (uiScene) {
      if (game.state != GameState.playing || _mortal) return;
      _t += step;
    }
    _fly(game.vessel, 0);
    final v2 = game.vessel2;
    if (v2 != null) _fly(v2, 1);
  }

  void _fly(Vessel v, int who) {
    if (sigilScene && who == 0) {
      // The ghost holds the stick: while it draws or a sigil flies the
      // hull, hands off; between sigils the ship eases back to its weave.
      v.fire = true;
      v.genValue = v.genMax;
      v.hp = v.hpMax;
      v.shield = v.shieldMax;
      if (game.ghost?.current != null || v.caster.run != null) return;
      final (x, y) = _weave(v, who);
      v.adjustPosition(v.position.x + (x - v.position.x) * 0.04,
          v.position.y + (y - v.position.y) * 0.04);
      return;
    }
    final t = _t + who * 1.7;
    final w = config.gameWidth.toDouble();
    final h = config.gameHeight.toDouble();
    final side = coop ? (who == 0 ? -0.18 : 0.18) : 0.0;
    final x = w * (0.5 + side) +
        w * (coop ? 0.16 : 0.28) * math.sin(t * 0.85) +
        w * 0.06 * math.sin(t * 2.3);
    final y = h * 0.74 + h * 0.07 * math.sin(t * 1.25 + who);
    // With a boss up, hold off at a distance and turn the nose onto it, as
    // a player does in the duel: the ship weaves, the guns stay on the boss.
    // Too close and the boss rams the ship, which no amount of hull refills.
    final boss = _bossCentre();
    // The duel's doors hold the stick: the director flies the turn.
    if (game.duel.inputLocked) {
      v.fire = false;
      return;
    }
    if (game.duel.geometry && boss != null) {
      // The duel as a player sees it: boss up top, the ship low and a
      // little to one side of it, weaving, guns on the boss.
      final (bu, _) = gameToDuel(boss.x, boss.y);
      final u = (bu + 0.14 * math.sin(t * 0.7) + 0.06 * math.sin(t * 1.9))
          .clamp(0.12, 0.88)
          .toDouble();
      final dv = 0.80 + 0.05 * math.sin(t * 1.1 + who);
      final p = duelToGame(u, dv);
      v.adjustPosition(p.x, p.y);
      v.targetHeading =
          ShipFrame.headingOf(boss.x - v.position.x, boss.y - v.position.y);
    } else if (boss == null) {
      v.adjustPosition(x, y);
      v.targetHeading = 0;
    } else {
      final bx = (boss.x + x) / 2;
      // Upright, the phone's camera shows ~80 % of the field around the
      // ship: closer in, so the boss stays in the frame with it.
      final by = platform.isLandscape
          ? math.max(y, boss.y + h * 0.42)
          : boss.y + h * (0.32 + 0.04 * math.sin(t * 1.25 + who));
      v.adjustPosition(bx, by);
      v.targetHeading =
          ShipFrame.headingOf(boss.x - v.position.x, boss.y - v.position.y);
    }
    v.fire = true;
    v.visible = true;
    // A full generator: the guns fire at their rate, not the reactor's.
    v.genValue = v.genMax;
    // `PROMO_HURT`: hits wear the shield and hull down (the mods that answer
    // a hit — NOVA, TIMEWARP, GHOST, REFLECT — need that), and both refill
    // only when the hull runs low.
    if (!_hurt || v.hp < v.hpMax * 0.3) {
      v.hp = v.hpMax;
      v.shield = v.shieldMax;
    }
  }

  static const bool _hurt = bool.fromEnvironment('PROMO_HURT');

  /// Where the autopilot wants [v] now (see [_fly]), boss or not.
  (double, double) _weave(Vessel v, int who) {
    final t = _t + who * 1.7;
    final w = config.gameWidth.toDouble();
    final h = config.gameHeight.toDouble();
    final x = w * 0.5 + w * 0.2 * math.sin(t * 0.85);
    final y = h * 0.74 + h * 0.05 * math.sin(t * 1.25 + who);
    final boss = _bossCentre();
    if (boss == null) return (x, y);
    return ((boss.x + x) / 2, math.max(y, boss.y + h * 0.42));
  }

  /// The boss itself, not its escorts: a boss fleet also carries ordinary
  /// hostiles, and steering under the first of those (often at the edge of
  /// the field) left the guns firing past the boss.
  Vector2? _bossCentre() {
    Hostile? best;
    for (final f in game.activeFleets) {
      if (f.bossSpec == null) continue;
      for (final h in f.hostiles) {
        if (h.hp <= 0) continue;
        if (h is Boss) return h.hostCenter;
        if (best == null || h.size.x * h.size.y > best.size.x * best.size.y) {
          best = h;
        }
      }
    }
    return best?.hostCenter;
  }

  /// Hostiles alive on the field, sampled twice a second into
  /// events.json (`crowd`), so the cut can pick the busiest stretch of a
  /// take instead of the empty seconds between waves.
  int _crowdNow() {
    var n = 0;
    for (final f in game.activeFleets) {
      for (final h in f.hostiles) {
        if (h.hp > 0) n++;
      }
    }
    return n;
  }

  /// `PROMO_BOSS_KILL=s`: seconds of boss fight before the autopilot's
  /// guns win on cue — parts first (they shield the core), then the core,
  /// through the normal damage path so the finale plays as in a real run.
  static final double bossKillAfter =
      double.tryParse(const String.fromEnvironment('PROMO_BOSS_KILL')) ?? 18;
  double _bossOnScreen = 0;

  void _felBoss() {
    for (final f in game.activeFleets) {
      if (f.bossSpec == null) continue;
      for (final h in List.of(f.hostiles)) {
        if (h is! Boss || h.hp <= 0) continue;
        for (final p in h.parts) {
          if (p.hp > 0) p.takeDamage(1 << 30, game, attacker: game.vessel);
        }
        h.takeDamage(1 << 30, game, attacker: game.vessel);
      }
    }
  }

  bool get _bossAlive => game.activeFleets.any(
      (f) => f.bossSpec != null && f.hostiles.any((h) => h.hp > 0));

  /// After one fixed step was simulated: film every second one, and decide
  /// whether the skin changes before the next.
  void afterStep() {
    if (finished || uiScene) return;
    _step++;
    _t += step;
    if (_step.isOdd) return; // 60 Hz world, 30 fps film
    busy = true;
    _shootAndAdvance();
  }

  Future<void> _shootAndAdvance() async {
    try {
      // `PROMO_FILM_FROM=s`: the world plays from the start, the camera
      // rolls only from s seconds of game time on.
      if (_t >= filmFrom) {
        await _shoot(
            '${_root.path}/frame_${_frame.toString().padLeft(5, '0')}.png');
        _frame++;
        if (_frame % 15 == 0) _crowd.add([_frame, _crowdNow()]);
        if (_frame % 60 == 0) _report();
        if (sigilScene) _logSigil();
      }
      if (_modPlan.length > 1) {
        _sinceMods += step * 2;
        if (_sinceMods >= _modEvery) {
          _sinceMods = 0;
          _segment++;
          if (_segment >= _modPlan.length) {
            await _finish();
            return;
          }
          _fitSegment();
        }
      }
      _sinceSwitch += step * 2;
      if (_loadouts.length > 1) {
        _sinceGuns += step * 2;
        if (_sinceGuns >= _gunEvery) {
          _sinceGuns = 0;
          _loadout++;
          _fitGuns(game.vessel);
        }
      }

      if (bossScene) {
        final alive = _bossAlive;
        if (alive) _bossSeen = true;
        if (alive) _bossOnScreen += step * 2;
        if (alive && _bossOnScreen >= bossKillAfter) _felBoss();
        if (_bossSeen && !alive) _afterBoss += step * 2;
        if (_afterBoss > 2.5 && game.finales == 0) {
          await _finish();
          return;
        }
      }
      if (_t >= _maxSeconds) {
        await _finish();
        return;
      }

      // In a boss scene the skins hold still until the boss is on screen.
      final switching = !bossScene || _bossSeen;
      if (switching && _sinceSwitch >= _switchEvery) {
        _sinceSwitch = 0;
        if (zoneScene && _zone < BgZones.count - 1) {
          await _setZone(_zone + 1);
        } else if (zoneScene && _skinIdx == _skins.length - 1) {
          await _finish();
          return;
        } else {
          await _setSkin(_skinIdx + 1);
        }
      }
    } finally {
      busy = false;
    }
  }

  /// `PROMO_RAW=true`: frames go as raw RGBA into one stream,
  /// `<PROMO_DIR>/frames.rgba` (a FIFO that bin/promo_run.sh feeds to
  /// ffmpeg), instead of one PNG each — PNG encoding is most of a take.
  static const bool raw = bool.fromEnvironment('PROMO_RAW');
  IOSink? _rawSink;

  Future<void> _shoot(String path) async {
    if (raw) {
      final w = game.canvasSize.x, h = game.canvasSize.y;
      // Raw frames carry no size: one that differs from what ffmpeg reads
      // shears every frame after it into the next. Stop instead.
      if ((w * renderScale).round() != filmW ||
          (h * renderScale).round() != filmH) {
        // ignore: avoid_print
        print('[PROMO] ABORT: window films ${(w * renderScale).round()}x'
            '${(h * renderScale).round()}, expected ${filmW}x$filmH');
        await _finish();
        return;
      }
      final rec = ui.PictureRecorder();
      final canvas = ui.Canvas(rec)..scale(renderScale);
      game.render(canvas);
      final img = await rec
          .endRecording()
          .toImage((w * renderScale).round(), (h * renderScale).round());
      final bytes = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
      img.dispose();
      final sink = _rawSink ??= File('${_root.path}/frames.rgba').openWrite();
      if (bytes != null) sink.add(bytes.buffer.asUint8List());
      await sink.flush();
      return;
    }
    final w = game.canvasSize.x, h = game.canvasSize.y;
    final rec = ui.PictureRecorder();
    final canvas = ui.Canvas(rec)..scale(renderScale);
    game.render(canvas);
    final img = await rec
        .endRecording()
        .toImage((w * renderScale).round(), (h * renderScale).round());
    final png = await img.toByteData(format: ui.ImageByteFormat.png);
    img.dispose();
    if (png != null) await File(path).writeAsBytes(png.buffer.asUint8List());
  }

  Future<void> _finish() async {
    if (finished) return;
    finished = true;
    await File('${_root.path}/events.json').writeAsString(
        const JsonEncoder.withIndent(' ').convert({
      'scenario': scenario,
      'fps': 30,
      'frames': _frame,
      'width': (game.canvasSize.x * renderScale).round(),
      'height': (game.canvasSize.y * renderScale).round(),
      // Desktop films the field turned on its side (camera rotation).
      'orientation': platform.isLandscape ? 'landscape' : 'portrait',
      'cuts': _cuts,
      'sfx': _sfx,
      'crowd': _crowd,
      'sigils': _sigilLog,
      'mods': _modLog,
    }));
    await _rawSink?.close();
    // ignore: avoid_print
    print('[PROMO] done: $_frame frames, ${_cuts.length} cuts');
    exit(0);
  }
}
