import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/entities/boss_rig.dart';
import 'package:tyrian_mobile/game/boss_rigs.dart';
import 'package:tyrian_mobile/game/bullet_time.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/services/skin_registry.dart' show kSkins;
import 'package:tyrian_mobile/rendering/boss_mesh.dart';

void main() {
  test('every shipped skin has a boss rig', () {
    for (final s in kSkins) {
      expect(kBossRigs.containsKey(s.id), isTrue, reason: s.id);
    }
  });

  test('each species moves only its own parts', () {
    const dragon = BossRig(BossSpecies.dragon, wingInner: 0.2, tailTop: 0.6);
    final pose = BossPose()..t = 0.3;
    // The middle of the body stays where the art put it.
    final (cx, cy) = dragon.displace(0.5, 0.35, pose);
    expect(cx.abs() + cy.abs(), lessThan(1e-9));
    // A wingtip moves.
    final (wx, wy) = dragon.displace(0.95, 0.3, pose);
    expect(wx.abs() + wy.abs(), greaterThan(0.01));
  });

  test('a blink shuts the eye to a slit and opens it again', () {
    const kraken = BossRig(BossSpecies.kraken, hubR: 0.4,
        eyes: [EyeRig(0.5, 0.3, 0.05)]);
    final open = BossPose();
    final shut = BossPose()..blink = 1;
    final (_, top) = kraken.displace(0.5, 0.27, shut);
    expect(top, closeTo(0.03 * 0.95, 1e-9)); // folded onto the eye's line
    final (_, still) = kraken.displace(0.5, 0.27, open);
    expect(still, 0);
  });

  test('motion stays inside a sane bend for every rig', () {
    final m = BossMotion(rng: Random(3));
    for (var i = 0; i < 600; i++) {
      m.step(1 / 60, phase: 3, struck: i % 97 == 0);
      for (final rig in kBossRigs.values) {
        for (final (u, v) in const [(0.0, 0.0), (1.0, 1.0), (0.1, 0.9), (0.5, 0.5)]) {
          final (dx, dy) = rig.displace(u, v, m.pose);
          expect(dx.abs(), lessThan(0.25));
          expect(dy.abs(), lessThan(0.25));
        }
      }
    }
  });

  test('a boss blinks within a few seconds and never stays shut', () {
    final m = BossMotion(rng: Random(5));
    var shutFrames = 0, longest = 0, run = 0;
    for (var i = 0; i < 60 * 10; i++) {
      m.step(1 / 60);
      if (m.pose.blink > 0) {
        shutFrames++;
        run++;
        longest = max(longest, run);
      } else {
        run = 0;
      }
    }
    expect(shutFrames, greaterThan(0));
    expect(longest / 60, lessThan(BossMotion.blinkTime + 0.05));
  });

  test('the mesh bends the same way for the same pose', () {
    const rig = BossRig(BossSpecies.wyvern, legs: [LegRig(0.3, 0.7, 0.1)]);
    final pose = BossPose()..t = 1.7;
    final a = List.of(BossMesh(cells: 8).bend(rig, pose, 100, 100));
    final b = List.of(BossMesh(cells: 8).bend(rig, pose, 100, 100));
    expect(a, b);
  });

  group('bullet time', () {
    test('sinks, holds and comes back to full speed', () {
      final bt = BulletTime()..start();
      final scales = <double>[];
      var t = 0.0;
      while (bt.active) {
        scales.add(bt.step(1 / 60));
        t += 1 / 60;
      }
      expect(scales.reduce(min), closeTo(config.bulletTimeFloor, 1e-9));
      expect(t, closeTo(BulletTime.total, 1 / 30));
      expect(bt.step(1 / 60), 1);
    });

    test('runs on the wall clock: a slow world does not stretch it', () {
      expect(BulletTime.scaleAt(config.bulletTimeIn + 0.5), config.bulletTimeFloor);
      expect(BulletTime.scaleAt(BulletTime.total + 0.01), 1);
    });
  });
}
