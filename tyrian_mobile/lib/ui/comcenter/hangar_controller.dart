import 'package:flutter/foundation.dart';

import '../../entities/vessel.dart';
import '../../systems/dev_type.dart';
import '../../systems/mods/hull_spec.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mod_spec.dart';
import '../../systems/mods/mods_state.dart';
import '../../systems/weapon_family.dart';

/// The HANGAR's rules and selection, without widgets: fit, unfit, switch the
/// hull, forge. Both the phone's column and the wide layout act through it,
/// and it outlives either of them.
class HangarController extends ChangeNotifier {
  final Vessel Function() _vessel;

  /// Something on the ship changed: stats to redraw, a run to save.
  final VoidCallback onShipChanged;

  HangarController(this._vessel, {required this.onShipChanged});

  Vessel get vessel => _vessel();
  ModsState get _state => ModsState.instance;

  /// Index into [kHulls] being looked at; locked hulls can be looked at.
  late int _browse = kHulls.indexWhere((h) => h.id == vessel.hull.id);
  HullSpec get browsed => kHulls[_browse];

  /// Vault filter; null = all.
  RackKind? get filter => _filter;
  RackKind? _filter;
  set filter(RackKind? r) {
    _filter = r;
    notifyListeners();
  }

  final Set<ModInstance> forgeSet = {};

  bool isUnlocked(HullSpec h) => _state.unlockedHulls.contains(h.id);

  void _shipChanged() {
    _state.save();
    onShipChanged();
    notifyListeners();
  }

  /// Look at the next hull and, when it is unlocked, fly it. Returns how many
  /// mods went back to the vault because the new racks are smaller.
  int browseHull(int delta) {
    _browse = (_browse + delta) % kHulls.length;
    if (_browse < 0) _browse += kHulls.length;
    final h = browsed;
    if (!isUnlocked(h) || h.id == vessel.hull.id) {
      notifyListeners();
      return 0;
    }
    final spill = vessel.setHull(h);
    _state.vault.addAll(spill);
    _shipChanged();
    return spill.length;
  }

  void unfit(ModInstance i) {
    if (!vessel.unfitMod(i)) return;
    _state.vault.add(i);
    _shipChanged();
  }

  /// Null when fitted, else why not.
  FitRefusal? fit(ModInstance i, RackKind r) {
    // A card left on screen after its mod was fitted or forged away.
    if (!_state.vault.contains(i)) return FitRefusal.duplicate;
    final why = vessel.fitMod(i, r);
    if (why != null) return why;
    _state.vault.remove(i);
    forgeSet.remove(i);
    _shipChanged();
    return null;
  }

  bool get canForge =>
      forgeSet.length == 3 &&
      {for (final i in forgeSet) i.spec?.rarity}.length == 1;

  ModInstance? forge() {
    final made = _state.forge(forgeSet.toList());
    forgeSet.clear();
    if (made != null) {
      _shipChanged();
    } else {
      notifyListeners();
    }
    return made;
  }

  void toggleForge(ModInstance i) {
    if (!forgeSet.remove(i) && forgeSet.length < 3) forgeSet.add(i);
    notifyListeners();
  }

  /// Unfitted mods that [filter] lets through: rarest first, then catalogue
  /// order.
  List<ModInstance> get shown => vaultFor(_filter);

  List<ModInstance> vaultFor(RackKind? r) =>
      [
        for (final i in _state.vault)
          if (i.spec != null && (r == null || i.spec!.fitsRack(r))) i,
      ]..sort((a, b) {
        final k = b.spec!.rarity.index.compareTo(a.spec!.rarity.index);
        return k != 0
            ? k
            : kMods.indexOf(a.spec!).compareTo(kMods.indexOf(b.spec!));
      });

  /// A gun mod whose family list leaves out the gun in its slot does nothing.
  bool worksHere(ModInstance i, RackKind r) {
    final fam = i.spec?.families;
    if (fam == null) return true;
    final v = vessel;
    final guns = r == RackKind.front
        ? [v.getDevice(WeaponSlot.frontGun)]
        : [v.getDevice(WeaponSlot.leftGun), v.getDevice(WeaponSlot.rightGun)];
    return guns.any(
      (d) => d != null && i.spec!.worksWith(weaponFamilyFromImgName(d.imgName)),
    );
  }
}
