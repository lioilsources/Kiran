import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../web/web_demo.dart';

/// End of the browser demo (lib/web/web_demo.dart): the first level is done,
/// the rest of the game is in the store apps.
class WebDemoEnd extends StatelessWidget {
  final VoidCallback onReplay;

  const WebDemoEnd({super.key, required this.onReplay});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    Widget button(String label, VoidCallback onTap, {bool primary = false}) =>
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: OutlinedButton(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(240, 48),
              foregroundColor: primary ? Colors.black : Colors.cyanAccent,
              backgroundColor: primary ? Colors.cyanAccent : Colors.transparent,
              side: const BorderSide(color: Colors.cyanAccent),
            ),
            child: Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, letterSpacing: 2)),
          ),
        );
    return Container(
      color: Colors.black87,
      padding: const EdgeInsets.all(24),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.webDemoEndTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.cyanAccent,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l10n.webDemoEndBody,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 12),
            button(l10n.webDemoGetApp, () => openUrl(storeUrl), primary: true),
            button('App Store', () => openUrl(appStoreUrl)),
            button('Google Play', () => openUrl(playStoreUrl)),
            button(l10n.webDemoReplay, onReplay),
          ],
        ),
      ),
    );
  }
}
