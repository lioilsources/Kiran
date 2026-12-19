import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../game/platform_config.dart' as platform;

/// Phones and tablets play landscape by default, as on desktop; portrait is
/// the main-menu alternative. Desktop has no choice (always landscape).
abstract final class OrientationSettings {
  static const _key = 'mobile_landscape';

  /// Read the choice and lock the screen to it. Call before the first frame.
  static Future<void> init() async {
    if (!platform.isMobile) return;
    final prefs = await SharedPreferences.getInstance();
    platform.mobileLandscape = prefs.getBool(_key) ?? true;
    await _apply();
  }

  /// Switch now: the window turns, the game re-lays its camera on resize.
  static Future<void> setLandscape(bool v) async {
    platform.mobileLandscape = v;
    await _apply();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, v);
  }

  static Future<void> _apply() => SystemChrome.setPreferredOrientations(
    platform.mobileLandscape
        ? const [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]
        : const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
  );
}
