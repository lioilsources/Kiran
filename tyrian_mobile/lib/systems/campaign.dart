import 'dart:math';

import '../entities/boss.dart';
import '../entities/vessel.dart';
import '../game/challenge.dart';
import '../game/demo.dart';
import '../game/game_config.dart' as config;
import '../game/tyrian_game.dart';
import '../l10n/l10n.dart';
import '../rendering/bg_zones.dart';
import 'campaign_curriculum.dart';
import 'dev_type.dart';
import 'device.dart';
import 'sector.dart';
import 'sigils/sigil_streak.dart';
import 'weapon_family.dart';

/// What an objective measures. Evaluation lives in campaign_tracker.dart;
/// this file only describes the campaign as data.
enum ObjectiveKind {
  completeNode,
  noHullDamage,
  killsWithFamily,
  killsWithSlot,
  killsTotal,
  equipInSlot,
  slotLevelAtLeast,
  ownsSideGun,
  collectPickups,
  fleetBonuses,
  noAsteroidRam,
  hpAbove,
  underTime,
  bossPartDestroyed,
  allBossParts,
  bossUnderTime,

  /// Use the sigil just learned, [ObjectiveSpec.amount] times in a row.
  castSigil,
}

/// One task on a campaign node. [required] tasks gate the next node; the rest
/// earn a star. [amount] carries the kind's number (kills, percent, seconds)
/// and [family] the weapon family for kill-by-weapon tasks.
class ObjectiveSpec {
  final String id;
  final ObjectiveKind kind;
  final String text;
  final bool required;
  final int amount;
  final WeaponFamily? family;
  final WeaponSlot? slot;

  /// Weapon this task wants in [slot], by `DevType.name`.
  final String? weaponName;

  /// The lesson a [ObjectiveKind.castSigil] task puts to use.
  final CurriculumStep? step;

  const ObjectiveSpec(this.id, this.kind, this.text,
      {this.required = false,
      this.amount = 0,
      this.family,
      this.slot,
      this.weaponName,
      this.step});

  /// [text] in the player's language. [text] itself stays English: it is
  /// what the tests and logs quote.
  String localizedText(AppLocalizations l) {
    switch (id) {
      case 'clear':
        return l.objClear;
      case 'kills':
      case 'sweep':
        return l.objKills(amount);
      case 'untouched':
        return l.objUntouched;
      case 'hull':
        return l.objHull(amount);
      case 'weapon':
        return l.objWeaponKills(amount, _weaponLabel);
      case 'sides':
        return l.objSideGunKills(amount);
      case 'loadout':
        return slot == WeaponSlot.frontGun
            ? l.objFlyWithFront(weaponName ?? '')
            : l.objFlyWithSide(weaponName ?? '');
      case 'sidearm':
        return l.objBuySideGun;
      case 'upgrade':
        return switch (slot) {
          WeaponSlot.generator => l.objUpgradeGenerator(amount),
          WeaponSlot.frontGun => l.objUpgradeFrontGun(amount),
          _ => l.objUpgradeSideGun(amount),
        };
      case 'pickups':
        return l.objPickups(amount);
      case 'fleets':
        return l.objFleets(amount);
      case 'noram':
        return l.objNoRam;
      case 'fast':
        return l.objUnderTime(amount);
      case 'strip':
        return l.objStripBoss;
      case 'bossfast':
        return l.objBossUnder(amount);
      case 'sigil':
        return _practiceText(l, step!);
    }
    return text;
  }

  /// The weapon a kill-by-weapon task names — a proper name, never
  /// translated — read back out of the English [text].
  String get _weaponLabel {
    const marker = ' with the ';
    final i = text.indexOf(marker);
    return i < 0 ? '' : text.substring(i + marker.length);
  }

  /// Clearing the sector at all — every node's first required task.
  static const clear = ObjectiveSpec(
      'clear', ObjectiveKind.completeNode, 'Clear the sector',
      required: true);

  /// Shoot down [n] of them, rather than letting them fly past.
  const ObjectiveSpec.kills(int n, {this.required = false})
      : id = 'kills',
        kind = ObjectiveKind.killsTotal,
        text = 'Shoot down $n hostiles',
        amount = n,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// Same, as a star — a higher bar than the required count.
  const ObjectiveSpec.sweep(int n)
      : id = 'sweep',
        kind = ObjectiveKind.killsTotal,
        text = 'Shoot down $n hostiles',
        required = false,
        amount = n,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  const ObjectiveSpec.untouched()
      : id = 'untouched',
        kind = ObjectiveKind.noHullDamage,
        text = 'Take no hull damage',
        required = false,
        amount = 0,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  const ObjectiveSpec.hull(int percent)
      : id = 'hull',
        kind = ObjectiveKind.hpAbove,
        text = 'Finish above $percent% hull',
        required = false,
        amount = percent,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// Kills whose final blow came from a given weapon family — the elemental
  /// death effect is the feedback, so this teaches what each gun does.
  const ObjectiveSpec.withWeapon(WeaponFamily f, int n, String weaponLabel,
      {this.required = false})
      : id = 'weapon',
        kind = ObjectiveKind.killsWithFamily,
        text = 'Kill $n with the $weaponLabel',
        amount = n,
        family = f,
        slot = null,
        weaponName = null,
        step = null;

  /// Kills landed by whatever sits in the side slots. Teaches that the side
  /// guns are doing work, not decoration.
  const ObjectiveSpec.withSideGuns(int n)
      : id = 'sides',
        kind = ObjectiveKind.killsWithSlot,
        text = 'Kill $n with your side guns',
        required = false,
        amount = n,
        family = null,
        slot = WeaponSlot.leftGun,
        weaponName = null,
        step = null;

  /// Fly the node with a named gun mounted — read off the ship at launch, so
  /// it is a shopping instruction rather than something to chase mid-flight.
  /// A side slot accepts either side.
  const ObjectiveSpec.flyWith(String weapon,
      {this.required = false, WeaponSlot inSlot = WeaponSlot.frontGun})
      : id = 'loadout',
        kind = ObjectiveKind.equipInSlot,
        text = inSlot == WeaponSlot.frontGun
            ? 'Launch with the $weapon up front'
            : 'Launch with the $weapon on a side mount',
        amount = 0,
        family = null,
        slot = inSlot,
        weaponName = weapon,
        step = null;

  /// Any side gun at all, in either slot.
  const ObjectiveSpec.armSides({this.required = false})
      : id = 'sidearm',
        kind = ObjectiveKind.ownsSideGun,
        text = 'Buy a side gun in the Com Center',
        amount = 0,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// A slot upgraded to at least [level] — the shop's other half.
  const ObjectiveSpec.upgraded(WeaponSlot s, int level, String label,
      {this.required = false})
      : id = 'upgrade',
        kind = ObjectiveKind.slotLevelAtLeast,
        text = 'Upgrade your $label to level $level',
        amount = level,
        family = null,
        slot = s,
        weaponName = null,
        step = null;

  /// Pickups caught — the drops a cleared fleet leaves behind.
  const ObjectiveSpec.collect(int n)
      : id = 'pickups',
        kind = ObjectiveKind.collectPickups,
        text = 'Catch $n pickups',
        required = false,
        amount = n,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// Fleets wiped to the last ship, which is what makes them drop at all.
  const ObjectiveSpec.wipeFleets(int n, {this.required = false})
      : id = 'fleets',
        kind = ObjectiveKind.fleetBonuses,
        text = 'Wipe $n whole formations',
        amount = n,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  const ObjectiveSpec.noRam()
      : id = 'noram',
        kind = ObjectiveKind.noAsteroidRam,
        text = 'Ram no asteroids',
        required = false,
        amount = 0,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  const ObjectiveSpec.under(int seconds)
      : id = 'fast',
        kind = ObjectiveKind.underTime,
        text = 'Finish within ${seconds}s',
        required = false,
        amount = seconds,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// Shoot every bolted-on piece off the boss yourself. Pieces that die with
  /// the core do not count, so this means dismantling it first.
  const ObjectiveSpec.strip()
      : id = 'strip',
        kind = ObjectiveKind.allBossParts,
        text = 'Destroy every boss part before the core',
        required = false,
        amount = 0,
        family = null,
        slot = null,
        weaponName = null,
        step = null;

  /// Kill the boss core within [seconds] of it arriving — timed from the
  /// core's spawn, not the node's start, so the waves before it don't count.
  /// Its first clear pays a rare-or-better mod (ModRewards).
  const ObjectiveSpec.bossUnder(int seconds)
      : id = 'bossfast',
        kind = ObjectiveKind.bossUnderTime,
        text = 'Destroy the boss core within ${seconds}s of its arrival',
        required = false,
        amount = seconds,
        family = null,
        slot = null,
        weaponName = null,
        step = null;
}

/// The curriculum's task in a mission (Prompts/40 §3.8). Not part of the
/// node table: it is there only for a pilot who has sigils and has just
/// learned one (TyrianGame.objectivesFor). A gate, or a star for a trick.
ObjectiveSpec practiceObjective(CurriculumStep p) => ObjectiveSpec(
    'sigil', ObjectiveKind.castSigil, 'Use ${p.title} ×${p.needed}',
    required: p.required, amount: p.needed, step: p);

String _practiceText(AppLocalizations l, CurriculumStep p) => switch (p.rule!) {
      PracticeRule.shape => l.objSigilRow(
          CampaignCurriculum.sigilsOf(p).map((s) => s.name).join(' / '),
          p.needed),
      PracticeRule.layer => l.objLayerRow(p.title, p.needed),
      PracticeRule.ping => l.objPing(p.needed),
      PracticeRule.gear => l.objGear(p.needed),
      PracticeRule.graze => l.objGraze(p.needed),
      PracticeRule.chain =>
        p.required ? l.objChain(p.needed) : l.objFlowS,
      PracticeRule.mega => l.objMega,
      PracticeRule.through => l.objThrough(p.needed),
    };

class CampaignNode {
  final int index;
  final String caption;

  /// VB6 difficulty level — what the part was authored for.
  final int level;

  /// 1..4 on the boss nodes, null elsewhere.
  final int? bossOrdinal;
  final List<ObjectiveSpec> objectives;

  const CampaignNode(this.index, this.caption, this.level,
      {this.bossOrdinal, this.objectives = const [ObjectiveSpec.clear]});

  bool get isBoss => bossOrdinal != null;

  /// This node's boss, or null.
  CampaignBoss? get boss =>
      bossOrdinal == null ? null : kCampaignBosses[bossOrdinal! - 1];
  List<PartKind> get bossParts => boss?.parts ?? const [];
  int get zone => BgZones.forLevel(level);

  Iterable<ObjectiveSpec> get requiredObjectives =>
      objectives.where((o) => o.required);
  Iterable<ObjectiveSpec> get starObjectives =>
      objectives.where((o) => !o.required);
}

/// How strong a campaign boss is. The one place its numbers live
/// (Prompts/41): the four bosses grow by steps, each adding something new.
class CampaignBoss {
  /// Seconds of clean fire its core should take.
  final double ttk;

  /// HP the core never goes under: [ttk] at the DPS a pilot is likely to
  /// bring to that mission. A stronger ship meets more, at the same [ttk].
  final int hpFloor;

  /// Share of the full boss shot (75 at these levels).
  final double damageMul;

  /// Phase-1 cadence, 40 fps frames.
  final int rechargeFrames;
  final List<PartKind> parts;
  final int phase3Fan;
  final bool phase3Burst;
  final bool dives;

  const CampaignBoss({
    required this.ttk,
    required this.hpFloor,
    required this.damageMul,
    required this.rechargeFrames,
    this.parts = const [],
    this.phase3Fan = 5,
    this.phase3Burst = true,
    this.dives = true,
  });
}

/// Bosses 1 to 4 (nodes 5, 10, 15 and 20), at Challenge.normal.
const List<CampaignBoss> kCampaignBosses = [
  // A bare core that only hovers and sweeps: the fight itself is the lesson.
  CampaignBoss(
      ttk: 16,
      hpFloor: 2500,
      damageMul: 0.4,
      rechargeFrames: 130,
      phase3Fan: 3,
      phase3Burst: false,
      dives: false),
  CampaignBoss(
      ttk: 20,
      hpFloor: 5000,
      damageMul: 0.6,
      rechargeFrames: 124,
      parts: [PartKind.turret],
      phase3Burst: false),
  CampaignBoss(
      ttk: 24,
      hpFloor: 9000,
      damageMul: 0.8,
      rechargeFrames: 118,
      parts: [PartKind.turret, PartKind.shieldPod]),
  CampaignBoss(
      ttk: 30,
      hpFloor: 14000,
      damageMul: 1,
      rechargeFrames: 106,
      parts: kBossPartProgression),
];

/// The twenty nodes of the campaign, in play order. Nodes 0-17 are the
/// eighteen hand-authored parts (levels 1-6); 18-19 are campaign-only level-7
/// parts. Every fifth node ends with a boss.
///
/// Required tasks stay inside what the node itself hands the player — clearing
/// it, and shooting down roughly half of what flies through — so no node can
/// lock a pilot out of the campaign. The stars are the reach: an untouched
/// run, a near-full hull, a full sweep. Loadout and shop tasks (buy a side
/// gun, upgrade the generator) need the launch snapshot and land next.
const List<CampaignNode> kCampaignNodes = [
  CampaignNode(0, 'System Perimeter I', 1, objectives: [
    ObjectiveSpec.clear,
    // A third, not half: nothing can be bought yet and the waves overlap, so
    // the stock Bubble Gun leaves most of the later ones flying (Prompts/45).
    ObjectiveSpec.kills(16, required: true),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.withWeapon(WeaponFamily.bubble, 18, 'Bubble Gun'),
  ]),
  CampaignNode(1, 'System Perimeter II', 1, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(26, required: true),
    ObjectiveSpec.hull(75),
    ObjectiveSpec.wipeFleets(2),
  ]),
  CampaignNode(2, 'System Perimeter III', 1, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(19, required: true),
    ObjectiveSpec.armSides(required: true),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.collect(3),
  ]),
  CampaignNode(3, 'Inner Zone I', 2, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(28, required: true),
    ObjectiveSpec.hull(60),
    ObjectiveSpec.withSideGuns(8),
  ]),
  CampaignNode(4, 'Inner Zone II', 2, bossOrdinal: 1, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(22, required: true),
    ObjectiveSpec.hull(50),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.bossUnder(25),
  ]),
  CampaignNode(5, 'Inner Zone III', 2, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(21, required: true),
    ObjectiveSpec.hull(75),
    ObjectiveSpec.under(48),
  ]),
  CampaignNode(6, 'Planet Perimeter I', 3, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(20, required: true),
    ObjectiveSpec.flyWith('Vulcan Cannon', required: true),
    ObjectiveSpec.withWeapon(WeaponFamily.vulcan, 20, 'Vulcan Cannon'),
    ObjectiveSpec.untouched(),
  ]),
  CampaignNode(7, 'Planet Perimeter II', 3, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(26, required: true),
    ObjectiveSpec.withSideGuns(12),
    ObjectiveSpec.under(48),
  ]),
  CampaignNode(8, 'Planet Perimeter III', 3, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(22, required: true),
    ObjectiveSpec.upgraded(WeaponSlot.generator, 3, 'generator', required: true),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.collect(3),
  ]),
  CampaignNode(9, 'Planet Patrol I', 4, bossOrdinal: 2, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(30, required: true),
    ObjectiveSpec.strip(),
    ObjectiveSpec.hull(50),
    ObjectiveSpec.bossUnder(30),
  ]),
  CampaignNode(10, 'Planet Patrol II', 4, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(18, required: true),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.wipeFleets(4),
  ]),
  CampaignNode(11, 'Planet Patrol III', 4, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(24, required: true),
    ObjectiveSpec.flyWith('Star Gun',
        required: true, inSlot: WeaponSlot.leftGun),
    ObjectiveSpec.withWeapon(WeaponFamily.starg, 15, 'Star Gun'),
    ObjectiveSpec.untouched(),
  ]),
  CampaignNode(12, 'Planet Orbit I', 5, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(26, required: true),
    ObjectiveSpec.withSideGuns(18),
    ObjectiveSpec.noRam(),
  ]),
  CampaignNode(13, 'Planet Orbit II', 5, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(22, required: true),
    ObjectiveSpec.hull(75),
    ObjectiveSpec.collect(3),
  ]),
  CampaignNode(14, 'Planet Orbit III', 5, bossOrdinal: 3, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(24, required: true),
    ObjectiveSpec.strip(),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.bossUnder(35),
  ]),
  CampaignNode(15, 'Industry Zone I', 6, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(23, required: true),
    ObjectiveSpec.under(50),
    ObjectiveSpec.wipeFleets(3),
  ]),
  CampaignNode(16, 'Industry Zone II', 6, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(28, required: true),
    ObjectiveSpec.flyWith('Laser'),
    ObjectiveSpec.withWeapon(WeaponFamily.laser, 20, 'Laser'),
  ]),
  CampaignNode(17, 'Industry Zone III', 6, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(14, required: true),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.sweep(26),
  ]),
  CampaignNode(18, 'Deep Core I', 7, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(21, required: true),
    // A star, not a requirement: the front gun may by now be a Laser, whose
    // upgrades cost more than the rest of the campaign earns.
    ObjectiveSpec.upgraded(WeaponSlot.frontGun, 3, 'front gun'),
    ObjectiveSpec.hull(60),
  ]),
  CampaignNode(19, 'Deep Core II', 7, bossOrdinal: 4, objectives: [
    ObjectiveSpec.clear,
    ObjectiveSpec.kills(15, required: true),
    ObjectiveSpec.strip(),
    ObjectiveSpec.untouched(),
    ObjectiveSpec.bossUnder(45),
  ]),
];

/// Persisted campaign progress plus the campaign vessel's save map. Kept
/// apart from the endless run's save so neither mode can touch the other.
class CampaignState {
  /// Highest node the player may launch.
  int currentNode;
  final Set<int> completed;

  /// Star objective ids earned per node.
  final Map<int, Set<String>> stars;
  Map<String, dynamic> vessel;

  /// Curriculum lessons passed (Prompts/40), by [CurriculumStep.id].
  final Set<String> lessons;

  /// Fixed when the campaign is created and never changed by the menu: a
  /// run's stars and clears were earned at one challenge, and switching it
  /// halfway would make them say nothing. Saves older than this field load
  /// as normal, which is the only value they could have been played at.
  final Challenge challenge;

  CampaignState({
    this.currentNode = 0,
    Set<int>? completed,
    Map<int, Set<String>>? stars,
    Map<String, dynamic>? vessel,
    Set<String>? lessons,
    this.challenge = Challenge.normal,
  })  : completed = completed ?? {},
        stars = stars ?? {},
        lessons = lessons ?? {},
        vessel = vessel ?? {};

  bool isUnlocked(int node) =>
      node >= 0 && node <= currentNode && !Campaign.beyondDemo(node);
  bool isCompleted(int node) => completed.contains(node);
  int starsFor(int node) => stars[node]?.length ?? 0;
  bool get isFinished => completed.length >= kCampaignNodes.length;

  /// Record a cleared node and open the next one.
  void markCompleted(int node, {Set<String> starsEarned = const {}}) {
    completed.add(node);
    if (starsEarned.isNotEmpty) {
      (stars[node] ??= {}).addAll(starsEarned);
    }
    final next = min(node + 1, kCampaignNodes.length - 1);
    if (next > currentNode) currentNode = next;
  }

  Map<String, dynamic> toJson() => {
        'currentNode': currentNode,
        'completed': completed.toList()..sort(),
        'stars': {
          for (final e in stars.entries) '${e.key}': e.value.toList()..sort(),
        },
        'vessel': vessel,
        'lessons': lessons.toList()..sort(),
        'curriculum': _curriculum,
        'challenge': challenge.id,
      };

  /// Which curriculum the save's lessons were written by: 2 since the whole
  /// campaign teaches.
  static const _curriculum = 2;

  /// The save came from before the curriculum with missions already flown:
  /// the map says once that they count as learned.
  bool upgraded = false;

  static Set<String> _lessonsOf(Map<String, dynamic> m) {
    final done = {
      for (final v in (m['completed'] as List?) ?? const []) (v as num).toInt(),
    };
    if (m['lessons'] is! List) return CampaignCurriculum.fromProgress(done);
    final had = {for (final v in m['lessons'] as List) v as String};
    return m['curriculum'] == null
        ? CampaignCurriculum.upgrade(done, had)
        : had;
  }

  factory CampaignState.fromJson(Map<String, dynamic> m) => CampaignState(
        lessons: _lessonsOf(m),
        challenge: Challenge.fromId(m['challenge'] as String?),
        currentNode: (m['currentNode'] as num?)?.toInt() ?? 0,
        completed: {
          for (final v in (m['completed'] as List?) ?? const [])
            (v as num).toInt(),
        },
        stars: {
          for (final e in ((m['stars'] as Map?) ?? const {}).entries)
            int.parse(e.key as String): {
              for (final s in (e.value as List))
                _starId(int.parse(e.key as String), s as String),
            },
        },
        vessel: Map<String, dynamic>.from((m['vessel'] as Map?) ?? const {}),
      )..upgraded = m['curriculum'] == null &&
          ((m['completed'] as List?)?.isNotEmpty ?? false);
}

/// Boss 1 lost its parts (Prompts/41), and its star for shooting them off
/// became one for the hull left: who earned the old one keeps a star.
String _starId(int node, String id) =>
    id == 'strip' &&
            node < kCampaignNodes.length &&
            kCampaignNodes[node].bossParts.isEmpty
        ? 'hull'
        : id;

abstract final class Campaign {
  static int get nodeCount => kCampaignNodes.length;

  /// The node is on the map but only the full game flies it.
  static bool beyondDemo(int node) => node >= (demo?.missions ?? nodeCount);

  static int levelForNode(int index) =>
      kCampaignNodes[index.clamp(0, kCampaignNodes.length - 1)].level;

  static int zoneForNode(int index) => BgZones.forLevel(levelForNode(index));

  /// The node's wave content, without its boss — buildable in tests.
  static Sector buildNodeContent(int index) {
    final node = kCampaignNodes[index];
    final s = index < Sector.partCount
        ? Sector.buildPart(index)
        : Sector.buildCampaignExtra(index - Sector.partCount);
    s.caption = node.caption;
    return s;
  }

  /// A playable node: content plus the boss wave on boss nodes.
  static Sector buildNode(int index, TyrianGame game) {
    final node = kCampaignNodes[index];
    final s = buildNodeContent(index);
    final boss = node.boss;
    if (boss != null) {
      s.fitBoss((s) => Sector.addBossWave(s,
          ordinal: node.bossOrdinal!,
          dps: max(sustainedDps(game.vessel), 100.0),
          ttk: boss.ttk,
          hpFloor: boss.hpFloor,
          parts: boss.parts,
          damageMul: boss.damageMul,
          rechargeFrames: boss.rechargeFrames,
          phase3Fan: boss.phase3Fan,
          phase3Burst: boss.phase3Burst,
          dives: boss.dives));
    }
    return s;
  }

  /// Weapon tier a boss of this ordinal hands over. The last boss lands on
  /// the top tier the shop has, so it opens nothing new — by then the whole
  /// catalogue is on sale and the fight is the reward.
  static int tierForBossOrdinal(int ordinal) =>
      min(ordinal, DevType.frontWeapons.length - 1);

  /// Open the next weapon tier for beating a campaign boss, and say what
  /// opened. Null when nothing did.
  ///
  /// Endless earns tiers by cumulative score (`Vessel.wepLevScores`), a curve
  /// a campaign never approaches: a full twenty-node run banks around 500k
  /// against a second threshold of 4M, so a campaign pilot would fly the whole
  /// way on the starting Bubble Gun. Bosses carry that progression instead.
  /// The tier lives on the vessel and is only ever raised, so replaying a boss
  /// neither re-announces nor revokes anything.
  static String? applyBossUnlock(CampaignNode node, Vessel v) {
    final ordinal = node.bossOrdinal;
    if (ordinal == null) return null;
    final tier = tierForBossOrdinal(ordinal);
    if (tier <= v.nextWeaponLevel) return null;
    v.nextWeaponLevel = tier;
    return '${DevType.frontWeapons[tier].name} · ${DevType.sideWeapons[tier].name}';
  }

  /// The gun a campaign boss hands over the first time it falls, and the slots
  /// it may go to: missions 7 and 12 ask for these by name, and nothing told a
  /// pilot to save up (Prompts/45).
  static const _bossGift = {
    1: (DevType.vulcanCannon, [WeaponSlot.frontGun]),
    2: (DevType.starGun, [WeaponSlot.leftGun, WeaponSlot.rightGun]),
  };

  /// Put that gun into the hangar, for the first of its slots without one, and
  /// return its name; null when there is none. [firstWin] is the campaign's own record of the node, not a key in
  /// `ModsState.claimed`: that one is the account's and outlives a restarted
  /// campaign, which has to be given the gun again.
  static String? applyBossGift(CampaignNode node, Vessel v,
      {required bool firstWin}) {
    final gift = _bossGift[node.bossOrdinal];
    if (gift == null || !firstWin) return null;
    final (type, slots) = gift;
    for (final slot in slots) {
      if (v.ownsWeapon(type.name, slot)) continue;
      v.hangar.add(Device.fromType(type, slot)..parentVessel = v);
      return type.name;
    }
    return null;
  }

  /// DPS of the weapons the generator can actually sustain. `Vessel.totalDps`
  /// counts every gun, including ones the ComCenter reports as "off". The
  /// generator deals nothing: its device has a damage and a cooldown of its
  /// own, which used to add a gun nobody carries (Prompts/45 §D).
  static double poweredDps(Vessel v) {
    double total = 0;
    for (final d in v.devices) {
      if (d.slot == WeaponSlot.generator) continue;
      // With mods: what the plan sustains, so a modded ship meets a boss
      // with HP to match and the time window stays a fair ask.
      if (!v.canPower(d)) continue;
      total += v.effectiveDps(d);
    }
    final s = v.satellite;
    if (s != null) total += v.effectiveDps(s);
    return total;
  }

  /// [poweredDps] cut to what the generator recharges with the trigger held:
  /// what the ship really deals, and what a boss's HP is sized to
  /// (Prompts/42). Guns that cannot fire at all ask for no power here.
  static double sustainedDps(Vessel v) {
    var guns = 0.0, need = 0.0;
    for (final d in v.devices) {
      if (d.slot == WeaponSlot.generator || !v.canPower(d)) continue;
      guns += v.effectiveDps(d);
      final p = v.planFor(d);
      if (p.cooldown > 0) need += p.pwrNeed / p.cooldown;
    }
    final gen = v.genPower * config.originalFps;
    if (need <= gen) return poweredDps(v);
    return poweredDps(v) - guns * (1 - gen / need);
  }
}
