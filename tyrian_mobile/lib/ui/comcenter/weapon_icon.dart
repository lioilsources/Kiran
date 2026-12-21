import 'package:flutter/material.dart';

import '../../services/asset_library.dart';
import '../skin_painter.dart';

/// A weapon's icon on a plate in its family colour: the skin's drawn icon
/// from `ui/weapon_icons.webp`, or the shot sprite the game fires where the
/// skin has none. Either way it is the same size on the same plate, so a
/// row of chips never mixes two looks of different weight.
class WeaponIcon extends StatelessWidget {
  /// Key into the skin's weapon sheet: a WeaponFamily name or `gen`.
  final String? id;

  /// Sprite (atlas name) to show when the sheet has no [id].
  final String? fallback;
  final Color color;

  /// The largest side; the icon shrinks to the chip's height when that is
  /// smaller, so a short phone never clips it.
  final double size;

  const WeaponIcon({
    super.key,
    required this.id,
    required this.fallback,
    required this.color,
    required this.size,
  });

  /// Whether there is anything to draw.
  bool get drawable =>
      (id != null && AssetLibrary.instance.weaponIcon(id!) != null) ||
      (fallback != null && AssetLibrary.instance.getSprite(fallback!) != null);

  @override
  Widget build(BuildContext context) {
    final lib = AssetLibrary.instance;
    final drawn = id == null ? null : lib.weaponIcon(id!);
    final sprite =
        drawn ?? (fallback == null ? null : lib.getSprite(fallback!));
    if (sprite == null) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, box) {
        final side = box.maxHeight.isFinite
            ? size.clamp(0.0, box.maxHeight - 4).toDouble()
            : size;
        return Container(
          width: side,
          height: side,
          decoration: BoxDecoration(
            color: color.withAlpha(50),
            borderRadius: BorderRadius.circular(side * 0.2),
            border: Border.all(color: color.withAlpha(120)),
          ),
          // The drawn icon fills its plate; a shot sprite is small and thin,
          // so it gets the plate's middle only, at most twice its own size.
          padding: EdgeInsets.all(drawn != null ? side * 0.06 : side * 0.18),
          child: CustomPaint(painter: SpritePainter(sprite, fit: true)),
        );
      },
    );
  }
}
