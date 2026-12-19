import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ol1n_pass/ol1n_pass.dart';

import '../l10n/l10n.dart';
import 'skin_store_service.dart';

/// Ol1n Pass in Kirian: unlocks every paid skin next to the game's own
/// purchases. Builds without the RevenueCat keys have no Pass at all — no SDK
/// start, no button.
class PassAccess {
  PassAccess._();

  static const _iosKey = String.fromEnvironment('RC_IOS_KEY');
  static const _androidKey = String.fromEnvironment('RC_ANDROID_KEY');
  static const _keychainGroup = String.fromEnvironment('PASS_KEYCHAIN_GROUP');

  static bool get available =>
      !kIsWeb &&
      !SkinStoreService.testerUnlock &&
      ((Platform.isIOS && _iosKey.isNotEmpty) ||
          (Platform.isAndroid && _androidKey.isNotEmpty));

  /// Attach before [SkinStoreService.init] so the first frame of the skin
  /// grid already knows about a Pass.
  static Future<void> init() async {
    if (!available) return;
    final pass = PassService.instance;
    SkinStoreService.instance.attachPass(pass.hasPass, restore: pass.restore);
    await pass.init(const PassConfig(
      appSlug: 'kirian',
      revenueCatApiKeyIos: _iosKey,
      revenueCatApiKeyAndroid: _androidKey,
      iosKeychainAccessGroup: _keychainGroup,
    ));
  }

  static Future<void> showPaywall(BuildContext context) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (context) => ListenableBuilder(
          listenable: SkinStoreService.instance,
          builder: (context, _) {
            final store = SkinStoreService.instance;
            final offer = store.skinsAllOffer;
            return PassPaywall(
              appUnlock: offer == null
                  ? null
                  : PassAppUnlock(
                      title: context.l10n.allSkins,
                      price: offer.price,
                      onBuy: store.buyAllSkins,
                    ),
              // Yearly is not sold yet, and link codes need pass-api.
              showYearly: false,
              showLinkCode: false,
            );
          },
        ),
      );
}

/// Opens the Pass paywall from under a skin grid; nothing when the build has
/// no Pass.
class PassButton extends StatelessWidget {
  const PassButton({super.key});

  @override
  Widget build(BuildContext context) {
    if (!PassAccess.available) return const SizedBox.shrink();
    return TextButton(
      onPressed: () => PassAccess.showPaywall(context),
      child: const Text(
        'OL1N PASS',
        style: TextStyle(
          color: Colors.cyanAccent,
          fontSize: 13,
          letterSpacing: 2,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
