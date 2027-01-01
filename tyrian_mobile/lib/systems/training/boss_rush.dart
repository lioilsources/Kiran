import 'dart:math' as math;

import '../../entities/vessel.dart';
import '../campaign.dart';
import '../dev_type.dart';
import '../mods/hull_spec.dart';
import '../mods/mod_rack.dart';
import '../mods/mod_spec.dart';
import '../sector.dart';

/// A ship lent for the boss fight: what a pilot of the full game ends up
/// building, ready made. Picked for a boss alone on the field, so nothing
/// here needs a second enemy to work (CHAIN and FORK go off on a kill).
enum RushShip {
  /// Floods the field; LANCE carries the fan through to the boss's pieces.
  dynamo(
    front: DevType.vulcanCannon,
    sides: DevType.starGun,
    mods: {
      RackKind.front: ['hydra', 'lance'],
      RackKind.side: ['rate_plus'],
      RackKind.gen: ['reactor', 'flux'],
      RackKind.hull: ['ghost'],
    },
  ),

  /// Few shots, each one a wound; thin skin.
  dart(
    front: DevType.blaster,
    sides: DevType.smallVulcan,
    mods: {
      RackKind.front: ['deadeye', 'lance'],
      RackKind.gen: ['reactor'],
      RackKind.hull: ['ghost'],
    },
  ),

  /// Slow and thick, throws the boss's fire back.
  colossus(
    front: DevType.bubbleGun,
    sides: DevType.starGun,
    mods: {
      RackKind.front: ['salvo', 'double', 'pierce'],
      RackKind.side: ['rate', 'double'],
      RackKind.gen: ['reactor'],
      RackKind.hull: ['mirror', 'regen'],
    },
  );

  const RushShip({required this.front, required this.sides, required this.mods});

  final DevType front, sides;
  final Map<RackKind, List<String>> mods;

  HullSpec get hull => HullSpec.byId(name);

  /// What makes it what it is, for the card: the mythics and the front gun's.
  List<ModSpec> get highlights => [
        for (final id in [...mods[RackKind.front]!, ...mods[RackKind.hull]!])
          ModSpec.byId(id)!,
      ];
}

/// The demo's boss fight (Prompts/44): the campaign's first bosses back to
/// back, against the clock, in one of three ready-made ships. A
/// knockout costs time and brings the same boss again; beating the last one
/// ends it. Pure: the arena feeds it what happened.
class BossRush {
  BossRush(this.bosses, this.ship) : assert(bosses > 0 && bosses <= 4);

  /// How many there are, from the campaign's first.
  final int bosses;
  final RushShip ship;

  /// The boss on the field, from 0; [bosses] once all are down.
  int round = 0;
  int knockouts = 0;

  /// Seconds fought.
  double time = 0;

  bool get done => round >= bosses;

  void tick(double dt) {
    if (!done) time += dt;
  }

  void bossDown() {
    if (!done) round++;
  }

  CampaignNode get _node =>
      kCampaignNodes.firstWhere((n) => n.bossOrdinal == math.min(round + 1, bosses));

  /// Difficulty level of the mission this boss comes from: its art zone.
  int get level => _node.level;

  /// What the bosses' HP is sized to: the same for every ship, so the choice
  /// of one is worth something.
  static const double dps = 900;

  /// Only the boss, as the campaign builds it.
  Sector sector() {
    final boss = _node.boss!;
    final s = Sector(caption: 'BOSS', level: level, sectorBonus: 0);
    Sector.addBossWave(s,
        ordinal: round + 1,
        dps: dps,
        ttk: boss.ttk,
        hpFloor: 0,
        parts: boss.parts,
        damageMul: boss.damageMul,
        rechargeFrames: boss.rechargeFrames,
        phase3Fan: boss.phase3Fan,
        phase3Burst: boss.phase3Burst,
        dives: boss.dives);
    // No waves to wait behind.
    s.fleets.last.enterTime = 1.0;
    return s;
  }

  /// [ship] as a save. Its mods are made for the occasion: they never touch
  /// the pilot's vault.
  static Map<String, dynamic> shipSave(RushShip ship, String pilotName) {
    final v = Vessel();
    v.setHull(ship.hull);
    v.equipWeapon(ship.front, WeaponSlot.frontGun);
    v.equipWeapon(ship.sides, WeaponSlot.leftGun);
    v.equipWeapon(ship.sides, WeaponSlot.rightGun);
    final gen = v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    for (var i = 0; i < 10; i++) {
      gen.upgrade();
    }
    for (var i = 0; i < 8; i++) {
      v.upgradeDefence(Defence.hull);
      v.upgradeDefence(Defence.shield);
    }
    for (final MapEntry(key: rack, value: ids) in ship.mods.entries) {
      for (final id in ids) {
        final why = v.fitMod(ModInstance('rush:${rack.name}:$id', id), rack);
        assert(why == null, '$id does not fit ${ship.name}: $why');
      }
    }
    v.resetVessel();
    return v.toSaveMap()..['pilotName'] = pilotName;
  }

  /// 83.4 s → "1:23.4".
  static String clock(double seconds) {
    final tenths = (seconds * 10).floor();
    final s = (tenths ~/ 10) % 60;
    return '${tenths ~/ 600}:${s.toString().padLeft(2, '0')}.${tenths % 10}';
  }
}
