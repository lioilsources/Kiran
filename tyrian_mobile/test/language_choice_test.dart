import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/l10n/app_localizations.dart';
import 'package:tyrian_mobile/l10n/language_choice.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    LanguageChoice.current.value = null;
  });

  test('every shipped locale has a native name', () {
    for (final l in AppLocalizations.supportedLocales) {
      expect(LanguageChoice.nativeName(l), isNot(l.toLanguageTag()),
          reason: 'missing name for ${l.toLanguageTag()}');
    }
  });

  test('every Steam store language is selectable', () {
    // The Supported Languages list on the Steam store page (Steam review).
    const steam = [
      'en', 'fr', 'it', 'de', 'es', 'pt', 'id', 'ja', 'ko', 'ru', 'th',
      'zh-Hant', 'tr', 'vi', 'zh', 'cs',
    ];
    for (final tag in steam) {
      expect(LanguageChoice.parse(tag), isNotNull, reason: tag);
    }
  });

  test('saved tags round-trip, unknown ones fall back to AUTO', () {
    for (final l in AppLocalizations.supportedLocales) {
      expect(LanguageChoice.parse(l.toLanguageTag()), l);
    }
    expect(LanguageChoice.parse('xx'), isNull);
    expect(LanguageChoice.parse(null), isNull);
  });

  test('stepping wraps around and persists', () async {
    await LanguageChoice.step(-1);
    expect(LanguageChoice.current.value,
        AppLocalizations.supportedLocales.last);
    await LanguageChoice.step(1);
    expect(LanguageChoice.current.value, isNull);
    await LanguageChoice.step(1);
    final first = AppLocalizations.supportedLocales.first;
    expect(LanguageChoice.current.value, first);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('ui_locale'), first.toLanguageTag());
    await LanguageChoice.load();
    expect(LanguageChoice.current.value, first);
  });
}
