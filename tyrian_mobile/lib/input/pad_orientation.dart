import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;

/// Phones and tablets follow what is in the player's hands: a connected
/// controller (Backbone, Kishi, a Bluetooth pad) turns the game to landscape,
/// flying right to left as on desktop; without one it plays in portrait.
abstract final class PadOrientation {
  /// The running game: called after [platform.mobileLandscape] changed.
  static void Function()? onTurn;

  /// The running game may put a turn off; it is asked again on every poll.
  static bool Function()? holds;

  /// Lock the screen to portrait until a controller reports. Call before the
  /// first frame.
  static Future<void> init() async {
    if (platform.isMobile) await _lock();
  }

  /// Every successful poll says whether a controller is there.
  static void note(bool connected) {
    if (!platform.isMobile || connected == platform.mobileLandscape) return;
    if (holds?.call() ?? false) return;
    platform.mobileLandscape = connected;
    _lock();
    onTurn?.call();
  }

  static Future<void> _lock() => SystemChrome.setPreferredOrientations(
    platform.mobileLandscape
        ? const [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]
        : const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown],
  );
}
