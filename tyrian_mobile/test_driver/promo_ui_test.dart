import 'dart:io';

import 'package:flutter_driver/flutter_driver.dart';

/// Screen-recorded trailer scenes on the macOS debug build
/// (`PROMO=ui`, see bin/promo_ui.sh). The menus are Flutter widgets, so the
/// PromoDirector cannot film them; this records the window instead. The
/// window sits at (40, 40) pt, 1280×720 pt. One scene per run,
/// `$PROMO_UI_SCENE`:
///   death — a flight, the hull lost on cue, REDEPLOY, the Com Center with
///           the loadout that survived it
///   shop  — Com Center: MAX CREDITS, buy a Blaster and upgrade it, switch to
///           the owned Laser and back for free, buy a Small Laser
Future<void> main() async {
  final dir = Platform.environment['PROMO_UI_DIR'] ?? 'build/promo_ui';
  final scene = Platform.environment['PROMO_UI_SCENE'] ?? 'death';
  final px = int.parse(Platform.environment['PROMO_UI_SCALE'] ?? '2');
  await Directory(dir).create(recursive: true);
  final driver = await FlutterDriver.connect();

  Future<void> wait(num s) =>
      Future<void>.delayed(Duration(milliseconds: (s * 1000).round()));

  Future<void> front() => Process.run('osascript',
      ['-e', 'tell application id "com.ol1n.tyrianMobile" to activate']);

  // ffmpeg, not screencapture -v: the latter cuts long takes short.
  Future<Process> record(String name, int secs) async {
    await front();
    stdout.writeln('rec $name ${DateTime.now().toIso8601String()}');
    return Process.start('ffmpeg', [
      '-nostdin', '-v', 'error', '-y', '-f', 'avfoundation',
      '-capture_cursor', '0', '-framerate', '60', '-pixel_format', 'nv12',
      '-i', 'Capture screen 0:none', '-t', '$secs',
      '-vf', 'crop=${1280 * px}:${720 * px}:${40 * px}:${40 * px},'
          'scale=1920:1080',
      '-c:v', 'h264_videotoolbox', '-b:v', '40M', '$dir/$name.mov',
    ]);
  }

  Future<void> still(String name) async {
    await front();
    await Process.run('screencapture',
        ['-x', '-o', '-R', '40,40,1280,720', '$dir/$name.png']);
  }

  final continueBtn = find.text('CONTINUE MISSION');

  Future<void> toComCenter() async {
    // A seeded pilot opens on the skin picker; the default skin is first.
    try {
      await driver.waitFor(continueBtn, timeout: const Duration(seconds: 5));
    } on DriverError {
      await driver.tap(find.text('Kiran (2026)'));
      await driver.waitFor(continueBtn, timeout: const Duration(seconds: 60));
    }
  }

  Future<void> death() async {
    await toComCenter();
    await driver.tap(continueBtn);
    await wait(2);
    final rec = await record('death', 30);
    await wait(9);
    await driver.requestData('kill');
    stdout.writeln('kill ${DateTime.now().toIso8601String()}');
    await wait(4); // the hull explosion and VESSEL LOST read
    await driver.tap(find.text('REDEPLOY'));
    stdout.writeln('redeploy ${DateTime.now().toIso8601String()}');
    await driver.requestData('revive');
    await rec.exitCode;
    await still('death_after');
  }

  Future<void> shop() async {
    await toComCenter();
    await wait(2);
    final rec = await record('shop', 40);
    Future<void> tap(String key, [num after = 1.6]) async {
      await driver.tap(find.byValueKey(key));
      await wait(after);
    }

    final title = find.text('COMMAND CENTER');
    await wait(2);
    // Long-press the title: the cheats bar.
    await driver.scroll(title, 0, 0, const Duration(milliseconds: 1200));
    await wait(1.2);
    await driver.tap(find.text('MAX CREDITS'));
    await wait(1.5);
    await driver.scroll(title, 0, 0, const Duration(milliseconds: 1200));
    await wait(1.5);
    await tap('promo_chip_frontGun_2', 1.2); // Blaster: select
    await tap('promo_buy_frontGun', 2); // buy
    await tap('promo_upg_frontGun');
    await tap('promo_upg_frontGun');
    await tap('promo_upg_frontGun', 2);
    await tap('promo_chip_frontGun_3', 2); // owned Laser: free switch
    await tap('promo_chip_frontGun_2', 2); // and back
    await tap('promo_chip_leftGun_3', 1.2); // Small Laser
    await tap('promo_buy_leftGun', 2);
    await tap('promo_upg_leftGun');
    await tap('promo_upg_leftGun', 2);
    stdout.writeln('shop done ${DateTime.now().toIso8601String()}');
    await rec.exitCode;
    await still('shop_after');
  }

  // The first frame can take minutes on a cold debug build.
  for (var i = 0;; i++) {
    try {
      await driver.runUnsynchronized(() => driver.waitFor(
          find.byType('GameWidget<TyrianGame>'),
          timeout: const Duration(minutes: 3)));
      break;
    } on DriverError {
      if (i == 60) rethrow;
      await wait(1);
    }
  }
  await wait(4);
  try {
    await driver.runUnsynchronized(scene == 'shop' ? shop : death);
  } finally {
    await driver.close();
  }
}
