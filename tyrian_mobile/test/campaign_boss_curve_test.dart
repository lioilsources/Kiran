import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/fleet.dart';
import 'package:tyrian_mobile/systems/sector.dart';
import 'package:tyrian_mobile/systems/training/arena.dart';

/// The campaign's bosses grow by steps (Prompts/41); the endless one is sized
/// to the ship that meets it (Prompts/42); the arena's stays.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Vessel stock() => Vessel()
    ..equipWeapon(DevType.generatorBasic, WeaponSlot.generator)
    ..fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);

  TyrianGame gameWith(Vessel v) => TyrianGame()..vessel = v;

  final nodes = [for (final n in kCampaignNodes) if (n.isBoss) n];
  Fleet bossOf(CampaignNode n, TyrianGame g) =>
      Campaign.buildNode(n.index, g).fleets.lastWhere((f) => f.bossSpec != null);

  test('the table has one row for each boss node', () {
    expect([for (final n in nodes) n.bossOrdinal], [1, 2, 3, 4]);
    expect(kCampaignBosses, hasLength(4));
  });

  test('nothing about a later boss is easier', () {
    final g = gameWith(stock());
    final f = [for (final n in nodes) bossOf(n, g)];
    for (var i = 1; i < f.length; i++) {
      final a = f[i - 1], b = f[i];
      expect(b.hpOverride, greaterThan(a.hpOverride!), reason: 'boss ${i + 1}');
      expect(b.bossSpec!.weapDamage, greaterThan(a.bossSpec!.weapDamage));
      expect(b.bossSpec!.rechargeFrames, lessThan(a.bossSpec!.rechargeFrames));
      expect(b.bossSpec!.parts.length, greaterThan(a.bossSpec!.parts.length));
      expect(b.bossSpec!.parts, containsAll(a.bossSpec!.parts));
      expect(b.bossSpec!.phase3Fan, greaterThanOrEqualTo(a.bossSpec!.phase3Fan));
    }
  });

  test('the first is bare and does not dive, the last is the full boss', () {
    final g = gameWith(stock());
    final first = bossOf(nodes.first, g).bossSpec!;
    expect(first.parts, isEmpty);
    expect((first.dives, first.phase3Burst, first.phase3Fan), (false, false, 3));
    expect([for (final n in nodes.skip(1)) bossOf(n, g).bossSpec!.dives],
        everyElement(isTrue));
    final last = bossOf(nodes.last, g).bossSpec!;
    expect((last.weapDamage, last.phase3Fan, last.phase3Burst), (75, 5, true));
    expect(last.parts, kBossPartProgression);
  });

  test('a stock ship can win the first and lives through a few hits of any', () {
    final v = stock();
    final g = gameWith(v);
    final dps = Campaign.poweredDps(v);
    final pool = v.hpMax + v.shieldMax;
    int hits(CampaignNode n) => (pool / bossOf(n, g).bossSpec!.weapDamage).ceil();

    expect(dps, closeTo(93.3, 0.1), reason: 'the generator is not a gun');
    expect(bossOf(nodes.first, g).hpOverride! / dps, lessThan(27));
    expect([for (final n in nodes) hits(n)], [8, 5, 4, 3]);
  });

  test('from the DPS a mission counts on, the core takes the time it should', () {
    for (final b in kCampaignBosses) {
      final from = b.hpFloor / b.ttk;
      for (final dps in [from, from * 2, 1500.0]) {
        final hp = max((dps * b.ttk).round(), b.hpFloor);
        expect(hp / dps, closeTo(b.ttk, 0.1));
      }
    }
  });

  test('a stripped-star earned before boss 1 went bare is kept', () {
    final m = CampaignState(completed: {4, 9}, stars: {
      4: {'strip', 'bossfast'},
      9: {'strip'},
    }).toJson();
    final back = CampaignState.fromJson(m);
    expect(back.stars[4], {'hull', 'bossfast'});
    expect(back.stars[9], {'strip'}, reason: 'boss 2 still has a part');
  });

  test('the generator adds nothing to a boss its guns do not', () {
    int coreAt(int gen) {
      final v = stock()..fitWeapon(DevType.smallVulcan, WeaponSlot.leftGun);
      final front = v.getDevice(WeaponSlot.frontGun)!;
      while (front.level < 4) {
        front.upgrade();
      }
      final g = v.getDevice(WeaponSlot.generator)!;
      v.genPower = 100; // both generators feed the guns
      while (g.level < gen) {
        g.upgrade();
      }
      v.genPower = 100;
      return bossOf(nodes.first, gameWith(v)).hpOverride!;
    }

    expect(coreAt(0), greaterThan(kCampaignBosses.first.hpFloor));
    expect(coreAt(5), coreAt(0));
  });

  test('what the shop sells before a boss counts into its HP', () {
    final v = stock();
    final g = gameWith(v);
    final s = Campaign.buildNode(nodes.first.index, g);
    Fleet boss() => s.fleets.singleWhere((f) => f.bossSpec != null);
    final before = boss();
    v.genPower = 100;
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    s.refitBoss();
    expect(boss().hpOverride!, greaterThan(before.hpOverride!));
    expect(boss().enterTime, before.enterTime);
    expect(boss().id, before.id);

    final fought = boss();
    s.fleets.first.started = true;
    s.refitBoss();
    expect(boss(), same(fought), reason: 'never once the mission flies');
  });

  Fleet endless(int level, Vessel v) =>
      Sector.create(Sector.firstIndexForLevel(level), gameWith(v))!
          .fleets
          .lastWhere((f) => f.bossSpec != null);

  test('the endless boss keeps its floor, cadence and damage curve', () {
    // HP with a weak ship, damage for a ship that can take it, cadence.
    const was = {
      10: (15000, 75, 124),
      15: (20000, 75, 118),
      20: (25000, 94, 112),
      25: (30000, 232, 106),
      30: (35000, 446, 100),
    };
    was.forEach((level, w) {
      final f = endless(level, stock()..hpMax = 5000);
      final b = f.bossSpec!;
      expect((f.hpOverride, b.weapDamage, b.rechargeFrames), w,
          reason: 'level $level');
      expect(b.parts, isEmpty);
      expect((b.phase3Fan, b.phase3Burst, b.dives), (5, true, true));
    });
  });

  test('no endless boss kills before its third hit (Prompts/42)', () {
    for (final level in [10, 15, 20, 25, 30, 35, 50]) {
      for (final hull in [125, 300, 900]) {
        final v = stock()..hpMax = hull;
        if (hull == 300) {
          for (var i = 0; i < 8; i++) {
            v.upgradeDefence(Defence.hull);
            v.upgradeDefence(Defence.shield);
          }
        }
        final d = endless(level, v).bossSpec!.weapDamage;
        expect((v.hpMax + v.shieldMax) / d, greaterThanOrEqualTo(3.0),
            reason: 'level $level, hull $hull, shot $d');
        expect(d, greaterThanOrEqualTo(75));
      }
    }
  });

  test('its HP follows the ship as it is, not the best it ever was', () {
    // A Bubble XXV made the peak; now a fresh Blaster flies.
    final v = stock()
      ..fitWeapon(DevType.blaster, WeaponSlot.frontGun)
      ..lastMaxDps = 3472;
    final gen = v.getDevice(WeaponSlot.generator)!;
    v.game = gameWith(v);
    while (gen.level < 12) {
      gen.upgrade();
    }
    final f = endless(10, v);
    expect(f.hpOverride! / Campaign.sustainedDps(v), closeTo(23, 0.5));
    expect(v.lastMaxDps, 3472, reason: 'the waves still scale off the peak');
  });

  test('guns the generator cannot keep up with count for what they deal', () {
    final v = stock();
    v.game = gameWith(v);
    expect(Campaign.sustainedDps(v), Campaign.poweredDps(v),
        reason: 'a balanced ship loses nothing');
    v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
    final gun = v.getDevice(WeaponSlot.frontGun)!;
    while (gun.level < 6) {
      gun.upgrade();
    }
    expect(v.generatorLoad, greaterThan(100));
    final s = Campaign.sustainedDps(v);
    expect(s, lessThan(Campaign.poweredDps(v)));
    expect(s, greaterThan(0));
  });

  test('the arena boss is what it was', () {
    const was = [(6000, 75, 124), (10000, 75, 124), (14000, 75, 118),
        (18000, 94, 112), (22000, 232, 106)];
    for (var parts = 0; parts <= 4; parts++) {
      final f = (ArenaSettings()..bossParts = parts).sector(100).fleets.single;
      final b = f.bossSpec!;
      expect((f.hpOverride, b.weapDamage, b.rechargeFrames), was[parts],
          reason: '$parts parts');
      expect(b.parts, bossPartsForOrdinal(parts));
      expect((b.phase3Fan, b.phase3Burst, b.dives), (5, true, true));
    }
  });
}
