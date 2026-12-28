import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// The baked background strips in the repo (plan 39, §6). Colour checks
/// (clash with the enemies, tone joins, density by tier) are measured in Go
/// by `pipeline/cmd/bgcheck strips`; this test pins what the game relies
/// on to draw them at all, and the size budget.
void main() {
  final skins =
      Directory('assets/skins').listSync().whereType<Directory>().toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  test('every strips.json lists 7 levels, 4 tiers and files that exist', () {
    var withStrips = 0;
    for (final skin in skins) {
      final f = File('${skin.path}/backgrounds/strips.json');
      if (!f.existsSync()) continue;
      withStrips++;
      final name = skin.path.split('/').last;
      final meta = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      expect(meta['version'], 2, reason: name);
      final layers = meta['layers'] as List;
      expect(layers, hasLength(4), reason: name);
      for (var l = 0; l < 4; l++) {
        final layer = layers[l] as Map<String, dynamic>;
        final groups = (l < 2 ? layer['levels'] : layer['tiers']) as List;
        expect(groups, hasLength(l < 2 ? 7 : 4), reason: '$name layer $l');
        for (final g in groups) {
          expect((g as List), isNotEmpty, reason: '$name layer $l');
          for (final file in g) {
            expect(
              File('${skin.path}/backgrounds/$file').existsSync(),
              isTrue,
              reason: '$name: $file',
            );
          }
        }
      }
      // The game no longer reads the single-tile layers of a skin with
      // strips; bakebg removes them so they do not ship twice.
      final legacy = Directory('${skin.path}/backgrounds')
          .listSync()
          .map((e) => e.path.split('/').last)
          .where((n) => RegExp(r'^layer_\d(_z\d+)?\.(webp|png)$').hasMatch(n));
      expect(legacy, isEmpty, reason: name);
    }
    expect(withStrips, greaterThan(0));
  });

  test('all backgrounds together stay under 110 MB', () {
    var bytes = 0;
    for (final skin in skins) {
      final d = Directory('${skin.path}/backgrounds');
      if (!d.existsSync()) continue;
      for (final f in d.listSync(recursive: true).whereType<File>()) {
        bytes += f.lengthSync();
      }
    }
    expect(bytes / (1 << 20), lessThan(110));
  });
}
