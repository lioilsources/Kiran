import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_catalog.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';

/// The lessons' texts in every language (Prompts/40 §4), read from the ARB
/// files themselves: a missing key would quietly show English in the game.
void main() {
  Map<String, dynamic> read(String path) =>
      jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
  final arbs = {
    for (final f in Directory('lib/l10n').listSync().whereType<File>())
      if (f.path.endsWith('.arb'))
        f.uri.pathSegments.last.replaceAll(RegExp(r'^app_|\.arb$'), ''):
            read(f.path),
  };
  final en = arbs['en']!;
  final keys = en.keys.where((k) =>
      k.startsWith('guide') ||
      k.startsWith('obj') ||
      const {'newSigil', 'newSkill', 'lessonStart', 'lessonAgain', 'lessonNext',
          'sigilLocked', 'practiceCount', 'practiceDone', 'newCampaign',
          'newCampaignConfirm', 'campaignTeaches'}.contains(k));
  final slot = RegExp(r'\{(\w+)[},]');
  Set<String?> slots(String s) =>
      {for (final m in slot.allMatches(s)) m.group(1)};

  test('there are 45 languages', () => expect(arbs.length, 45));

  test('every lesson text is translated, with its placeholders', () {
    for (final MapEntry(key: code, value: arb) in arbs.entries) {
      for (final k in keys) {
        expect(arb[k], isA<String>(), reason: '$code lacks $k');
        final t = arb[k] as String;
        expect(t.trim(), isNotEmpty, reason: '$code $k');
        expect(slots(t).containsAll(slots(en[k] as String)), isTrue,
            reason: '$code $k: $t');
        if (k.startsWith('guide')) {
          expect(t.length, lessThanOrEqualTo(85), reason: '$code $k: $t');
        }
      }
    }
  });

  test('every sigil has its line, the same as in the Field Guide', () {
    for (final s in SigilCatalog.all) {
      final n = s.kind.name;
      expect(en['guide${n[0].toUpperCase()}${n.substring(1)}Mira'],
          isA<String>(), reason: n);
    }
    final episodes = read('../store/guides/guides.json')['episodes'] as Map;
    for (final layer in SigilLayer.values) {
      for (final item in episodes[layer.name]['items'] as List) {
        final name = item['key'] as String;
        final said = (item['lines_game'] ?? item['lines']) as List;
        for (final line in said) {
          if (line[0] != 'mira') continue;
          expect(
              en['guide${name[0].toUpperCase()}${name.substring(1)}Mira'],
              line[1],
              reason: 'run bin/guide_to_arb.py');
        }
      }
    }
  });

  // "Untouchable" is a caste slur in these languages; the game means that
  // nothing hits the ship.
  test('no caste word stands for a dodge', () {
    const words = {
      'bn': 'অস্পৃশ্য', 'or': 'ଅସ୍ପୃଶ୍ୟ', 'kn': 'ಅಸ್ಪೃಶ್ಯ', 'gu': 'અસ્પૃશ્ય',
      'pa': 'ਅਛੂਤ', 'ta': 'தீண்டத்தகாத', 'hi': 'अछूत ', 'mr': 'अस्पृश्य',
    };
    words.forEach((code, word) {
      for (final MapEntry(:key, :value) in arbs[code]!.entries) {
        if (value is String) {
          expect(value.contains(word), isFalse, reason: '$code $key');
        }
      }
    });
  });
}
