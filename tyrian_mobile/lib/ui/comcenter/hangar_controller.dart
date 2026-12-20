import 'package:flutter/foundation.dart';

import '../../entities/vessel.dart';
import '../../systems/dev_type.dart';
import '../../systems/mods/hull_spec.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mod_spec.dart';
import '../../systems/mods/mods_state.dart';
import '../../systems/weapon_family.dart';
import 'ship_spots.dart';

/// One cell of the vault under the right cursor.
sealed class VaultItem {
  const VaultItem();
}

class ModItem extends VaultItem {
  final ModInstance mod;
  const ModItem(this.mod);
}

class HullItem extends VaultItem {
  final HullSpec hull;
  const HullItem(this.hull);
}

class ForgeItem extends VaultItem {
  const ForgeItem();
}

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
    _item = 0;
    if (spot != null && (showsHulls || spot!.rack != r)) spot = null;
    notifyListeners();
  }

  final Set<ModInstance> forgeSet = {};

  bool isUnlocked(HullSpec h) => _state.unlockedHulls.contains(h.id);

  void _shipChanged() {
    _state.save();
    onShipChanged();
    notifyListeners();
  }

  // ── The two cursors of the canvas layouts ──

  /// The left cursor: the socket or the ship being changed. Null on the
  /// phone's column and while the player is elsewhere.
  HangarSpot? spot;
  HangarSpot _lastSpot = const HangarSpot(RackKind.front, 0);

  /// Where things stand on screen; the layout writes it when it draws.
  ShipSpots? spots;

  /// Cells in a row of the vault: 1 for the strip, where up and down lead
  /// nowhere. The vault writes it when it draws.
  int columns = 1;

  /// The right cursor: an index into [items].
  int get item => _item.clamp(0, items.length - 1);
  int _item = 0;

  bool get showsHulls => spot != null && spot!.rack == null;

  /// What the vault offers now: hulls for the ship, else mods and the forge.
  List<VaultItem> get items => showsHulls
      ? [for (final h in kHulls) HullItem(h)]
      : [for (final i in shown) ModItem(i), const ForgeItem()];

  VaultItem get current => items[item];

  void select(HangarSpot s) {
    spot = _lastSpot = s;
    _filter = s.rack;
    _item = 0;
    _lookAtFlown();
    if (showsHulls) _item = _browse;
    notifyListeners();
  }

  /// The pad came in: back to where it last stood.
  void enter() {
    if (spot != null) return;
    final racks = vessel.racks;
    final known =
        _lastSpot.rack == null ||
        _lastSpot.index < racks[_lastSpot.rack]!.sockets;
    select(known ? _lastSpot : const HangarSpot(RackKind.front, 0));
  }

  /// The player went elsewhere: the vault shows everything again.
  void leave() {
    spot = null;
    _filter = null;
    _item = 0;
    _lookAtFlown();
    notifyListeners();
  }

  /// Step the left cursor; false at the edge of the hangar.
  bool moveSpot(int dx, int dy) {
    final from = spot;
    if (from == null) {
      enter();
      return true;
    }
    final to = spots?.next(from, dx, dy);
    if (to == null) return false;
    select(to);
    return true;
  }

  void moveItem(int dx, int dy) {
    if (dy != 0 && columns == 1) return;
    pointItem(item + dx + dy * columns);
  }

  /// The phone's column takes over: no socket is selected there, but the
  /// filter, the marks and the hull looked at stay. Quiet: it is called while
  /// the screen rebuilds.
  void release() {
    if (showsHulls) _filter = null;
    spot = null;
    _item = 0;
  }

  void pointItem(int i) {
    _item = i.clamp(0, items.length - 1);
    if (current case HullItem(:final hull)) _browse = kHulls.indexOf(hull);
    notifyListeners();
  }

  void _lookAtFlown() =>
      _browse = kHulls.indexWhere((h) => h.id == vessel.hull.id);

  /// The mod in the selected socket.
  ModInstance? get inSpot {
    final s = spot;
    if (s?.rack == null) return null;
    final fitted = vessel.racks[s!.rack]!.fitted;
    return s.index < fitted.length ? fitted[s.index] : null;
  }

  /// Why [i] cannot go into [r]; a mod in the selected socket makes way.
  FitRefusal? refusal(ModInstance i, RackKind r) {
    final rack = vessel.racks[r]!;
    final old = spot?.rack == r ? inSpot : null;
    if (old == null) return rack.refusal(i.spec!);
    final at = rack.fitted.indexOf(old);
    rack.fitted.removeAt(at);
    final why = rack.refusal(i.spec!);
    rack.fitted.insert(at, old);
    return why;
  }

  /// Look at the next hull and, when it is unlocked, fly it. Returns how many
  /// mods went back to the vault because the new racks are smaller.
  int browseHull(int delta) {
    _browse = (_browse + delta) % kHulls.length;
    if (_browse < 0) _browse += kHulls.length;
    return fly(browsed);
  }

  /// Fly [h] if it is unlocked; returns how many mods no longer fitted.
  int fly(HullSpec h) {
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
    final why = refusal(i, r);
    if (why != null) return why;
    final old = spot?.rack == r ? inSpot : null;
    if (old != null && vessel.unfitMod(old)) _state.vault.add(old);
    vessel.fitMod(i, r);
    final fitted = vessel.racks[r]!.fitted;
    if (old != null) {
      // Into the socket the old one left, not at the end of the row.
      fitted
        ..remove(i)
        ..insert(spot!.index, i);
    } else if (spot?.rack == r) {
      spot = _lastSpot = HangarSpot(r, fitted.indexOf(i));
    }
    _state.vault.remove(i);
    forgeSet.remove(i);
    // The row got shorter: stay on a mod, not on the forge behind them.
    final left = shown.length;
    if (_item >= left && left > 0) _item = left - 1;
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

  /// The wide layout's mark: three of one rarity forge, so a mod of another
  /// rarity starts a new set.
  void markForForge(ModInstance i) {
    if (forgeSet.any((x) => x.spec?.rarity != i.spec?.rarity)) forgeSet.clear();
    toggleForge(i);
  }

  /// Unfitted mods that [filter] lets through: rarest first, then catalogue
  /// order. With a socket selected, those it refuses come last.
  List<ModInstance> get shown {
    final all = vaultFor(_filter);
    final r = spot?.rack;
    if (r == null) return all;
    return [
      for (final ok in [true, false])
        for (final i in all)
          if ((refusal(i, r) == null) == ok) i,
    ];
  }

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
