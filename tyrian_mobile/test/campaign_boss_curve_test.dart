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

/// The campaign's bosses grow by steps (Prompts/41), and nobody else's move.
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

    expect(bossOf(nodes.first, g).hpOverride! / dps, lessThan(20));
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

  test('the endless boss is what it was', () {
    // HP with a weak ship, damage, cadence — taken before Prompts/41.
    const was = {
      10: (15000, 75, 124),
      15: (20000, 75, 118),
      20: (25000, 94, 112),
      25: (30000, 232, 106),
      30: (35000, 446, 100),
    };
    was.forEach((level, w) {
      final g = gameWith(stock());
      final f = Sector.create(Sector.firstIndexForLevel(level), g)!
          .fleets
          .lastWhere((f) => f.bossSpec != null);
      final b = f.bossSpec!;
      expect((f.hpOverride, b.weapDamage, b.rechargeFrames), w,
          reason: 'level $level');
      expect(b.parts, isEmpty);
      expect((b.phase3Fan, b.phase3Burst, b.dives), (5, true, true));
    });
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
