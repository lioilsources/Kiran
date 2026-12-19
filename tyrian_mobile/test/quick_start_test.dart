import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/services/skin_store_service.dart';

/// Plan 32 Q2: owned skins first.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('skin order', () {
    const owned = {'galaga', 'geometry_wars', 'default', 'rtype', 'ikaruga'};

    test('owned skins first, kSkins order inside both groups', () {
      final ordered =
          SkinStoreService.ownedFirst(kSkins, (id) => owned.contains(id));
      expect(ordered.length, kSkins.length);
      expect(ordered.map((s) => s.id).take(owned.length),
          ['galaga', 'rtype', 'ikaruga', 'geometry_wars', 'default']);
      final locked = ordered.skip(owned.length).map((s) => s.id).toList();
      expect(locked,
          [for (final s in kSkins) if (!owned.contains(s.id)) s.id]);
    });

    test('everything unlocked keeps kSkins as it is', () {
      expect(SkinStoreService.ownedFirst(kSkins, (_) => true), kSkins);
      expect(SkinStoreService.ownedFirst(kSkins, (_) => false), kSkins);
    });

    // 2.x has no skin_registry_consistency_test; on 3.x this lives there.
    test('kSkins is ordered by the release year in the name', () {
      final year = RegExp(r'\((\d{4})\)$');
      var last = 0;
      for (final s in kSkins) {
        final m = year.firstMatch(s.name);
        expect(m, isNotNull, reason: '${s.id} has no (year) in its name');
        final y = int.parse(m!.group(1)!);
        expect(y, greaterThanOrEqualTo(last), reason: '${s.id} is out of order');
        last = y;
      }
    });

    test('without a store (desktop, tests) the grid is kSkins', () {
      expect(SkinStoreService.instance.supported, isFalse);
      expect(SkinStoreService.instance.orderedSkins, kSkins);
    });
  });
}
