import 'dart:math';
import 'package:flame/components.dart';
import 'package:flutter/foundation.dart';
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../services/achievement_service.dart';
import '../services/sound_service.dart';
import '../entities/boss.dart';
import '../entities/hostile.dart';
import '../entities/collectable.dart';
import '../entities/vessel.dart';
import '../systems/fire_pattern.dart';
import '../systems/path_system.dart';
import '../systems/device.dart';
import '../rendering/pixel_explosion_overlay.dart';
import '../game/death_effect_config.dart';
import '../net/protocol.dart';

/// Ported from Fleet.cls — a wave/group of enemies.
class Fleet extends Component with HasGameReference<TyrianGame> {
  String caption;
  int id;
  bool showDamage;
  double enterTime; // seconds from sector start
  int count; // total enemies to spawn
  int kills = 0;
  CollType bonus;
  int bonusMoney;
  HostType hostType;
  int triggerSteps; // frames between spawns (converted to seconds internally)
  bool active = false;
  bool started = false;
  PathSystem path;
  PathAction defaultPathAction;

  // Boss-wave overrides (Sector._addBossWave) — null/absent for regular fleets
  BossSpec? bossSpec;
  int? hpOverride;
  int? collisionDmgOverride;
  int? creditOverride; // kill credit decoupled from hpMax (boss economy)

  // Fleet bounding box (for broad-phase collision)
  double minX = double.infinity;
  double minY = double.infinity;
  double maxX = double.negativeInfinity;
  double maxY = double.negativeInfinity;

  // Enemy weapon (VB6 Fleet.weap / weapCharge / weapCD)
  Device? weapon;
  int weapCharge = 0;   // VB6 frames between shots (recharge), at 40fps
  /// Shape of the fleet's fire. Set by addWeapon, defaulting by hostile tier.
  FirePattern pattern = FirePattern.straight;
  // Burst bookkeeping: shots still owed and frames until the next one.
  int _burstLeft = 0;
  double _burstCD = 0;
  /// Cooldown accumulator in VB6 frame units. Advanced by `dt * originalFps`
  /// rather than incremented per rendered frame — the latter made enemies fire
  /// 1.5x more often at 60Hz and 3x at 120Hz, while the player's weapons are
  /// timed in seconds and did not speed up at all.
  double weapCD = 0;
  int weapDamage = 0;   // enemy weapon damage
  double weapScale = 0.5; // projectile scale ratio (dmg/75 clamped 0.3-0.99)

  // Extra path appended to each hostile's path on spawn
  PathSystem? extraPath;

  // Alternative path params for replacement
  int altParam1 = 0;
  int altParam2 = 0;
  int altParam3 = 0;
  PathType? altParam4;

  // Last kill position for bonus drop (VB6: spawn at last killed hostile)
  double lastKillX = 0;
  double lastKillY = 0;

  // Active hostiles
  final List<Hostile> hostiles = [];

  // Internal state
  double _stepTimer = 0;
  int _spawned = 0;

  double get triggerInterval => triggerSteps * config.frameDelay / 1000.0;

  /// Shape of the main path — carried for tests and tooling that assert wave
  /// variety without re-deriving geometry from nodes.
  final PathType pathType;

  Fleet({
    this.pathType = PathType.linear,
    required this.caption,
    required this.id,
    this.showDamage = true,
    required this.enterTime,
    required this.count,
    this.bonus = CollType.none,
    this.bonusMoney = 0,
    required this.hostType,
    this.triggerSteps = 20,
    required this.path,
    this.defaultPathAction = PathAction.destroy,
    this.bossSpec,
    this.hpOverride,
    this.collisionDmgOverride,
    this.creditOverride,
  });

  @override
  void update(double dt) {
    if (!active) return;
    // Client: entities managed by snapshot, skip spawning/firing
    if (game.coopRole == CoopRole.client) return;

    // TIMEWARP slows the enemies' clock, spawning and firing included.
    dt *= game.enemyTimeScale;

    // Spawn enemies at intervals
    _stepTimer += dt;
    while (_stepTimer >= triggerInterval && _spawned < count) {
      _spawnHostile();
      _stepTimer -= triggerInterval;
      _spawned++;
    }

    // Fleet weapon firing (centralized — prevents multi-fire bug from parallel hostile updates)
    // Stragglers leaving for a boss duel hold their fire.
    if (weapCharge > 0 && hostiles.isNotEmpty && !game.duel.silences(this)) {
      final frames = dt * config.originalFps;
      weapCD += frames;
      final cadence = weapCharge *
          game.challenge.cadence *
          (pattern == FirePattern.volley ? FirePattern.volleyCadence : 1.0);
      if (weapCD >= cadence) {
        final alive = hostiles.where((h) => !h.isDead && h.entered).toList();
        if (alive.isNotEmpty) {
          if (pattern == FirePattern.volley) {
            for (final h in alive) {
              _shootFrom(h, FirePattern.straight);
            }
          } else {
            final shooter = alive[Random().nextInt(alive.length)];
            _shootFrom(shooter, pattern);
            if (pattern == FirePattern.burst) {
              _burstLeft = 2;
              _burstCD = FirePattern.burstGap.toDouble();
            }
          }
        }
        weapCD = 0;
      }
      // The rest of a burst, a few frames apart, from whoever is still alive.
      if (_burstLeft > 0) {
        _burstCD -= frames;
        if (_burstCD <= 0) {
          final alive = hostiles.where((h) => !h.isDead && h.entered).toList();
          if (alive.isNotEmpty) {
            _shootFrom(alive[Random().nextInt(alive.length)], FirePattern.straight);
          }
          _burstLeft--;
          _burstCD = FirePattern.burstGap.toDouble();
        }
      }
    }

    // Clean up dead hostiles
    hostiles.removeWhere((h) {
      if (h.isDead) {
        final cx = h.position.x + h.size.x / 2;
        final cy = h.position.y + h.size.y / 2;
        final family = h.deathFamily;
        if (family == null) {
          game.addExplosion(cx, cy, 2);
        } else {
          game.deathEffects.spawn(family, cx, cy, h.size.x, h.size.y,
              hitX: h.lastHitX, hitY: h.lastHitY);
        }
        // Mirror the death to the co-op client (which otherwise only sees the
        // hostile vanish from the snapshot). Weapon family rides the free-form
        // text field — no wire-format change, older clients ignore it.
        if (game.coopRole == CoopRole.host &&
            game.coopHost != null &&
            game.coopHost!.hasClient) {
          game.coopHost!.sendEvent(EventType.explosion,
              x: cx,
              y: cy,
              text: family == null ? '' : '${family.name}:$id:${h.id}');
        }
        // A boss core gets the finale instead: bullet time and its
        // fragments flying at the camera.
        if (h is Boss && h.sprite != null) {
          game.startBossFinale(h);
        } else if (h.sprite != null) {
          // Spawn sprite shatter shards
          game.shardPool.spawn(
            h.sprite!,
            cx,
            cy,
            h.lastHitX,
            h.lastHitY,
            h.size.x,
            h.size.y,
            h.spriteName,
            family == null
                ? defaultShardPreset
                : deathEffectSpecs[family]!.shardPreset,
          );

          // Boss-tier hostiles get a pixel explosion shader effect
          if (_isBossTier(h.hostType)) {
            final snapshot = captureSprite(h.sprite!, h.size.x, h.size.y);
            // Hit point in UV space (relative to sprite bounds)
            final hitUvX = ((h.lastHitX - h.position.x) / h.size.x).clamp(0.0, 1.0);
            final hitUvY = ((h.lastHitY - h.position.y) / h.size.y).clamp(0.0, 1.0);
            game.world.add(PixelExplosionOverlay(
              snapshot: snapshot,
              position: h.position.clone(),
              size: h.size.clone(),
              hitUvX: hitUvX,
              hitUvY: hitUvY,
              duration: 1.0,
              spread: 2.5,
            ));
          }
        }
        h.removeFromParent();
        return true;
      }
      return false;
    });

    // Update bounding box
    _updateBounds();

    // Check if fleet is depleted (all spawned, none alive)
    if (_spawned >= count && hostiles.isEmpty) {
      active = false;
      // VB6: bonus only drops when ALL enemies were killed (not path-destroyed)
      if (kills >= count) {
        if (game.mode != GameMode.training) {
          game.campaignTracker?.onFleetCleared();
        }
        _spawnBonus();
      }
    }
  }

  /// Set extra path appended to each hostile's main path (VB6 Fleet.SetExtraPath)
  PathSystem setExtraPath(PathSystem p) {
    extraPath = p;
    return p;
  }

  void _spawnHostile() {
    final baseHp = hpOverride ?? Hostile.getHpMax(hostType);
    // Challenge scales HP here, at the one place every hostile is born. Boss
    // parts size themselves off the core's hpMax, so they inherit it.
    final hpMax = (baseHp * game.challenge.hp).round();
    final clonedPath = path.clone();
    clonedPath.onExit = defaultPathAction;
    if (extraPath != null) {
      clonedPath.addPath(extraPath!);
    }
    final firstNode = clonedPath.current;
    final spawnPos =
        firstNode != null ? Vector2(firstNode.x, firstNode.y) : null;
    final h = bossSpec != null
        ? Boss(
            caption: caption,
            id: _spawned,
            spec: bossSpec!,
            hp: hpMax,
            hpMax: hpMax,
            collisionDmg: collisionDmgOverride,
            trace: clonedPath,
            position: spawnPos,
          )
        : Hostile(
            caption: Hostile.hostCaption(hostType),
            id: _spawned,
            hostType: hostType,
            hp: hpMax,
            hpMax: hpMax,
            collisionDmg: collisionDmgOverride,
            trace: clonedPath,
            position: spawnPos,
          );
    h.parentFleet = this;
    // Kill credit follows hpMax by default, which would make Hard the richest
    // economy. Pin it to the unscaled value; bosses already carry a bounty
    // through creditOverride and are left alone.
    if (hpMax != baseHp && bossSpec == null && creditOverride == null) {
      h.creditValue = baseHp;
    }
    hostiles.add(h);
    game.world.add(h);

    // A composite boss brings its pieces up with it, synchronously: they must
    // exist before the first bounds update, and building them here rather
    // than from the boss's own update keeps this list from being mutated
    // mid-sweep. They live in `hostiles` like any other enemy, so collision,
    // bounds and depletion need no special case.
    if (h is Boss) {
      game.campaignTracker?.onBossSpawn(game.elapsed);
      for (final part in h.createParts()) {
        part.parentFleet = this;
        hostiles.add(part);
        game.world.add(part);
      }
    }

    // Debug: log fleet spawn info
    if (kDebugMode && _spawned == 0) {
      final first = clonedPath.nodes.first;
      final last = clonedPath.nodes.last;
      debugPrint('[FLEET] "$caption" id=$id type=${hostType.name} count=$count '
          'pathType=${path.nodes.length} nodes '
          'start=(${first.x.toStringAsFixed(0)}, ${first.y.toStringAsFixed(0)}) '
          'end=(${last.x.toStringAsFixed(0)}, ${last.y.toStringAsFixed(0)})');
    }
  }

  void _updateBounds() {
    minX = double.infinity;
    minY = double.infinity;
    maxX = double.negativeInfinity;
    maxY = double.negativeInfinity;

    for (final h in hostiles) {
      if (h.isDead) continue;
      if (h.position.x < minX) minX = h.position.x;
      if (h.position.y < minY) minY = h.position.y;
      if (h.x2 > maxX) maxX = h.x2;
      if (h.y2 > maxY) maxY = h.y2;
    }
  }

  void onHostileKilled(Hostile h, TyrianGame gameInstance, {Vessel? attacker}) {
    kills++;
    if (gameInstance.mode != GameMode.training) gameInstance.tutor.onKill(h);
    // The arena's endless bosses must not farm achievements.
    if (gameInstance.mode != GameMode.training) {
      AchievementService.instance.onKill(h.hostType, isBoss: h is Boss);
    }
    if (gameInstance.mode != GameMode.training) {
      gameInstance.campaignTracker?.onKill(h, at: gameInstance.elapsed);
    }
    lastKillX = h.position.x + h.size.x / 2;
    lastKillY = h.position.y + h.size.y / 2;

    SoundService.instance.play(
      h.hpMax > 5000 ? SfxEvent.explosionLarge : SfxEvent.explosionSmall,
    );

    // Add score and credit to the vessel that got the kill
    final target = attacker ?? gameInstance.vessel;
    // hpMax is already challenge-scaled; the score multiplier compounds on
    // top by design — see Challenge.
    target.addScore(
        (h.hpMax * gameInstance.challenge.score * target.mods.scoreMul).round());
    final credit = h.creditValue ?? creditOverride ?? h.hpMax;
    target.credit += target.mods.creditMul == 1
        ? credit
        : (credit * target.mods.creditMul).round();
    target.onKillFeedback(h);
    if (h is Boss) gameInstance.onBossKilled(h);
  }

  void _spawnBonus() {
    // VB6 Fleet.cls:124 drops nothing without a bonus type; money alone
    // would fall as a blank grey "?" pickup that does nothing.
    if (bonus == CollType.none) return;

    // VB6: spawn at last killed hostile's position
    final cx = lastKillX;
    final cy = lastKillY;

    if (cx == 0 && cy == 0) return;

    final coll = Collectable(
      caption: _bonusCaption(),
      cType: bonus,
      value: bonusMoney,
      position: Vector2(cx, cy),
    );

    // Create falling path toward bottom
    final fallPath = PathSystem();
    fallPath.generate(
      200, cx, cy, cx, config.gameHeight + 50, PathType.linear,
    );
    coll.trace = fallPath;

    game.addCollectable(coll);
  }

  String _bonusCaption() {
    switch (bonus) {
      case CollType.frontWepUpgrade: return 'Weapon Up';
      case CollType.leftWepUpgrade: return 'Left Weapon Up';
      case CollType.rightWepUpgrade: return 'Right Weapon Up';
      case CollType.healthUpgrade: return 'Health';
      case CollType.shieldUpgrade: return 'Shield';
      case CollType.generatorUpgrade: return 'Generator Up';
      case CollType.bonusCredit: return 'Credits';
      case CollType.none: return '';
    }
  }

  /// VB6 Sector.AddWeapon — set enemy weapon for this fleet. The pattern
  /// defaults by hostile tier so existing calls gain variety unchanged; pass
  /// one to author a specific shape (a volley wall, a burst from a swarm).
  void addWeapon(int dmg, int recharge, {FirePattern? pattern}) {
    weapDamage = dmg;
    weapCharge = recharge;
    weapScale = (dmg / 75.0).clamp(0.3, 0.99);
    this.pattern = pattern ?? FirePattern.defaultFor(hostType);
  }

  /// One shot (or fan) from [h] in the given shape. Straight and aimed are a
  /// single projectile; spread is three. Burst and volley are sequencing
  /// decisions made by the caller, which is why they land here as straight.
  void _shootFrom(Hostile h, FirePattern shape) {
    final xm = h.position.x + h.size.x / 2;
    if (xm <= 0 || xm >= config.gameWidth) return;
    final y = h.y2 + 10;
    switch (shape) {
      case FirePattern.aimed:
        final target = _nearestVessel(xm, y);
        if (target == null) {
          game.spawnEnemyProjectile(xm, y, weapDamage, weapScale);
          return;
        }
        final (vx, vy) = FirePattern.aim(
            target.position.x - xm, target.position.y - y, 15.0);
        game.spawnEnemyProjectile(xm, y, weapDamage, weapScale, vx: vx, speed: vy);
      case FirePattern.spread:
        for (final vx in const [-FirePattern.spreadVx, 0.0, FirePattern.spreadVx]) {
          game.spawnEnemyProjectile(xm, y, weapDamage, weapScale, vx: vx, speed: 14.0);
        }
      case FirePattern.straight:
      case FirePattern.burst:
      case FirePattern.volley:
        game.spawnEnemyProjectile(xm, y, weapDamage, weapScale);
    }
  }

  Vessel? _nearestVessel(double x, double y) {
    Vessel? best;
    var bestD = double.infinity;
    for (final v in [game.vessel, game.vessel2]) {
      if (v == null || !v.visible) continue;
      final d = (v.position.x - x) * (v.position.x - x) +
          (v.position.y - y) * (v.position.y - y);
      if (d < bestD) {
        bestD = d;
        best = v;
      }
    }
    return best;
  }

  /// Factory: create fleet with path
  static Fleet create({
    required int id,
    required double enterTime,
    required String caption,
    required HostType hostType,
    required int count,
    CollType bonus = CollType.none,
    int triggerSteps = 20,
    required double durationSec,
    required double srcX,
    required double srcY,
    required double dstX,
    required double dstY,
    PathType pathType = PathType.linear,
    double amplitude = 100,
    int cycles = 4,
    double amplMultiplier = 1.0,
    int bonusMoney = 0,
    PathAction defaultPathAction = PathAction.destroy,
    bool showDamage = true,
    BossSpec? bossSpec,
    int? hpOverride,
    int? collisionDmgOverride,
    int? creditOverride,
  }) {
    final steps = (durationSec * 1000 / config.frameDelay).round();
    final path = PathSystem();
    path.generate(steps, srcX, srcY, dstX, dstY, pathType,
        amplitude: amplitude, cycles: cycles, amplMultiplier: amplMultiplier);

    return Fleet(
      pathType: pathType,
      caption: caption,
      id: id,
      showDamage: showDamage,
      enterTime: enterTime,
      count: count,
      bonus: bonus,
      bonusMoney: bonusMoney,
      hostType: hostType,
      triggerSteps: triggerSteps,
      path: path,
      defaultPathAction: defaultPathAction,
      bossSpec: bossSpec,
      hpOverride: hpOverride,
      collisionDmgOverride: collisionDmgOverride,
      creditOverride: creditOverride,
    );
  }

  static bool _isBossTier(HostType type) =>
      type == HostType.falconxb ||
      type == HostType.falconxt ||
      type == HostType.bouncer;

  /// True while a boss-tier hostile is alive in this fleet (drives boss music).
  bool get hasActiveBoss =>
      hostiles.any((h) => !h.isDead && _isBossTier(h.hostType));
}
