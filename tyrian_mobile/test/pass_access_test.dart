import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tyrian_mobile/services/pass_access.dart';
import 'package:tyrian_mobile/services/skin_registry.dart';
import 'package:tyrian_mobile/services/skin_store_service.dart';

void main() {
  test('a build without RevenueCat keys has no Pass', () {
    expect(PassAccess.available, isFalse);
  });

  test('the store service follows the Pass', () {
    final service = SkinStoreService.instance;
    final pass = ValueNotifier(false);
    var notified = 0;
    void listener() => notified++;
    service
      ..attachPass(pass)
      ..addListener(listener);
    expect(service.hasPass, isFalse);
    pass.value = true;
    expect(service.hasPass, isTrue);
    expect(notified, 1);
    pass.value = false;
    expect(service.hasPass, isFalse);
    service.removeListener(listener);
  });

  test('Pass products are left to RevenueCat', () {
    expect(SkinStoreService.isPassProduct('com.ol1n.pass.lifetime.kirian'), isTrue);
    expect(SkinStoreService.isPassProduct('pass_lifetime'), isTrue);
    for (final s in kSkins.where((s) => s.productId != null)) {
      expect(SkinStoreService.isPassProduct(s.productId!), isFalse, reason: s.id);
    }
  });
}
