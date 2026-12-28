import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'dart:io';
import 'dart:math' show pi;

/// Platform detection — resolved once at startup. dart:io's [Platform] throws
/// in a browser, so every check is guarded by [kIsWeb] first.
const bool isWeb = kIsWeb;
final bool isIOS = !kIsWeb && Platform.isIOS;
final bool isAndroid = !kIsWeb && Platform.isAndroid;
final bool isMacOS = !kIsWeb && Platform.isMacOS;
final bool isDesktop =
    !kIsWeb && (Platform.isMacOS || Platform.isWindows || Platform.isLinux);

/// For logs: `ios`, `macos`, …, or `web`.
final String osName = kIsWeb ? 'web' : Platform.operatingSystem;
final String osVersion = kIsWeb ? '' : Platform.operatingSystemVersion;

/// Set by the Steam workflow (`--dart-define=STEAM_BUILD=true`). The Steam
/// macOS build is signed with Developer ID, which cannot carry the Game Center
/// entitlement, so anything that needs an App Store identity stays off there.
const bool steamBuild = bool.fromEnvironment('STEAM_BUILD');

/// The Windows build for the TapFun cloud service (`--dart-define=TAPFUN=true`,
/// docs/TAPFUN.md). The game runs on their server and streams to a browser,
/// so it stays offline: no LAN co-op, no font downloads, no telemetry, and
/// always fullscreen. It also never quits itself ([canQuit]). Everything else
/// plays as on Steam.
const bool tapfunBuild = bool.fromEnvironment('TAPFUN');

/// The game offers its own way out: a desktop, except on TapFun, where the
/// player ends the session in the browser and a closed game leaves them
/// looking at an empty server desktop.
final bool canQuit = isDesktop && !tapfunBuild;

/// A phone or tablet (not the web build).
bool get isMobile => mobileOverride ?? (isIOS || isAndroid);

/// Lets a test on a desktop machine stand in for a phone.
@visibleForTesting
bool? mobileOverride;

/// Reads game controllers: desktop, and phones and tablets — Backbone,
/// Kishi and Bluetooth pads, through the same `com.tyrian/gamepad` channel.
bool get padCapable => isDesktop || isMobile;

/// Phones and tablets play portrait, and landscape while a controller is
/// connected (PadOrientation).
bool mobileLandscape = false;

/// Desktop always runs landscape; mobile by [mobileLandscape].
bool get isLandscape => isMobile ? mobileLandscape : isDesktop;

/// The full controls are at hand: a desktop, or a phone with a controller.
/// Sigils, the boss duel and the arena need them.
bool get fullControls => isLandscape;

/// Camera angle in landscape. The camera shows the portrait field turned a
/// quarter counter-clockwise, so game UP (the way the ship flies) renders as
/// screen LEFT: the ship sits on the right and flies right to left, enemies
/// come in from the left edge. Components drawing upright text or icons in
/// the world rotate their canvas by this angle to cancel it.
const double landscapeCameraAngle = pi / 2;

/// A screen-space direction (x right, y down — stick, keys) in game space,
/// for a camera turned [landscape]. The camera renders the world turned by
/// -[landscapeCameraAngle], so screen LEFT is game UP and screen DOWN is game
/// LEFT: a stick pushed left flies the ship forward.
(double, double) screenToGame(double sx, double sy, {bool? landscape}) {
  if (!(landscape ?? isLandscape)) return (sx, sy);
  return (-sy, sx);
}

/// The inverse of [screenToGame]: where a game-space direction points on
/// screen. The sigil pad uses it to draw ship-space strokes where the thumb
/// made them.
(double, double) gameToScreen(double gx, double gy, {bool? landscape}) {
  if (!(landscape ?? isLandscape)) return (gx, gy);
  return (gy, -gx);
}
