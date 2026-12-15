import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_localizations.dart';

/// The in-game language choice. `null` follows the system language; any other
/// value overrides it. Steam review requires a language option inside the
/// game, because neither the Steam client language nor the OS locale reaches
/// a game that does not use the Steamworks SDK.
abstract final class LanguageChoice {
  static const _prefsKey = 'ui_locale';

  /// The override [TyrianApp] hands to `MaterialApp.locale`.
  static final ValueNotifier<Locale?> current = ValueNotifier(null);

  /// AUTO first, then every shipped locale in the generated order.
  static List<Locale?> get options => [
    null,
    ...AppLocalizations.supportedLocales,
  ];

  /// Restores the saved choice. Call before `runApp`.
  static Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    current.value = parse(prefs.getString(_prefsKey));
  }

  /// Steps through [options], wrapping at both ends, and persists the result.
  static Future<void> step(int dir) async {
    final opts = options;
    final i = opts.indexWhere((l) => l == current.value);
    final next = opts[((i < 0 ? 0 : i) + dir) % opts.length];
    current.value = next;
    final prefs = await SharedPreferences.getInstance();
    if (next == null) {
      await prefs.remove(_prefsKey);
    } else {
      await prefs.setString(_prefsKey, next.toLanguageTag());
    }
  }

  /// Reads a saved tag back; unknown or unsupported tags mean AUTO.
  @visibleForTesting
  static Locale? parse(String? tag) {
    if (tag == null || tag.isEmpty) return null;
    final parts = tag.split('-');
    final locale = parts.length < 2
        ? Locale(parts[0])
        : parts[1].length == 4
        ? Locale.fromSubtags(languageCode: parts[0], scriptCode: parts[1])
        : Locale(parts[0], parts[1]);
    return AppLocalizations.supportedLocales.contains(locale) ? locale : null;
  }

  /// The language's own name, so a player can find it without reading the
  /// current one. Falls back to the tag for a locale added without a name.
  static String nativeName(Locale locale) =>
      _names[locale.toLanguageTag()] ?? locale.toLanguageTag();

  static const _names = {
    'ar': 'العربية',
    'bn': 'বাংলা',
    'ca': 'Català',
    'cs': 'Čeština',
    'da': 'Dansk',
    'de': 'Deutsch',
    'el': 'Ελληνικά',
    'en': 'English',
    'es': 'Español',
    'fi': 'Suomi',
    'fr': 'Français',
    'gu': 'ગુજરાતી',
    'he': 'עברית',
    'hi': 'हिन्दी',
    'hr': 'Hrvatski',
    'hu': 'Magyar',
    'id': 'Bahasa Indonesia',
    'it': 'Italiano',
    'ja': '日本語',
    'kn': 'ಕನ್ನಡ',
    'ko': '한국어',
    'ml': 'മലയാളം',
    'mr': 'मराठी',
    'ms': 'Bahasa Melayu',
    'nb': 'Norsk bokmål',
    'nl': 'Nederlands',
    'or': 'ଓଡ଼ିଆ',
    'pa': 'ਪੰਜਾਬੀ',
    'pl': 'Polski',
    'pt': 'Português (Brasil)',
    'pt-PT': 'Português (Portugal)',
    'ro': 'Română',
    'ru': 'Русский',
    'sk': 'Slovenčina',
    'sl': 'Slovenščina',
    'sv': 'Svenska',
    'ta': 'தமிழ்',
    'te': 'తెలుగు',
    'th': 'ไทย',
    'tr': 'Türkçe',
    'uk': 'Українська',
    'ur': 'اردو',
    'vi': 'Tiếng Việt',
    'zh': '简体中文',
    'zh-Hant': '繁體中文',
  };
}
