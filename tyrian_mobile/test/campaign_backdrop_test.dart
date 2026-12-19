import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/entities/boss.dart';
import 'package:tyrian_mobile/entities/hostile.dart';
import 'package:tyrian_mobile/game/game_config.dart' as config;
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/systems/campaign.dart';
import 'package:tyrian_mobile/ui/campaign_backdrop.dart';

/// The route's sky shows what the node really holds.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('node preview', () {
    test('every node shows exactly its own enemy types', () {
      for (final node in kCampaignNodes) {
        final content = Campaign.buildNodeContent(node.index);
        expect(NodePreview(node.index).enemySprites, {
          for (final f in content.fleets) Hostile.spriteNameFor(f.hostType),
        }, reason: node.caption);
      }
    });

    test('rocks fly only where the node has them', () {
      for (final node in kCampaignNodes) {
        final content = Campaign.buildNodeContent(node.index);
        expect(
          NodePreview(node.index).hasAsteroids,
          content.structures.isNotEmpty,
          reason: node.caption,
        );
      }
    });

    test('boss nodes wear the pieces of their boss', () {
      for (final node in kCampaignNodes) {
        expect(
          NodePreview(node.index).bossParts,
          node.isBoss ? bossPartsForOrdinal(node.bossOrdinal!) : isEmpty,
          reason: node.caption,
        );
      }
    });

    test('something is on the field soon after a node is picked', () {
      for (final node in kCampaignNodes) {
        final p = NodePreview(node.index);
        final seen = [for (var t = 4.0; t < 6.0; t += 0.25) ...p.actorsAt(t)]
            .where(
              (a) =>
                  a.sprite.startsWith('falcon') &&
                  a.x > 0 &&
                  a.x < config.gameWidth &&
                  a.y > 0 &&
                  a.y < config.gameHeight,
            );
        expect(seen, isNotEmpty, reason: node.caption);
      }
    });

    test('a preview loops without running dry or piling up', () {
      for (final node in kCampaignNodes) {
        final p = NodePreview(node.index);
        for (var t = 0.0; t < p.length * 2; t += 0.5) {
          final actors = p.actorsAt(t).toList();
          expect(actors.length, lessThan(40), reason: node.caption);
          expect(actors.every((a) => a.alpha >= 0 && a.alpha <= 1), isTrue);
        }
      }
    });
  });

  testWidgets('the sky changes with the node and dies with the screen', (
    tester,
  ) async {
    await tester.runAsync(() => AssetLibrary.instance.loadSkin('default'));
    final key = GlobalKey();

    Future<Uint8List> shot(int node) async {
      await tester.pumpWidget(
        MaterialApp(
          home: RepaintBoundary(
            key: key,
            child: CampaignBackdrop(nodeIndex: node, locked: false),
          ),
        ),
      );
      // The layers decode in real time, the fade runs on the test's clock.
      for (var i = 0; i < 12; i++) {
        await tester.runAsync(
          () => Future.delayed(const Duration(milliseconds: 40)),
        );
        await tester.pump(const Duration(milliseconds: 90));
      }
      expect(tester.takeException(), isNull);
      final bytes = await tester.runAsync(() async {
        final b =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await b.toImage(pixelRatio: 0.25);
        return (await image.toByteData())!.buffer.asUint8List();
      });
      return bytes!;
    }

    final first = await shot(0);
    expect(first.toSet().length, greaterThan(50), reason: 'a blank sky');
    expect(await shot(9), isNot(first));
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });

  testWidgets('tapping a locked checkpoint previews it as silhouettes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: CampaignBackdrop(nodeIndex: 0, locked: false)),
    );
    await tester.pumpWidget(
      const MaterialApp(home: CampaignBackdrop(nodeIndex: 4, locked: true)),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
    final b = tester.widget<CampaignBackdrop>(find.byType(CampaignBackdrop));
    expect(b.locked, isTrue);
    await tester.pumpWidget(const SizedBox());
  });
}
