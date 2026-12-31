import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/game/platform_config.dart' as platform;
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/services/audio_log.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/systems/campaign_tracker.dart';

/// The flight's boss fires down only, which left the upper corners safe: a
/// ship could sit out the whole fight there. The flank burst reaches it.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});
  audioBackendAvailable = false;

  /// Boss [node] parked, then [seconds] with the ship held at ([u], [v]) of
  /// the field. Returns the damage it took and the shots seen flying up or
  /// near level.
  Future<({double lost, int flank})> hold(
      WidgetTester tester, int node, double u, double v, double seconds) async {
    platform.mobileOverride = true;
    platform.mobileLandscape = false;
    addTearDown(() => platform.mobileOverride = null);
    final game = TyrianGame();
    var lost = 0.0;
    final flank = <Object>{};
    await tester.runAsync(() async {
      game.onGameResize(Vector2(400, 800));
      await game.load(); // ignore: invalid_use_of_internal_member
      game.mount(); // ignore: invalid_use_of_internal_member
      await game.ready();
      game.mode = GameMode.campaign;
      game.resetForNewGame();
      game.campaignTracker = CampaignTracker();
      game.campaign =
          CampaignState(vessel: game.vessel.toSaveMap(), currentNode: node);
      game.currentSectorIndex = node;
      game.startGame();
      await Future<void>.delayed(Duration.zero);
      final sector = game.currentSector!;
      sector.fleets.removeWhere((f) => f.bossSpec == null);
      sector.fleets.single.enterTime = 0.1;
      game.botInput = () => (dx: 0, dy: 0, fire: false);

      Future<void> fly(double s, double x, double y, {bool count = false}) async {
        for (var i = 0; i < s * 60; i++) {
          final ship = game.vessel;
          ship.position
              .setValues(config.gameWidth * x, config.gameHeight * y);
          ship.hp = ship.hpMax;
          ship.shield = 0;
          final before = ship.hp;
          game.update(1 / 60);
          if (count) {
            lost += before - ship.hp;
            flank.addAll(game.enemyProjectiles.where((p) => p.speed < 6));
          }
          await Future<void>.delayed(Duration.zero);
        }
      }

      await fly(9, 0.05, 0.95);
      expect(sector.fleets.single.hostiles.whereType<Boss>().single.duel,
          isFalse);
      await fly(seconds, u, v, count: true);
    });
    return (lost: lost, flank: flank.length);
  }

  for (final node in [4, 9, 14, 19]) {
    for (final u in [0.08, 0.92]) {
      testWidgets('boss of node $node reaches the upper corner $u',
          (tester) async {
        final r = await hold(tester, node, u, 0.08, 8);
        expect(r.flank, greaterThanOrEqualTo(6));
        expect(r.lost, greaterThan(0));
      });
    }
  }

  testWidgets('a ship below the boss never sees the burst', (tester) async {
    final r = await hold(tester, 9, 0.5, 0.85, 8);
    expect(r.flank, 0);
  });

  testWidgets('passing by the boss costs nothing', (tester) async {
    final r = await hold(tester, 9, 0.92, 0.08, 1);
    expect(r.flank, 0);
  });
}
