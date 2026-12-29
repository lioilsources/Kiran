import '../entities/vessel.dart';
import '../game/game_config.dart' as config;
import 'dev_type.dart';
import 'device.dart';
import 'dps_preview.dart';
import 'mods/hull_spec.dart';
import 'mods/mod_rack.dart';
import 'mods/mod_spec.dart';

/// What STATS would change by, as the panel rounds its numbers.
class ShipDelta {
  final int hp, shield, gen, load, dps;
  const ShipDelta({
    required this.hp,
    required this.shield,
    required this.gen,
    required this.load,
    required this.dps,
  });
}

/// Tries a purchase, a mod or a hull on a copy of the ship and reads the same
/// numbers STATS shows. Neither the ship nor the vault is touched.
class ShipPreview {
  final Vessel v;
  const ShipPreview(this.v);

  ShipDelta fit(WeaponSlot slot, DevType type) =>
      _with((c) => c.fitWeapon(type, slot));

  ShipDelta sell(WeaponSlot slot) =>
      _with((c) => c.devices.removeWhere((d) => d.slot == slot));

  ShipDelta upgrade(WeaponSlot slot) => _with((c) {
    final old = c.getDevice(slot);
    if (old == null || old.level >= Device.maxLevel) return;
    // Upgraded before it belongs to the copy: on a ship an upgrade counts
    // towards achievements.
    final d = DpsPreview.nextLevel(old)..parentVessel = c;
    c.devices[c.devices.indexOf(old)] = d;
    if (slot == WeaponSlot.generator) {
      // Device.upgrade leaves the generator's own part to its ship.
      d.pwrGen *= config.upgPwrGenMultiplier;
      c.genPower = d.pwrGen * c.genPowerMul;
      c.genMax *= config.upgGenMaxMultiplier;
    }
  });

  ShipDelta mod(ModInstance i, RackKind r, {ModInstance? replaces}) =>
      _with((c) {
        if (replaces != null) c.unfitMod(replaces);
        c.fitMod(i, r);
      });

  ShipDelta defence(Defence d) => _with((c) => c.upgradeDefence(d));

  ShipDelta hull(HullSpec h) => _with((c) => c.setHull(h));

  ShipDelta _with(void Function(Vessel copy) change) {
    final c = Vessel()..loadFromSave(v.toSaveMap());
    // Loading a save hands out a gun where none is fitted.
    if (v.getDevice(WeaponSlot.frontGun) == null) {
      c.devices.removeWhere((d) => d.slot == WeaponSlot.frontGun);
    }
    c.refreshMods();
    final a = _read(c);
    change(c);
    c.refreshMods();
    final b = _read(c);
    return ShipDelta(
      hp: b.hp - a.hp,
      shield: b.shield - a.shield,
      gen: b.gen - a.gen,
      load: b.load - a.load,
      dps: b.dps - a.dps,
    );
  }

  static ShipDelta _read(Vessel v) => ShipDelta(
    hp: v.hpMax,
    shield: v.shieldMax.round(),
    gen: v.genMax.round(),
    load: v.generatorLoad.round(),
    dps: DpsPreview.powered(v).round(),
  );
}
