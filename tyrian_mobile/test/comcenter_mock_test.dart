import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/l10n/l10n.dart';
import 'package:tyrian_mobile/services/asset_library.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/ui/ui_theme.dart';

import 'mock/comcenter_mock.dart';

/// Prompts/38 phase 0. The pictures for the owner:
///
///   flutter test test/comcenter_mock_test.dart --dart-define=MOCK_OUT=/some/dir
///
/// With MOCK_OUT the skins' own fonts load (google_fonts fetches them) and
/// every size is written as a PNG. Without it the test only checks that both
/// layouts hold together, with the test font and no network.
const _out = String.fromEnvironment('MOCK_OUT');

/// Commons first, so the vault looks like a few hours in, not a cheat.
List<ModSpec> _some(int n) => [
  for (var i = 0; i < n; i++) kMods[(i * 7) % kMods.length],
];

Vessel _ship(String hull) {
  final v = Vessel()..pilotName = 'OLIN';
  v.equipWeapon(DevType.generatorBasic, WeaponSlot.generator);
  for (var i = 0; i < 12; i++) {
    v.getDevice(WeaponSlot.generator)!.upgrade();
  }
  v.fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
  final gun = v.fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun);
  for (var i = 0; i < 3; i++) {
    gun.upgrade();
  }
  v.fitWeapon(DevType.smallBubble, WeaponSlot.leftGun)
    ..upgrade()
    ..upgrade();
  v.nextWeaponLevel = 2;
  v.credit = 184250;
  v.score = 1234567;
  v.setHull(HullSpec.byId(hull));
  final s = ModsState.instance;
  for (final r in [RackKind.front, RackKind.hull]) {
    final i = s.vault.firstWhere((i) => i.spec!.fitsRack(r));
    if (v.fitMod(i, r) == null) s.vault.remove(i);
  }
  return v;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const full = [Size(1280, 720), Size(1280, 800), Size(1920, 1080)];
  const phone = [Size(844, 390), Size(667, 375)];

  for (final skin in ['default', 'abadox']) {
    testWidgets('mock $skin', (tester) async {
      SharedPreferences.setMockInitialValues({});
      if (_out.isNotEmpty) {
        HttpOverrides.global = null;
        // google_fonts keeps what it fetched here.
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => Directory.systemTemp.path,
        );
      }
      final previews = (await tester.runAsync(() async {
        await AssetLibrary.instance.loadSkin(skin);
        if (_out.isNotEmpty) {
          for (final w in [FontWeight.normal, FontWeight.bold]) {
            UiTheme.forSkin(skin).styled(TextStyle(fontWeight: w));
          }
          await GoogleFonts.pendingFonts();
          // Letters the skin fonts lack come from the system in the game; a
          // test has no system fonts, nor the icon font.
          final icons = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/'
              'artifacts/material_fonts/MaterialIcons-Regular.otf';
          for (final (family, path) in [
            ('MockFallback', '/System/Library/Fonts/Supplemental/Arial.ttf'),
            ('MaterialIcons', icons),
          ]) {
            final bytes = File(path).readAsBytesSync();
            await (FontLoader(family)
                  ..addFont(Future.value(ByteData.sublistView(bytes))))
                .load();
          }
        }
        return AssetLibrary.instance.loadPreviews();
      }))!;

      Future<void> shot(
        Size size,
        MockZone zone,
        bool isPhone,
        String hull, {
        bool beside = false,
      }) async {
        ModsState.instance.reset();
        for (final m in _some(24)) {
          ModsState.instance.vault.add(ModInstance('u_${m.id}', m.id));
        }
        final v = _ship(hull);
        final dpr = isPhone ? 2.0 : 1.0;
        tester.view.physicalSize = size * dpr;
        tester.view.devicePixelRatio = dpr;
        addTearDown(tester.view.reset);
        final key = GlobalKey();
        // The test font is far wider than any skin's, so without the real
        // fonts an overflow says nothing; every other error still fails.
        final report = FlutterError.onError;
        if (_out.isEmpty) {
          FlutterError.onError = (d) {
            if (!'${d.exception}'.contains('overflowed')) report?.call(d);
          };
        }
        await tester.pumpWidget(
          MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: const Locale('cs'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            home: RepaintBoundary(
              key: key,
              child: Material(
                color: Colors.black,
                child: ComCenterMock(
                  vessel: v,
                  previews: previews,
                  zone: zone,
                  phone: isPhone,
                  detailBeside: beside,
                  candidate: 'triple',
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        if (_out.isEmpty) {
          FlutterError.onError = report;
          expect(tester.takeException(), isNull);
          return;
        }
        final name =
            '${isPhone ? 'phone' : 'full'}_${size.width.round()}x'
            '${size.height.round()}_${skin}_${zone.name}_$hull${beside ? '_B' : ''}';
        final e = tester.takeException();
        // ignore: avoid_print
        print('$name ${e ?? 'ok'}');
        await tester.runAsync(() async {
          final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await b.toImage(pixelRatio: dpr);
          final png = await image.toByteData(format: ui.ImageByteFormat.png);
          File('$_out/$name.png')
            ..parent.createSync(recursive: true)
            ..writeAsBytesSync(png!.buffer.asUint8List());
        });
      }

      for (final s in full) {
        await shot(s, MockZone.loadout, false, 'falcon');
        await shot(s, MockZone.hangar, false, 'colossus');
        await shot(s, MockZone.hangar, false, 'colossus', beside: true);
      }
      for (final s in phone) {
        await shot(s, MockZone.loadout, true, 'falcon');
        await shot(s, MockZone.hangar, true, 'colossus');
        await shot(s, MockZone.skins, true, 'falcon');
      }
    });
  }
}
