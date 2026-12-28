import 'package:flutter/foundation.dart' show kIsWeb;

import 'open_store_io.dart'
    if (dart.library.js_interop) 'open_store_web.dart' as impl;

/// Where a demo sends the player for the full game. The browser build is a
/// demo next to the store apps (DevConventions plan 06, 5b), the Steam demo
/// one next to the game on Steam. What they contain: lib/game/demo.dart.
const String appStoreUrl = 'https://apps.apple.com/app/id6774868017';
const String playStoreUrl =
    'https://play.google.com/store/apps/details?id=com.ab.kiran';

/// The Steam client's own page for the full game, and the web page for when
/// nothing answers steam:// links.
const String steamClientUrl = 'steam://store/5258090';
const String steamWebUrl = 'https://store.steampowered.com/app/5258090/';

/// Opens [url] in a new browser tab, or on a desktop in whatever handles it;
/// [fallback] when nothing does. No-op on phones.
void openUrl(String url, {String? fallback}) =>
    impl.openUrl(url, fallback: fallback);

/// Leads to the full game: the Steam page, or in the browser the store that
/// fits the visitor's device (App Store on Apple devices, else Google Play).
void openFullGame() => kIsWeb
    ? openUrl(impl.isAppleDevice() ? appStoreUrl : playStoreUrl)
    : openUrl(steamClientUrl, fallback: steamWebUrl);
