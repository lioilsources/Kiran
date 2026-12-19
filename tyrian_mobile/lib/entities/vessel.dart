import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../services/achievement_service.dart';
import '../services/sound_service.dart';
import '../services/pilot_name_generator.dart';
import '../systems/device.dart';
import '../systems/dev_type.dart';
import '../services/asset_library.dart';
import '../rendering/dissolve_effect.dart';
import 'hostile.dart';
import '../l10n/l10n.dart';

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
  double _prevBankX = double.nan;

  /// Visual-only depth pulse (Feature 2 experiment). Applied as a canvas scale
  /// about the sprite centre in render(); never touches [size], so collisions
  /// and beam/nozzle offsets stay exact.
  double visualScale = 1.0;
  double _depthTime = 0.0;

  /// Y offset from position.y to front gun nozzle tip (negative = above center).
  /// Computed from sprite alpha at load time to handle skins with transparent padding.
  double _gunNozzleOffsetY = 0.0;

  Vessel({this.playerIndex = 0}) : super(anchor: Anchor.center);

  Future<void> init() async {
    _loadFrames();
    await dissolveEffect.load();

    // Default weapon: Bubble Gun
    equipWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
    equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
  }

  void _loadFrames() {
    _frames = List.of(AssetLibrary.instance.vesselFrames);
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
    for (final d in devices) {
      d.clearProjectiles();
    }
  }

  /// Full reset for new game — VB6 ResetVessel: all stats back to defaults
  void newGame() {
    AchievementService.instance.onRunStarted();
    score = 0;
    credit = 0;
    nextWeaponLevel = 0;
    lastMaxDps = 0;
    // Reset stat upgrades to VB6 defaults
    hpMax = 125;
    shieldMax = 100;
    shieldRegen = 0.1;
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
    resetVessel();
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
    guidedWeapon = devices.any((d) => d.guide > 0);
    resetVessel();
  }

  /// Port of Vessel.AdjustPosition — move towards target
  void adjustPosition(double tx, double ty) {
    // Clamp to screen bounds
    final nx = tx.clamp(size.x / 2, config.gameWidth - size.x / 2);
    final ny = ty.clamp(size.y / 2, config.gameHeight - size.y / 2);
    position.setValues(nx, ny);

    // Update beam coordinates for beam weapons
    for (final d in devices) {
      if (d.beamActive > 0) {
        switch (d.slot) {
          case WeaponSlot.frontGun:
            d.sx = position.x;
            d.sy = position.y + _gunNozzleOffsetY - 5;
          case WeaponSlot.leftGun:
            d.sx = position.x - size.x / 2;
            d.sy = position.y + 18;
          case WeaponSlot.rightGun:
            d.sx = position.x + size.x / 2;
            d.sy = position.y + 18;
          default:
            d.sx = position.x;
            d.sy = position.y;
        }

        if (closestEnemy != null && !closestEnemy!.isDead) {
          d.dx = closestEnemy!.hostCenter.x;
          d.dy = closestEnemy!.hostCenter.y;
        } else {
          // Shoot straight up
          d.dx = d.sx;
          d.dy = 0;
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
      final dx = _prevBankX.isNaN ? 0.0 : position.x - _prevBankX;
      _prevBankX = position.x;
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

    final scaledDt = dt * config.originalFps;

    // Regenerate power
    if (genValue < genMax) {
      genValue += genPower * scaledDt;
      if (genValue > genMax) genValue = genMax;
    }

    // Regenerate shield
    if (shield < shieldMax && genValue > 0) {
      shield += shieldRegen * scaledDt;
      if (shield > shieldMax) shield = shieldMax;
    }

    // Find closest enemy for guided weapons
    if (guidedWeapon) {
      _findClosestEnemy();
    }

    // Update weapons
    for (final d in devices) {
      d.updateCooldown(dt);

      // Fire if firing
      if (fire) {
        d.fire(
          position.x - size.x / 2,
          position.y + _gunNozzleOffsetY, // gun nozzle Y (accounts for sprite padding)
          position.x,
          size.x,
          parent!,
          fireRateMult: fireRateMult,
        );
      }

      // Update projectile positions and check collisions
      _updateProjectiles(d, dt);
    }

    // Beam damage — outside projectile loop (beams have 0 projectiles)
    for (final d in devices) {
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
    for (final d in devices) {
      if (d.guide > maxGuide) maxGuide = d.guide;
      if (d.speed > maxSpeed) maxSpeed = d.speed;
    }
    if (maxGuide == 0) return;

    // VB6: grat = maxGuide / maxSpeed — guidance angle ratio
    final grat = maxSpeed > 0 ? maxGuide / maxSpeed : 0.0;

    for (final fleet in game.activeFleets) {
      for (final hostile in fleet.hostiles) {
        if (hostile.isDead) continue;
        final dx = (position.x - hostile.hostCenter.x).abs();
        final dy = position.y - hostile.hostCenter.y; // positive = enemy above
        if (dy <= 0) continue; // enemy below or at same Y — unreachable
        if (grat < dx / dy) continue; // outside guidance cone
        final dist = sqrt(dx * dx + dy * dy);
        if (dist < minDist) {
          minDist = dist;
          closestEnemy = hostile;
        }
      }
    }
  }

  void _updateProjectiles(Device d, double dt) {
    final toRemove = <int>[];
    for (int i = 0; i < d.projectiles.length; i++) {
      final p = d.projectiles[i];
      if (!p.active) {
        toRemove.add(i);
        continue;
      }

      // Guided projectile homing
      if (d.guide > 0 && closestEnemy != null && !closestEnemy!.isDead) {
        final dx = (p.position.x + p.size.x / 2) - closestEnemy!.hostCenter.x;
        final adjustment = dx.abs() > d.guide ? d.guide * dx.sign : dx;
        p.position.x -= adjustment * dt * config.originalFps;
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

  /// Port of Vessel.ProcessEnemies — collision detection
  bool _checkProjectileCollisions(Device d, projectile) {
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
      for (final h in fleet.hostiles) {
        if (h.isDead) continue;
        if (_aabbOverlap(px1, py1, px2, py2,
            h.position.x, h.position.y, h.x2, h.y2)) {
          h.lastHitX = projectile.position.x + projectile.size.x / 2;
          h.lastHitY = projectile.position.y + projectile.size.y / 2;
          h.takeDamage(d.damage, game, attacker: this, source: d);
          if (h.isDead) {
            fleet.onHostileKilled(h, game, attacker: this);
          }
          return true; // Projectile consumed
        }
      }
    }

    // Check against structures
    for (final s in game.activeStructures) {
      if (_aabbOverlap(px1, py1, px2, py2,
          s.position.x, s.position.y, s.x2, s.y2)) {
        s.takeDamage(d.damage, game);
        addScore(d.damage);
        credit += d.damage;
        return true;
      }
    }

    return false;
  }

  void _processBeamCollision(Device d) {
    // Beam hits closest enemy continuously
    if (closestEnemy != null && !closestEnemy!.isDead) {
      final c = closestEnemy!.hostCenter;
      closestEnemy!.lastHitX = c.x;
      closestEnemy!.lastHitY = c.y;
      closestEnemy!.takeDamage(d.damage, game, attacker: this, source: d);
      if (closestEnemy!.isDead) {
        closestEnemy!.parentFleet?.onHostileKilled(closestEnemy!, game, attacker: this);
      }
    }
  }

  bool _aabbOverlap(
      double ax1, double ay1, double ax2, double ay2,
      double bx1, double by1, double bx2, double by2) {
    return ax1 < bx2 && ax2 > bx1 && ay1 < by2 && ay2 > by1;
  }

  /// Take damage (from hostile collision or projectile)
  void takeDamage(int amount) {
    // Shield absorbs first
    if (shield > 0) {
      final absorbed = min(shield, amount.toDouble());
      shield -= absorbed;
      amount -= absorbed.toInt();
      if (amount <= 0) {
        SoundService.instance.play(SfxEvent.hitShield);
      }
    }
    if (amount > 0) {
      SoundService.instance.play(SfxEvent.hitHull);
      game.sectorHullDamage = true;
    }
    hp -= amount;
    dmgTaken = 4; // Flash frames
    game.shaderPipeline.triggerAberration();

    if (hp <= 0) {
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
    if (_asteroidComboTimer <= 0) _asteroidComboStage = 0;
    _asteroidComboStage++;
    _asteroidComboTimer = _asteroidComboWindow;
    AchievementService.instance.onAsteroidRam();

    switch (_asteroidComboStage) {
      case 1:
        shield = 0; // first ram: shields down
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

  /// The weapons owned for [slot], fitted and in the hangar, in shop order.
  List<Device> ownedFor(WeaponSlot slot) {
    final catalogue =
        slot == WeaponSlot.frontGun ? DevType.frontWeapons : DevType.sideWeapons;
    final fitted = getDevice(slot);
    final owned = [
      ?fitted,
      for (final d in hangar)
        if (d.slot == slot) d,
    ];
    int rank(Device d) => catalogue.indexWhere((t) => t.name == d.name);
    return owned..sort((a, b) => rank(a).compareTo(rank(b)));
  }

  /// Fit the next ([dir] 1) or previous (-1) weapon owned for [slot], round
  /// and round in shop order. Null, and nothing changes, when there is no
  /// other one. Free: only weapons already paid for take part.
  Device? cycleWeapon(WeaponSlot slot, [int dir = 1]) {
    final owned = ownedFor(slot);
    if (owned.isEmpty) return null;
    final fitted = getDevice(slot);
    if (owned.length == 1 && fitted != null) return null;
    final at = fitted == null ? (dir > 0 ? -1 : 0) : owned.indexOf(fitted);
    final type = DevType.byName(owned[(at + dir) % owned.length].name);
    return type == null ? null : swapIn(type, slot);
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
    // On a tie the fitted gun counts as the stronger, so the swap still
    // moves to the other one.
    owned.sort((a, b) {
      final byDps = b.dps.compareTo(a.dps);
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
    score += s;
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
        pps += d.pwrNeed / d.cooldown;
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
      if (d.pwrNeed > genMax) {
        info += ' | ${d.name} off';
      }
    }
    if (load > 100) info += ' | low';
    return info;
  }

  /// Total DPS across all weapons
  double get totalDps {
    double total = 0;
    for (final d in devices) {
      total += d.dps;
    }
    return total;
  }

  /// DPS of the weapons the generator can power (plan 32 Q4): a device with
  /// pwrNeed > genMax never fires and counts 0. What ComCenter STATS, the HUD
  /// and the +DPS deltas show. [totalDps] stays the VB6 scaling input.
  double get poweredDps {
    double total = 0;
    for (final d in devices) {
      if (d.pwrNeed <= genMax) total += d.dps;
    }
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

    final paint = playerIndex == 1 ? _p2Paint : null;

    // Combine visual bank (roll + horizontal squash) and depth pulse (uniform
    // scale) into one centre-anchored transform. It must wrap the dissolve
    // branch too: renderWith rasterizes into a size.x × size.y offscreen
    // buffer, so transforming inside it would clip the corners. `size` is
    // never touched, so hitboxes/beams/nozzles stay exact.
    final banked = bank.abs() > 0.001;
    final pulse = config.depthPulseEnabled ? visualScale : 1.0;
    final scaled = (pulse - 1.0).abs() > 0.0001;
    final transformed = banked || scaled;
    if (transformed) {
      canvas.save();
      final cx = size.x / 2, cy = size.y / 2;
      canvas.translate(cx, cy);
      if (banked) {
        canvas.rotate(bank * config.bankMaxRoll);
        canvas.scale(1.0 - bank.abs() * config.bankSquashX, 1.0);
      }
      if (scaled) canvas.scale(pulse);
      canvas.translate(-cx, -cy);
    }

    if (dissolveEffect.amount > 0.001) {
      dissolveEffect.renderWith(canvas, size.x, size.y, (c) {
        _renderSprite(c, paint);
      });
    } else {
      _renderSprite(canvas, paint);
    }

    if (transformed) canvas.restore();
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
