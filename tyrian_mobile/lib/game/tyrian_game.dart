import 'dart:async' show unawaited;
import 'dart:math' show cos, exp, max, min, pi, sqrt;
import 'dart:typed_data';
import 'package:cute_kid_fonts/cute_kid_fonts.dart' show KidPalette;
import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'challenge.dart';
import 'capture_director.dart';
import 'demo.dart';
import 'duel_space.dart';
import 'frame_capture.dart';
import 'game_config.dart' as config;
import 'platform_config.dart' as platform;
import '../input/bindings.dart';
import '../input/keyboard_input.dart';
import '../input/mouse_input.dart';
import '../input/gamepad_input.dart';
import '../input/pad_orientation.dart';
import '../input/pad_scheme.dart';
import '../input/keyboard_sigils.dart';
import '../input/duel_stick.dart';
import '../rendering/duel_hud.dart';
import '../rendering/sigil_hud.dart';
import '../systems/sigils/sigil_catalog.dart';
import '../systems/sigils/sigil_recognizer.dart';
import '../systems/sigils/sigil_hints.dart';
import '../systems/sigils/sigil_spec.dart';
import '../systems/campaign_curriculum.dart';
import '../systems/sigils/sigil_access.dart';
import '../systems/sigils/sigil_streak.dart';
import '../systems/training/arena.dart';
import '../systems/training/campaign_lesson.dart';
import '../systems/training/duel_drill.dart';
import '../systems/training/arena_ghost.dart';
import '../systems/training/boss_rush.dart';
import '../systems/training/system_ghost.dart';
import '../systems/training/lesson.dart';
import '../systems/training/kata.dart';
import '../systems/training/gauntlet.dart';
import '../rendering/starfield.dart';
import '../rendering/parallax_bg.dart';
import '../rendering/mouse_reticle.dart';
import '../rendering/offscreen_markers.dart';
import '../rendering/bg_zones.dart';
import '../entities/vessel.dart';
import '../entities/ship_frame.dart';
import '../entities/sigil_fx.dart';
import '../entities/boss.dart';
import '../entities/boss_finale.dart';
import 'bullet_time.dart';
import '../entities/explosion.dart';
import '../entities/death_effect.dart';
import '../entities/collectable.dart';
import '../entities/structure.dart';
import '../entities/hostile.dart';
import '../systems/sector.dart';
import '../systems/duel_director.dart';
import '../systems/campaign.dart';
import '../systems/campaign_tracker.dart';
import '../systems/fleet.dart';
import '../systems/dev_type.dart';
import '../systems/device.dart';
import '../systems/weapon_family.dart';
import 'death_effect_config.dart';
import '../entities/projectile.dart';
import '../services/achievement_service.dart';
import '../services/asset_library.dart';
import '../services/sound_service.dart';
import '../services/music_service.dart';
import '../systems/music_director.dart';
import '../rendering/batch_renderer.dart';
import '../entities/shard.dart';
import '../rendering/beam_renderer.dart';
import '../rendering/shader_pipeline.dart';
import '../services/skin_registry.dart';
import '../ui/float_text.dart';
import '../ui/format.dart';
import '../input/touch_controls.dart';
import '../net/protocol.dart';
import '../net/coop_host.dart';
import '../net/coop_client.dart';
import '../services/save_service.dart';
import '../services/telemetry_service.dart';
import '../l10n/l10n.dart';
import '../systems/mods/mod_rewards.dart';
import '../systems/mods/mods_state.dart';
import '../systems/mods/hull_spec.dart';
import 'telemetry_probe.dart';
import '../systems/tutor.dart';

enum GameState { comCenter, playing, paused, gameOver }
enum CoopRole { none, host, client }

/// Endless is the roguelike run; campaign is the node map with its own vessel
/// and save; training is the sigil arena (Prompts/29), which borrows the
/// endless ship and writes nothing back. Everything keyed on a sector index —
/// level, art zone, which content loads, where progress is written —
/// dispatches on this.
enum GameMode { endless, campaign, training }

class TyrianGame extends FlameGame
    with
        DragCallbacks,
        TapCallbacks,
        TouchControls,
        KeyboardEvents {
  TyrianGame();

  final KeyboardInput keyboardInput = KeyboardInput();
  final MouseInput mouseInput = MouseInput();
  final GamepadInput gamepadInput = GamepadInput();
  double _gamepadPollTimer = 0;

  late Starfield starfield;
  late ParallaxBackground parallaxBg;
  late Vessel vessel;
  Vessel? vessel2; // null = solo mode
  late BeamRenderer beamRenderer;
  late ShaderPipeline shaderPipeline;

  bool get isCoop => vessel2 != null;

  /// Purely visual horizontal world shift (opposite of the local vessel's
  /// bank) — read by world renderers at draw time; never touches positions.
  double worldShiftX = 0;

  Vessel get _bankVessel =>
      coopRole == CoopRole.client ? (vessel2 ?? vessel) : vessel;

  void _updateWorldShift(double dt) {
    // A duel has no flight to lean into: the world stays put.
    final target = state == GameState.playing && !duel.geometry
        ? -_bankVessel.bank * config.bankWorldShift
        : 0.0;
    // Slower easing than the vessel roll — the world visibly trails the ship
    worldShiftX =
        target + (worldShiftX - target) * exp(-config.bankWorldResponse * dt);
    if (worldShiftX.abs() < 0.01) worldShiftX = 0;
  }

  // Co-op networking
  CoopRole coopRole = CoopRole.none;
  CoopHost? coopHost;
  CoopClient? coopClient;
  String? hostIp; // Display to user for manual connect
  /// Callback when a client joins (for UI notification)
  VoidCallback? onClientJoined;

  /// Callback when the client drops — the seat is free again.
  VoidCallback? onClientLeft;

  /// All active (visible) vessels for collision iteration
  List<Vessel> get allVessels => [
        vessel,
        if (vessel2 != null) vessel2!,
      ];

  // Client-side entity cache for snapshot rendering
  final Map<int, Hostile> clientHostiles = {};
  final Map<int, Structure> clientStructures = {};
  final List<Projectile> clientPlayerProjectiles = [];

  GameState _state = GameState.comCenter;

  GameState get state => _state;

  /// Leaving [GameState.playing] puts the touch's first weapon set back at
  /// once (plan 34), before anything else sees the loadout: the ComCenter,
  /// the save written on the way into it, the game over.
  set state(GameState next) {
    if (_state == GameState.playing && next != GameState.playing) {
      vessel.setAlternate(false);
    }
    _state = next;
  }

  bool isLoaded = false;

  // Active game objects
  final List<Fleet> activeFleets = [];
  final List<Structure> activeStructures = [];
  final List<Collectable> activeCollectables = [];
  final ShardPool shardPool = ShardPool();
  late ExplosionRenderer explosionRenderer;
  late DeathEffectRenderer deathEffects;
  final List<Projectile> enemyProjectiles = [];

  Sector? currentSector;
  int currentSectorIndex = 0;

  GameMode mode = GameMode.endless;

  /// The challenge in force right now. A campaign carries its own, fixed at
  /// creation; endless follows the menu selection live, so changing it in
  /// the main menu takes effect from the next sector of the current run.
  Challenge get challenge => mode == GameMode.campaign
      ? (campaign?.challenge ?? Challenge.normal)
      : Challenge.selected;
  CampaignState? campaign;

  /// Counts objective progress through a campaign node. Null in endless, which
  /// is what keeps the hooks in Fleet and Vessel free.
  CampaignTracker? campaignTracker;

  /// How the node that just finished was graded — read by the result card.
  NodeResult? lastNodeResult;

  /// Weapons a boss kill just opened up, for the result card to announce.
  /// Null when the node opened nothing.
  String? lastNodeUnlock;

  /// The gun the last boss put into the hangar, for the result card.
  String? lastNodeGift;

  /// Mods and hulls the node that just finished paid out, for the result card.
  ModReward lastNodeReward = ModReward.nothing;

  /// Enemy clock: 1 normally, below 1 while a TIMEWARP runs. Read by fleets,
  /// hostiles, the boss and enemy shots; the player's side ignores it.
  double enemyTimeScale = 1.0;
  double _timewarpLeft = 0;

  /// The slow-down of a boss's death (see [BossFinale]).
  final BulletTime bulletTime = BulletTime();

  /// Boss finales still playing; the sector waits for them to end.
  int finales = 0;

  /// A boss core went down in this game: break it up in front of the camera.
  void startBossFinale(Boss boss) => world.add(BossFinale(boss));

  /// Drop any finale in progress: a reset, or a skin swap whose atlas the
  /// fragments were cut from.
  void _clearFinales() {
    bulletTime.stop();
    for (final f in [...world.children.whereType<BossFinale>()]) {
      f.removeFromParent();
    }
  }

  void startTimewarp(double scale, double seconds) {
    enemyTimeScale = scale;
    _timewarpLeft = seconds;
  }

  /// A boss core went down. Endless pays a mod for every one; the campaign
  /// pays at the end of the node, from its objectives.
  void onBossKilled(Hostile boss) {
    if (mode != GameMode.endless || coopRole == CoopRole.client) return;
    final r = ModRewards.endlessBoss(
        state: ModsState.instance,
        challengeId: challenge.id,
        fitted: vessel.fittedMods);
    _announceReward(r);
  }

  void _announceReward(ModReward r) {
    if (r.isEmpty) return;
    ModsState.instance.save();
    for (final m in r.mods) {
      final spec = m.spec;
      if (spec != null) showMessage('+ ${spec.name}');
    }
    for (final h in r.hulls) {
      showMessage('+ ${h.toUpperCase()}');
    }
  }

  /// VB6 difficulty level of a sector index in the current mode. The campaign
  /// tables its own levels: Sector.levelForIndex would read node 19 as the
  /// second procedural level (8) and pay the max-level bounty for it.
  int levelForIndex(int index) => mode == GameMode.campaign
      ? Campaign.levelForNode(index)
      : Sector.levelForIndex(index);

  /// Which part of its level a sector index plays (0 for the first): the
  /// earlier indices of the same level before it. Picks the scene the
  /// background opens on, so part II of a level does not fly over part I's
  /// sky again (Prompts/39 §3.1).
  int partForIndex(int index) {
    final level = levelForIndex(index);
    var part = 0;
    for (var j = index - 1; j >= 0 && levelForIndex(j) == level; j--) {
      part++;
    }
    return part;
  }

  int zoneForIndex(int index) => mode == GameMode.training
      ? BgZones.forLevel(lessonRun != null
          ? Campaign.levelForNode(_lessonNode)
          : rush?.level ?? arena.level)
      : BgZones.forLevel(levelForIndex(index));

  // ── The campaign teaches the sigils (Prompts/40) ──

  /// The lesson under way after a campaign mission, or null.
  CampaignLesson? lessonRun;
  Map<String, dynamic>? _lessonReturn;
  int _lessonNode = 0;
  double _threatIn = 0;

  /// What the ship may use now. Everything, except in the campaign.
  SigilAccess get sigilAccess {
    final c = campaign;
    final run = lessonRun;
    if (run != null) {
      return CampaignCurriculum.taught({...?c?.lessons, run.step.id});
    }
    if (rush != null) return _rushAccess;
    if (mode != GameMode.campaign || c == null) return SigilAccess.all;
    return CampaignCurriculum.accessFor(c.lessons);
  }

  /// The boss fight teaches HOP and nothing of the shoulders. Until a pilot
  /// has learned a layer, its shoulder draws what the lesson showed, or a
  /// flick under RB comes out as PING and HOP seems not to work.
  SigilAccess get _rushAccess {
    bool knows(SigilLayer l) => SigilMastery.instance.entries.entries
        .any((e) => e.value.learned && SigilCatalog.of(e.key).layer == l);
    return SigilAccess(
      shapes: null,
      flick: true,
      layers: {
        SigilLayer.hull,
        for (final l in const [SigilLayer.arms, SigilLayer.wing])
          if (knows(l)) l,
      },
      overstream: true,
      focus: true,
      mega: true,
      flow: true,
    );
  }

  /// The lesson the pilot has earned and not passed: the next node waits for
  /// it. None where there are no sigils to draw.
  CurriculumStep? get pendingLesson {
    final c = campaign;
    if (c == null || !sigilsAvailable) return null;
    final s = CampaignCurriculum.pending(c.completed, c.lessons);
    // The lesson after a demo's last mission belongs to the next one.
    return s != null && (demo?.isLastMission(s.afterNode) ?? false) ? null : s;
  }

  /// The sigil campaign node [index] asks for, or null.
  CurriculumStep? practiceFor(int index) {
    final c = campaign;
    if (c == null || !sigilsAvailable) return null;
    return CampaignCurriculum.practiceFor(index, c.completed, c.lessons);
  }

  /// A node's tasks as this pilot gets them: the table's, plus the sigil
  /// just learned.
  List<ObjectiveSpec> objectivesFor(int index) => [
        // A gate comes first, a trick's star last.
        if (practiceFor(index) case final p? when p.required)
          practiceObjective(p),
        ...kCampaignNodes[index].objectives,
        if (practiceFor(index) case final p? when !p.required)
          practiceObjective(p),
      ];

  /// The mission starts: set its sigil task.
  void _startPractice() {
    if (mode != GameMode.campaign) return;
    campaignTracker?.startPractice(practiceFor(currentSectorIndex));
    _nudged = false;
  }

  /// The shape the mission asks for was shown at a threat.
  bool _nudged = false;

  bool get _company => vessel.caster.companions.any((c) => !c.gone);

  /// Practice casts are free until the task is done, so the gate tests the
  /// hand and not the generator.
  bool _freeCast(SigilSpec s) =>
      mode == GameMode.campaign &&
      (campaignTracker?.practice?.frees(s, company: _company) ?? false);

  void _onSigilCast(SigilSpec s) {
    final run = lessonRun;
    if (run != null) {
      if (ghost == null) {
        run.onCast(s, company: _company);
        _syncLesson();
      }
      return;
    }
    _practise((p) => p.onCast(s, company: _company));
  }

  /// Something the mission's task may count.
  void _practise(void Function(SigilStreak p) event) {
    if (mode != GameMode.campaign) return;
    final t = campaignTracker;
    final p = t?.practice;
    if (p == null || p.done) return;
    event(p);
    if (p.done) {
      showMessage(L10n.current.practiceDone(t!.practiceStep!.title));
      SoundService.instance.play(SfxEvent.weaponUnlock);
    }
  }

  /// The same for the lesson, whichever is on.
  void _practiseAny(void Function(SigilStreak p) event) {
    final run = lessonRun;
    if (run == null) return _practise(event);
    if (ghost != null) return;
    run.feed(event);
    _syncLesson();
  }

  /// OVERSTREAM's gear and FLOW as they stand, once a frame.
  void _tickPractice() {
    if (mode != GameMode.campaign && lessonRun == null) return;
    final c = vessel.caster;
    _practiseAny((p) => p.onFrame(gear: c.gear, flow: c.meter.flow));
  }

  /// Hooks of the player's caster outside the arena.
  void _hookCaster() {
    vessel.caster
      ..onReading = _onFieldReading
      ..onCast = _onSigilCast
      ..onGrazed = ((phase) => _practiseAny(
          (p) => p.onGraze(phase: phase, focus: vessel.caster.focus)))
      ..onMega = (() => _practiseAny((p) => p.onMega()))
      ..freeCast = _freeCast;
  }

  /// Into the lesson for [step] with the campaign's ship, borrowed: it comes
  /// back exactly as it went in.
  void enterLesson(CurriculumStep step) {
    final c = campaign;
    if (mode != GameMode.campaign || c == null) return;
    _lessonReturn = vessel.toSaveMap();
    _lessonNode = currentSectorIndex;
    lessonRun = CampaignLesson(step, firstEver: c.lessons.isEmpty);
    mode = GameMode.training;
    _beginLesson();
  }

  /// The lesson's empty field, whoever lent the ship.
  void _beginLesson() {
    gauntlet = null;
    lesson = null;
    kataRun = null;
    duelDrillRun = null;
    duel.reset();
    vessel.visible = true;
    vessel.resetVessel();
    vessel.resetPosition();
    loadSector(0);
    vessel.caster
      ..meter.reset()
      ..meter.infinite = true
      ..onReading = _onLessonReading;
    _threatIn = 1.0;
    _rows = 0;
    _syncLesson();
    state = GameState.playing;
    touchReset();
    _startSectorMusic();
    TelemetryProbe.lessonStart(this);
  }

  /// Out of the lesson. Passed, it is written into the campaign; left for
  /// the menu, it waits on the map.
  void leaveLesson() {
    final run = lessonRun;
    if (run == null) return;
    TelemetryProbe.lessonEnd(this, 'menu');
    lessonRun = null;
    ghost = null;
    _leaveMission();
    _hookCaster();
    vessel.caster
      ..meter.infinite = false
      ..meter.reset()
      ..countOnly = false;
    if (rush != null) {
      if (run.finished) {
        SigilMastery.instance.of(run.step.kind!).learned = true;
        SigilMastery.instance.save();
        _startRush();
      }
      return;
    }
    final back = _lessonReturn;
    if (back != null) vessel.loadFromSave(back);
    _lessonReturn = null;
    vessel.resetVessel();
    mode = GameMode.campaign;
    currentSectorIndex = _lessonNode;
    if (run.finished) {
      campaign?.lessons.add(run.step.id);
      final k = run.step.kind;
      if (k != null) {
        SigilMastery.instance.of(k).learned = true;
        SigilMastery.instance.save();
      }
    }
    MusicService.instance.setPaused(false);
    MusicService.instance.stop();
    state = GameState.comCenter;
  }

  /// The ghost draws while the lesson says watch.
  void _syncLesson() {
    final run = lessonRun;
    if (run == null) return;
    if (run.ghostPlays) {
      if (ghost != null) return;
      final sys = run.step.system;
      final demo = run.demo;
      var left = max(1, demo.length);
      ghost = (demo.isEmpty
          ? SystemGhost(sys!)
          : ArenaGhost(demo,
              mirrorEvery: 0,
              rest: demo.length > 1 ? 0.7 : 1.4,
              // ECHO replays the guns; every other sigil speaks for itself.
              fires: run.step.kind == SigilKind.echo))
        ..onDrawn = () {
          if (--left > 0) return;
          run.onDemo();
          _syncLesson();
        };
    } else if (ghost != null) {
      // What the ghost left behind is not the player's.
      ghost = null;
      vessel.caster
        ..reset()
        ..meter.reset();
    }
    vessel.caster.countOnly = false;
  }

  /// The overlay's press: the talk moves on.
  void confirmLesson() {
    final was = lessonRun?.phase;
    talk?.confirm();
    _syncLesson();
    if (was == CampaignLessonPhase.rules &&
        lessonRun?.phase == CampaignLessonPhase.live) {
      // The first try was flown for real; three in a row start clean. One
      // still in the air lands first: cut short, STRIKE would leave the ship
      // at the far end.
      final c = vessel.caster;
      if (c.run == null) c.reset();
      c.meter.reset();
    }
  }

  void _onLessonReading(SigilReading r) {
    if (ghost != null) return; // the ghost's own drawing
    lessonRun?.onReading(r);
    _syncLesson();
  }

  /// What the sigil is for comes at the player: a shot to hop from, a wall
  /// to sidestep.
  void _tickLesson(double dt) {
    final run = lessonRun;
    if (run == null) return;
    if (!run.threat) return;
    if (run.targets && activeFleets.any((f) => f.active)) return;
    _threatIn -= dt;
    if (_threatIn > 0) return;
    if (run.targets) {
      _threatIn = 1.0;
      _sendTargets();
      return;
    }
    final x = vessel.position.x + vessel.size.x / 2;
    final y = max(0.0, vessel.position.y - 460);
    switch (run.step.rule) {
      case PracticeRule.graze:
        // Down both sides, close enough to feel.
        _threatIn = 0.8;
        final side = vessel.grazeRadius * 0.75;
        for (final s in const [-1, 1]) {
          spawnEnemyProjectile(vessel.position.x + s * side, y, 1, 1, speed: 6);
        }
      case PracticeRule.through:
        // A deep wall: long enough to loop over some of it.
        _rows = (_rows + 1) % 24;
        _threatIn = _rows == 0 ? 1.8 : 0.08;
        for (var i = -1; i <= 1; i++) {
          spawnEnemyProjectile(
              vessel.position.x + i * 14, y, 1, 1, speed: 6);
        }
      default:
        _threatIn = 2.6;
        final wall = run.step.kind != SigilKind.hop;
        for (var i = wall ? -3 : 0; i <= (wall ? 3 : 0); i++) {
          spawnEnemyProjectile(x + i * 26, y, 1, 1, speed: 6);
        }
    }
  }

  int _rows = 0;

  /// Three unarmed enemies side by side, coming down on the ship: something
  /// for STRIKE to hit and RETREAT to back away from. They pay nothing.
  void _sendTargets() {
    const type = HostType.falcon1;
    final w = (AssetLibrary.instance
                .getSprite(Hostile.spriteNameFor(type))
                ?.srcSize
                .x ??
            40) *
        config.spriteScale;
    final mid = vessel.position.x
        .clamp(config.gameWidth * 0.2, config.gameWidth * 0.8);
    for (var i = -1; i <= 1; i++) {
      final x = mid + i * w * 1.4 - w / 2;
      final f = Fleet.create(
        id: 900 + i,
        enterTime: 0,
        caption: 'TARGET',
        hostType: type,
        count: 1,
        triggerSteps: 0,
        durationSec: 7,
        srcX: x,
        srcY: -w,
        dstX: x,
        dstY: config.gameHeight + w,
        hpOverride: 60,
        creditOverride: 0,
      )
        ..active = true
        ..started = true;
      activeFleets.add(f);
      world.add(f);
    }
  }

  // ── The first duel's door ──

  /// JAX and MIRA at the campaign's first duel (Prompts/40 §3.3): the world
  /// stands still while they say what the stick does now.
  CampaignLesson? duelTalk;

  /// Whoever is talking: the lesson, or the talk at the duel's door.
  CampaignLesson? get talk => lessonRun ?? duelTalk;

  void _offerDuelTalk() {
    final c = campaign;
    if (mode != GameMode.campaign ||
        c == null ||
        duelTalk != null ||
        duel.phase != DuelPhase.entrance ||
        !sigilsEnabled ||
        !sigilAccess.any ||
        c.lessons.contains(CampaignCurriculum.duel.id)) {
      return;
    }
    duelTalk = CampaignLesson(CampaignCurriculum.duel);
    vessel.fire = false;
    // The standing world would not refresh the overlays on its own.
    onOsdUpdate?.call();
  }

  /// Heard: the fight goes on.
  void endDuelTalk() {
    if (duelTalk == null) return;
    duelTalk = null;
    // The boss fight borrows the talk; the campaign still has its own.
    if (mode == GameMode.campaign) {
      campaign?.lessons.add(CampaignCurriculum.duel.id);
    }
    DuelDirector.markHintShown();
    touchReset();
  }

  // ── Training arena (Prompts/29 §3) ──

  final ArenaSettings arena = ArenaSettings();
  final ArenaStats arenaStats = ArenaStats();

  /// The endless ship as it was before the arena, put back on the way out.
  Map<String, dynamic>? _arenaReturn;

  /// Fired when the arena wants its panel (pause, or after leaving).
  VoidCallback? onArenaChanged;

  /// The View button asked for the grimoire; main.dart shows it.
  VoidCallback? onGrimoireRequested;
  bool grimoireOpen = false;

  void openGrimoire() {
    // Co-op would pause the other player too; the grimoire is a solo stop.
    if (state != GameState.playing || grimoireOpen || isCoop) return;
    grimoireOpen = true;
    togglePause();
    onGrimoireRequested?.call();
  }

  void closeGrimoire() {
    if (!grimoireOpen) return;
    grimoireOpen = false;
    suppressStartEdge();
    if (state == GameState.paused) togglePause();
  }

  /// A pad that plays itself in the arena (demo and video capture).
  static const bool sigilDemo = bool.fromEnvironment('SIGIL_DEMO');
  ArenaGhost? ghost;

  /// The drilled sigil's lesson (Prompts/29 §4), or null in free play.
  Lesson? lesson;

  /// The duel drill under way (Prompts/30 §9), or null.
  DuelDrill? duelDrillRun;
  bool _duelDrillPaid = false;
  final Vector2 _drillLast = Vector2.zero();

  /// A shot or a beam of [v]'s landed on the boss or a piece of it.
  void onBossHit(Vessel v) {
    final d = duelDrillRun;
    if (d == null || !identical(v, vessel)) return;
    d.onBossHit(
        aiming: duelStick.role == StickRole.aim,
        noseDown: vessel.frame.fx * duelDown.x + vessel.frame.fy * duelDown.y > 0.5);
  }

  /// The boss is within [deg] of the nose.
  bool _noseOnBoss(double deg) {
    final b = activeBoss?.hostCenter;
    if (b == null) return false;
    final dx = b.x - vessel.position.x, dy = b.y - vessel.position.y;
    final l = sqrt(dx * dx + dy * dy);
    if (l < 1) return true;
    final f = vessel.frame;
    return (dx * f.fx + dy * f.fy) / l >= cos(deg * pi / 180);
  }

  void _tickDuelDrill(double dt) {
    final d = duelDrillRun;
    if (d == null) return;
    final moved = vessel.position.distanceTo(_drillLast) > 0.5;
    _drillLast.setFrom(vessel.position);
    final role = duelStick.role;
    d.tick(dt,
        stance: role == StickRole.latch ||
            role == StickRole.draw ||
            role == StickRole.settle,
        moving: moved);
    if (d.done && !_duelDrillPaid) {
      _duelDrillPaid = true;
      showMessage(L10n.current.duelDrillDone);
      SoundService.instance.play(SfxEvent.weaponUnlock);
    }
  }

  /// The kata in progress (Prompts/29 §5.4), and how the last one went.
  KataRun? kataRun;
  String lastKataGrade = '';
  double _kataRestart = 0;

  /// Best grade per kata, kept across sessions.
  static const _kataKey = 'kata_best';
  final Map<String, String> kataBest = {};

  static const _gradeOrder = ['', 'D', 'C', 'B', 'A', 'S'];

  Future<void> _loadKataBest() async {
    final prefs = await SharedPreferences.getInstance();
    for (final e in prefs.getStringList(_kataKey) ?? const <String>[]) {
      final i = e.indexOf('=');
      if (i > 0) kataBest[e.substring(0, i)] = e.substring(i + 1);
    }
  }

  void _kataFinished(KataRun run) {
    lastKataGrade = run.grade;
    showMessage('${run.kata.id.toUpperCase()} ${run.grade}');
    final id = run.kata.id;
    if (_gradeOrder.indexOf(run.grade) > _gradeOrder.indexOf(kataBest[id] ?? '')) {
      kataBest[id] = run.grade;
      SharedPreferences.getInstance().then((p) => p.setStringList(
          _kataKey, [for (final e in kataBest.entries) '${e.key}=${e.value}']));
    }
    _kataRestart = 2.0;
  }

  /// World speed the arena runs at now: a filmed take's, the lesson's
  /// step, or the dial.
  double get arenaSpeed =>
      capture?.speed ??
      lessonRun?.worldSpeed ??
      lesson?.worldSpeed ??
      arena.speed;

  /// Filming a lesson for the tutorial videos (Prompts/29 §6.3).
  CaptureDirector? capture;

  /// Set up the drill's lesson and the ghost that goes with it.
  void _setupDrill() {
    if (capture != null) return; // the director drives the ghost
    final k = arena.kata;
    if (k == null) {
      kataRun = null;
    } else if (kataRun?.kata != k) {
      kataRun = KataRun(k, tempo: 1.0);
      lastKataGrade = '';
    }
    vessel.caster.onHullHitHook = kataRun == null ? null : () => kataRun?.onHullHit();
    final dd = arena.duelDrill;
    if (dd == null) {
      duelDrillRun = null;
    } else if (duelDrillRun?.kind != dd) {
      duelDrillRun = DuelDrill(dd);
      _duelDrillPaid = false;
    }
    final d = arena.drill;
    if (d == null) {
      lesson = null;
      ghost = sigilDemo ? ArenaGhost.catalogue() : null;
    } else {
      final m = SigilMastery.instance.of(d);
      if (lesson?.spec.kind != d) {
        lesson = Lesson(SigilCatalog.of(d), learned: m.learned);
      }
      _syncGhost();
    }
    vessel.caster.countOnly = lesson?.countOnly ?? false;
  }

  /// The ghost plays while the lesson says watch (and always in demo mode).
  void _syncGhost() {
    final l = lesson;
    if (l == null) return;
    if (l.ghostPlays || sigilDemo) {
      if (ghost?.sigils.singleOrNull?.kind != l.spec.kind) {
        ghost = ArenaGhost([l.spec])..onDrawn = _onGhostDrawn;
      }
    } else {
      ghost = null;
    }
  }

  void _onGhostDrawn() {
    lesson?.onDemo();
    _syncGhost();
    vessel.caster.countOnly = lesson?.countOnly ?? false;
  }

  /// Every gesture in the arena: the scoreboard, the lesson, the records.
  void _onArenaReading(SigilReading r) {
    if (ghost != null && !sigilDemo) return; // the ghost's own drawing
    arenaStats.onReading(r);
    if (r.cast) duelDrillRun?.onCast(towardBoss: _noseOnBoss(35));
    final kr = kataRun;
    if (kr != null && !kr.done) {
      kr.onReading(r);
      if (kr.done) _kataFinished(kr);
    }
    final l = lesson;
    if (l != null) {
      final was = l.phase;
      l.onReading(r);
      if (l.phase != was) {
        _syncGhost();
        vessel.caster.countOnly = l.countOnly;
        if (l.learned) {
          SigilMastery.instance.of(l.spec.kind).learned = true;
          SigilMastery.instance.save();
        }
      }
      final m = SigilMastery.instance.of(l.spec.kind);
      if (l.bestTempo > m.bestTempo) m.bestTempo = l.bestTempo;
    }
    if (r.spec != null) SigilMastery.instance.of(r.spec!.kind).record(r, field: false);
  }

  /// Every gesture in real play: what the mastery ranks count.
  void _onFieldReading(SigilReading r) {
    final s = r.spec;
    if (s == null && mode == GameMode.campaign) {
      campaignTracker?.practice?.onSlip();
    }
    if (s != null) SigilMastery.instance.of(s.kind).record(r, field: true);
    final h = SigilHints.instance.active;
    if (h == SigilHint.practice &&
        s != null &&
        (campaignTracker?.practice?.isTarget(s) ?? true)) {
      SigilHints.instance.dismiss();
    }
    if ((h == SigilHint.hop && s?.kind == SigilKind.hop) ||
        (h == SigilHint.loop && s?.kind == SigilKind.loop)) {
      SigilHints.instance.dismiss();
    }
  }

  double _streamHintT = 0;

  /// Real play only: offer each one-time hint when its moment comes
  /// (Prompts/29 §5b). Returns the world speed factor (the first one slows
  /// time so the player can read it).
  double _sigilHints(double realDt) {
    final hints = SigilHints.instance;
    if (mode == GameMode.training || !sigilsEnabled || state != GameState.playing) {
      return 1;
    }
    final c = vessel.caster;
    if (!c.enabled) return 1;
    var ahead = 0;
    for (final p in enemyProjectiles) {
      final dx = p.position.x - vessel.position.x;
      final dy = vessel.position.y - p.position.y;
      if (dx.abs() < 120 && dy > 0 && dy < 260) ahead++;
    }
    // The mission's own shape comes before the general nudges.
    final p = mode == GameMode.campaign ? campaignTracker?.practice : null;
    if (p != null &&
        !p.done &&
        !_nudged &&
        ahead > 0 &&
        p.rule == PracticeRule.shape &&
        hints.active == null) {
      _nudged = true;
      if (p.best == 0) hints.offerPractice(p.target!);
    }
    if (c.meter.charge >= config.chargeMax && (p == null || p.done)) {
      hints.offer(SigilHint.hop);
    }
    // Never a nudge toward something the campaign has not taught yet.
    if (ahead >= 8 && c.access.allows(SigilCatalog.of(SigilKind.loop))) {
      hints.offer(SigilHint.loop);
    }
    final full = vessel.fire && vessel.genValue >= vessel.genMax * 0.999;
    _streamHintT = full && c.gear == 1 ? _streamHintT + realDt : 0;
    if (_streamHintT > 1.5 && c.access.overstream) hints.offer(SigilHint.stream);
    if (hints.active == SigilHint.stream && c.gear > 1) hints.dismiss();
    final slow = hints.tick(realDt);
    // In co-op the world is shared: the hint shows, time does not slow.
    return isCoop ? 1 : slow;
  }

  /// Into the arena with the endless ship. Nothing it does is saved.
  void enterArena() {
    if (mode == GameMode.campaign) return;
    _arenaReturn = vessel.toSaveMap();
    mode = GameMode.training;
    arenaStats.reset();
    vessel.caster.onReading = _onArenaReading;
    state = GameState.playing;
    vessel.visible = true;
    vessel.resetVessel();
    vessel.resetPosition();
    vessel.caster.meter.reset();
    lesson = null;
    // The demo shows every sigil, so it must be able to pay for every one.
    if (sigilDemo) arena.infiniteCharge = true;
    _startArenaRound();
    _startSectorMusic();
    TelemetryProbe.sectorStart(this);
  }

  // ── The demo's boss fight (Prompts/44) ──

  /// The boss fight under way, or null.
  BossRush? rush;

  /// The last boss is down; [rush] has the time.
  VoidCallback? onRushDone;

  /// Into the boss fight in the lent ship; the endless one comes back with
  /// [leaveArena]. A pilot who never drew a sigil is shown one first.
  void enterRush(int bosses, RushShip ship) {
    if (mode == GameMode.campaign) return;
    _arenaReturn = vessel.toSaveMap();
    vessel
      ..loadFromSave(BossRush.shipSave(ship, vessel.pilotName))
      ..refreshSprite();
    mode = GameMode.training;
    gauntlet = null;
    rush = BossRush(bosses, ship);
    final hop = CampaignCurriculum.steps.first;
    if (SigilMastery.instance.of(hop.kind!).learned) return _startRush();
    _lessonNode = 0;
    lessonRun = CampaignLesson(hop, alone: true);
    _beginLesson();
  }

  void _startRush() {
    vessel.visible = true;
    vessel.resetPosition();
    // What the boss fight teaches nobody about must not linger.
    lesson = null;
    kataRun = null;
    duelDrillRun = null;
    vessel.caster
      ..meter.reset()
      ..meter.infinite = false
      ..countOnly = false;
    _startRushRound();
    // Once, before the first boss of all: what the stick does now.
    if (!DuelDirector.hintShown) {
      duelTalk = CampaignLesson(CampaignCurriculum.duel);
      vessel.fire = false;
    }
    state = GameState.playing;
    touchReset();
    _startSectorMusic();
    TelemetryProbe.sectorStart(this);
  }

  void _startRushRound({bool next = false}) {
    vessel.resetVessel();
    loadSector(0);
    duel.startArena(place: !next);
  }

  void _rushBossDown(BossRush r) {
    r.bossDown();
    if (r.done) {
      state = GameState.comCenter;
      onRushDone?.call();
      return;
    }
    _startRushRound(next: true);
  }

  /// Apply changed dials: a fresh boss, the ship patched up.
  void restartArenaRound() {
    if (mode != GameMode.training) return;
    vessel.resetVessel();
    vessel.resetPosition();
    _startArenaRound();
  }

  void _startArenaRound({bool next = false}) {
    if (arena.gauntlet && capture == null) {
      gauntlet ??= Gauntlet(startParts: arena.bossParts);
    } else {
      gauntlet = null;
    }
    loadSector(0);
    // The arena is always a duel (Prompts/30 §9): no doors, the boss comes
    // straight down.
    duel.startArena(place: !next);
    // TURN ROUND starts the ship high, with the boss coming in below it.
    if (!next && arena.duelDrill == DuelDrillKind.turn) {
      vessel.position.setFrom(duelToGame(0.5, 0.2));
    }
    vessel.caster.meter.infinite = arena.infiniteCharge;
    vessel.caster.grantCompanions(arena.companions);
    _setupDrill();
  }

  /// The boss beaten: the next one, straight away.
  void _arenaBossDown() {
    if (rush case final r?) return _rushBossDown(r);
    arenaStats.bossDown();
    gauntlet?.bossDown(vessel.caster.meter.flow);
    showMessage('${arenaStats.bosses}×');
    vessel.shield = vessel.shieldMax;
    _startArenaRound(next: true);
  }

  /// The ship would have died. The arena patches it up and counts it.
  bool arenaKnockout(Vessel v) {
    if (mode != GameMode.training) return false;
    arenaStats.knockouts++;
    if (gauntlet != null || (rush != null && lessonRun == null)) {
      // Not here: this runs inside a collision walk (enemy shots, rams,
      // beams), and the restart's loadSector empties the very lists being
      // walked — the shot loop then indexed an empty list and the frame loop
      // died, freezing the game. update() restarts once the walks are done.
      _gauntletKnockout = true;
      return true;
    }
    v.hp = v.hpMax;
    v.shield = v.shieldMax;
    v.dmgTaken = 4;
    if (lessonRun != null) return true;
    showMessage('K.O. ${arenaStats.knockouts}');
    return true;
  }

  /// Back to the endless ship, exactly as it went in.
  void leaveArena() {
    if (mode != GameMode.training) return;
    TelemetryProbe.sectorEnd(this, 'menu');
    _gauntletKnockout = false;
    final lent = rush != null;
    rush = null;
    duel.reset();
    _leaveMission();
    _hookCaster();
    vessel.caster.meter.infinite = false;
    vessel.caster.countOnly = false;
    ghost = null;
    lesson = null;
    SigilMastery.instance.save();
    final back = _arenaReturn;
    if (back != null) vessel.loadFromSave(back);
    if (lent) vessel.refreshSprite(); // the lent hull had its own look
    _arenaReturn = null;
    mode = GameMode.endless;
    MusicService.instance.setPaused(false);
    MusicService.instance.stop();
    state = GameState.comCenter;
  }

  Sector _arenaSector() {
    if (rush case final r?) return r.sector();
    final g = gauntlet;
    return g == null
        ? arena.sector(Campaign.poweredDps(vessel))
        : arena.sector(Campaign.poweredDps(vessel), parts: g.parts, hpMul: g.hpMul);
  }

  /// The endless boss run, when the dial is on.
  Gauntlet? gauntlet;

  /// A gauntlet knockout waiting for the end of the frame's collisions.
  bool _gauntletKnockout = false;
  int gauntletBest = 0;
  static const _gauntletKey = 'gauntlet_best';

  void _gauntletOver() {
    final g = gauntlet!;
    g.knockout();
    if (g.rating > gauntletBest) {
      gauntletBest = g.rating;
      SharedPreferences.getInstance().then((p) => p.setInt(_gauntletKey, gauntletBest));
    }
    showMessage('GAUNTLET ${g.rating}');
    gauntlet = Gauntlet(startParts: arena.bossParts);
    vessel.resetVessel();
    vessel.resetPosition();
    _startArenaRound();
  }

  /// Sector.complete is a one-way latch and the ComCenter only opens two
  /// seconds later, so without this the whole end-of-sector block ran on every
  /// frame of that window — ~120 times at 60fps, ~240 on a 120Hz display. That
  /// paid the sector bonus and queued advanceToNextSector once per frame, so
  /// finishing sector 1 landed the player at sector ~121 with ~120x the
  /// credits, and restarted the victory fanfare every 70ms. Reset in
  /// [loadSector], which is the only way a new sector begins.
  bool _sectorCompleteFired = false;

  /// Any hull HP lost during the current sector — the "untouchable"
  /// achievement checks this on sector completion. Set by Vessel.
  bool sectorHullDamage = false;
  double elapsed = 0;
  double _osdTimer = 0;

  // FPS counter support
  int frameCount = 0;

  int get hostileCount {
    int count = 0;
    for (final f in activeFleets) {
      count += f.hostiles.length;
    }
    return count;
  }

  /// True while any active fleet has a living boss-tier hostile (boss music).
  bool get bossActive {
    for (final f in activeFleets) {
      if (f.hasActiveBoss) return true;
    }
    return false;
  }

  /// The living phased boss, if one is on the field (drives the boss HP bar).
  Boss? get activeBoss {
    for (final f in activeFleets) {
      for (final h in f.hostiles) {
        if (h is Boss && !h.isDead) return h;
      }
    }
    return null;
  }

  /// That boss's pieces, dead ones included — the HP bar shows one pip each
  /// so the player can see what is still bolted on.
  List<BossPart> get activeBossParts => activeBoss?.parts ?? const [];

  /// Adaptive-music director — created in onLoad, ticked while playing.
  MusicDirector? musicDirector;

  int get projectileCount {
    int count = enemyProjectiles.length;
    for (final v in allVessels) {
      for (final d in v.allGuns) {
        count += d.projectiles.length;
      }
    }
    return count;
  }

  int get explosionCount => explosionRenderer.activeCount;

  // Callbacks for Flutter overlay UI
  VoidCallback? onOsdUpdate;
  VoidCallback? onGameOver;
  VoidCallback? onShowComCenter;
  VoidCallback? onSectorComplete;
  VoidCallback? onLoaded;

  /// Bot control for the headless RL environment (test/balance/). When set it
  /// replaces touch, keyboard and gamepad input for the local vessel: called
  /// once per playing frame, dx/dy in -1..1 like a stick, fire like the button.
  /// The bot flies the classic scheme: no sigils, no duel stick.
  ({double dx, double dy, bool fire}) Function()? botInput;
  VoidCallback? onPauseToggle;
  VoidCallback? onSkinRequested;
  bool skinSelectorOpen = false;

  @override
  Color backgroundColor() => const Color(0xFF000000);

  @override
  Future<void> onLoad() async {
    _applyViewportLayout();

    await AssetLibrary.instance.loadAll();
    await TutorMemory.instance.load();

    starfield = Starfield();
    world.add(starfield);

    parallaxBg = ParallaxBackground();
    parallaxBg.loadLayers();
    world.add(parallaxBg);

    // Batch renderers — draw entities via canvas.drawAtlas() instead of
    // individual sprite.render() calls. Order = visual layering.
    world.add(StructureBatchRenderer());
    world.add(HostileBatchRenderer());
    world.add(ProjectileBatchRenderer());
    world.add(ShardBatchRenderer());

    beamRenderer = BeamRenderer();
    world.add(beamRenderer);

    explosionRenderer = ExplosionRenderer();
    world.add(explosionRenderer);

    deathEffects = DeathEffectRenderer();
    world.add(deathEffects);

    vessel = Vessel();
    await vessel.init();
    world.add(vessel);
    world.add(MouseReticle());
    vessel.caster.onGrimoire = openGrimoire;
    _hookCaster();

    // Debug: screen/viewport info
    print('[LAYOUT] FlameGame.size: ${size.x} x ${size.y}');
    print('[LAYOUT] gameWidth: ${config.gameWidth}, gameHeight: ${config.gameHeight}');
    print('[LAYOUT] landscape: ${platform.isLandscape}');

    // Shader pipeline
    shaderPipeline = ShaderPipeline();
    final skinId = AssetLibrary.instance.skinId;
    final skinInfo = kSkins.firstWhere((s) => s.id == skinId,
        orElse: () => kSkins.first);
    shaderPipeline.configure(skinInfo.shaderConfig);
    camera.postProcess = shaderPipeline.build();

    // Start in comCenter state
    state = GameState.comCenter;
    vessel.visible = false;
    musicDirector = MusicDirector(this);

    // Re-point every live entity the instant a skin's atlas is swapped.
    // Registered last, because refreshSprites touches `vessel` and the
    // parallax, which only exist by this point.
    AssetLibrary.instance.onSkinAssetsChanged = refreshSprites;

    isLoaded = true;
    PadOrientation.onTurn = onPadTurn;
    PadOrientation.holds = holdsPadTurn;
    onLoaded?.call();
  }

  /// (Re)compute the aspect-dependent play-field height + camera viewport from
  /// the current [size].
  ///
  /// On iOS cold start the very first layout pass can report a 0×0 game size.
  /// Deriving `gameHeight = gameWidth * size.y / size.x` from it yields NaN
  /// (0/0), which corrupts the viewport and the vessel spawn — `resetPosition`
  /// then places the ship at (300, NaN), collapsing its transform to (0,0) so it
  /// renders in the top-left corner, off-screen. Android reports a valid size
  /// immediately, hence iOS-only. We only overwrite `gameHeight` when the size
  /// is valid; [onGameResize] re-runs this once a real size arrives.
  ///
  /// [keepField] turns the camera only: a sector in flight was laid out for
  /// the field it started with.
  void _applyViewportLayout({bool keepField = false}) {
    // The widget's size. FlameGame.size is the viewport's virtual size once
    // the first fixed viewport is set, so reading it here kept the first
    // window's aspect through every later resize.
    final size = canvasSize;
    final valid = size.x > 0 && size.y > 0 && !keepField;
    // A phone's field is the same either way up, and it is often measured
    // before the window has finished turning: go by the long side.
    final mobileHeight =
        config.gameWidth * max(size.x, size.y) / min(size.x, size.y);
    if (platform.isLandscape) {
      // Desktop landscape: game height scales with screen WIDTH (fills after -90° rotation)
      if (valid) {
        config.gameHeight = platform.isMobile
            ? mobileHeight
            : config.gameWidth * (size.x / size.y);
      }

      camera.viewport = FixedResolutionViewport(
        resolution: Vector2(config.gameHeight, config.gameWidth), // landscape dims
      );
      camera.viewfinder.anchor = Anchor.center;
      camera.viewfinder.zoom = 1;
      camera.viewfinder.position =
          Vector2(config.gameWidth / 2, config.gameHeight / 2);
      // Game UP → screen LEFT: the ship flies right to left.
      camera.viewfinder.angle = platform.landscapeCameraAngle;
    } else {
      // Mobile portrait: width=600, height scaled to device aspect ratio
      if (valid) {
        config.gameHeight = platform.isMobile
            ? mobileHeight
            : config.gameWidth * (size.y / size.x);
        if (config.gameHeight < config.gameWidth) {
          config.gameHeight = config.gameWidth;
        }
      }

      camera.viewport = FixedResolutionViewport(
        resolution: Vector2(config.gameWidth, config.gameHeight),
      );
      camera.viewfinder.angle = 0;
      if (config.immersiveCameraEnabled) {
        // Immersive experiment: zoom in so only ~immersiveVisibleFraction of the
        // play field is visible; the field stays gameWidth wide (VB6 parity), the
        // camera pans within it (see _updateImmersiveCamera). Centre anchor makes
        // the follow math symmetric.
        camera.viewfinder.anchor = Anchor.center;
        camera.viewfinder.zoom = 1.0 / config.immersiveVisibleFraction;
        camera.viewfinder.position =
            Vector2(config.gameWidth / 2, config.gameHeight / 2);
      } else {
        camera.viewfinder.anchor = Anchor.topLeft;
        camera.viewfinder.position = Vector2.zero();
      }
    }

    // Both branches above replace the viewport object outright, which discards
    // whatever was attached to the old one — so anything living in the viewport
    // has to be re-attached here rather than once in onLoad. On iOS the cold
    // start always lands here a second time (see the 0x0 guard), which is how
    // the edge markers silently disappeared.
    camera.viewport.add(OffscreenEnemyMarkers());
    camera.viewport.add(SigilHud());
    camera.viewport.add(DuelHud());
  }

  /// Sigils exist on this machine with this pad scheme — the arena is offered.
  bool get sigilsAvailable =>
      platform.fullControls && PadSettings.scheme == PadScheme.sigil;

  /// Right-stick combat is on (Prompts/28): full controls, the sigil scheme, and
  /// this machine runs the game — solo or co-op host. The host's sigils
  /// travel to the client as looks only (SigilSnap); a client draws none.
  bool get sigilsEnabled =>
      platform.fullControls &&
      PadSettings.scheme == PadScheme.sigil &&
      coopRole != CoopRole.client;

  // ── Boss duel (Prompts/30) ──

  /// The doors into a duel and the phase it is in.
  late final DuelDirector duel = DuelDirector(this);

  /// The one gate of the duel: a game with full controls that nobody else is watching over
  /// the network. A co-op client may be a phone held upright or an older
  /// build, and the snapshot carries no heading, so co-op keeps the flight's
  /// boss. Both pad schemes and the keyboard duel.
  bool get duelEnabled =>
      platform.fullControls && coopRole != CoopRole.client && !isCoop;

  final DuelStick duelStick = DuelStick();

  /// The frame the sigil pad reads strokes in, frozen when a stance opens.
  ShipFrame _stanceFrame = ShipFrame.flight;

  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    // Re-apply the aspect-dependent layout once a real size arrives — covers the
    // iOS cold-start case where onLoad computed the play field from a 0×0 size
    // (see _applyViewportLayout). Never mid-play, to avoid snapping the live
    // camera/vessel; the idle vessel is re-homed so the next startGame spawns it
    // correctly.
    if (!isLoaded) return;
    if (size.x <= 0 || size.y <= 0) return;
    if (state == GameState.playing || state == GameState.paused) return;
    _applyViewportLayout();
    if (!vessel.visible) vessel.resetPosition();
  }

  bool _padLost = false;

  /// A duel is laid out for landscape: when the controller goes mid-duel the
  /// game pauses once and turns only after the duel. The finger flies until
  /// then.
  bool holdsPadTurn() {
    final flying = state == GameState.playing || state == GameState.paused;
    if (!duel.active || !flying) return false;
    if (!_padLost && state == GameState.playing) togglePause();
    _padLost = true;
    return true;
  }

  /// A controller came or went on a phone: turn the camera with the screen.
  /// A flight stops in the pause menu, where the hands can settle.
  void onPadTurn() {
    if (!isLoaded) return;
    if (state == GameState.playing) togglePause();
    final inFlight = state == GameState.paused;
    _applyViewportLayout(keepField: inFlight);
    if (!inFlight && !vessel.visible) vessel.resetPosition();
  }

  /// Re-fetch sprites on all entities after a skin change.
  void refreshSprites() {
    vessel.refreshSprite();
    vessel2?.refreshSprite();
    // Covers a skin change made from the main menu, before any sector loaded.
    requestZoneBackgrounds(currentSectorIndex);
    parallaxBg.setLevel(levelForIndex(currentSectorIndex));
    parallaxBg.loadLayers();

    // Refresh all live entities
    for (final f in activeFleets) {
      for (final h in f.hostiles) {
        h.refreshSprite();
      }
    }
    for (final s in activeStructures) {
      s.refreshSprite();
    }
    for (final v in allVessels) {
      for (final d in v.allGuns) {
        for (final p in d.projectiles) {
          p.refreshSprite();
        }
      }
    }
    for (final p in enemyProjectiles) {
      p.refreshSprite();
    }
    // Pickups are fetched once at spawn and were never on this list, so any
    // still falling kept a Sprite whose image loadSkin had just disposed.
    // Drawing that throws, the world render catch swallows it, and the game
    // ran on as a black screen with a live HUD until the pickup scrolled off
    // — which is why a pause/resume seemed to "fix" it. Reported on the iPad
    // after a switch to the default skin from the pause menu.
    for (final c in activeCollectables) {
      c.refreshSprite();
    }
    // Shards snapshot the dying entity's Sprite (image + source rect) at spawn
    // and cannot be re-pointed at the new atlas, so drop them. A skin switch
    // is already a full stall; nobody misses a second of debris.
    shardPool.clearAll();
    _clearFinales();

    // Reconfigure shaders for new skin
    final skinId = AssetLibrary.instance.skinId;
    final skinInfo = kSkins.firstWhere((s) => s.id == skinId,
        orElse: () => kSkins.first);
    shaderPipeline.configure(skinInfo.shaderConfig);
  }

  void startGame() {
    state = GameState.playing;
    touchReset();
    vessel.visible = true;
    vessel.resetPosition();
    if (vessel2 != null) {
      // Re-clone P1 stats onto P2 before each sector
      _cloneVesselStats(vessel, vessel2!);
      vessel2!.visible = true;
      vessel2!.resetPosition();
      // Offset P2 slightly to the right of P1
      vessel2!.position.x += 60;
    }
    // Notify client that game is starting
    if (coopRole == CoopRole.host && coopHost != null && coopHost!.hasClient) {
      coopHost!.sendEvent(EventType.gameStart);
    }
    loadSector(currentSectorIndex);
    announceSector();
    _startSectorMusic();
    // After loadSector, which resets the node's counters.
    campaignTracker?.onLaunch(vessel);
    _startPractice();
    AchievementService.instance
        .onMissionStarted(AssetLibrary.instance.skinId, isCoop: isCoop);
    TelemetryProbe.sectorStart(this);
  }

  /// Kick off the heroic intro + reset the adaptive-music director for a sector.
  void _startSectorMusic() {
    musicDirector?.reset();
    MusicService.instance.startSector();
  }

  void loadSector(int index) {
    _sectorCompleteFired = false;
    // A new sector begins in flight; the arena turns itself back into a duel.
    if (mode != GameMode.training) duel.reset();
    // Clean up previous sector
    _clearActiveObjects();
    currentSector?.removeFromParent();

    currentSector = switch (mode) {
      GameMode.campaign => Campaign.buildNode(index, this),
      GameMode.training => lessonRun != null
          ? Sector(caption: 'LESSON', level: 1, sectorBonus: 0)
          : _arenaSector(),
      GameMode.endless => Sector.create(index, this),
    };
    if (currentSector != null) {
      world.add(currentSector!);
    }
    currentSectorIndex = index;
    // Difficulty level, not sector index — several sectors can share a level.
    // lvlNum feeds the max-level weapon payout (sectorLevel * 125000 in
    // Device), so paying it out per index would inflate the economy.
    final level = currentSector?.level ?? levelForIndex(index);
    vessel.lvlNum = level;
    if (vessel2 != null) vessel2!.lvlNum = level;
    requestZoneBackgrounds(index);
    parallaxBg.setLevel(level);
    sectorHullDamage = false;
    elapsed = 0;
    if (lessonRun == null) {
      campaignTracker?.beginNode(index, credits: vessel.credit);
    }
  }

  /// Fire-and-forget background zone swap. Deliberately not awaited: loadSector
  /// is synchronous and must stay that way, and ParallaxBackground keeps
  /// rendering the previous zone until the new images decode. The ComCenter
  /// sits between sectors, so in practice the load always finishes unseen.
  /// Takes a sector index and resolves the art zone here, so every caller can
  /// keep passing the index it already has.
  void requestZoneBackgrounds(int sectorIndex) {
    unawaited(AssetLibrary.instance.loadZoneBackgrounds(zoneForIndex(sectorIndex)));
  }

  void _clearActiveObjects() {
    enemyTimeScale = 1.0;
    _timewarpLeft = 0;
    for (final f in [...activeFleets]) {
      // Remove hostiles first — they're world children, not fleet children
      for (final h in [...f.hostiles]) {
        h.removeFromParent();
      }
      f.hostiles.clear();
      f.removeFromParent();
    }
    activeFleets.clear();
    for (final s in [...activeStructures]) {
      s.removeFromParent();
    }
    activeStructures.clear();
    for (final c in [...activeCollectables]) {
      c.removeFromParent();
    }
    activeCollectables.clear();
    explosionRenderer.clearAll();
    deathEffects.clearAll();
    shardPool.clearAll();
    _clearFinales();
    for (final p in [...enemyProjectiles]) {
      p.removeFromParent();
    }
    enemyProjectiles.clear();
    // Clear player projectiles (world children via devices)
    for (final v in allVessels) {
      v.caster.reset();
      for (final d in v.allGuns) {
        for (final p in [...d.projectiles]) {
          p.removeFromParent();
        }
        d.clearProjectiles();
      }
    }
  }

  /// One throwing component aborts the whole world render: update() keeps
  /// running (HUD counters tick) while the canvas stays black — reported once
  /// on Android after a death redeploy, unreproducible from code reading.
  /// Catching here keeps the next frame trying instead of freezing black, and
  /// the throttled print reaches adb logcat in release builds, so if it ever
  /// happens again the stack finally names the culprit.
  double _lastRenderErrorLog = 0;

  @override
  void render(Canvas canvas) {
    try {
      super.render(canvas);
    } catch (e, st) {
      if (elapsed - _lastRenderErrorLog > 5.0 || _lastRenderErrorLog == 0) {
        _lastRenderErrorLog = elapsed == 0 ? 0.001 : elapsed;
        // ignore: avoid_print
        print('[RENDER] world render threw: $e\n$st');
      }
    }
  }

  late final FrameCapture? _capture =
      FrameCapture.enabled ? FrameCapture(this) : null;

  @override
  void update(double dt) {
    frameCount++;
    touchTick(dt);
    final film = _capture;
    if (film != null && FrameCapture.fixedStep) {
      if (film.busy) return;
      if (!film.done) dt = film.every;
    }
    film?.tick(dt);
    // Filming runs off the wall clock: one fixed step per frame on disk.
    final cap = capture;
    if (cap != null) {
      if (cap.busy || cap.finished) return;
      dt = CaptureDirector.step;
    }
    // The pad is polled on the wall clock; the arena's world runs at its own.
    _pollPad(dt);
    var inputDt = dt;
    final hintSlow = _sigilHints(dt);
    if (hintSlow != 1) {
      dt *= hintSlow;
      inputDt = dt;
    }
    // A boss's death slows everything, the ship included.
    final slow = bulletTime.step(dt);
    if (slow != 1) {
      dt *= slow;
      inputDt = dt;
    }
    if (mode == GameMode.training) {
      final s = arenaSpeed;
      dt *= s;
      // A standing world still reads the stick, at the wall clock.
      inputDt = s > 0 ? dt : inputDt;
      if (state == GameState.playing) {
        arenaStats.tick(dt);
        if (lessonRun == null && duelTalk == null) rush?.tick(dt);
        kataRun?.tick(dt);
        _tickDuelDrill(dt);
        _tickLesson(dt);
        if (_kataRestart > 0) {
          _kataRestart -= dt;
          if (_kataRestart <= 0 && arena.kata != null) {
            kataRun = KataRun(arena.kata!);
          }
        }
      }
    }
    // Client mode: apply snapshots, then call super.update for component mounting/rendering
    if (coopRole == CoopRole.client) {
      final snap = coopClient?.latestSnapshot;
      if (snap != null) {
        try {
          applySnapshot(snap);
        } catch (_) {}
        coopClient!.latestSnapshot = null;
      }
      _processClientInput(inputDt);
      super.update(dt);
      shardPool.update(dt);
      _updateWorldShift(dt);
      return;
    }

    // Desktop keyboard + gamepad input (handles pause toggle even when paused)
    final bot = botInput;
    if (bot == null) {
      _processDesktopInput(inputDt);
    } else if (state == GameState.playing) {
      _processBotInput(bot(), inputDt);
    }

    // Only the `playing` state runs the full simulation. paused, comCenter AND
    // gameOver keep just the visual backdrop alive — previously gameOver was
    // missing here, so after death enemies kept spawning and firing (audible
    // SFX "as if the game continued") and the loop ran forever, flooding the
    // audio sink with AudioTrack write failures even in the background.
    if (state != GameState.playing) {
      starfield.update(dt);
      parallaxBg.update(dt);
      return;
    }

    if (mode != GameMode.training) tutor.tick(dt);

    // The duel's doors run on the step's clock; the close-up stops the world.
    if (duelTalk == null) duel.update(dt);
    _offerDuelTalk();
    if (duel.frozen || duelTalk != null) dt = 0;

    if (_timewarpLeft > 0) {
      _timewarpLeft -= dt;
      if (_timewarpLeft <= 0) enemyTimeScale = 1.0;
    }
    super.update(dt);
    elapsed += dt;
    if (mode != GameMode.training) AchievementService.instance.addPlayTime(dt);
    shardPool.update(dt);
    _updateWorldShift(dt);

    // Update beam renderer with vessel data
    beamRenderer.vessel = vessel;
    beamRenderer.vessel2 = vessel2;
    beamRenderer.activeFleets = activeFleets;
    beamRenderer.worldShiftX = worldShiftX;

    // Periodic OSD refresh (~4Hz)
    _osdTimer += dt;
    if (_osdTimer >= 0.25) {
      _osdTimer = 0;
      onOsdUpdate?.call();
    }

    // Update enemy projectiles — collision with vessel
    _updateEnemyProjectiles();

    // Collectable pickup — manual AABB (replaces Flame CollisionCallbacks)
    _checkCollectablePickup();

    // Feed damage flash into shader pipeline (after projectile collision)
    double maxFlash = 0;
    for (final v in allVessels) {
      if (v.dmgTaken > 0) {
        final flash = v.dmgTaken / 4.0; // 4 = max dmgTaken frames
        if (flash > maxFlash) maxFlash = flash;
      }
    }
    shaderPipeline.setDamageFlash(maxFlash);

    // Adaptive music: re-evaluate intensity and advance tier crossfades.
    musicDirector?.update(dt);
    MusicService.instance.update(dt);

    // Immersive experiment: pan the zoomed-in camera to follow the vessel.
    _updateImmersiveCamera(dt);

    if (_gauntletKnockout) {
      _gauntletKnockout = false;
      if (mode == GameMode.training && gauntlet != null) _gauntletOver();
      if (mode == GameMode.training && rush != null) {
        // The same boss again; the clock runs on.
        rush!.knockouts++;
        showMessage('K.O. ${rush!.knockouts}');
        _startRushRound();
      }
    }

    // Check sector completion — once per sector, see _sectorCompleteFired.
    if (currentSector != null &&
        currentSector!.isComplete &&
        !_sectorCompleteFired) {
      _sectorCompleteFired = true;
      if (mode != GameMode.training) tutor.roundEnd();
      _onSectorComplete();
    }

    // Host mode: send snapshot to client after each frame
    if (coopRole == CoopRole.host && coopHost != null && coopHost!.hasClient) {
      try {
        coopHost!.sendSnapshot(extractSnapshot());
      } catch (_) {}
    }

    capture?.afterStep();
  }

  /// Immersive experiment (Feature 1): dead-zone camera follow.
  ///
  /// The play field stays [config.gameWidth]×[config.gameHeight] (VB6 parity);
  /// the zoomed-in viewfinder pans within it so the visible window never leaves
  /// the field (background always covers, no empty edges). Motion is primarily
  /// horizontal — the vertical dead zone is larger so it only nudges the ship
  /// back into frame near the top/bottom. Portrait only; landscape unchanged.
  void _updateImmersiveCamera(double dt) {
    if (!config.immersiveCameraEnabled || platform.isLandscape) return;

    final zoom = camera.viewfinder.zoom;
    final halfW = (config.gameWidth / zoom) / 2;
    final halfH = (config.gameHeight / zoom) / 2;
    final cam = camera.viewfinder.position;

    // Dead zone: only chase the vessel once it strays beyond a central box.
    final dzx = config.immersiveDeadZoneX * halfW;
    double targetX = cam.x;
    final dxOff = vessel.position.x - cam.x;
    if (dxOff > dzx) {
      targetX = vessel.position.x - dzx;
    } else if (dxOff < -dzx) {
      targetX = vessel.position.x + dzx;
    }

    final dzy = config.immersiveDeadZoneY * halfH;
    double targetY = cam.y;
    final dyOff = vessel.position.y - cam.y;
    if (dyOff > dzy) {
      targetY = vessel.position.y - dzy;
    } else if (dyOff < -dzy) {
      targetY = vessel.position.y + dzy;
    }

    // Clamp the window inside the field.
    targetX = targetX.clamp(halfW, config.gameWidth - halfW);
    targetY = targetY.clamp(halfH, config.gameHeight - halfH);

    // Smooth ease toward the target. NOTE: viewfinder.position's getter returns
    // a *copy* (`-transform.offset`), so mutating it in place is a no-op — we
    // must assign a fresh Vector2 to invoke the setter.
    final t = min(1.0, config.immersiveCameraLerp * dt);
    camera.viewfinder.position = Vector2(
      cam.x + (targetX - cam.x) * t,
      cam.y + (targetY - cam.y) * t,
    );
  }

  void _onSectorComplete() {
    if (mode == GameMode.training) return _arenaBossDown();
    TelemetryProbe.sectorEnd(this, 'completed');
    SoundService.instance.play(SfxEvent.sectorComplete);
    MusicService.instance.stop(); // duck soundtrack for the victory fanfare + ComCenter

    if (mode == GameMode.campaign) {
      final node = kCampaignNodes[currentSectorIndex];
      final result = campaignTracker!.evaluate(
        node: node,
        vessel: vessel,
        hullDamage: sectorHullDamage,
        elapsed: elapsed,
      );
      lastNodeResult = result;
      lastNodeUnlock = null;
      lastNodeGift = null;
      lastNodeReward = ModReward.nothing;
      if (result.requiredMet) {
        lastNodeUnlock = Campaign.applyBossUnlock(node, vessel);
        lastNodeGift = Campaign.applyBossGift(node, vessel,
            firstWin: !(campaign?.isCompleted(currentSectorIndex) ?? false));
        final c = campaign;
        final finishes = c != null &&
            {...c.completed, currentSectorIndex}.length >= Campaign.nodeCount;
        lastNodeReward = ModRewards.campaignNode(
          state: ModsState.instance,
          node: node,
          result: result,
          campaignFinished: finishes,
          challengeId: challenge.id,
          fitted: vessel.fittedMods,
        );
        if (!lastNodeReward.isEmpty) ModsState.instance.save();
        // The first successful clear pays the sector bonus; a replay for stars
        // earns only what it shoots down, or the bonus would be farmable. A
        // run that reached the end without its required tasks pays nothing —
        // it did not clear the node. Endless achievements and the depth board
        // stay out of the campaign entirely.
        if (!(campaign?.isCompleted(currentSectorIndex) ?? false)) {
          vessel.credit += currentSector!.sectorBonus;
        }
      }
      onSectorComplete?.call();
      return;
    }

    AchievementService.instance.onSectorCompleted(
      // Level of the sector the player advances to — with three parts per
      // level, finishing Inner Zone II must not claim "reached sector 3".
      // Under the old one-sector-per-level table this equals the old
      // completedSector + 1, so pre-v2.4 progress semantics are unchanged.
      Sector.levelForIndex(currentSectorIndex + 1),
      tookHullDamage: sectorHullDamage,
    );
    vessel.credit += currentSector!.sectorBonus;
    if (vessel2 != null) vessel2!.credit += currentSector!.sectorBonus;
    if (coopRole != CoopRole.client) {
      _announceReward(ModRewards.endlessDepth(
          state: ModsState.instance,
          cleared: currentSectorIndex + 1,
          fitted: vessel.fittedMods));
    }

    // Revive dead vessels for ComCenter
    if (isCoop) {
      if (!vessel.visible || vessel.hp <= 0) {
        vessel.visible = true;
        vessel.hp = 1; // Barely alive — player should heal in shop
      }
      if (vessel2 != null && (!vessel2!.visible || vessel2!.hp <= 0)) {
        vessel2!.visible = true;
        vessel2!.hp = 1;
      }
    }

    if (coopRole == CoopRole.host && coopHost != null) {
      coopHost!.sendEvent(EventType.sectorComplete);
    }

    onSectorComplete?.call();
  }

  void advanceToNextSector() {
    currentSectorIndex++;
    loadSector(currentSectorIndex);
  }

  /// Easter-egg sector jump from the ComCenter. Rebuilds the target sector so
  /// the next "start mission" plays it. Indices beyond the defined sectors
  /// generate random sectors (handled by Sector.create).
  /// A run straight to a boss's doors (`DUEL_PREVIEW`, Prompts/30): the
  /// sector keeps its first waves and the boss comes six seconds in, so a
  /// film shows the field emptying, the close-up and the turn.
  void previewBoss() {
    final s = currentSector;
    if (s == null) return;
    final boss = s.fleets.where((f) => f.bossSpec != null).firstOrNull;
    if (boss == null) return;
    s.fleets.removeWhere((f) => f.bossSpec == null && f.enterTime > 3);
    boss.enterTime = 6;
    if (sigilDemo) {
      ghost = ArenaGhost([
        for (final k in const [
          SigilKind.strike,
          SigilKind.sidestep,
          SigilKind.loop,
          SigilKind.volley,
          SigilKind.retreat,
        ])
          SigilCatalog.of(k),
      ], rest: 2.2, lead: 1.5);
    }
  }

  void jumpToSector(int index) {
    if (index < 0) return;
    if (mode == GameMode.campaign && index >= Campaign.nodeCount) return;
    final d = demo;
    if (d != null &&
        index >= (mode == GameMode.campaign ? d.missions : d.sectors)) {
      return;
    }
    loadSector(index);
  }

  /// Persist the player's between-sector progress (credits, weapons, stats,
  /// pilot name, current sector). Fire-and-forget from the ComCenter.
  ///
  /// Dispatches on [mode] first: the ComCenter and main.dart call this from
  /// a dozen places, and every one of them would otherwise write the campaign
  /// vessel over the endless run's save.
  Future<void> saveProgress() async {
    if (coopRole == CoopRole.client) return; // client mirrors host, never owns state
    if (mode == GameMode.training) return; // the arena borrows; it never writes
    if (mode == GameMode.campaign) return _saveCampaignProgress();
    final m = vessel.toSaveMap();
    await SaveService.saveGameState(
      pilotName: m['pilotName'] as String,
      credit: m['credit'] as int,
      score: m['score'] as int,
      hp: m['hp'] as int,
      hpMax: m['hpMax'] as int,
      shield: (m['shield'] as num).toDouble(),
      shieldMax: (m['shieldMax'] as num).toDouble(),
      genMax: (m['genMax'] as num).toDouble(),
      genPower: (m['genPower'] as num).toDouble(),
      level: currentSectorIndex,
      nextWeaponLevel: m['nextWeaponLevel'] as int,
      weapons: List<Map<String, dynamic>>.from(m['weapons'] as List),
      hangar: List<Map<String, dynamic>>.from(m['hangar'] as List),
    );
  }

  /// Restore saved progress at startup. Returns true if a saved game was loaded.
  Future<bool> loadProgress() async {
    // Awaited once at startup; from here on Challenge.selected is a plain
    // static read on the hot path.
    await Challenge.init();
    await PadSettings.init();
    await DuelDirector.load();
    await SigilMastery.instance.load();
    await SigilHints.instance.load();
    await _loadKataBest();
    gauntletBest =
        (await SharedPreferences.getInstance()).getInt(_gauntletKey) ?? 0;
    // Before any ship loads: a ship's racks take their mods out of the vault.
    await ModsState.instance.load();
    final state = await SaveService.loadGameState();
    if (state == null) return false;
    vessel.loadFromSave(state);
    final rawIndex = (state['level'] as num?)?.toInt() ?? 0;
    final version = (state['saveVersion'] as num?)?.toInt() ?? 1;
    // v1 saves predate the 18-part table: 'level' held one-sector-per-level
    // indices, so an old run resumes at the first part of its level.
    currentSectorIndex =
        version >= SaveService.saveVersion ? rawIndex : Sector.migrateLegacyIndex(rawIndex);
    // onLoad's loadLayers() ran before the save was read, so a run resumed deep
    // in the game would otherwise come back with zone 0's art. Awaiting is free
    // here — loadProgress is already awaited during startup.
    await AssetLibrary.instance
        .loadZoneBackgrounds(Sector.zoneForIndex(currentSectorIndex));
    parallaxBg.setLevel(Sector.levelForIndex(currentSectorIndex));
    return true;
  }

  /// Roguelike death: rewind to the first sector while keeping everything the
  /// pilot earned — weapons, credits, cumulative score, upgraded stats and the
  /// codename. Contrast [resetForNewGame], which wipes the vessel back to a
  /// stock Bubble Gun and is only for starting over from nothing.
  void restartRun() {
    _clearActiveObjects();
    currentSector?.removeFromParent();
    currentSector = null;
    currentSectorIndex = 0;
    requestZoneBackgrounds(0);
    parallaxBg.setLevel(1);
    vessel.resetVessel();
    vessel.resetPosition();
    elapsed = 0;
  }

  /// Reset all game state for a fresh new game.
  void resetForNewGame() {
    _clearActiveObjects();
    currentSector?.removeFromParent();
    currentSector = null;
    currentSectorIndex = 0;
    requestZoneBackgrounds(0);
    parallaxBg.setLevel(1);
    vessel.newGame();
    elapsed = 0;
  }

  // ── Campaign ──

  Future<void> _saveCampaignProgress() async {
    final c = campaign;
    if (c == null) return;
    c.vessel = vessel.toSaveMap();
    await SaveService.saveCampaignState(c.toJson());
  }

  /// Switch to the campaign: its own vessel and progress, restored from the
  /// campaign save or started from a stock ship. The endless vessel state is
  /// simply replaced — it lives in its own save and returns via
  /// [enterEndless].
  Future<void> enterCampaign() async {
    _leaveMission();
    mode = GameMode.campaign;
    campaignTracker = CampaignTracker();
    lastNodeResult = null;
    final saved = await SaveService.loadCampaignState();
    if (saved == null) {
      // newGame() also rolls a fresh codename; the pilot is the same person.
      final name = vessel.pilotName;
      vessel.newGame(returnMods: false);
      vessel.pilotName = name;
      // The menu's current pick becomes this campaign's challenge for good.
      campaign = CampaignState(
          vessel: vessel.toSaveMap(), challenge: Challenge.selected);
    } else {
      campaign = CampaignState.fromJson(saved);
      vessel.loadFromSave(campaign!.vessel);
    }
    currentSectorIndex = campaign!.currentNode;
    requestZoneBackgrounds(currentSectorIndex);
    parallaxBg.setLevel(levelForIndex(currentSectorIndex));
    state = GameState.comCenter;
  }

  /// The campaign from mission 1 with a stock ship. The fitted mods go back to
  /// the vault, which is the pilot's; the endless run is not touched. The
  /// lessons start over too, so the sigils are handed out again.
  Future<void> restartCampaign() async {
    if (mode != GameMode.campaign) return;
    _leaveMission();
    final name = vessel.pilotName;
    vessel.newGame();
    vessel.pilotName = name;
    unawaited(ModsState.instance.save());
    campaign = CampaignState(
        vessel: vessel.toSaveMap(), challenge: Challenge.selected);
    lastNodeResult = null;
    currentSectorIndex = 0;
    requestZoneBackgrounds(0);
    parallaxBg.setLevel(levelForIndex(0));
    await _saveCampaignProgress();
  }

  /// Back to the endless run. Returns whether a saved run was restored; with
  /// nothing restored the caller starts from stock via [resetForNewGame].
  Future<bool> enterEndless() async {
    _leaveMission();
    mode = GameMode.endless;
    campaign = null;
    campaignTracker = null;
    lastNodeResult = null;
    return loadProgress();
  }

  /// Build a campaign node and open the shop in front of it; the ComCenter's
  /// START then resumes into the already-built sector.
  void launchCampaignNode(int index) {
    currentSectorIndex = index;
    loadSector(index);
    vessel.resetPosition();
    openComCenter();
  }

  /// Campaign death: the same node again, through the shop, keeping what the
  /// attempt earned. No rewind — that is the endless loop's rule.
  void retryNode() {
    _leaveMission();
    loadSector(currentSectorIndex);
    vessel.resetVessel();
    vessel.resetPosition();
    state = GameState.comCenter;
  }

  /// Close out a finished node: a cleared one is recorded and opens the next,
  /// a failed one leaves the campaign where it was. Either way the field is
  /// cleared, because the result card takes the screen from here.
  void finishCampaignNode(NodeResult result) {
    if (result.requiredMet) {
      campaign?.markCompleted(currentSectorIndex,
          starsEarned: result.starsEarned);
    }
    _leaveMission();
    state = GameState.comCenter;
  }

  /// Leave whatever is on the field, for the main menu or a mode switch.
  /// Progress since the last save is dropped, exactly as a death drops it.
  void abandonMission() {
    TelemetryProbe.sectorEnd(this, 'menu');
    _leaveMission();
    vessel.resetVessel();
    MusicService.instance.setPaused(false);
    MusicService.instance.stop();
    state = GameState.comCenter;
  }

  void _leaveMission() {
    duelTalk = null;
    _clearActiveObjects();
    currentSector?.removeFromParent();
    currentSector = null;
    elapsed = 0;
  }

  void openComCenter() {
    state = GameState.comCenter;
    onShowComCenter?.call();
  }

  void resumeFromComCenter() {
    // Re-clone P1 stats onto P2 before each sector (host upgraded in ComCenter)
    if (vessel2 != null && coopRole == CoopRole.host) {
      _cloneVesselStats(vessel, vessel2!);
      vessel2!.visible = true;
      vessel2!.resetPosition();
      vessel2!.position.x += 60;
    }
    currentSector?.refitBoss();
    state = GameState.playing;
    touchReset();
    // Notify client that game is starting
    if (coopRole == CoopRole.host && coopHost != null && coopHost!.hasClient) {
      coopHost!.sendEvent(EventType.gameStart);
    }
    announceSector();
    _startSectorMusic();
    // The shop has just closed, so this is the loadout the node is flown with
    // — what every loadout task is graded against.
    campaignTracker?.onLaunch(vessel);
    _startPractice();
    TelemetryProbe.sectorStart(this);
  }

  void togglePause() {
    if (state == GameState.playing) {
      state = GameState.paused;
      MusicService.instance.setPaused(true);
      if (coopRole == CoopRole.host && coopHost != null) {
        coopHost!.sendEvent(EventType.paused);
      }
    } else if (state == GameState.paused) {
      state = GameState.playing;
      MusicService.instance.setPaused(false);
      if (coopRole == CoopRole.host && coopHost != null) {
        coopHost!.sendEvent(EventType.resumed);
      }
    }
    onPauseToggle?.call();
  }

  void triggerGameOver() {
    TelemetryProbe.sectorEnd(this, 'death');
    deathTip = mode == GameMode.training ? null : tutor.deathTip();
    SoundService.instance.play(SfxEvent.gameOver);
    MusicService.instance.stop();
    state = GameState.gameOver;
    onGameOver?.call();
  }

  /// In co-op: game over only when both vessels are dead
  void checkCoopGameOver() {
    final p1Dead = !vessel.visible || vessel.hp <= 0;
    final p2Dead = vessel2 == null || !vessel2!.visible || vessel2!.hp <= 0;
    if (p1Dead && p2Dead) {
      triggerGameOver();
    }
  }

  /// Returns X position of nearest visible vessel to a point (for structure targeting)
  double nearestVesselX(double x, double y) {
    if (vessel2 == null || !vessel2!.visible) return vessel.position.x;
    if (!vessel.visible) return vessel2!.position.x;
    final d1 = (vessel.position.x - x).abs() + (vessel.position.y - y).abs();
    final d2 = (vessel2!.position.x - x).abs() + (vessel2!.position.y - y).abs();
    return d1 <= d2 ? vessel.position.x : vessel2!.position.x;
  }

  @override
  bool get touchAlternate => vessel.alternateActive;

  /// Two fingers fly the second weapon set, one the first (plan 34). The
  /// message names the front gun and the DPS that flies now.
  @override
  void touchSetAlternate(bool on, {required bool announce}) {
    if (!vessel.setAlternate(on) || !announce) return;
    final front = vessel.getDevice(WeaponSlot.frontGun);
    final dps = fmtNum(Campaign.poweredDps(vessel));
    showMessage('${front?.displayName.toUpperCase() ?? ''}  DPS $dps');
  }

  /// The touch flies the ship while playing — but not a desktop duel's (a
  /// co-op client's still flies). A phone that lost its controller mid-duel
  /// has only the finger.
  @override
  bool get touchFlies =>
      state == GameState.playing &&
      (coopRole == CoopRole.client ||
          !(platform.isMobile ? duel.inputLocked : duel.controls));

  /// The second set: solo and host only — a co-op client sends position and
  /// fire, nothing else — and never in a duel.
  @override
  bool get touchSwaps =>
      touchFlies && coopRole != CoopRole.client && !duel.controls;

  /// On desktop the mouse is not a finger (Prompts/36 §3.3).
  @override
  bool get touchIgnoresMouse => platform.isDesktop;

  @override
  bool get touchMouseHeld => mouseInput.buttons != 0;

  @override
  void touchSteer(Vector2 delta) {
    // Divide by camera zoom so a finger drag still moves the vessel 1:1 on screen
    // when the immersive camera is zoomed in (zoom is 1.0 otherwise → no-op).
    // In landscape the field's width spans the screen's height and the
    // camera is turned, so the drag turns with it.
    final landscape = platform.isLandscape;
    final scale = config.gameWidth /
        (landscape ? size.y : size.x) /
        camera.viewfinder.zoom;
    final (dx, dy) = platform.screenToGame(delta.x, delta.y);

    if (coopRole == CoopRole.client) {
      // Client: compute target and send to host
      _clientTargetX += dx * scale;
      _clientTargetY += dy * scale;
      // Clamp to screen
      _clientTargetX = _clientTargetX.clamp(0, config.gameWidth);
      _clientTargetY = _clientTargetY.clamp(0, config.gameHeight);
      coopClient?.sendInput(_clientTargetX, _clientTargetY, _clientFire);
    } else {
      vessel.adjustPosition(
        vessel.position.x + dx * scale,
        vessel.position.y + dy * scale,
      );
    }
  }

  @override
  void touchToggleFire() {
    if (coopRole == CoopRole.client) {
      _clientFire = !_clientFire;
      coopClient?.sendInput(_clientTargetX, _clientTargetY, _clientFire);
    } else {
      vessel.fire = !vessel.fire;
    }
  }

  @override
  void touchSetFire(bool on) {
    if (coopRole == CoopRole.client) {
      _clientFire = on;
      if (!on) coopClient?.sendInput(_clientTargetX, _clientTargetY, false);
    } else {
      vessel.fire = on;
    }
  }

  /// A co-op client on desktop flies with the keys, the stick or the mouse
  /// (Prompts/36 §3.6): they move the same target the touch moves and send
  /// it the same way. Position and fire only, as ever.
  void _processClientInput(double dt) {
    if (!platform.padCapable) return;
    final gp = gamepadInput.primary;
    var dx = GamepadInput.deadzone(gp.leftStickX);
    var dy = GamepadInput.deadzone(gp.leftStickY);
    final padMoves = dx != 0 || dy != 0;
    if (!padMoves) {
      dx = keyboardInput.dx;
      dy = keyboardInput.dy;
    }
    _readMouse(dt, keysMove: !padMoves && (dx != 0 || dy != 0), padMoves: padMoves);
    _updateMouseLook();
    if (state != GameState.playing) {
      _clientHeld = false;
      return;
    }
    var tx = _clientTargetX, ty = _clientTargetY;
    if (dx != 0 || dy != 0) {
      final (gx, gy) = platform.screenToGame(dx, dy);
      tx += gx * _kbSpeed * dt;
      ty += gy * _kbSpeed * dt;
    } else if (_mouseSteers) {
      final t = _mouseWorld;
      if (t != null) {
        (tx, ty) = followStep(tx, ty, t.x, t.y, config.mouseFollowSpeed * dt,
            SteerFreedom.full);
      }
    }
    tx = tx.clamp(0, config.gameWidth);
    ty = ty.clamp(0, config.gameHeight);
    // A held trigger fires while held; letting go hands the fire back to
    // whatever the touch had it at.
    final held = gp.fire || keyboardInput.fire || _mouseFire;
    var fire = _clientFire;
    if (held) {
      fire = true;
    } else if (_clientHeld) {
      fire = false;
    }
    _clientHeld = held;
    if (tx == _clientTargetX && ty == _clientTargetY && fire == _clientFire) return;
    _clientTargetX = tx;
    _clientTargetY = ty;
    _clientFire = fire;
    coopClient?.sendInput(_clientTargetX, _clientTargetY, _clientFire);
  }

  bool _clientHeld = false;

  // Client touch target position (for sending to host)
  double _clientTargetX = config.gameWidth / 2;
  double _clientTargetY = config.gameHeight * 0.75;
  bool _clientFire = false;

  // ── The mouse (Prompts/36 §3.3; in a duel Prompts/30 §6.6) ──

  /// The mouse flies the ship: it moved last, not the keys or the stick.
  bool _mouseSteers = false;
  double _mouseTravel = 0;
  double _mouseAge = 99;

  /// The second set held from the keyboard or the mouse (classic scheme).
  bool _kbmAlternate = false;

  /// The pad flew the ship last frame — its release hands the fire back.
  bool _padFlew = false;

  /// Where the ship is flying under the mouse, while it has not caught up.
  Vector2? mouseReticle;

  /// The cursor in world space.
  Vector2? get _mouseWorld {
    final p = mouseInput.position;
    return p == null ? null : camera.globalToLocal(p);
  }

  bool get _mouseFire => mouseInput.action(InputAction.fire);

  /// Once a frame, before anything reads the mouse: who flies the ship.
  void _readMouse(double dt, {required bool keysMove, required bool padMoves}) {
    final moved = mouseInput.takeMoved();
    mouseInput.takeWheel(); // the wheel's OVERSTREAM is a later phase
    _mouseAge = moved > 0 ? 0 : _mouseAge + dt;
    if (keysMove || padMoves) {
      _mouseSteers = false;
      _mouseTravel = 0;
    } else if (!_mouseSteers) {
      _mouseTravel += moved;
      if (_mouseTravel >= config.mouseTakeover) _mouseSteers = true;
    }
  }

  /// Fly toward the cursor, at most [config.mouseFollowSpeed].
  void _followMouse(double dt, SteerFreedom freedom, {double mult = 1.0}) {
    final t = _mouseWorld;
    if (t == null) return;
    final step = config.mouseFollowSpeed * vessel.agility * mult * dt;
    final (nx, ny) = followStep(
        vessel.position.x, vessel.position.y, t.x, t.y, step, freedom);
    vessel.adjustPosition(nx, ny);
  }

  static SteerFreedom _freedom(SigilControl c) => switch (c) {
        SigilControl.none => SteerFreedom.none,
        SigilControl.verticalOnly => SteerFreedom.verticalOnly,
        SigilControl.full => SteerFreedom.full,
      };

  /// The reticle, and the system cursor: hidden in flight, a crosshair in a
  /// duel (the mouse aims there), the usual arrow everywhere else.
  void _updateMouseLook() {
    final t = _mouseWorld;
    final flying = state == GameState.playing && !duel.controls;
    mouseReticle = flying &&
            _mouseSteers &&
            t != null &&
            coopRole != CoopRole.client &&
            t.distanceTo(vessel.position) > config.mouseReticleGap
        ? t
        : null;
    final MouseCursor want = state != GameState.playing
        ? MouseCursor.defer
        : (duel.controls ? SystemMouseCursors.precise : SystemMouseCursors.none);
    if (mouseCursor != want) mouseCursor = want;
  }

  /// The classic scheme's second weapon set, held on a key or the right
  /// button (Prompts/36 §3.1). Solo and host only, never in a duel — the
  /// same gate as two fingers ([touchSwaps]).
  void _holdAlternate(bool held) {
    final want = held && touchSwaps;
    if (want == _kbmAlternate) return;
    _kbmAlternate = want;
    touchSetAlternate(want, announce: true);
  }

  // ── Keyboard input (desktop) ──────────────────────────────

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    keyboardInput.handleKeyEvent(event);
    return KeyEventResult.handled;
  }

  /// Desktop movement speed (game units per second).
  static const double _kbSpeed = 300.0;

  bool _prevPauseKey = false;
  bool _prevSkinGp = false;

  /// Call after ComCenter's Start button triggers game launch so TyrianGame
  /// doesn't also interpret that same press as "open skin selector".
  void suppressStartEdge() => _prevSkinGp = true;

  /// Apply screen-space input to vessel (handles landscape inverse rotation).
  void _applyMovement(Vessel v, double screenDx, double screenDy, double speed, double dt) {
    speed *= v.agility;
    final (gx, gy) = platform.screenToGame(screenDx, screenDy);
    v.adjustPosition(
      v.position.x + gx * speed * dt,
      v.position.y + gy * speed * dt,
    );
  }

  /// Poll the gamepad (~60Hz to avoid MethodChannel overhead).
  void _pollPad(double realDt) {
    if (!platform.padCapable) return;
    _gamepadPollTimer += realDt;
    if (_gamepadPollTimer >= 1 / 60) {
      _gamepadPollTimer = 0;
      gamepadInput.poll(); // fire-and-forget async
    }
  }

  /// Process keyboard + gamepad input — called at the start of update().
  void _processDesktopInput(double dt) {
    // Phones and tablets too: a Backbone or Bluetooth pad flies the ship
    // there exactly as on desktop. They have no mouse to read, and the
    // touch's fire is left alone unless a pad or key just let go.
    if (!platform.padCapable) return;

    final gpNow = gamepadInput.primary;
    _readMouse(dt,
        keysMove: keyboardInput.dx != 0 || keyboardInput.dy != 0,
        padMoves: GamepadInput.deadzone(gpNow.leftStickX) != 0 ||
            GamepadInput.deadzone(gpNow.leftStickY) != 0);

    // ── Keyboard pause (Escape) ──
    final pauseKb = keyboardInput.pause;
    if (pauseKb && !_prevPauseKey && !skinSelectorOpen) {
      if (state == GameState.playing || state == GameState.paused) togglePause();
    }
    _prevPauseKey = pauseKb;

    // ── Gamepad pause (Start/Option) ──
    // Plain pause toggle; the pause menu overlay in main.dart offers Skins,
    // mute and Quit from there. Previously Start force-opened the skin
    // selector, so a pad had no way to simply pause (Steam plan, Fix 6).
    final skinGp = gamepadInput.primary.pause; // Start = Option on PS, Menu on Xbox
    if (skinGp && !_prevSkinGp && !skinSelectorOpen) {
      if (state == GameState.playing || state == GameState.paused) togglePause();
    }
    _prevSkinGp = skinGp;

    if (state != GameState.playing) {
      _kbmAlternate = false;
      _updateMouseLook();
      return;
    }

    _processFlightInput(dt);
    _tickPractice();
    _updateMouseLook();
  }

  void _processFlightInput(double dt) {
    // ── Gamepad P1 (takes priority over keyboard) ──
    final gp = gamepadInput.primary;
    if (duelTalk != null) {
      vessel.fire = false;
      return;
    }
    final sigils = sigilsEnabled;
    final access = sigilAccess;
    vessel.caster
      ..access = access
      ..enabled = sigils && access.any;

    // ── Boss duel (Prompts/30 §6) ──
    if (duel.inputLocked) {
      vessel.fire = false;
      _skipCutIn(gp);
      return;
    }
    _prevSkip = true;
    if (duel.controls) {
      _processDuelInput(gp, dt, sigils);
      return;
    }
    vessel.caster.padFrame = ShipFrame.flight;

    final gpDx = GamepadInput.deadzone(gp.leftStickX);
    final gpDy = GamepadInput.deadzone(gp.leftStickY);
    final gpActive = gpDx != 0 || gpDy != 0 || gp.fire;

    _holdAlternate(!sigils &&
        (keyboardInput.action(InputAction.alternate) ||
            mouseInput.action(InputAction.alternate)));

    if (sigils) {
      _processSigilPad(gp, dt);
    } else if (gpActive) {
      _applyMovement(vessel, gpDx, gpDy, _kbSpeed, dt);
      vessel.fire = gp.fire;
      vessel.fireRateMult = gp.fireRate;
      _padFlew = true;
    } else {
      vessel.fireRateMult = 1.0;
      // ── Keyboard, else the mouse ──
      final kbDx = keyboardInput.dx;
      final kbDy = keyboardInput.dy;
      if (kbDx != 0 || kbDy != 0) {
        _applyMovement(vessel, kbDx, kbDy, _kbSpeed, dt);
      } else if (_mouseSteers) {
        _followMouse(dt, SteerFreedom.full);
      }
      _setFire(keyboardInput.fire || _mouseFire);
    }

    // ── Gamepad P2 (local co-op) ──
    if (vessel2 != null && vessel2!.visible && gamepadInput.controllers.length > 1) {
      final gp2 = gamepadInput.secondary;
      final gp2Dx = GamepadInput.deadzone(gp2.leftStickX);
      final gp2Dy = GamepadInput.deadzone(gp2.leftStickY);
      _applyMovement(vessel2!, gp2Dx, gp2Dy, _kbSpeed, dt);
      vessel2!.fire = gp2.fire;
      vessel2!.fireRateMult = gp2.fireRate;
    }
  }

  /// [botInput]'s frame: the classic pad path without the pad. A duel's
  /// locked close-up or a talk still holds the trigger, as for a player.
  void _processBotInput(({double dx, double dy, bool fire}) a, double dt) {
    vessel.caster.enabled = false;
    if (duelTalk != null || duel.inputLocked) {
      vessel.fire = false;
      return;
    }
    _applyMovement(vessel, a.dx.clamp(-1.0, 1.0), a.dy.clamp(-1.0, 1.0),
        _kbSpeed, dt);
    vessel.fire = a.fire;
    vessel.fireRateMult = 1.0;
  }

  /// On a phone the finger owns the fire: the pad and the keys write it only
  /// while they hold it, and on the frame they let go.
  void _setFire(bool held) {
    if (!platform.isMobile || held || _padFlew) {
      vessel.fire = held;
    }
    _padFlew = held;
  }

  final KeyboardSigils _keySigils = KeyboardSigils();

  bool _prevSkip = true;

  /// Any fresh press during the boss close-up skips it.
  void _skipCutIn(GamepadState gp) {
    final now = gp.buttonA ||
        gp.buttonB ||
        gp.buttonX ||
        gp.buttonY ||
        gp.rightTrigger > 0.5 ||
        keyboardInput.anyKey;
    if (now && !_prevSkip) duel.skip();
    _prevSkip = now;
  }

  /// The pad and the keyboard in a duel (Prompts/30 §6): the left stick or
  /// WASD flies, the right stick or the arrows aim, and with the sigil
  /// scheme anything held turns the right stick into the sigil pad.
  void _processDuelInput(GamepadState gp, double dt, bool sigils) {
    final caster = vessel.caster;
    final kb = keyboardInput;
    // The demo ghost may fly a real duel too (DUEL_PREVIEW + SIGIL_DEMO).
    final g = mode == GameMode.training || sigilDemo ? ghost : null;
    if (g != null) {
      g
        ..duel = true
        ..binding = PadSettings.duelBinding
        ..aimAt = _ghostAim
        ..strokeFrame = (() => caster.padFrame);
    }
    final f = g != null
        ? g.frame(dt)
        : (gamepadInput.isConnected
            ? PadFrame.read(gp, southpaw: PadSettings.southpaw)
            : PadFrame.idle);
    final running = caster.run != null && caster.control == SigilControl.none;

    double? aimX, aimY;
    var aimFire = false;
    if (sigils) {
      duelStick
        ..binding = PadSettings.duelBinding
        ..aimFires = PadSettings.duelAimFires;
      final both = f.merge(_keySigils.frame(kb));
      // RT's depth only while it is pressed: an idle frame (no pad, the
      // ghost at rest) carries the digital default of 1.
      final out = duelStick.step(f.drawX, f.drawY,
          rt: f.fire ? f.fireRate : 0,
          lt: f.stream,
          arms: both.arms,
          wing: both.wing);
      if (out.stanceOpened) {
        // The nose holds where it is; strokes read in its frame from here.
        vessel.targetHeading = vessel.heading;
        _stanceFrame = _snapped(vessel.heading);
      } else if (out.role == StickRole.draw && !caster.recognizer.drawing) {
        // A sigil turns the nose to the boss while it flies. With the stance
        // still held, the next stroke starts from where the nose is now, or
        // it would be read in one frame and flown in another.
        _stanceFrame = _snapped(vessel.heading);
      }
      final pf = _padFrame(out.role);
      caster.padFrame = pf;
      final (gx, gy) = platform.screenToGame(f.drawX, f.drawY);
      final (sx, sy) = out.feed ? pf.toShip(gx, gy) : (0.0, 0.0);
      caster.input(both, sx, sy, dt);
      final typed = _keySigils.update(kb, dt, frame: pf);
      if (typed != null) caster.inputDots(typed.$1, typed.$2, typed.$3);
      aimX = out.aimX;
      aimY = out.aimY;
      aimFire = out.aimFire;
    } else {
      // The classic pad: the right stick aims and fires, nothing draws.
      final m = f.drawX * f.drawX + f.drawY * f.drawY;
      if (m > config.duelAimDeadzone * config.duelAimDeadzone) {
        final l = m <= 0 ? 1.0 : _sqrt(m);
        aimX = f.drawX / l;
        aimY = f.drawY / l;
        aimFire = PadSettings.duelAimFires && l > config.duelAimFireZone;
      }
    }

    // The arrows aim too, eight ways; the nose holds when they let go.
    final ax = kb.arrowX, ay = kb.arrowY;
    if (aimX == null && (ax != 0 || ay != 0)) {
      final l = _sqrt(ax * ax + ay * ay);
      aimX = ax / l;
      aimY = ay / l;
      aimFire = aimFire || PadSettings.duelAimFires;
    }
    // And the mouse, while it is being moved: the nose follows the cursor.
    final m = _mouseWorld;
    if (aimX == null && m != null && (_mouseAge < 2.0 || _mouseFire)) {
      final (sx, sy) = platform.gameToScreen(
          m.x - vessel.position.x, m.y - vessel.position.y);
      final l = _sqrt(sx * sx + sy * sy);
      if (l > 12) {
        aimX = sx / l;
        aimY = sy / l;
      }
    }

    if (running) {
      // A sigil flies the ship: the nose follows the boss, slowly.
      final t = activeBoss?.hostCenter;
      if (t != null) {
        final want = ShipFrame.headingOf(
            t.x - vessel.position.x, t.y - vessel.position.y);
        vessel.targetHeading = ShipFrame.turn(
            vessel.heading, want, config.duelRunTrackRate * dt);
      }
      aimFire = false;
    } else if (aimX != null) {
      final (wx, wy) = platform.screenToGame(aimX, aimY!);
      vessel.targetHeading = ShipFrame.headingOf(wx, wy);
    }

    // Moving: the left stick, else WASD (the arrows aim here).
    final padMoves = f.moveX != 0 || f.moveY != 0;
    final mx = padMoves ? f.moveX : kb.wasdX;
    final my = padMoves ? f.moveY : kb.wasdY;
    final speed = _kbSpeed * (caster.focus ? config.focusSpeed : 1.0);
    switch (caster.control) {
      case SigilControl.none:
        break;
      case SigilControl.verticalOnly:
        // Along the nose only.
        final fr = vessel.frame;
        final (gx, gy) = platform.screenToGame(mx, my);
        final along = (gx * fr.fx + gy * fr.fy) * speed * vessel.agility * dt;
        vessel.adjustPosition(vessel.position.x + fr.fx * along,
            vessel.position.y + fr.fy * along);
      case SigilControl.full:
        if (mx != 0 || my != 0) _applyMovement(vessel, mx, my, speed, dt);
    }

    final trigger = sigils ? f.fire : gp.fire;
    _setFire(trigger || aimFire || kb.fire || _mouseFire);
    vessel.fireRateMult = trigger ? (sigils ? f.fireRate : gp.fireRate) : 1.0;
  }

  static double _sqrt(double v) => v <= 0 ? 0 : sqrt(v);

  /// The arena ghost aims at the boss, as a thumb would: screen space.
  (double, double)? _ghostAim() {
    final b = activeBoss?.hostCenter;
    if (b == null) return null;
    final (sx, sy) = platform.gameToScreen(
        b.x - vessel.position.x, b.y - vessel.position.y);
    final l = _sqrt(sx * sx + sy * sy);
    return l < 1 ? null : (sx / l, sy / l);
  }

  /// The stance frame, snapped to [config.duelPadSnap] when that is on.
  ShipFrame _snapped(double heading) {
    const s = config.duelPadSnap;
    if (s <= 0) return ShipFrame(heading);
    return ShipFrame((heading / s).round() * s);
  }

  /// The frame the stick is read in this frame (Prompts/30 §6.4).
  ShipFrame _padFrame(StickRole role) {
    if (PadSettings.duelPadFrame == DuelPadFrame.screenUp) {
      return ShipFrame(uprightAngle);
    }
    return switch (role) {
      StickRole.latch || StickRole.draw || StickRole.settle => _stanceFrame,
      // Aiming, the pad turns with the nose, so "forward" is seen in advance;
      // MEGA BLAST aims where the stick points now.
      StickRole.aim || StickRole.mega => vessel.frame,
    };
  }

  /// The pad in the sigil scheme (Prompts/28 §3): the left stick or the
  /// keyboard flies, as far as a running sigil leaves the stick free; the
  /// right stick draws; RT fires with its analog cadence.
  void _processSigilPad(GamepadState gp, double dt) {
    final g = mode == GameMode.training ? ghost : null;
    g?.duel = false;
    final f = g != null
        ? g.frame(dt)
        : (gamepadInput.isConnected
            ? PadFrame.read(gp, southpaw: PadSettings.southpaw)
            : PadFrame.idle);
    final caster = vessel.caster;
    final typed = _keySigils.update(keyboardInput, dt);
    final both = f.merge(_keySigils.frame(keyboardInput));
    final (sx, sy) = platform.screenToGame(both.drawX, both.drawY);
    caster.input(both, sx, sy, dt);
    if (typed != null) caster.inputDots(typed.$1, typed.$2, typed.$3);

    final padMoves = f.moveX != 0 || f.moveY != 0;
    final mx = padMoves ? f.moveX : keyboardInput.dx;
    final my = padMoves ? f.moveY : keyboardInput.dy;
    final focusMult = caster.focus ? config.focusSpeed : 1.0;
    final speed = _kbSpeed * focusMult;
    if (!padMoves && mx == 0 && my == 0 && _mouseSteers) {
      _followMouse(dt, _freedom(caster.control), mult: focusMult);
    } else {
      switch (caster.control) {
        case SigilControl.none:
          break;
        case SigilControl.verticalOnly:
          final (_, gy) = platform.screenToGame(mx, my);
          vessel.adjustPosition(vessel.position.x,
              vessel.position.y + gy * speed * vessel.agility * dt);
        case SigilControl.full:
          if (mx != 0 || my != 0) _applyMovement(vessel, mx, my, speed, dt);
      }
    }
    _setFire(f.fire || keyboardInput.fire || _mouseFire);
    vessel.fireRateMult = f.fire ? f.fireRate : 1.0;
  }

  /// Messages shown in the last moment, so a new one lines up under them
  /// instead of on top (a pickup right after the sector title, say).
  final List<FloatText> _messages = [];
  final Map<FloatText, int> _messageRowOf = {};

  /// A message stays in its row until it is gone, and rows run down the
  /// screen: on a turned (landscape) camera game +Y is screen right, which
  /// laid the rows side by side into one long, unreadable line.
  void showMessage(String msg, {double fontSize = 18, double duration = 2.0}) {
    _messages.removeWhere((m) {
      final gone = m.isRemoved || m.age >= m.duration;
      if (gone) _messageRowOf.remove(m);
      return gone;
    });
    final taken = _messageRowOf.values.toSet();
    var row = 0;
    while (taken.contains(row)) {
      row++;
    }
    if (row >= _messageRows) {
      // Every row is in use: the oldest message makes room.
      final oldest = _messages.removeAt(0);
      row = _messageRowOf.remove(oldest)!;
      oldest.removeFromParent();
    }
    final (dx, dy) = platform.screenToGame(0, row * _messageRowHeight);
    final text = FloatText(
      text: msg,
      color: const Color(0xFF00FFFF),
      palette: KidPalette.sky,
      fontSize: fontSize,
      duration: duration,
      position: Vector2(config.gameWidth / 2 + dx,
          config.gameHeight * 0.3 + dy),
    );
    _messages.add(text);
    _messageRowOf[text] = row;
    world.add(text);
  }

  /// The messages still on screen, oldest first.
  @visibleForTesting
  List<FloatText> get messageTexts => List.unmodifiable(_messages);

  /// The texts of the messages still on screen, oldest first.
  @visibleForTesting
  List<String> get recentMessages => [
        for (final m in _messages)
          if (!m.isRemoved) m.text,
      ];

  static const _messageRows = 4;

  /// A bubble line of the default 18 px stands about 30 px tall.
  static const double _messageRowHeight = 34;

  /// The perimeter's name and its level, as a new round begins — then the
  /// tutor: the round's goal and whatever lesson is due.
  void announceSector() {
    if (mode == GameMode.training) return;
    final s = currentSector;
    if (s == null) return;
    showMessage(s.caption.toUpperCase(), duration: 3);
    showMessage(L10n.current.nodeLevel(s.level), fontSize: 14, duration: 3);
    if (coopRole != CoopRole.client) tutor.roundStart();
  }

  /// The texts that teach the game as it is played.
  late final Tutor tutor = Tutor(this);

  /// The tip under the game over title, set as the ship goes down.
  String? deathTip;

  bool _projectileHitsVessel(Projectile p, Vessel v) {
    // 70 % of the ship (fairness), and a square in a duel.
    final (vhx, vhy) = v.hitHalf();
    return v.visible &&
        p.position.x < v.position.x + vhx &&
        p.position.x + p.size.x > v.position.x - vhx &&
        p.position.y < v.position.y + vhy &&
        p.position.y + p.size.y > v.position.y - vhy;
  }

  void _updateEnemyProjectiles() {
    for (int i = enemyProjectiles.length - 1; i >= 0; i--) {
      final p = enemyProjectiles[i];
      if (!p.active) {
        enemyProjectiles.removeAt(i);
        continue;
      }
      // Off-screen check; a duel's shots leave by any side.
      if (p.position.y > config.gameHeight + 50 ||
          p.position.y < -50 ||
          (p.centred &&
              (p.position.x < -50 || p.position.x > config.gameWidth + 50))) {
        p.removeFromParent();
        enemyProjectiles.removeAt(i);
        continue;
      }
      // Companions that shield the ship take the shot first.
      bool hit = _companionAbsorbs(p);
      // AABB collision with all vessels
      for (final v in allVessels) {
        if (hit) break;
        if (_projectileHitsVessel(p, v)) {
          // A sigil's phase: the shot flies on under the ship, and pays.
          if (v.caster.untouchable) {
            // Its own flag: on the way in it has already counted as a graze.
            if (!p.phased) {
              p.phased = p.grazed = true;
              v.caster.onGraze(phase: true);
            }
            continue;
          }
          if (!v.tryReflect(p)) {
            TelemetryService.instance.noteHit('shot');
            v.takeDamage(p.damage.toInt());
          }
          hit = true;
          break;
        }
        if (!p.grazed && v.caster.enabled && v.visible && _grazes(p, v)) {
          p.grazed = true;
          v.caster.onGraze(phase: false);
        }
      }
      if (hit) {
        p.removeFromParent();
        enemyProjectiles.removeAt(i);
      }
    }
  }

  /// A miss close enough to count as a graze (Prompts/28 §6.1).
  bool _grazes(Projectile p, Vessel v) {
    final dx = p.position.x + p.size.x / 2 - v.position.x;
    final dy = p.position.y + p.size.y / 2 - v.position.y;
    final r = v.grazeRadius;
    return dx * dx + dy * dy <= r * r;
  }

  bool _companionAbsorbs(Projectile p) {
    for (final v in allVessels) {
      for (final c in v.caster.companions) {
        if (!c.absorbs || c.gone) continue;
        final hx = c.size.x * 0.6, hy = c.size.y * 0.6;
        if (p.position.x < c.position.x + hx &&
            p.position.x + p.size.x > c.position.x - hx &&
            p.position.y < c.position.y + hy &&
            p.position.y + p.size.y > c.position.y - hy) {
          c.takeHit();
          return true;
        }
      }
    }
    return false;
  }

  void _checkCollectablePickup() {
    for (int i = activeCollectables.length - 1; i >= 0; i--) {
      final c = activeCollectables[i];
      for (final v in allVessels) {
        if (!v.visible) continue;
        // Simple AABB overlap
        if (c.position.x < v.position.x + v.size.x / 2 &&
            c.position.x + c.size.x > v.position.x - v.size.x / 2 &&
            c.position.y < v.position.y + v.size.y / 2 &&
            c.position.y + c.size.y > v.position.y - v.size.y / 2) {
          c.applyEffect(v, this);
          campaignTracker?.onPickup();
          break; // applyEffect calls removeCollectable, which removes from list
        }
      }
    }
  }

  /// Spawn an enemy projectile (called from Hostile firing logic)
  void spawnEnemyProjectile(double x, double y, int dmg, double scale,
      {double vx = 0, double speed = 15.0}) {
    final proj = Projectile(
      imgName: 'bubble',
      position: Vector2(x, y),
      speed: speed, // positive = downward
      vx: vx,
      // Every enemy shot in the game is born here — fleets, boss core, boss
      // parts — which is what makes this the one place challenge scales damage.
      damage: dmg * challenge.damage,
      scale: scale,
      centred: duel.geometry,
    )..isEnemy = true;
    enemyProjectiles.add(proj);
    world.add(proj);
  }

  // Spawn helpers used by Sector/Fleet
  void addExplosion(double x, double y, int size) {
    explosionRenderer.acquire(x, y, size);
  }

  /// Client-side death effect from a host explosion event. Empty/legacy text
  /// degrades to the generic explosion. The hostile is looked up before the
  /// removing snapshot lands (the event is sent mid-frame, the snapshot at
  /// frame end, and snapshots apply deferred), so its sprite is still
  /// available for shards; if it is already gone, particles-only.
  void spawnRemoteDeathEffect(double x, double y, String text) {
    if (text.isEmpty) {
      addExplosion(x, y, 2);
      return;
    }
    final parts = text.split(':');
    final family = WeaponFamily.values.asNameMap()[parts[0]];
    if (family == null) {
      addExplosion(x, y, 2);
      return;
    }
    Hostile? h;
    if (parts.length >= 3) {
      final fleetId = int.tryParse(parts[1]);
      final hostileId = int.tryParse(parts[2]);
      if (fleetId != null && hostileId != null) {
        h = clientHostiles[fleetId * 1000 + hostileId];
      }
    }
    deathEffects.spawn(family, x, y, h?.size.x ?? 40.0, h?.size.y ?? 40.0,
        hitX: x, hitY: y);
    if (h != null && h.sprite != null) {
      shardPool.spawn(h.sprite!, x, y, x, y, h.size.x, h.size.y, h.spriteName,
          deathEffectSpecs[family]!.shardPreset);
    }
  }

  void addCollectable(Collectable c) {
    activeCollectables.add(c);
    world.add(c);
  }

  void removeCollectable(Collectable c) {
    activeCollectables.remove(c);
    c.removeFromParent();
  }

  // ==== Co-op setup ====

  /// Initialize as auto-host (every solo game). Vessel2 created on client connect.
  void setupAutoHost(CoopHost host) {
    coopRole = CoopRole.host;
    coopHost = host;

    // Wire up callbacks — vessel2 created lazily on connect
    host.onClientInput = (dx, dy, fire) {
      if (vessel2 != null && vessel2!.visible) {
        vessel2!.adjustPosition(dx, dy);
        vessel2!.fire = fire;
      }
    };

    host.onClientConnected = (pilotName) async {
      print('Host: handshake from $pilotName');
      // Create vessel2 on first connect (or re-use if client reconnects)
      if (vessel2 == null) {
        vessel2 = Vessel(playerIndex: 1);
        vessel2!.pilotName = pilotName;
        await vessel2!.init();
        world.add(vessel2!);
      } else {
        vessel2!.pilotName = pilotName;
      }

      // Clone P1 stats onto P2
      _cloneVesselStats(vessel, vessel2!);

      if (state == GameState.playing) {
        // Mid-game join: spawn visible immediately
        vessel2!.visible = true;
        vessel2!.resetPosition();
        vessel2!.position.x += 60;
      } else {
        // In ComCenter: keep invisible until host starts
        vessel2!.visible = false;
      }

      showMessage(L10n.current.player2Joined);
      onClientJoined?.call();
    };

    host.onClientDisconnected = () {
      vessel2?.visible = false;
      showMessage(L10n.current.player2Disconnected);
      onClientLeft?.call();
    };
  }

  /// Deep-copy stats and weapons from source vessel to target
  void _cloneVesselStats(Vessel src, Vessel dst) {
    // P2 flies the stock hull with empty racks, so it takes P1's stats with
    // P1's mod multipliers divided back out.
    final base = src.toSaveMap();
    dst.hpMax = base['hpMax'] as int;
    dst.hp = base['hp'] as int;
    dst.shieldMax = base['shieldMax'] as double;
    dst.shield = base['shield'] as double;
    dst.shieldRegen = base['shieldRegen'] as double;
    dst.genMax = base['genMax'] as double;
    dst.genPower = base['genPower'] as double;
    dst.genValue = dst.genMax;
    dst.credit = src.credit;
    dst.score = src.score;
    dst.nextWeaponLevel = src.nextWeaponLevel;
    dst.lastMaxDps = src.lastMaxDps;
    dst.lvlNum = src.lvlNum;

    // Clone weapons: clear existing, recreate from same DevTypes at same levels
    for (final d in dst.devices) {
      d.clearProjectiles();
    }
    dst.devices.clear();
    dst.guidedWeapon = false;

    for (final srcDev in src.devices) {
      final wt = _findWeaponType(srcDev.name);
      if (wt == null) continue;
      final newDev = dst.equipWeapon(wt, srcDev.slot);
      for (int i = 0; i < srcDev.level; i++) {
        newDev.upgrade();
      }
    }
    dst.hangar.clear();
    for (final srcDev in src.hangar) {
      final wt = _findWeaponType(srcDev.name);
      if (wt == null) continue;
      final newDev = Device.fromType(wt, srcDev.slot)..parentVessel = dst;
      for (int i = 0; i < srcDev.level; i++) {
        newDev.upgrade();
      }
      dst.hangar.add(newDev);
    }
  }

  /// Initialize co-op as client. Call after onLoad.
  Future<void> setupCoopClient(CoopClient client) async {
    coopRole = CoopRole.client;
    coopClient = client;

    // Set callbacks FIRST (before async gap) to avoid race conditions
    client.onConnected = (hostPilotName) {
      // Connection confirmed by host handshake
    };

    client.onGameEvent = (eventType, x, y, text) {
      switch (eventType) {
        case EventType.explosion:
          spawnRemoteDeathEffect(x, y, text);
        case EventType.message:
          showMessage(text);
        case EventType.sectorComplete:
          onSectorComplete?.call();
        case EventType.gameOver:
          triggerGameOver();
        case EventType.paused:
          state = GameState.paused;
          onOsdUpdate?.call();
        case EventType.resumed:
          state = GameState.playing;
          onOsdUpdate?.call();
        case EventType.gameStart:
          state = GameState.playing;
          onRemoteStart?.call();
      }
    };

    client.onDisconnected = () {
      showMessage(L10n.current.hostDisconnected);
      onDisconnected?.call();
    };

    // Now do async work — callbacks already wired
    vessel2 = Vessel(playerIndex: 1);
    await vessel2!.init();
    world.add(vessel2!);
    vessel2!.visible = false;
  }

  /// Callback when remote peer disconnects
  VoidCallback? onDisconnected;

  /// Fires on client when host signals game start
  VoidCallback? onRemoteStart;

  // ==== Host: snapshot extraction ====

  /// Extract current game state as a framed snapshot message
  Uint8List extractSnapshot() {
    // Vessel data helper
    List<double> vesselDoubles(Vessel v) => [
          v.position.x, v.position.y,
          v.shield, v.shieldMax,
          v.genValue, v.genMax,
        ];
    List<int> vesselInts(Vessel v) => [
          v.hp, v.hpMax, v.score, v.credit,
          v.fire ? 1 : 0, v.dmgTaken, v.visible ? 1 : 0,
          kHulls.indexWhere((h) => h.id == v.hull.id),
        ];

    // Hostiles
    final hostileSnaps = <HostileSnap>[];
    for (final fleet in activeFleets) {
      for (final h in fleet.hostiles) {
        if (h.isDead) continue;
        hostileSnaps.add(HostileSnap(
          fleetId: fleet.id,
          hostileId: h.id,
          x: h.position.x, y: h.position.y,
          hp: h.hp, hit: h.hit,
          sizeX: h.size.x, sizeY: h.size.y,
          hostType: h.hostType.index,
        ));
      }
    }

    // Enemy projectiles
    final eProjSnaps = <ProjSnap>[];
    for (final p in enemyProjectiles) {
      if (!p.active) continue;
      eProjSnaps.add(ProjSnap(
        x: p.position.x, y: p.position.y,
        sizeX: p.size.x, sizeY: p.size.y,
        speed: p.speed,
      ));
    }

    // Player projectiles (from both vessels, companions and echo included)
    final pProjSnaps = <ProjSnap>[];
    for (final v in allVessels) {
      for (final d in v.allGuns) {
        for (final p in d.projectiles) {
          if (!p.active) continue;
          final img = projSnapImgs.indexOf(p.imgName);
          pProjSnaps.add(ProjSnap(
            x: p.position.x, y: p.position.y,
            sizeX: p.size.x, sizeY: p.size.y,
            speed: p.speed,
            img: img < 0 ? 0 : img,
            side: d.slot != WeaponSlot.frontGun,
          ));
        }
      }
    }

    // Collectables
    final collSnaps = <CollSnap>[];
    for (final c in activeCollectables) {
      collSnaps.add(CollSnap(
        x: c.position.x, y: c.position.y,
        type: c.cType.index,
      ));
    }

    // Beams
    final beamSnaps = <BeamSnap>[];
    for (final v in allVessels) {
      for (final d in v.guns) {
        if (d.beamActive > 0 && d.beam > 0) {
          beamSnaps.add(BeamSnap(
            sx: d.sx, sy: d.sy,
            dx: d.dx, dy: d.dy,
            active: true,
          ));
          for (final t in d.extraBeamTargets) {
            beamSnaps.add(BeamSnap(
              sx: d.sx, sy: d.sy,
              dx: t.x, dy: t.y,
              active: true,
            ));
          }
        }
      }
    }

    // Structures (asteroids)
    final structSnaps = <StructSnap>[];
    for (final s in activeStructures) {
      if (s.isDead) continue;
      structSnaps.add(StructSnap(
        id: s.id,
        x: s.position.x, y: s.position.y,
        sizeX: s.size.x, sizeY: s.size.y,
        hp: s.hp, hit: s.hit,
        structType: s.structType.index,
        imgName: s.imgName,
      ));
    }

    final v2 = vessel2 ?? vessel; // Fallback if no vessel2

    return encodeGameSnapshot(
      gameState: state.index,
      sectorIndex: currentSectorIndex,
      elapsed: elapsed,
      v1Data: vesselDoubles(vessel),
      v1Ints: vesselInts(vessel),
      v2Data: vesselDoubles(v2),
      v2Ints: vesselInts(v2),
      hostiles: hostileSnaps,
      enemyProjs: eProjSnaps,
      playerProjs: pProjSnaps,
      collectables: collSnaps,
      beams: beamSnaps,
      structures: structSnaps,
      sigils: [vessel.caster.snap, vessel2?.caster.snap ?? SigilSnap.none],
    );
  }

  // ==== Client: apply snapshot ====

  void applySnapshot(GameSnapshot snap) {
    // Update vessel stats from snapshot
    _applyVesselSnap(vessel, snap.vessel1);
    _mirrorSigils(vessel, snap.sigils1);
    if (vessel2 != null) {
      _applyVesselSnap(vessel2!, snap.vessel2);
      _mirrorSigils(vessel2!, snap.sigils2);
    }

    // Update game state (don't let snapshot downgrade playing→comCenter on client —
    // gameStart event may arrive before first snapshot with playing state)
    if (snap.gameState < GameState.values.length) {
      final newState = GameState.values[snap.gameState];
      if (!(coopRole == CoopRole.client && state == GameState.playing && newState == GameState.comCenter)) {
        state = newState;
      }
    }
    // Guard on change: snapshots arrive continuously, and an unguarded call
    // would allocate a Future per snapshot. The client's zone follows the host;
    // nothing in gameplay reads it, so a few frames of lag are invisible.
    if (snap.sectorIndex != currentSectorIndex) {
      requestZoneBackgrounds(snap.sectorIndex);
      parallaxBg.setLevel(Sector.levelForIndex(snap.sectorIndex));
    }
    currentSectorIndex = snap.sectorIndex;
    elapsed = snap.elapsed;

    // Update hostiles
    final seenKeys = <int>{};
    for (final hs in snap.hostiles) {
      final key = hs.fleetId * 1000 + hs.hostileId;
      seenKeys.add(key);

      var hostile = clientHostiles[key];
      if (hostile == null) {
        // Create new hostile for rendering
        hostile = Hostile(
          caption: '',
          id: hs.hostileId,
          hostType: HostType.values[hs.hostType.clamp(0, HostType.values.length - 1)],
          hp: hs.hp,
          hpMax: hs.hp,
        );
        clientHostiles[key] = hostile;
        world.add(hostile);
      }
      hostile.position.setValues(hs.x, hs.y);
      hostile.hp = hs.hp;
      hostile.hit = hs.hit;
    }

    // Remove hostiles no longer in snapshot
    final toRemove = clientHostiles.keys.where((k) => !seenKeys.contains(k)).toList();
    for (final k in toRemove) {
      final h = clientHostiles.remove(k);
      h?.removeFromParent();
    }

    // Structures (asteroids)
    final seenStructIds = <int>{};
    for (final ss in snap.structures) {
      seenStructIds.add(ss.id);
      var structure = clientStructures[ss.id];
      if (structure == null) {
        structure = Structure(
          caption: '',
          structType: StructType.values[ss.structType.clamp(0, StructType.values.length - 1)],
          hp: ss.hp,
          hpMax: ss.hp,
          imgName: ss.imgName,
        );
        clientStructures[ss.id] = structure;
        world.add(structure);
      }
      structure.position.setValues(ss.x, ss.y);
      structure.hp = ss.hp;
      structure.hit = ss.hit;
    }
    final structToRemove = clientStructures.keys.where((k) => !seenStructIds.contains(k)).toList();
    for (final k in structToRemove) {
      final s = clientStructures.remove(k);
      s?.removeFromParent();
    }

    // Enemy projectiles — recreate each frame (simple, since they're cheap)
    for (final p in enemyProjectiles) {
      p.removeFromParent();
    }
    enemyProjectiles.clear();
    for (final ps in snap.enemyProjectiles) {
      final proj = Projectile(
        imgName: 'bubble',
        position: Vector2(ps.x, ps.y),
        speed: ps.speed,
        damage: 0,
      );
      proj.size = Vector2(ps.sizeX, ps.sizeY);
      enemyProjectiles.add(proj);
      world.add(proj);
    }

    // Player projectiles
    for (final p in clientPlayerProjectiles) {
      p.removeFromParent();
    }
    clientPlayerProjectiles.clear();
    for (final ps in snap.playerProjectiles) {
      final proj = Projectile(
        imgName: projSnapImgs[ps.img],
        position: Vector2(ps.x, ps.y),
        speed: ps.speed,
        damage: 0,
      )..drawScaleOverride =
          ps.side ? config.sideShotDrawScale : config.frontShotDrawScale;
      proj.size = Vector2(ps.sizeX, ps.sizeY);
      clientPlayerProjectiles.add(proj);
      world.add(proj);
    }

    onOsdUpdate?.call();
  }

  final Map<Vessel, SigilMirrorView> _mirrorViews = {};

  /// Client: draw what the host says this ship's sigils look like.
  void _mirrorSigils(Vessel v, SigilSnap s) {
    v.caster.applyMirror(s);
    if (s.enabled && !_mirrorViews.containsKey(v)) {
      final view = SigilMirrorView(v.caster);
      _mirrorViews[v] = view;
      world.add(view);
    }
  }

  void _applyVesselSnap(Vessel v, VesselSnap snap) {
    v.position.setValues(snap.x, snap.y);
    v.hp = snap.hp;
    v.hpMax = snap.hpMax;
    v.shield = snap.shield;
    v.shieldMax = snap.shieldMax;
    v.genValue = snap.gen;
    v.genMax = snap.genMax;
    v.score = snap.score;
    v.credit = snap.credit;
    v.fire = snap.fire;
    v.dmgTaken = snap.dmgTaken;
    v.visible = snap.visible;
    final hull = kHulls[snap.hull.clamp(0, kHulls.length - 1)];
    if (hull.id != v.hull.id) {
      // The client only draws the host's hull; stats come from the snapshot.
      v.hull = hull;
      v.refreshSprite();
    }
  }

  DevType? _findWeaponType(String name) {
    for (final w in DevType.frontWeapons) {
      if (w.name == name) return w;
    }
    for (final w in DevType.sideWeapons) {
      if (w.name == name) return w;
    }
    return null;
  }

  // ==== Cleanup ====

  Future<void> disposeCoop() async {
    await coopHost?.dispose();
    await coopClient?.dispose();
    coopHost = null;
    coopClient = null;
    coopRole = CoopRole.none;
    onClientJoined = null;
    onClientLeft = null;

    if (vessel2 != null) {
      vessel2!.removeFromParent();
      vessel2 = null;
    }

    // Clean up client-side entities
    for (final h in clientHostiles.values) {
      h.removeFromParent();
    }
    clientHostiles.clear();
    for (final s in clientStructures.values) {
      s.removeFromParent();
    }
    clientStructures.clear();
    for (final p in clientPlayerProjectiles) {
      p.removeFromParent();
    }
    clientPlayerProjectiles.clear();
  }
}
