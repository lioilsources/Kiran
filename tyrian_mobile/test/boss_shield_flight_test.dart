import 'package:flame/game.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/services/audio_log.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_tracker.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/device.dart';

/// The shielded bosses of the flight (Prompts/45 §A): a phone held upright
/// and co-op fight them without a duel, from below, and the pod is what
/// opens the core. Before this the core ate every shot meant for the pod and
/// missions 15 and 20 could not be finished.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  audioBackendAvailable = false;

  /// Boss 3 alone, down and parked, the ship held under [under].
  Future<void> flight(
    WidgetTester tester,
    Future<void> Function(TyrianGame game, Boss boss,
            Future<void> Function(double seconds, double Function() x) fly)
        body, {
    DevType? front,
    bool wait = true,
  }) async {
    platform.mobileOverride = true;
    platform.mobileLandscape = false;
    addTearDown(() => platform.mobileOverride = null);
    final game = TyrianGame();
    await tester.runAsync(() async {
      game.onGameResize(Vector2(400, 800));
      await game.load(); // ignore: invalid_use_of_internal_member
      game.mount(); // ignore: invalid_use_of_internal_member
      await game.ready();
      expect(game.duelEnabled, isFalse);
      game.mode = GameMode.campaign;
      game.resetForNewGame();
      if (front != null) {
        final d = game.vessel.equipWeapon(front, WeaponSlot.frontGun);
        for (var i = 0; i < 5; i++) {
          d.upgrade();
        }
        for (var i = 0; i < 25; i++) {
          game.vessel.getDevice(WeaponSlot.generator)!.upgrade();
        }
      }
      game.campaignTracker = CampaignTracker();
      game.campaign =
          CampaignState(vessel: game.vessel.toSaveMap(), currentNode: 14);
      game.currentSectorIndex = 14;
      game.startGame();
      await Future<void>.delayed(Duration.zero);
      final sector = game.currentSector!;
      sector.fleets.removeWhere((f) => f.bossSpec == null);
      sector.fleets.single.enterTime = 0.1;

      var fire = false;
      var x = config.gameWidth / 2;
      game.botInput = () => (dx: 0, dy: 0, fire: fire);
      Future<void> fly(double seconds, double Function() at) async {
        for (var i = 0; i < seconds * 60; i++) {
          x = at();
          final Vessel v = game.vessel;
          v.position.setValues(x, config.gameHeight * 0.85);
          v.hp = v.hpMax;
          game.update(1 / 60);
          await Future<void>.delayed(Duration.zero);
        }
      }

      await fly(9, () => x);
      final boss = sector.fleets.single.hostiles.whereType<Boss>().single;
      fire = true;
      await body(game, boss, fly);
    });
  }

  BossPart pod(Boss b) =>
      b.parts.firstWhere((p) => p.kind == PartKind.shieldPod);

  testWidgets('shots from under the pod hit the pod', (tester) async {
    await flight(tester, (game, boss, fly) async {
      final p = pod(boss);
      for (var s = 0; s < 20 && !p.isDead; s++) {
        expect(boss.hp, boss.hpMax, reason: 'still behind the shield');
        await fly(1, () => p.hostCenter.x);
      }
      expect(p.isDead, isTrue);
      await fly(5, () => boss.hostCenter.x);
      expect(boss.hp, lessThan(boss.hpMax), reason: 'the core is open');
    });
  });

  testWidgets('shots at the bare middle of the shield do nothing',
      (tester) async {
    await flight(tester, (game, boss, fly) async {
      // Boss 3 wears a turret and a pod, one on each side of its middle.
      expect(boss.parts.map((p) => p.kind),
          [PartKind.turret, PartKind.shieldPod]);
      await fly(8, () => boss.hostCenter.x);
      expect(boss.hp, boss.hpMax);
      expect(pod(boss).hp, pod(boss).hpMax);
    });
  });

  testWidgets('a beam takes the pod of a shielded boss', (tester) async {
    await flight(tester, front: DevType.laser, (game, boss, fly) async {
      final p = pod(boss);
      final hp = p.hp;
      await fly(8, () => boss.hostCenter.x);
      expect(p.hp, lessThan(hp));
    });
  });

  testWidgets('phase 1 parks with the core in the middle of the field',
      (tester) async {
    await flight(tester, (game, boss, fly) async {
      expect(boss.hostCenter.x, closeTo(config.gameWidth / 2, 1));
      for (final p in boss.parts) {
        expect(p.position.x, greaterThan(0));
        expect(p.x2, lessThan(config.gameWidth));
      }
    });
  });
}
