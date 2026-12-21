import 'dart:async';

import 'package:flutter/material.dart';

import '../services/skin_registry.dart';

/// The new skin's boss, face to face, while the skin loads (Prompts/38 §7.8):
/// over the whole screen, and gone about a second later.
class SkinReveal {
  static const fade = Duration(milliseconds: 180);
  static const shortest = Duration(milliseconds: 900);

  static String imageOf(String skinId) =>
      'assets/skins/$skinId/ui/boss_head.webp';

  final OverlayEntry _entry;
  final ValueNotifier<bool> _shown;
  final _clock = Stopwatch()..start();
  bool _gone = false;

  SkinReveal._(this._entry, this._shown);

  /// Null where there is nothing to draw over.
  static SkinReveal? show(BuildContext context, String skinId) {
    final overlay = Overlay.maybeOf(context, rootOverlay: true);
    if (overlay == null) return null;
    final shown = ValueNotifier(false);
    final entry = OverlayEntry(
      builder: (_) => _Head(
        skin: kSkins.firstWhere((s) => s.id == skinId),
        shown: shown,
      ),
    );
    overlay.insert(entry);
    return SkinReveal._(entry, shown);
  }

  /// The skin is in: leave once the head has been seen.
  Future<void> finish() async {
    final left = shortest - _clock.elapsed;
    if (left > Duration.zero) await Future<void>.delayed(left);
    if (_gone) return;
    _shown.value = false;
    await Future<void>.delayed(fade);
    cancel();
  }

  /// Off at once: the screen that asked for it is gone.
  void cancel() {
    if (_gone) return;
    _gone = true;
    _entry.remove();
    _entry.dispose();
  }
}

class _Head extends StatefulWidget {
  final SkinInfo skin;
  final ValueNotifier<bool> shown;
  const _Head({required this.skin, required this.shown});

  @override
  State<_Head> createState() => _HeadState();
}

class _HeadState extends State<_Head> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.shown.value = true;
    });
  }

  @override
  Widget build(BuildContext context) => AbsorbPointer(
    child: ValueListenableBuilder<bool>(
      valueListenable: widget.shown,
      builder: (_, shown, child) => AnimatedOpacity(
        opacity: shown ? 1 : 0,
        duration: SkinReveal.fade,
        child: child,
      ),
      child: ColoredBox(
        color: Colors.black,
        child: Stack(
          fit: StackFit.expand,
          children: [
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 1, end: 1.08),
              duration: const Duration(milliseconds: 1600),
              builder: (_, k, child) => Transform.scale(scale: k, child: child),
              child: Image.asset(
                SkinReveal.imageOf(widget.skin.id),
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => const SizedBox(),
              ),
            ),
            Align(
              alignment: const Alignment(0, 0.86),
              child: Text(
                widget.skin.name.split(' (').first.toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 6,
                  decoration: TextDecoration.none,
                  shadows: [Shadow(blurRadius: 12)],
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
