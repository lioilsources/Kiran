import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/ui/arena_panel.dart';
import 'package:tyrian_mobile/ui/grimoire.dart';

/// The controller's screens were made for a monitor; a phone held sideways
/// shows them on 390 points of height, between a notch and a home bar.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pump(WidgetTester tester, Widget child) async {
    await tester.binding.setSurfaceSize(const Size(844, 390));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
            padding: const EdgeInsets.fromLTRB(59, 0, 59, 21)),
        child: app!,
      ),
      home: Scaffold(body: Stack(children: [child])),
    ));
    await tester.pump(const Duration(milliseconds: 50));
  }

  testWidgets('the arena panel fits', (tester) async {
    await pump(
        tester,
        ArenaPanel(
          game: TyrianGame()..vessel = Vessel(),
          inArena: true,
          onFight: () {},
          onResume: () {},
          onLeave: () {},
        ));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the grimoire fits', (tester) async {
    await pump(tester, GrimoireOverlay(onClose: () {}));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
