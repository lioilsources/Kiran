// ignore_for_file: avoid_print
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/collectable.dart';
import 'package:tyrian_mobile/entities/hostile.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/sector.dart';

/// The numbers of Prompts/42-REPORT-boss-nekonecne-hry.md: four pilots fly
/// the endless run once, without dying, on the game's own waves, prices and
/// upgrades, and meet each boss with the ship they could afford.
///
///   flutter test test/endless_boss_report_test.dart --dart-define=BOSS_REPORT=true
class Pilot {
  /// [kills]: share of hostiles shot down. [wipes]: share of formations wiped
  /// and their drop caught. [spends]: share of the credits put into the ship.
  const Pilot(this.name, this.kills, this.wipes, this.spends);
  final String name;
  final double kills, wipes, spends;
}

const pilots = [
  Pilot('slabý', 0.35, 0.1, 0.25),
  Pilot('úsporný', 0.55, 0.25, 0.5),
  Pilot('průměrný', 0.75, 0.5, 0.8),
  Pilot('dobrý', 0.9, 0.75, 1.0),
];

/// DPS the generator keeps up with a held trigger: what the guns do on
/// paper, cut to what is recharged.
double sustained(Vessel v) {
  final load = v.generatorLoad / 100;
  final d = Campaign.poweredDps(v);
  return load > 1 ? d / load : d;
}

/// Spends up to [budget] greedily on what adds the most sustained DPS per
/// credit; returns what it cost.
double shop(Vessel v, TyrianGame game, double budget) {
  var spent = 0.0;
  Vessel copy() => Vessel()..loadFromSave(v.toSaveMap());
  for (var guard = 0; guard < 200; guard++) {
    final now = sustained(v);
    void Function(Vessel)? best;
    var bestRate = 0.0, bestPrice = 0.0;
    void offer(double price, void Function(Vessel) apply) {
      if (price <= 0 || spent + price > budget) return;
      final c = copy();
      apply(c);
      final rate = (sustained(c) - now) / price;
      if (rate > bestRate) {
        bestRate = rate;
        bestPrice = price;
        best = apply;
      }
    }

    for (final d in v.devices) {
      if (d.level >= 25) continue;
      final slot = d.slot;
      offer(d.price.toDouble(), (x) => x.getDevice(slot)!.upgrade());
    }
    for (var t = 0; t <= v.nextWeaponLevel && t < 4; t++) {
      final f = DevType.frontWeapons[t], s = DevType.sideWeapons[t];
      if (v.getDevice(WeaponSlot.frontGun)?.name != f.name) {
        offer(f.price.toDouble(), (x) => x.fitWeapon(f, WeaponSlot.frontGun));
      }
      for (final slot in const [WeaponSlot.leftGun, WeaponSlot.rightGun]) {
        if (v.getDevice(slot)?.name != s.name) {
          offer(s.price.toDouble(), (x) => x.fitWeapon(s, slot));
        }
      }
    }
    if (best == null) break;
    best!(v);
    spent += bestPrice;
  }
  return spent;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('endless boss report', () {
    SharedPreferences.setMockInitialValues({});
    for (final p in pilots) {
      final v = Vessel()
        ..equipWeapon(DevType.generatorBasic, WeaponSlot.generator)
        ..fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
      final game = TyrianGame()..vessel = v;
      v.game = game;
      var credit = 0.0, drops = 0.0, score = 0.0;
      for (var i = 0; i <= Sector.firstIndexForLevel(35); i++) {
        // The game builds the sector, boss and all, before the shop opens.
        final s = Sector.create(i, game)!;
        credit -= shop(v, game, credit * p.spends);
        for (final f in s.fleets) {
          final b = f.bossSpec;
          if (b != null) {
            final pool = v.hpMax + v.shieldMax;
            final target = 20.0 + 3 * b.ordinal;
            final floor = 10000 + 5000 * b.ordinal;
            final hp = f.hpOverride!;
            final real = sustained(v);
            print('ROW|${p.name}|${s.level}|${v.getDevice(WeaponSlot.frontGun)!.displayName}'
                '|${v.totalDps.round()}|${Campaign.poweredDps(v).round()}|${real.round()}'
                '|${v.lastMaxDps.round()}|$hp|${hp <= floor ? 'ano' : 'ne'}'
                '|${(hp / real).toStringAsFixed(0)}|${target.toStringAsFixed(0)}'
                '|${pool.round()}|${b.weapDamage}|${(pool / b.weapDamage).ceil()}');
            credit += 5000 + 5000 * b.ordinal;
            score += hp;
            continue;
          }
          final pay = f.count * Hostile.getHpMax(f.hostType) * p.kills;
          credit += pay;
          score += pay;
          drops += p.wipes;
          if (drops >= 1 && f.bonus != CollType.none) {
            drops -= 1;
            v.hp = v.hpMax;
            Collectable(caption: '', cType: f.bonus, value: f.bonusMoney)
                .applyEffect(v, game);
          }
        }
        credit += s.sectorBonus + v.credit;
        v.credit = 0;
        var tier = 0;
        for (final need in Vessel.wepLevScores.skip(1)) {
          if (score > need) tier++;
        }
        v.nextWeaponLevel = max(v.nextWeaponLevel, tier);
      }
    }

    // Suspect 2: ships whose paper DPS is not what they deal. The first boss.
    void ship(String name, DevType front, DevType side, int guns, int gen,
        {double peak = 0}) {
      final v = Vessel()
        ..equipWeapon(DevType.generatorBasic, WeaponSlot.generator)
        ..fitWeapon(front, WeaponSlot.frontGun)
        ..fitWeapon(side, WeaponSlot.leftGun)
        ..fitWeapon(side, WeaponSlot.rightGun);
      for (final d in [...v.devices]) {
        final to = d.slot == WeaponSlot.generator ? gen : guns;
        while (d.level < to) {
          d.upgrade();
        }
      }
      v.lastMaxDps = peak;
      final game = TyrianGame()..vessel = v;
      v.game = game;
      final f = Sector.create(Sector.firstIndexForLevel(10), game)!.fleets.last;
      print('SHIP|$name|${v.totalDps.round()}|${Campaign.poweredDps(v).round()}'
          '|${sustained(v).round()}|${v.generatorLoad.round()}|${v.lastMaxDps.round()}'
          '|${f.hpOverride}|${(f.hpOverride! / sustained(v)).toStringAsFixed(0)}');
    }

    ship('Vulcan V, generátor V', DevType.vulcanCannon, DevType.smallVulcan, 5, 5);
    ship('Blaster VIII, generátor VIII', DevType.blaster, DevType.starGun, 8, 8);
    ship('Blaster VIII, generátor III', DevType.blaster, DevType.starGun, 8, 3);
    ship('Laser VI, generátor VIII', DevType.laser, DevType.smallLaser, 6, 8);
    ship('Laser VI, generátor III', DevType.laser, DevType.smallLaser, 6, 3);
    ship('po výměně Bubble XXV za Blaster', DevType.blaster, DevType.smallBubble,
        0, 12, peak: 3472);
  },
      skip: !const bool.fromEnvironment('BOSS_REPORT'),
      timeout: const Timeout(Duration(minutes: 8)));
}
