import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../input/duel_stick.dart';
import '../services/achievement_service.dart';
import '../services/sound_service.dart';
import '../services/pilot_name_generator.dart';
import '../systems/device.dart';
import '../systems/dev_type.dart';
import '../systems/weapon_family.dart';
import '../services/asset_library.dart';
import '../rendering/dissolve_effect.dart';
import '../systems/mods/hull_spec.dart';
import '../systems/mods/mod_rack.dart';
import '../systems/mods/mod_spec.dart';
import '../systems/mods/mods_state.dart';
import '../systems/mods/shot_plan.dart';
import 'boss.dart';
import 'hostile.dart';
import 'projectile.dart';
import 'ship_frame.dart';
import 'sigil_caster.dart';
import '../systems/sigils/sigil_catalog.dart';
import '../systems/sigils/sigil_spec.dart';
import '../ui/float_text.dart';
import '../l10n/l10n.dart';

/// What the ComCenter sells for the ship itself.
enum Defence { hull, shield }

/// Ported from Vessel.cls — the player's ship.
class Vessel extends PositionComponent
    with HasGameReference<TyrianGame> {
  String pilotName = 'Pilot';
  int playerIndex; // 0=P1, 1=P2

  // Stats (VB6 Vessel.cls ResetVessel defaults)
  int hp = 125;
  int hpMax = 125;
  double shield = 100;
  double shieldMax = 100;
  double shieldRegen = 0.1;

  /// Steps of hull and shield bought in the ComCenter: they set the price of
  /// the next one. What they did to the ship is in the stat fields.
  final Map<Defence, int> defence = {for (final d in Defence.values) d: 0};
  double genValue = 100;
  double genMax = 100;
  double genPower = 4;
  int credit = 0;
  int score = 0;
  int lvlNum = 1;
  bool fire = false;
  double fireRateMult = 1.0; // 0.0–1.0; scales weapon cooldown (RT analog control)
  int dmgTaken = 0; // Damage flash counter

  // Asteroid ram combo — escalating collision punishment. Consecutive rams
  // within _asteroidComboWindow seconds ramp up: 1st drops shields, 2nd costs
  // half of max HP, 3rd is fatal. The window resets once it lapses.
  int _asteroidComboStage = 0;
  double _asteroidComboTimer = 0;
  static const double _asteroidComboWindow = 3.0; // seconds to chain rams

  // Weapons
  final List<Device> devices = [];

  /// Owned but not fitted. Each entry keeps its slot and level, so switching
  /// back to it in the ComCenter costs nothing and loses no upgrades. Hangar
  /// devices never fire and never count toward [generatorLoad] or [totalDps];
  /// co-op peers only ever see [devices].
  final List<Device> hangar = [];
  bool guidedWeapon = false;
  Hostile? closestEnemy;
  int nextWeaponLevel = 0;

  // ── Mods and hull (Prompts/27) ──
  HullSpec hull = HullSpec.falcon;
  final Map<RackKind, ModRack> racks = {
    for (final r in RackKind.values) r: ModRack(r, HullSpec.falcon.socketsFor(r)),
  };

  /// Ship-wide effects: the GEN and HULL racks stacked. Also folded into every
  /// gun's plan, which is how FLUX and GLASS reach the weapons.
  ModEffects mods = ModEffects.none;

  /// Plans' mod stacks per (rack, family), rebuilt by [refreshMods].
  final Map<String, ModEffects> _gunFx = {};

  /// Stat multipliers currently baked into hpMax, shieldMax, … . The fields
  /// keep their meaning everywhere (HUD, pickups, upgrades); [refreshMods]
  /// rescales them when the hull or racks change, and the save stores them
  /// divided back out.
  _StatMul _applied = const _StatMul();

  /// Gun drone (SATELLITE, the COLOSSUS hull). Kept out of [devices] so it
  /// never counts toward the generator, DPS, the shop or the co-op state.
  Device? satellite;
  double _satT = 0;
  final Random _rng = Random();

  double _stillTime = 0;
  double _prevX = double.nan, _prevY = double.nan;
  double _fullGenTime = 0;
  double _ghostTimer = 0;
  double _novaCd = 0;
  double _timewarpCd = 0;

  // VB6 Vessel.WepLevScores — score thresholds for weapon tier unlocks
  static const wepLevScores = [0, 400000, 4000000, 14000000];

  // DPS tracking for random sector scaling (VB6 rocket.lastMaxDps)
  double lastMaxDps = 0;

  // Dissolve shader effect (visual damage at low HP)
  final DissolveEffect dissolveEffect = DissolveEffect();

  // Sprite / animation
  Sprite? _sprite;
  List<Sprite> _frames = [];
  int _frameIndex = 0;
  int _frameDir = 1; // +1 forward, -1 backward (ping-pong)
  double _frameTimer = 0;
  static const _frameDuration = 0.12; // seconds per frame
  bool visible = true;

  /// Visual banking state (-1..1), driven by lateral movement. Purely
  /// cosmetic — read by TyrianGame for the opposite world shift.
  double bank = 0;
  double _prevBankX = double.nan, _prevBankY = double.nan;

  /// Visual-only depth pulse (Feature 2 experiment). Applied as a canvas scale
  /// about the sprite centre in render(); never touches [size], so collisions
  /// and beam/nozzle offsets stay exact.
  double visualScale = 1.0;
  double _depthTime = 0.0;

  /// Y offset from position.y to front gun nozzle tip (negative = above center).
  /// Computed from sprite alpha at load time to handle skins with transparent padding.
  double _gunNozzleOffsetY = 0.0;

  Vessel({this.playerIndex = 0}) : super(anchor: Anchor.center);

  /// The right stick's combat (Prompts/28). Idle unless the game enables it.
  late final SigilCaster caster = SigilCaster(this);

  // ── Heading (Prompts/30 §4) ──

  /// Where the nose points: 0 is game −y, the flight; positive turns
  /// clockwise. Outside a duel it never leaves 0, which keeps every shot of
  /// the flight exactly where it always was.
  double heading = 0;

  /// Where the nose is turning to, at [config.duelTurnRate].
  double targetHeading = 0;

  ShipFrame _frame = ShipFrame.flight;

  /// The ship's own axes: forward is the nose.
  ShipFrame get frame {
    if (_frame.heading != heading) _frame = ShipFrame(heading);
    return _frame;
  }

  /// Point the nose at once, with no turn.
  void setHeading(double h) {
    heading = h;
    targetHeading = h;
  }

  /// Where the front gun's muzzle is, world space.
  Vector2 get nozzle {
    final (x, y) = frame.about(position.x, position.y, position.x,
        position.y + _gunNozzleOffsetY);
    return Vector2(x, y);
  }

  /// Half the box enemy fire must hit. In a duel it is a square, so turning
  /// the ship does not change what can hit it (Prompts/30 §4.3).
  (double, double) hitHalf({bool scaled = true}) {
    const cf = 0.7;
    final m = scaled ? hitboxScale : 1.0;
    if (game.duel.geometry) {
      final h = min(size.x, size.y) / 2 * cf * m;
      return (h, h);
    }
    // In this order: the flight's numbers, to the last bit.
    return (size.x / 2 * cf * m, size.y / 2 * cf * m);
  }

  /// The duel's transition holds the ship out of harm's way.
  bool get _sheltered => game.duel.shelters;

  /// The frame being drawn, for ECHO's ghost.
  Sprite? get currentSprite => _sprite;

  /// Distance from the centre within which an enemy shot that misses counts
  /// as a graze.
  double get grazeRadius {
    final h = max(size.x, size.y) / 2 * 0.7 * hitboxScale;
    return h * (caster.focus ? config.grazeRadiusFocusMul : config.grazeRadiusMul);
  }

  /// Every gun with shots on the field: [guns] plus the companions' and the
  /// echo's.
  Iterable<Device> get allGuns sync* {
    yield* guns;
    yield* caster.extraGuns;
  }

  Future<void> init() async {
    _loadFrames();
    await dissolveEffect.load();

    // Default weapon: Bubble Gun
    equipWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
  }

  void _loadFrames() {
    _frames = List.of(AssetLibrary.instance.vesselFramesFor(hull.id));
    if (_frames.isNotEmpty) {
      _sprite = _frames[0];
      _frameIndex = 0;
      _frameDir = 1;
    } else {
      _sprite = AssetLibrary.instance.getSprite('vessel');
    }
    if (_sprite != null) {
      size = _sprite!.srcSize * config.spriteScale;
    } else {
      size = Vector2(50, 40) * config.spriteScale;
    }
    _computeGunNozzleOffset();
  }

  /// Compute _gunNozzleOffsetY from sprite aspect ratio.
  ///
  /// Some skins (tyrian_dos, gradius_v, blazing_lazers) use a 32×128 canvas
  /// where the visible ship occupies only the middle ~27% (y=47–81 out of 128).
  /// Aspect ratio > 2:1 reliably identifies this format; for such sprites the
  /// gun nozzle sits at ~36.7% from the sprite top (= 0.133 × height above center).
  /// Normal sprites (aspect ratio ≤ 2:1) have the ship filling the canvas top-down,
  /// so the nozzle is at the sprite top (= −size.y/2 from center).
  void _computeGunNozzleOffset() {
    if (_sprite == null) {
      _gunNozzleOffsetY = 0;
      return;
    }
    final src = _sprite!.srcSize;
    final ar = src.y / src.x; // height:width aspect ratio
    if (ar > 2.0) {
      // Tall canvas with centered ship content (e.g. 32×128).
      // Ship visible from ~36.7% to ~63.3% of sprite height;
      // gun nozzle at 36.7% → offset from center = -(0.5 - 0.367) = -0.133
      _gunNozzleOffsetY = -size.y * 0.133;
    } else {
      // Normal canvas — gun nozzle at sprite top.
      _gunNozzleOffsetY = -size.y / 2;
    }
  }

  /// Re-fetch sprites from AssetLibrary after a skin change.
  void refreshSprite() {
    _loadFrames();
  }

  void resetPosition() {
    position.setValues(config.gameWidth / 2, config.gameHeight * 0.75);
  }

  void resetVessel() {
    hp = hpMax;
    shield = shieldMax;
    genValue = genMax;
    dmgTaken = 0;
    _asteroidComboStage = 0;
    _asteroidComboTimer = 0;
    fire = false;
    visible = true;
    bank = 0;
    _prevBankX = double.nan;
    _prevBankY = double.nan;
    for (final d in devices) {
      d.clearProjectiles();
    }
    caster.reset();
  }

  /// Full reset for new game — VB6 ResetVessel: all stats back to defaults
  ///
  /// [returnMods] sends what the racks hold back to the vault, which is right
  /// when this ship's save is about to be overwritten. Starting a campaign
  /// ship passes false: the mods on the endless ship stay in the endless
  /// save, which is where they are.
  void newGame({bool returnMods = true}) {
    AchievementService.instance.onRunStarted();
    score = 0;
    credit = 0;
    nextWeaponLevel = 0;
    lastMaxDps = 0;
    // Reset stat upgrades to VB6 defaults
    hpMax = 125;
    shieldMax = 100;
    shieldRegen = 0.1;
    for (final d in Defence.values) {
      defence[d] = 0;
    }
    genMax = 100;
    genPower = 4;
    lvlNum = 1;
    // Fresh run gets a new Ubuntu-style codename (player can rename in ComCenter)
    pilotName = PilotNameGenerator.randomCodename();
    for (final d in devices) {
      d.clearProjectiles();
    }
    devices.clear();
    hangar.clear();
    _clearAlternate();
    guidedWeapon = false;
    equipWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    // A fresh run starts with empty racks; the mods go back to the vault,
    // which is the account's, not the run's. The hull is a choice, not
    // progress, and stays.
    if (returnMods) {
      returnModsToVault();
    } else {
      for (final r in racks.values) {
        r.fitted.clear();
      }
    }
    _applied = const _StatMul();
    refreshMods();
    resetVessel();
    caster.reset(meterToo: true);
  }

  /// Serialize progress for save persistence (consumed by SaveService).
  Map<String, dynamic> toSaveMap() => {
        'pilotName': pilotName,
        'credit': credit,
        'score': score,
        'hp': hp,
        'hpMax': hpMax,
        'shield': shield,
        'shieldMax': shieldMax,
        'genMax': genMax,
        'genPower': genPower,
        'nextWeaponLevel': nextWeaponLevel,
        'weapons': devices.map((d) => d.toJson()).toList(),
        'hangar': hangar.map((d) => d.toJson()).toList(),
        'defence': {for (final e in defence.entries) e.key.name: e.value},
        'hull': hull.id,
        'racks': {for (final r in racks.values) r.kind.name: r.toJson()},
      }..addAll(_baseStats());

  /// The stat fields with the mod multipliers divided back out, so a save
  /// never bakes a mod into the ship.
  Map<String, dynamic> _baseStats() => {
        'hp': (hp / _applied.hp).round(),
        'hpMax': (hpMax / _applied.hp).round(),
        'shield': shield / _applied.shield,
        'shieldMax': shieldMax / _applied.shield,
        'shieldRegen': shieldRegen / _applied.regen,
        'genMax': genMax / _applied.genMax,
        'genPower': genPower / _applied.genPower,
      };

  /// Restore progress from a saved state map. Rebuilds the device list directly
  /// (no upgrade() replay — genMax is restored as-is to avoid double-applying).
  void loadFromSave(Map<String, dynamic> state) {
    pilotName = state['pilotName'] as String? ?? pilotName;
    credit = (state['credit'] as num?)?.toInt() ?? 0;
    score = (state['score'] as num?)?.toInt() ?? 0;
    hpMax = (state['hpMax'] as num?)?.toInt() ?? hpMax;
    hp = (state['hp'] as num?)?.toInt() ?? hpMax;
    shieldMax = (state['shieldMax'] as num?)?.toDouble() ?? shieldMax;
    shield = (state['shield'] as num?)?.toDouble() ?? shieldMax;
    // Saves from before the shop sold them have no key.
    final bought = (state['defence'] as Map?) ?? const {};
    for (final d in Defence.values) {
      defence[d] = (bought[d.name] as num?)?.toInt() ?? 0;
    }
    genMax = (state['genMax'] as num?)?.toDouble() ?? genMax;
    genPower = (state['genPower'] as num?)?.toDouble() ?? genPower;
    // Weapon unlock tier: derive from score (VB6 WepLevScores), then take
    // whichever is higher — the persisted tier or the derivation. An unlock is
    // permanent, so a save written before the field existed still upgrades
    // correctly, and a cheat-granted tier is never silently revoked.
    nextWeaponLevel = 0;
    while (nextWeaponLevel < wepLevScores.length &&
        score > wepLevScores[nextWeaponLevel]) {
      nextWeaponLevel++;
    }
    final savedTier = (state['nextWeaponLevel'] as num?)?.toInt() ?? 0;
    if (savedTier > nextWeaponLevel) nextWeaponLevel = savedTier;

    for (final d in devices) {
      d.clearProjectiles();
    }
    _clearAlternate();
    devices.clear();
    final weapons = (state['weapons'] as List?) ?? const [];
    for (final w in weapons) {
      final device = Device.fromJson(Map<String, dynamic>.from(w as Map));
      device.parentVessel = this;
      devices.add(device);
    }
    // Saves written before the hangar existed simply have no key.
    hangar.clear();
    final stored = (state['hangar'] as List?) ?? const [];
    for (final w in stored) {
      final device = Device.fromJson(Map<String, dynamic>.from(w as Map));
      device.parentVessel = this;
      hangar.add(device);
    }
    // Always guarantee a front weapon and generator so the player can start.
    if (getDevice(WeaponSlot.frontGun) == null) {
      equipWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    }
    if (getDevice(WeaponSlot.generator) == null) {
      equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    }
    shieldRegen = (state['shieldRegen'] as num?)?.toDouble() ?? shieldRegen;
    guidedWeapon = devices.any((d) => d.guide > 0);
    _loadMods(state);
    resetVessel();
  }

  void _loadMods(Map<String, dynamic> state) {
    hull = HullSpec.byId(state['hull'] as String?);
    final vault = ModsState.instance.vault;
    final stored = (state['racks'] as Map?) ?? const {};
    for (final r in racks.values) {
      r.fitted.clear();
      r.sockets = hull.socketsFor(r.kind);
      for (final e in (stored[r.kind.name] as List?) ?? const []) {
        final i = ModInstance.fromJson(Map<String, dynamic>.from(e as Map));
        if (i == null || r.fitted.length >= r.sockets) continue;
        r.fitted.add(i);
        // A crash between the vault save and this ship's save could leave a
        // mod in both places; the ship wins.
        vault.remove(i);
      }
    }
    _applied = const _StatMul();
    refreshMods();
  }

  // ── Mods ──

  Iterable<ModInstance> get fittedMods =>
      racks.values.expand((r) => r.fitted);

  /// Rack a gun slot's mods live in.
  static RackKind? rackFor(WeaponSlot slot) => switch (slot) {
        WeaponSlot.frontGun => RackKind.front,
        WeaponSlot.leftGun || WeaponSlot.rightGun => RackKind.side,
        WeaponSlot.satellite => RackKind.front,
        _ => null,
      };

  /// Fit [i] into rack [r]. The caller takes it out of the vault.
  FitRefusal? fitMod(ModInstance i, RackKind r) {
    final spec = i.spec;
    if (spec == null) return FitRefusal.wrongRack;
    final why = racks[r]!.refusal(spec);
    if (why != null) return why;
    racks[r]!.fitted.add(i);
    refreshMods();
    return null;
  }

  bool unfitMod(ModInstance i) {
    for (final r in racks.values) {
      if (r.fitted.remove(i)) {
        refreshMods();
        return true;
      }
    }
    return false;
  }

  /// Empty every rack into the vault.
  void returnModsToVault() {
    final vault = ModsState.instance.vault;
    for (final r in racks.values) {
      vault.addAll(r.fitted);
      r.fitted.clear();
    }
  }

  /// Switch hull. Mods past the new socket counts are returned (the caller
  /// puts them in the vault and says so).
  List<ModInstance> setHull(HullSpec h) {
    hull = h;
    final spill = <ModInstance>[];
    for (final r in racks.values) {
      r.sockets = h.socketsFor(r.kind);
      spill.addAll(r.trim());
    }
    refreshMods();
    _loadFrames();
    return spill;
  }

  /// Recompute everything that depends on the racks and the hull, and rescale
  /// the stat fields to the new multipliers.
  void refreshMods() {
    mods = ModEffects.combine([
      racks[RackKind.gen]!.combined(),
      racks[RackKind.hull]!.combined(),
    ]);
    _gunFx.clear();
    final target = _StatMul(
      hp: hull.hpMul * mods.hpMul,
      shield: hull.shieldMul * mods.shieldMul,
      regen: mods.regenMul,
      genPower: hull.genPowerMul * mods.genPowerMul,
      genMax: hull.genMaxMul * mods.genMaxMul,
    );
    if (target != _applied) {
      final r = target.over(_applied);
      hpMax = max(1, (hpMax * r.hp).round());
      hp = min(hpMax, (hp * r.hp).round());
      shieldMax *= r.shield;
      shield = min(shieldMax, shield * r.shield);
      shieldRegen *= r.regen;
      genPower *= r.genPower;
      genMax *= r.genMax;
      genValue = min(genMax, genValue * r.genMax);
      _applied = target;
    }
    _syncSatellite();
    guidedWeapon = devices.any((d) => effectiveGuide(d) > 0);
  }

  /// Multiplier the generator upgrade has to put back after it sets
  /// genPower absolutely (Device.upgrade).
  double get genPowerMul => _applied.genPower;

  ModEffects _fxFor(Device d) {
    final rack = rackFor(d.slot);
    if (rack == null) return mods;
    final family = weaponFamilyFromImgName(d.imgName);
    final key = '${rack.name}:${family?.name}';
    return _gunFx[key] ??=
        ModEffects.combine([racks[rack]!.combined(family), mods]);
  }

  ShotPlan planFor(Device d) => ShotPlan.of(d, _fxFor(d));

  int effectiveGuide(Device d) => d.guide + _fxFor(d).guideAdd;
  double effectivePwrNeed(Device d) => d.pwrNeed * _fxFor(d).pwrMul;
  double effectiveDps(Device d) => planFor(d).dpsFor(d);

  /// Whether a gun that needs [cost] — more than the generator holds — may
  /// still fire off a full generator, and how slowly. Null when it may not.
  ({double cooldownMul, double cooldownFloor})? overreach(double cost) {
    if (hull.perk == HullPerk.overclock &&
        cost <= genMax * HullSpec.overclockReach) {
      return (cooldownMul: config.modOverclockCooldown, cooldownFloor: 0.0);
    }
    if (mods.reactor) {
      return (cooldownMul: 1.0, cooldownFloor: config.modReactorCooldown);
    }
    return null;
  }

  /// Whether [d] can fire at all with this generator.
  bool canPower(Device d) {
    final cost = effectivePwrNeed(d);
    return cost <= genMax || overreach(cost) != null;
  }

  /// SURGE is charged: the generator has sat full long enough.
  bool get surgeArmed => mods.surge && _fullGenTime >= config.modSurgeDelay;

  /// Keyboard/pad speed multiplier; touch stays 1:1.
  double get agility => hull.agility * mods.agilityMul;

  /// Size of the box enemy fire must hit, relative to the stock ship.
  double get hitboxScale => hull.hitbox * mods.hitboxMul;

  bool get _wantsSatellite => mods.satellite || hull.perk == HullPerk.battery;

  /// Keep the drone a half-strength copy of the front gun, free to fire.
  void _syncSatellite() {
    final front = getDevice(WeaponSlot.frontGun);
    if (!_wantsSatellite || front == null) {
      satellite?.clearProjectiles();
      satellite = null;
      return;
    }
    final s = satellite;
    if (s != null && s.name == front.name && s.level == front.level) return;
    s?.clearProjectiles();
    satellite = satelliteOf(front);
  }

  /// The drone [front] would get: a half-strength copy, free to fire.
  Device satelliteOf(Device front) {
    final type = DevType.byName(front.name) ?? DevType.bubbleGun;
    return Device.fromType(type, WeaponSlot.satellite)
      ..level = front.level
      ..damage = max(1, (front.damage * config.modSatelliteDmg).round())
      ..cooldown = front.cooldown
      ..pwrNeed = 0
      ..parentVessel = this;
  }

  /// Every gun that puts shots on the field: the fitted devices and the drone.
  Iterable<Device> get guns =>
      satellite == null ? devices : [...devices, satellite!];

  /// Where the drone flies, in world coordinates.
  Vector2 get satellitePos {
    final (x, y) = frame.about(position.x, position.y,
        position.x + cos(_satT * 1.6) * size.x * 0.9, position.y + size.y * 0.15);
    return Vector2(x, y);
  }

  /// After a kill landed by this ship: LEECH, SIPHON, a sigil's kill pay.
  void onKillFeedback(Hostile h) {
    caster.onKill();
    if (mods.leechHp > 0) {
      final heal = h is BossPart || h is Boss
          ? (mods.leechHp * config.modLeechBossPart).round()
          : mods.leechHp;
      hp = min(hpMax, hp + heal);
    }
    if (mods.siphon > 0) {
      genValue = min(genMax, genValue + genMax * mods.siphon);
    }
  }

  /// REFLECT/MIRROR: an enemy shot meeting the shield may come back as ours.
  /// True when [p] was turned; the caller then drops it.
  bool tryReflect(Projectile p) {
    final chance = mods.reflectChance +
        (hull.perk == HullPerk.bulwark ? 0.1 : 0.0);
    if (chance <= 0 || shield <= 0 || _rng.nextDouble() >= chance) {
      return false;
    }
    final gun = getDevice(WeaponSlot.frontGun);
    if (gun == null) return false;
    final (rvx, rvs) = frame.toWorld(0, -config.modReflectSpeed);
    final shot = gun.spawnShot(p.position.x + p.size.x / 2, p.position.y,
        vx: rvx,
        speed: rvs,
        damage: p.damage * config.modReflectDmg,
        scale: 1.0,
        img: 'bubble',
        centred: !frame.isIdentity);
    if (mods.reflectGuided) shot.guideOverride = config.modReflectGuide;
    return true;
  }

  /// Port of Vessel.AdjustPosition — move towards target
  void adjustPosition(double tx, double ty) {
    // Clamp to screen bounds
    final nx = tx.clamp(size.x / 2, config.gameWidth - size.x / 2);
    final ny = ty.clamp(size.y / 2, config.gameHeight - size.y / 2);
    position.setValues(nx, ny);
    _updateBeams();
  }

  /// Beam coordinates for beam weapons: from the gun to the target.
  void _updateBeams() {
    final f = frame;
    for (final d in devices) {
      if (d.beamActive > 0) {
        double bx, by;
        switch (d.slot) {
          case WeaponSlot.frontGun:
            bx = position.x;
            by = position.y + _gunNozzleOffsetY - 5;
          case WeaponSlot.leftGun:
            bx = position.x - size.x / 2;
            by = position.y + 18;
          case WeaponSlot.rightGun:
            bx = position.x + size.x / 2;
            by = position.y + 18;
          default:
            bx = position.x;
            by = position.y;
        }
        final (sx, sy) = f.about(position.x, position.y, bx, by);
        d.sx = sx;
        d.sy = sy;

        if (closestEnemy != null && !closestEnemy!.isDead) {
          d.dx = closestEnemy!.hostCenter.x;
          d.dy = closestEnemy!.hostCenter.y;
        } else if (f.isIdentity) {
          // Shoot straight up
          d.dx = d.sx;
          d.dy = 0;
        } else {
          // Straight ahead, off the field.
          final reach = config.gameWidth + config.gameHeight;
          d.dx = d.sx + f.fx * reach;
          d.dy = d.sy + f.fy * reach;
        }
      }
    }
  }

  /// Port of Vessel.step — per-frame update
  @override
  void update(double dt) {
    if (!visible) return;

    // Animate sprite frames (runs on both host and client)
    if (_frames.length > 1) {
      _frameTimer += dt;
      if (_frameTimer >= _frameDuration) {
        _frameTimer -= _frameDuration;
        _frameIndex += _frameDir;
        if (_frameIndex >= _frames.length - 1) {
          _frameIndex = _frames.length - 1;
          _frameDir = -1;
        } else if (_frameIndex <= 0) {
          _frameIndex = 0;
          _frameDir = 1;
        }
        _sprite = _frames[_frameIndex];
      }
    }

    // Visual bank from lateral movement (runs on both host and client —
    // client positions come from snapshots and still produce deltas)
    if (dt > 0) {
      var dx = _prevBankX.isNaN ? 0.0 : position.x - _prevBankX;
      final dy = _prevBankY.isNaN ? 0.0 : position.y - _prevBankY;
      _prevBankX = position.x;
      _prevBankY = position.y;
      // Sideways in the ship's own frame: at heading 0 that is plain x.
      if (!frame.isIdentity) dx = frame.toShip(dx, dy).$1;
      double target = 0;
      if (dx.abs() < config.bankTeleportPx) {
        target = ((dx / dt) / config.bankFullSpeed).clamp(-1.0, 1.0);
      }
      bank = target + (bank - target) * exp(-config.bankResponse * dt);
      if (bank.abs() < 0.001) bank = 0;
    }

    // Visual-only depth breathing (runs on both host and client, like the frame
    // animation above). Leaves `size` untouched.
    if (config.depthPulseEnabled) {
      _depthTime += dt;
      final w = 2 * pi / config.vesselDepthPeriod;
      visualScale = 1.0 + config.vesselDepthAmplitude * sin(_depthTime * w);
    }

    // Client: positions set by snapshot, skip all game logic
    if (game.coopRole == CoopRole.client) return;

    if (heading != targetHeading) {
      heading = config.duelTurnRate <= 0
          ? targetHeading
          : ShipFrame.turn(heading, targetHeading, config.duelTurnRate * dt);
    }

    final scaledDt = dt * config.originalFps;

    // Regenerate power. What the generator has no room for is surplus, and
    // surplus is what CHARGE is made of (Prompts/28 §6).
    if (!caster.genLocked) {
      final add = genPower * scaledDt;
      var surplus = add;
      if (genValue < genMax) {
        genValue += add;
        surplus = 0;
        if (genValue > genMax) {
          surplus = genValue - genMax;
          genValue = genMax;
        }
      }
      caster.onGenSurplus(surplus);
    }

    // Regenerate shield
    if (shield < shieldMax && genValue > 0) {
      shield += shieldRegen * scaledDt * (caster.halo ? config.haloRegenMul : 1);
      if (shield > shieldMax) shield = shieldMax;
    }

    caster.update(dt);

    _tickModTimers(dt);

    // Find closest enemy for guided weapons
    if (guidedWeapon) {
      _findClosestEnemy();
    }

    // Pull-wide bonuses: DART holding still, SURGE off a full generator.
    var bonus = 1.0;
    if (hull.perk == HullPerk.afterimage &&
        _stillTime >= HullSpec.afterimageDelay) {
      bonus *= HullSpec.afterimageDmg;
    }
    final surging = surgeArmed;
    if (surging) bonus *= config.modSurgeDmg;
    var fired = false;
    var live = 0;
    for (final d in guns) {
      live += d.projectiles.length;
    }

    final gx = position.x - size.x / 2;
    final gy = position.y + _gunNozzleOffsetY; // gun nozzle Y (accounts for sprite padding)
    final f = frame;

    // Update weapons
    for (final d in guns) {
      d.updateCooldown(dt);
      final drone = identical(d, satellite);
      final sp = drone ? satellitePos : null;
      final x = sp?.x ?? gx, y = sp?.y ?? gy, xm = sp?.x ?? position.x;
      final w = drone ? 0.0 : size.x;
      // Laid out as at heading 0 around this point, then turned with the ship.
      final ox = sp?.x ?? position.x, oy = sp?.y ?? position.y;

      // Fire if firing
      if (fire) {
        final before = d.cd;
        live += d.fire(x, y, xm, w, parent!,
            fireRateMult: caster.storm ? 1.0 : fireRateMult,
            plan: caster.firePlan(d, planFor(d)),
            dmgBonus: bonus,
            liveShots: live,
            frame: f,
            ox: ox,
            oy: oy);
        if (d.cd > before) fired = true;
      }
      d.updatePending(dt, x, y, xm, w, parent!, frame: f, ox: ox, oy: oy);

      // Update projectile positions and check collisions
      _updateProjectiles(d, dt);
    }
    if (surging && fired) _fullGenTime = 0;

    // Companion and echo shots fly and hit like the ship's own.
    for (final d in caster.extraGuns) {
      d.updateCooldown(dt);
      _updateProjectiles(d, dt);
    }

    // A turning ship moves its beams without moving itself.
    if (!f.isIdentity) _updateBeams();

    // Beam damage — outside projectile loop (beams have 0 projectiles)
    for (final d in guns) {
      if (d.beamActive > 0) {
        _processBeamCollision(d);
      }
    }

    // Damage flash decay
    if (dmgTaken > 0) dmgTaken--;
    // Asteroid ram-combo window decay — lapse resets the escalation
    if (_asteroidComboTimer > 0) _asteroidComboTimer -= dt;
  }

  /// VB6 TestDistance — finds closest enemy within guidance cone
  void _findClosestEnemy() {
    double minDist = 10000;
    closestEnemy = null;

    int maxGuide = 0;
    int maxSpeed = 0;
    for (final d in guns) {
      final g = effectiveGuide(d);
      if (g > maxGuide) maxGuide = g;
      if (d.speed > maxSpeed) maxSpeed = d.speed;
    }
    if (maxGuide == 0) return;

    // VB6: grat = maxGuide / maxSpeed — guidance angle ratio
    final grat = maxSpeed > 0 ? maxGuide / maxSpeed : 0.0;

    final f = frame;
    for (final fleet in game.activeFleets) {
      for (final hostile in fleet.hostiles) {
        if (hostile.isDead) continue;
        // Ship space: at heading 0 these are the VB6 numbers exactly.
        final (lx, ly) = f.toShip(hostile.hostCenter.x - position.x,
            hostile.hostCenter.y - position.y);
        final dx = lx.abs();
        final dy = -ly; // positive = enemy ahead
        if (dy <= 0) continue; // enemy below or at same Y — unreachable
        if (grat < dx / dy) continue; // outside guidance cone
        final dist = sqrt(dx * dx + dy * dy);
        if (dist < minDist) {
          minDist = dist;
          closestEnemy = hostile;
        }
      }
    }

    // A shielded boss is one body with one way in: beams and homing shots go
    // for the pod, whichever piece of it was nearest.
    final t = closestEnemy;
    final boss = t is Boss ? t : (t is BossPart ? t.core : null);
    if (boss != null && boss.screensParts) closestEnemy = boss.shieldPod;
  }

  void _updateProjectiles(Device d, double dt) {
    final toRemove = <int>[];
    for (int i = 0; i < d.projectiles.length; i++) {
      final p = d.projectiles[i];
      if (!p.active) {
        toRemove.add(i);
        continue;
      }

      // Guided projectile homing. Shots flying downward (REARGUARD, a
      // PINBALL on its way back) home too: the cone test already picked the
      // target, this only nudges x.
      final guide = p.guideOverride ?? (p.plan?.guide ?? d.guide).toDouble();
      if (guide > 0 && closestEnemy != null && !closestEnemy!.isDead) {
        if (frame.isIdentity) {
          final dx = (p.position.x + p.size.x / 2) - closestEnemy!.hostCenter.x;
          final adjustment = dx.abs() > guide ? guide * dx.sign : dx;
          p.position.x -= adjustment * dt * config.originalFps;
        } else {
          _homeAcross(p, guide, dt);
        }
      }

      // Check collision with enemies
      if (_checkProjectileCollisions(d, p)) {
        toRemove.add(i);
      }
    }

    // Remove hit projectiles (reverse order to preserve indices)
    for (int i = toRemove.length - 1; i >= 0; i--) {
      final idx = toRemove[i];
      if (idx < d.projectiles.length) {
        d.returnToPool(d.projectiles[idx]);
      }
    }
  }

  /// The flight's homing, generalised: the shot is nudged across its own line
  /// of flight toward the target, by the same amount per frame.
  void _homeAcross(Projectile p, double guide, double dt) {
    final sp = sqrt(p.vx * p.vx + p.speed * p.speed);
    if (sp <= 0) return;
    // Right of the shot's flight: forward (vx, speed) turned a quarter.
    final px = -p.speed / sp, py = p.vx / sp;
    final c = closestEnemy!.hostCenter;
    final across = (p.position.x + p.size.x / 2 - c.x) * px +
        (p.position.y + p.size.y / 2 - c.y) * py;
    final adj = (across.abs() > guide ? guide * across.sign : across) *
        dt *
        config.originalFps;
    p.position.x -= px * adj;
    p.position.y -= py * adj;
  }

  /// Damage of one hit of [p] on [h], with CRIT rolled. Returns the damage
  /// and whether it was a crit.
  (int, bool) _rollHit(Device d, Projectile p, Hostile h) {
    final base = p.plan == null ? d.damage : p.damage.round();
    final fx = p.plan?.fx;
    if (fx == null || fx.critChance <= 0 || _rng.nextDouble() >= fx.critChance) {
      return (base, false);
    }
    final boss = h is Boss || h is BossPart;
    final mul = boss && fx.bossCritMul > 0 ? fx.bossCritMul : fx.critMul;
    return ((base * mul).round(), true);
  }

  /// What a hit does past its damage: FROST, FORK on a kill, SPLIT on a
  /// survivor, and whether the shot flies on (PIERCE). True = consumed.
  bool _afterHit(Device d, Projectile p, Hostile h, bool killed) {
    final plan = p.plan;
    if (plan == null) return true;
    final fx = plan.fx;
    if (fx.frostSec > 0 && !killed) {
      final boss = h is Boss || h is BossPart;
      h.applyFrost(fx.frostSec * (boss ? config.modFrostBossShare : 1.0));
    }
    final cx = p.position.x + p.size.x / 2;
    final cy = p.position.y + p.size.y / 2;
    if (killed && fx.forkCount > 0 && p.forkDepth < fx.forkDepth) {
      game.addExplosion(cx, cy, 1); // the spray goes off with a pop
      final n = fx.forkCount;
      // The flight sprays forward; a duel sprays along the shot's own line.
      final base = frame.isIdentity ? 0.0 : atan2(p.vx, -p.speed);
      final fsp = frame.isIdentity
          ? p.speed.abs()
          : sqrt(p.vx * p.vx + p.speed * p.speed);
      for (var i = 0; i < n; i++) {
        final a = base +
            (n == 1
                ? 0.0
                : -config.modForkSpread + 2 * config.modForkSpread * i / (n - 1));
        final sp = fsp;
        final shot = d.spawnShot(cx, cy,
            vx: sp * sin(a),
            speed: -sp * cos(a),
            damage: p.damage * config.modForkDmg,
            scale: p.projScale,
            plan: plan,
            depth: p.forkDepth + 1,
            img: p.imgName,
            centred: !frame.isIdentity);
        shot.pierced.add(h);
        shot.canSplit = false;
      }
    } else if (!killed && p.canSplit) {
      game.addExplosion(cx, cy, 1);
      final ssp = sqrt(p.vx * p.vx + p.speed * p.speed);
      for (final dir in const [-1.0, 1.0]) {
        // Kicked sideways off the shot's line; in the flight that is x.
        final (kx, ky) = frame.isIdentity || ssp <= 0
            ? (dir * config.modSplitVx, 0.0)
            : (-p.speed / ssp * dir * config.modSplitVx,
                p.vx / ssp * dir * config.modSplitVx);
        final shard = d.spawnShot(cx, cy,
            vx: frame.isIdentity ? kx : p.vx + kx,
            speed: p.speed + ky,
            damage: p.damage * config.modSplitDmg,
            scale: p.projScale * config.modSplitScale,
            plan: plan,
            depth: p.forkDepth + 1,
            img: p.imgName,
            centred: !frame.isIdentity);
        shard.pierced.add(h);
        shard.canSplit = false;
        shard.hitsLeft = 0;
      }
      return true;
    }
    if (p.hitsLeft != 0) {
      if (p.hitsLeft > 0) p.hitsLeft--;
      p.pierced.add(h);
      if (fx.pierceFalloff > 0) {
        p.damage = max(p.damage * (1 - fx.pierceFalloff),
            plan.damage * config.modLanceFloor);
      }
      return false;
    }
    return true;
  }

  void _floatCrit(Hostile h) {
    game.world.add(FloatText(
      text: 'CRIT',
      color: const Color(0xFFFFE040),
      fontSize: 12,
      duration: 0.6,
      driftSpeed: 40,
      position: h.hostCenter.clone(),
    ));
  }

  /// What a shot over a shielded core meets instead of it: the piece it
  /// overlaps, the pod first. [onward] when it overlaps none yet but one lies
  /// ahead in its column — the shot flies on, or the core's lower edge would
  /// eat everything meant for the pieces mounted higher up.
  ({BossPart? part, bool onward}) _throughShield(Boss b, Projectile p) {
    BossPart? hit;
    var onward = false;
    for (final q in b.parts) {
      if (q.isDead || p.pierced.contains(q)) continue;
      if (p.x2 <= q.position.x || p.position.x >= q.x2) continue;
      if (p.y2 > q.position.y && p.position.y < q.y2) {
        if (hit == null || q.kind == PartKind.shieldPod) hit = q;
      } else if (p.speed < 0 ? p.position.y >= q.y2 : p.y2 <= q.position.y) {
        onward = true;
      }
    }
    return (part: hit, onward: onward);
  }

  /// Port of Vessel.ProcessEnemies — collision detection
  bool _checkProjectileCollisions(Device d, Projectile projectile) {
    final px1 = projectile.position.x;
    final py1 = projectile.position.y;
    final px2 = projectile.x2;
    final py2 = projectile.y2;

    // Check against all fleets
    for (final fleet in game.activeFleets) {
      // Broad phase: fleet AABB
      if (py2 < fleet.minY || py1 > fleet.maxY) continue;
      if (px2 < fleet.minX || px1 > fleet.maxX) continue;

      // Narrow phase: per hostile
      for (var h in fleet.hostiles) {
        if (h.isDead) continue;
        if (projectile.pierced.isNotEmpty && projectile.pierced.contains(h)) {
          continue;
        }
        if (_aabbOverlap(px1, py1, px2, py2,
            h.position.x, h.position.y, h.x2, h.y2)) {
          if (h is Boss && h.screensParts) {
            final way = _throughShield(h, projectile);
            if (way.part != null) {
              h = way.part!;
            } else if (way.onward) {
              continue;
            }
          }
          h.lastHitX = projectile.position.x + projectile.size.x / 2;
          h.lastHitY = projectile.position.y + projectile.size.y / 2;
          final (dmg, crit) = _rollHit(d, projectile, h);
          h.takeDamage(dmg, game, attacker: this, source: d);
          if (h is Boss || h is BossPart) game.onBossHit(this);
          if (crit) _floatCrit(h);
          final killed = h.isDead;
          if (killed) {
            fleet.onHostileKilled(h, game, attacker: this);
          }
          return _afterHit(d, projectile, h, killed);
        }
      }
    }

    // Check against structures
    for (final s in game.activeStructures) {
      if (_aabbOverlap(px1, py1, px2, py2,
          s.position.x, s.position.y, s.x2, s.y2)) {
        final dmg = projectile.plan == null ? d.damage : projectile.damage.round();
        s.takeDamage(dmg, game);
        addScore(dmg);
        credit += dmg;
        return true;
      }
    }

    return false;
  }

  void _processBeamCollision(Device d) {
    // Beam hits closest enemy continuously; extra rays (WIDE, a fanned laser)
    // take the next nearest ones.
    d.extraBeamTargets.clear();
    final first = closestEnemy;
    if (first == null || first.isDead) return;
    final targets = <Hostile>[first];
    if (d.beamRays > 1) targets.addAll(_nearestOthers(first, d.beamRays - 1));
    final fx = d.beamPlan?.fx;
    final dmg = d.beamPlan == null ? d.damage : d.beamDamage;
    for (final h in targets) {
      final c = h.hostCenter;
      if (!identical(h, first)) d.extraBeamTargets.add(c.clone());
      h.lastHitX = c.x;
      h.lastHitY = c.y;
      var hit = dmg;
      if (fx != null && fx.critChance > 0 && _rng.nextDouble() < fx.critChance) {
        final boss = h is Boss || h is BossPart;
        hit = (hit * (boss && fx.bossCritMul > 0 ? fx.bossCritMul : fx.critMul))
            .round();
      }
      h.takeDamage(hit, game, attacker: this, source: d);
      if (h is Boss || h is BossPart) game.onBossHit(this);
      if (h.isDead) {
        h.parentFleet?.onHostileKilled(h, game, attacker: this);
      }
    }
  }

  /// Up to [n] living hostiles above the ship, nearest first, besides [skip].
  List<Hostile> _nearestOthers(Hostile skip, int n) {
    final all = <(double, Hostile)>[];
    for (final f in game.activeFleets) {
      for (final h in f.hostiles) {
        if (h.isDead || identical(h, skip)) continue;
        final c = h.hostCenter;
        if (frame.isIdentity) {
          if (c.y >= position.y || c.y < 0) continue;
        } else if (frame.toShip(c.x - position.x, c.y - position.y).$2 >= 0 ||
            !h.entered) {
          continue;
        }
        final dx = c.x - position.x, dy = c.y - position.y;
        all.add((dx * dx + dy * dy, h));
      }
    }
    all.sort((a, b) => a.$1.compareTo(b.$1));
    return [for (final e in all.take(n)) e.$2];
  }

  void _tickModTimers(double dt) {
    _satT += dt;
    final moved = !_prevX.isNaN &&
        ((position.x - _prevX).abs() > 0.5 || (position.y - _prevY).abs() > 0.5);
    _stillTime = moved ? 0 : _stillTime + dt;
    _prevX = position.x;
    _prevY = position.y;
    _fullGenTime = genValue >= genMax * 0.999 ? _fullGenTime + dt : 0;
    if (_ghostTimer > 0) _ghostTimer -= dt;
    if (_novaCd > 0) _novaCd -= dt;
    if (_timewarpCd > 0) _timewarpCd -= dt;
    final front = getDevice(WeaponSlot.frontGun);
    if (_wantsSatellite &&
        (satellite == null ||
            front == null ||
            satellite!.name != front.name ||
            satellite!.level != front.level)) {
      _syncSatellite();
    }
  }

  /// NOVA: the shield just broke — hit everything on the field.
  void _nova() {
    _novaCd = config.modNovaCooldown;
    final dmg = genMax.round();
    for (final f in [...game.activeFleets]) {
      for (final h in [...f.hostiles]) {
        if (h.isDead || h.offField) continue;
        final boss = h is Boss || h is BossPart;
        h.takeDamage(boss ? (dmg * config.modNovaBossShare).round() : dmg, game,
            attacker: this);
        if (h.isDead) f.onHostileKilled(h, game, attacker: this);
      }
    }
    game.shaderPipeline.triggerAberration();
    game.showMessage('NOVA');
  }

  bool _aabbOverlap(
      double ax1, double ay1, double ax2, double ay2,
      double bx1, double by1, double bx2, double by2) {
    return ax1 < bx2 && ax2 > bx1 && ay1 < by2 && ay2 > by1;
  }

  /// Take damage (from hostile collision or projectile)
  void takeDamage(int amount) {
    // GHOST: a hull hit buys a moment untouchable; so does a sigil's phase.
    if (_ghostTimer > 0 || caster.untouchable || _sheltered) return;
    final hadShield = shield > 0;
    // Shield absorbs first
    if (shield > 0) {
      final absorbed = min(shield, amount.toDouble());
      shield -= absorbed;
      amount -= absorbed.toInt();
      if (amount <= 0) {
        SoundService.instance.play(SfxEvent.hitShield);
      } else if (caster.halo) {
        // HALO: what the shield could not hold does not reach the hull.
        amount = 0;
        SoundService.instance.play(SfxEvent.hitShield);
      } else if (hull.perk == HullPerk.bulwark) {
        amount = max(1, (amount * config.modBulwarkHull).round());
      }
    }
    if (hadShield && shield <= 0 && mods.nova && _novaCd <= 0) _nova();
    if (amount > 0) {
      SoundService.instance.play(SfxEvent.hitHull);
      game.sectorHullDamage = true;
      caster.onHullHit();
      if (mods.ghostSec > 0) _ghostTimer = mods.ghostSec;
      if (mods.timewarp && _timewarpCd <= 0) {
        _timewarpCd = config.modTimewarpCooldown;
        game.startTimewarp(config.modTimewarpScale, config.modTimewarpDuration);
      }
    }
    hp -= amount;
    dmgTaken = 4; // Flash frames
    game.shaderPipeline.triggerAberration();

    if (hp <= 0) {
      if (game.arenaKnockout(this)) return;
      hp = 0;
      if (game.isCoop) {
        visible = false;
        fire = false;
        game.checkCoopGameOver();
      } else {
        game.triggerGameOver();
      }
    }
  }

  /// Asteroid ram — escalating, not a flat hit. Consecutive rams within
  /// [_asteroidComboWindow] seconds ramp up: 1st drops shields, 2nd costs half
  /// of max HP, 3rd is fatal. The combo resets once the window lapses.
  void hitByAsteroid() {
    if (caster.untouchable || _sheltered) return;
    if (_asteroidComboTimer <= 0) _asteroidComboStage = 0;
    _asteroidComboStage++;
    _asteroidComboTimer = _asteroidComboWindow;
    AchievementService.instance.onAsteroidRam();
    game.campaignTracker?.onAsteroidRam();

    switch (_asteroidComboStage) {
      case 1:
        // first ram: shields down (BASTION keeps half)
        shield = hull.perk == HullPerk.bulwark ? shield * 0.5 : 0;
        SoundService.instance.play(SfxEvent.hitShield);
      case 2:
        shield = 0;
        hp -= hpMax ~/ 2; // second ram in quick succession: half of max HP
        SoundService.instance.play(SfxEvent.hitHull);
        game.sectorHullDamage = true;
      default:
        shield = 0;
        hp = 0; // third+ ram: fatal
        SoundService.instance.play(SfxEvent.hitHull);
        game.sectorHullDamage = true;
    }

    dmgTaken = 4; // flash frames + brief invuln (mirrors takeDamage)
    game.shaderPipeline.triggerAberration();

    if (hp <= 0) {
      if (game.arenaKnockout(this)) return;
      hp = 0;
      if (game.isCoop) {
        visible = false;
        fire = false;
        game.checkCoopGameOver();
      } else {
        game.triggerGameOver();
      }
    }
  }

  // Weapon management
  Device? getDevice(WeaponSlot slot) {
    for (final d in devices) {
      if (d.slot == slot) return d;
    }
    return null;
  }

  Device equipWeapon(DevType type, WeaponSlot slot) {
    // Remove existing weapon in slot
    devices.removeWhere((d) {
      if (d.slot == slot) {
        d.clearProjectiles();
        return true;
      }
      return false;
    });

    final device = Device.fromType(type, slot);
    device.parentVessel = this;
    devices.add(device);

    // Check if any weapon has guidance
    guidedWeapon = devices.any((d) => d.guide > 0);

    return device;
  }

  /// The hangar entry for weapon [name] bought for [slot], if any. Keyed by
  /// slot as well as name: LEFT and RIGHT can each own a Small Bubble at
  /// different levels.
  Device? hangarEntry(String name, WeaponSlot slot) {
    for (final d in hangar) {
      if (d.name == name && d.slot == slot) return d;
    }
    return null;
  }

  /// Whether [name] is owned for [slot], fitted or in the hangar.
  bool ownsWeapon(String name, WeaponSlot slot) =>
      getDevice(slot)?.name == name || hangarEntry(name, slot) != null;

  /// Fit [type] into [slot]. Whatever is fitted there now moves to the hangar
  /// with its level. A hangar entry for [type] in [slot] comes back as the
  /// same instance; otherwise a fresh level-0 device is created. Charging for
  /// a new device is the caller's job — switching to an owned one is free.
  Device fitWeapon(DevType type, WeaponSlot slot) {
    final current = getDevice(slot);
    if (current != null && current.name == type.name) return current;
    if (current != null) {
      current.clearProjectiles();
      devices.remove(current);
      hangar.add(current);
    }
    var device = hangarEntry(type.name, slot);
    if (device != null) {
      hangar.remove(device);
    } else {
      device = Device.fromType(type, slot);
      device.parentVessel = this;
    }
    devices.add(device);
    guidedWeapon = devices.any((d) => d.guide > 0);
    return device;
  }

  /// Fit [type] in flight: as [fitWeapon], then the gun waits out its
  /// cooldown plus [config.swapDelay] before the first shot.
  Device swapIn(DevType type, WeaponSlot slot) {
    final fitted = fitWeapon(type, slot);
    fitted.cd = fitted.cooldown + config.swapDelay;
    return fitted;
  }

  /// What the touch swap (plan 32 Q3) would fit into [slot]: of the weapons
  /// owned for it, fitted and in the hangar, ranked by DPS at their own
  /// level, the strongest — or the second strongest when the strongest is
  /// the one fitted. Null when the slot owns fewer than two weapons.
  Device? alternateFor(WeaponSlot slot) {
    final fitted = getDevice(slot);
    final owned = [
      ?fitted,
      for (final d in hangar)
        if (d.slot == slot) d,
    ];
    if (owned.length < 2) return null;
    final dps = {for (final d in owned) d: effectiveDps(d)};
    // On a tie the fitted gun counts as the stronger, so the swap still
    // moves to the other one.
    owned.sort((a, b) {
      final byDps = dps[b]!.compareTo(dps[a]!);
      if (byDps != 0) return byDps;
      return (identical(b, fitted) ? 1 : 0) - (identical(a, fitted) ? 1 : 0);
    });
    return identical(owned.first, fitted) ? owned[1] : owned.first;
  }

  static const _alternateSlots = [
    WeaponSlot.frontGun,
    WeaponSlot.leftGun,
    WeaponSlot.rightGun,
  ];

  /// The touch's second weapon set (plan 34): for each slot it changed, what
  /// the first set had there — a weapon type's name, or null for an empty
  /// slot.
  final Map<WeaponSlot, String?> _firstSet = {};
  bool _alternate = false;

  /// Whether the touch's second set is fitted ([setAlternate]).
  bool get alternateActive => _alternate;

  /// Fit the second weapon set ([on]) or put the first back. Idempotent;
  /// returns whether the set changed.
  ///
  /// The second set is, slot by slot (front, left, right), [alternateFor]
  /// the first. A slot owning a single weapon keeps it; with no slot to
  /// change the second set does not start. The generator stays. Putting the
  /// first set back refits each changed slot from the hangar — never a
  /// weapon the pilot no longer owns. Both ways the guns wait out
  /// [config.swapDelay], as [swapIn] does.
  bool setAlternate(bool on) {
    if (on == _alternate) return false;
    if (on) {
      for (final slot in _alternateSlots) {
        final pick = alternateFor(slot);
        final type = pick == null ? null : DevType.byName(pick.name);
        if (type == null) continue;
        _firstSet[slot] = getDevice(slot)?.name;
        swapIn(type, slot);
      }
      _alternate = _firstSet.isNotEmpty;
      return _alternate;
    }
    for (final MapEntry(key: slot, value: name) in _firstSet.entries) {
      if (name == null) {
        _stow(slot);
        continue;
      }
      final type = DevType.byName(name);
      if (type == null || hangarEntry(name, slot) == null) continue;
      swapIn(type, slot);
    }
    _clearAlternate();
    return true;
  }

  /// A slot changed by hand while the second set flies (3.x: Y and R): the
  /// pilot's choice stands, and putting the first set back leaves the slot
  /// alone.
  void keepHandFitted(WeaponSlot slot) => _firstSet.remove(slot);

  void _clearAlternate() {
    _firstSet.clear();
    _alternate = false;
  }

  /// Move the gun fitted in [slot] to the hangar, leaving the slot empty.
  void _stow(WeaponSlot slot) {
    final current = getDevice(slot);
    if (current == null) return;
    current.clearProjectiles();
    devices.remove(current);
    hangar.add(current);
    guidedWeapon = devices.any((d) => d.guide > 0);
  }

  /// Sell the device fitted in [slot] for its current price. The slot stays
  /// empty even when the hangar holds something for it — the player picks.
  /// The generator is not sellable. Returns the credits gained.
  int sellFitted(WeaponSlot slot) {
    if (slot == WeaponSlot.generator) return 0;
    final device = getDevice(slot);
    if (device == null) return 0;
    final gained = device.price;
    credit += gained;
    removeWeapon(slot);
    return gained;
  }

  bool defenceAtMax(Defence d) => defence[d]! >= Device.maxLevel;

  /// Price of the next step of [d], rounded step by step as a device's is.
  int defencePrice(Defence d) {
    var price = config.defencePrice;
    for (var i = 0; i < defence[d]!; i++) {
      price = (price * (1 + config.defenceUpgCost)).round();
    }
    return price;
  }

  /// One step of [d]: a tenth more, on top of whatever pickups added. The
  /// hull and mod multipliers stay outside it. Charging is the caller's job.
  void upgradeDefence(Defence d) {
    if (defenceAtMax(d)) return;
    defence[d] = defence[d]! + 1;
    switch (d) {
      case Defence.hull:
        final was = hpMax;
        hpMax = (hpMax * config.defenceStep).round();
        hp += hpMax - was;
      case Defence.shield:
        final was = shieldMax;
        shieldMax *= config.defenceStep;
        shieldRegen *= config.defenceStep;
        shield += shieldMax - was;
    }
  }

  /// Sell a hangar entry for its current price. Returns the credits gained.
  int sellFromHangar(Device device) {
    if (!hangar.remove(device)) return 0;
    credit += device.price;
    return device.price;
  }

  void removeWeapon(WeaponSlot slot) {
    devices.removeWhere((d) {
      if (d.slot == slot) {
        d.clearProjectiles();
        return true;
      }
      return false;
    });
    guidedWeapon = devices.any((d) => d.guide > 0);
  }

  /// VB6 Vessel.AddScore — add score and check weapon unlock thresholds
  void addScore(int s) {
    // FLOW (Prompts/28 §6.2) — 1.0 for a ship that draws no sigils.
    score += caster.enabled && caster.meter.flow > 0
        ? (s * caster.meter.scoreMul).round()
        : s;
    if (nextWeaponLevel < wepLevScores.length &&
        score > wepLevScores[nextWeaponLevel]) {
      nextWeaponLevel++;
      const roman = ['', 'I', 'II', 'III', 'IV'];
      game.showMessage(L10n.current.weaponLevelUnlocked(roman[nextWeaponLevel]));
      SoundService.instance.play(SfxEvent.weaponUnlock);
    }
  }

  /// VB6 Vessel.GeneratorLoad — power consumption as % of generation
  double get generatorLoad {
    if (genPower <= 0) return 999;
    double pps = 0;
    for (final d in devices) {
      if (d.cooldown > 0 && d.pwrNeed > 0) {
        final p = planFor(d);
        pps += p.pwrNeed / p.cooldown;
      }
    }
    final genPerSec = genPower * config.originalFps;
    return genPerSec > 0 ? pps / genPerSec * 100 : 999;
  }

  /// VB6 Vessel.GenInfo — generator status string for ComCenter
  String get genInfo {
    final load = generatorLoad.round();
    var info = 'Cap ${genMax.toInt()} | Load $load%';
    for (final d in devices) {
      if (d.slot != WeaponSlot.generator && !canPower(d)) {
        info += ' | ${d.name} off';
      }
    }
    if (load > 100) info += ' | low';
    return info;
  }

  /// Total DPS across all weapons; the generator is not one.
  double get totalDps {
    double total = 0;
    for (final d in devices) {
      if (d.slot != WeaponSlot.generator) total += effectiveDps(d);
    }
    final s = satellite;
    if (s != null) total += effectiveDps(s);
    return total;
  }

  // P2 tint: modulate keeps alpha intact, tints RGB toward green
  static final _p2Paint = Paint()
    ..colorFilter = const ColorFilter.mode(Color(0xFF80FFA0), BlendMode.modulate);

  @override
  void render(Canvas canvas) {
    if (!visible) return;

    // Drive dissolve amount from HP ratio (kicks in below 30%)
    final hpRatio = hp / hpMax;
    if (hpRatio < 0.3) {
      // Map 0.3→0 HP to 0→0.6 dissolve (never fully dissolve — that's death)
      dissolveEffect.amount = (1.0 - hpRatio / 0.3) * 0.6;
    } else {
      dissolveEffect.amount = 0;
    }

    final paint = playerIndex == 1
        ? _p2Paint
        : (hull.id != HullSpec.falcon.id &&
                !AssetLibrary.instance.hasHullArt(hull.id)
            ? (Paint()
              ..colorFilter =
                  ColorFilter.mode(Color(hull.tint), BlendMode.modulate))
            : null);

    // Combine visual bank (roll + horizontal squash) and depth pulse (uniform
    // scale) into one centre-anchored transform. It must wrap the dissolve
    // branch too: renderWith rasterizes into a size.x × size.y offscreen
    // buffer, so transforming inside it would clip the corners. `size` is
    // never touched, so hitboxes/beams/nozzles stay exact.
    final banked = bank.abs() > 0.001;
    final turned = heading != 0;
    final lift = caster.poseScale;
    final pulse = (config.depthPulseEnabled ? visualScale : 1.0) * lift;
    final scaled = (pulse - 1.0).abs() > 0.0001;
    // A barrel roll seen from above: the ship narrows, flips, widens back.
    final roll = caster.poseRoll;
    final rolling = roll.abs() > 0.001;
    final transformed = banked || scaled || rolling || turned;
    if (lift > 1.01 && _sprite != null) _renderLiftShadow(canvas, lift);
    if (transformed) {
      canvas.save();
      final cx = size.x / 2, cy = size.y / 2;
      canvas.translate(cx, cy);
      if (turned) canvas.rotate(heading);
      if (banked) {
        canvas.rotate(bank * config.bankMaxRoll);
        canvas.scale(1.0 - bank.abs() * config.bankSquashX, 1.0);
      }
      if (rolling) {
        final c = cos(2 * pi * roll);
        canvas.scale(c.abs() < 0.15 ? 0.15 * c.sign : c, 1.0);
      }
      if (scaled) canvas.scale(pulse);
      canvas.translate(-cx, -cy);
    }

    // GHOST: see-through while it cannot be hit.
    final ghost = _ghostTimer > 0;
    final shipPaint = ghost
        ? (Paint()
          ..colorFilter = paint?.colorFilter
          ..color = const Color(0x66FFFFFF))
        : paint;

    if (dissolveEffect.amount > 0.001) {
      dissolveEffect.renderWith(canvas, size.x, size.y, (c) {
        _renderSprite(c, shipPaint);
      });
    } else {
      _renderSprite(canvas, shipPaint);
    }

    // SURGE armed: the ship flashes white, the next pull hits double.
    if (surgeArmed && _sprite != null) {
      final a = (90 + 70 * sin(_satT * 12)).round().clamp(0, 255);
      _sprite!.render(canvas,
          size: size,
          overridePaint: Paint()
            ..colorFilter = ColorFilter.mode(
                Color.fromARGB(a, 255, 255, 255), BlendMode.srcATop));
    }

    if (transformed) canvas.restore();
    if (satellite != null) _renderSatellite(canvas);
    if (caster.showsFx) _renderSigilFx(canvas);
    if (playerIndex == 0 && game.duel.controls) _renderAimLine(canvas);
  }

  /// The duel's aiming line (Prompts/30 §6.7): thin while the stick aims,
  /// solid and bright while a stance holds the nose.
  void _renderAimLine(Canvas canvas) {
    final f = frame;
    final n = nozzle;
    final o = Offset(n.x - position.x + size.x / 2, n.y - position.y + size.y / 2);
    final e = o + Offset(f.fx, f.fy) * config.duelAimLine;
    final held = game.duelStick.role != StickRole.aim;
    final col = const Color(0xFF5CF2E8).withValues(alpha: held ? 0.8 : 0.32);
    canvas.drawLine(
        o,
        e,
        Paint()
          ..strokeWidth = held ? 2.5 : 1.5
          ..strokeCap = StrokeCap.round
          ..color = col);
    final side = Offset(-f.fy, f.fx) * 5;
    final back = e - Offset(f.fx, f.fy) * 9;
    canvas.drawPath(
        Path()
          ..moveTo(e.dx, e.dy)
          ..lineTo(back.dx + side.dx, back.dy + side.dy)
          ..lineTo(back.dx - side.dx, back.dy - side.dy)
          ..close(),
        Paint()..color = col);
  }

  /// LOOP and CORKSCREW lift the ship toward the camera; its shadow stays
  /// on the plane, offset and dark, so the height reads.
  void _renderLiftShadow(Canvas canvas, double lift) {
    final k = ((lift - 1) / (config.phaseScale - 1)).clamp(0.0, 1.0);
    canvas.save();
    canvas.translate(10 * k, 22 * k);
    _sprite!.render(canvas,
        size: size,
        overridePaint: Paint()
          ..colorFilter = ColorFilter.mode(
              Color.fromARGB((90 * k).round(), 0, 0, 0), BlendMode.srcATop));
    canvas.restore();
  }

  static const Map<SigilKind, Color> _effectColors = {
    SigilKind.frenzy: Color(0xFFFFB84D),
    SigilKind.stasis: Color(0xFF8AB8FF),
    SigilKind.halo: Color(0xFF7CF0FF),
    SigilKind.storm: Color(0xFFFF6BD6),
    SigilKind.echo: Color(0xFF9A7CFF),
    SigilKind.whirl: Color(0xFF7CFFB2),
  };

  /// What the caster puts around the ship: the phase outline, FOCUS's hitbox
  /// and graze ring, one shrinking arc per timed effect, MEGA BLAST's charge.
  void _renderSigilFx(Canvas canvas) {
    final c = Offset(size.x / 2, size.y / 2);
    if (caster.untouchable) {
      canvas.drawCircle(
          c,
          size.x * 0.62 * caster.poseScale,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5
            ..color = const Color(0xCC7CF0FF));
    }
    if (caster.focus) {
      final (hx, hy) = hitHalf();
      canvas.drawRect(Rect.fromCenter(center: c, width: hx * 2, height: hy * 2),
          Paint()..color = const Color(0xAAFFFFFF));
      canvas.drawCircle(
          c,
          grazeRadius,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = const Color(0x667CF0FF));
    }
    var ring = 0;
    for (final e in caster.effects.entries) {
      final total = SigilCatalog.of(e.key).duration;
      if (total <= 0) continue;
      final r = size.x * 0.72 + ring * 6;
      canvas.drawArc(
          Rect.fromCircle(center: c, radius: r),
          -pi / 2,
          2 * pi * (e.value / total).clamp(0.0, 1.0),
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3
            ..strokeCap = StrokeCap.round
            ..color = (_effectColors[e.key] ?? Colors.white).withValues(alpha: 0.8));
      ring++;
    }
    if (caster.megaCharging) {
      canvas.drawArc(
          Rect.fromCircle(center: c, radius: size.x * 0.95),
          -pi / 2,
          2 * pi * caster.megaProgress,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 5
            ..strokeCap = StrokeCap.round
            ..color = Colors.white);
    }
  }

  /// The drone, drawn from the ship's local frame. Its own art does not exist
  /// yet; the skin's boss turret, small, stands in.
  void _renderSatellite(Canvas canvas) {
    final sp = satellitePos;
    final local = Offset(sp.x - position.x + size.x / 2,
        sp.y - position.y + size.y / 2);
    final r = config.modSatelliteSize / 2;
    final art = AssetLibrary.instance.getSprite('drone') ??
        AssetLibrary.instance.getSprite('boss_turret');
    if (art != null) {
      art.render(canvas,
          position: Vector2(local.dx - r, local.dy - r),
          size: Vector2.all(r * 2));
    } else {
      canvas.drawCircle(local, r * 0.6, Paint()..color = const Color(0xFF80FFFF));
    }
  }

  void _renderSprite(Canvas canvas, Paint? paint) {
    if (_sprite != null) {
      _sprite!.render(canvas, size: size, overridePaint: paint);
    } else {
      final color = playerIndex == 1 ? const Color(0xFF00FF80) : const Color(0xFF00FFFF);
      final p = Paint()..color = color;
      final path = Path()
        ..moveTo(size.x / 2, 0)
        ..lineTo(0, size.y)
        ..lineTo(size.x, size.y)
        ..close();
      canvas.drawPath(path, p);
    }
  }

}

/// The mod/hull multipliers baked into a ship's stat fields.
class _StatMul {
  final double hp, shield, regen, genPower, genMax;

  const _StatMul({
    this.hp = 1,
    this.shield = 1,
    this.regen = 1,
    this.genPower = 1,
    this.genMax = 1,
  });

  _StatMul over(_StatMul o) => _StatMul(
        hp: hp / o.hp,
        shield: shield / o.shield,
        regen: regen / o.regen,
        genPower: genPower / o.genPower,
        genMax: genMax / o.genMax,
      );

  @override
  bool operator ==(Object other) =>
      other is _StatMul &&
      other.hp == hp &&
      other.shield == shield &&
      other.regen == regen &&
      other.genPower == genPower &&
      other.genMax == genMax;

  @override
  int get hashCode => Object.hash(hp, shield, regen, genPower, genMax);
}
