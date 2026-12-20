import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../systems/dev_type.dart';
import '../../systems/weapon_family.dart';

/// Colour and name of a weapon's family: the big and the small variant of a
/// gun share both.
abstract final class WeaponLook {
  static const _colors = {
    WeaponFamily.bubble: Color(0xFF4FA8FF),
    WeaponFamily.vulcan: Color(0xFFFF8A3D),
    WeaponFamily.blaster: Color(0xFFB66DFF),
    WeaponFamily.starg: Color(0xFFFFD84A),
    WeaponFamily.laser: Color(0xFF3DF2FF),
  };

  static WeaponFamily? familyOf(DevType t) =>
      weaponFamilyFromImgName(t.imgName);

  static Color? colorOf(DevType t) => _colors[familyOf(t)];

  static Color familyColor(WeaponFamily f) => _colors[f]!;

  static String familyName(WeaponFamily f, AppLocalizations l) => switch (f) {
    WeaponFamily.bubble => l.familyBubble,
    WeaponFamily.vulcan => l.familyVulcan,
    WeaponFamily.blaster => l.familyBlaster,
    WeaponFamily.starg => l.familyStar,
    WeaponFamily.laser => l.familyLaser,
  };

  /// The family's name, or the weapon's own when it has no family.
  static String nameOf(DevType t, AppLocalizations l) {
    final f = familyOf(t);
    return f == null ? t.name : familyName(f, l);
  }
}
