import 'package:flutter/foundation.dart' show kIsWeb;

import 'open_store_stub.dart'
    if (dart.library.js_interop) 'open_store_web.dart' as impl;

/// The browser build is a demo next to the store apps (DevConventions plan 06,
/// 5b): one skin, the first level, then links to the stores. Campaign, arena
/// and LAN co-op stay in the apps.
const bool webDemo = kIsWeb;

/// The only skin the demo plays; the others show their previews and lead to
/// the store when tapped.
const String webDemoSkin = 'default';

/// Level 1 is three parts (Sector._parts); the demo ends after them.
const int webDemoSectors = 3;

const String appStoreUrl = 'https://apps.apple.com/app/id6774868017';
const String playStoreUrl =
    'https://play.google.com/store/apps/details?id=com.ab.kiran';

/// Opens [url] in a new browser tab. No-op outside the browser.
void openUrl(String url) => impl.openUrl(url);

/// The store that fits the visitor's device: App Store on Apple devices,
/// Google Play everywhere else.
String get storeUrl => impl.isAppleDevice() ? appStoreUrl : playStoreUrl;
