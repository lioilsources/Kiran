import 'dart:math' as math;

import '../../entities/vessel.dart';
import '../campaign.dart';
import '../dev_type.dart';
import '../sector.dart';

/// The demo's boss fight (Prompts/44): the campaign's first bosses back to
/// back, against the clock, in a ship that is the same for everyone. A
/// knockout costs time and brings the same boss again; beating the last one
/// ends it. Pure: the arena feeds it what happened.
class BossRush {
  BossRush(this.bosses) : assert(bosses > 0 && bosses <= 4);

  /// How many there are, from the campaign's first.
  final int bosses;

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

  /// Only the boss, as the campaign builds it, sized to a ship that deals
  /// [dps]. No HP floor: everyone flies [shipSave].
  Sector sector(double dps) {
    final boss = _node.boss!;
    final s = Sector(caption: 'BOSS', level: level, sectorBonus: 0);
    Sector.addBossWave(s,
        ordinal: round + 1,
        dps: math.max(dps, 100.0),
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

  /// The ship lent for the fight, as a save: about what a pilot brings to the
  /// campaign's second boss. Guns that fly straight, so aiming is the game.
  static Map<String, dynamic> shipSave(String pilotName) {
    final v = Vessel();
    v.equipWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    v.equipWeapon(DevType.smallVulcan, WeaponSlot.leftGun);
    v.equipWeapon(DevType.smallVulcan, WeaponSlot.rightGun);
    final gen = v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
    for (var i = 0; i < 6; i++) {
      gen.upgrade();
    }
    for (var i = 0; i < 4; i++) {
      v.upgradeDefence(Defence.hull);
      v.upgradeDefence(Defence.shield);
    }
    return v.toSaveMap()
      ..['pilotName'] = pilotName
      ..['hp'] = v.hpMax
      ..['shield'] = v.shieldMax;
  }

  /// 83.4 s → "1:23.4".
  static String clock(double seconds) {
    final tenths = (seconds * 10).floor();
    final s = (tenths ~/ 10) % 60;
    return '${tenths ~/ 600}:${s.toString().padLeft(2, '0')}.${tenths % 10}';
  }
}
