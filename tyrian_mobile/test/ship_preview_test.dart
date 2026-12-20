import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/dps_preview.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';
import 'package:tyrian_mobile/systems/mods/mod_rack.dart';
import 'package:tyrian_mobile/systems/mods/mod_spec.dart';
import 'package:tyrian_mobile/systems/mods/mods_state.dart';
import 'package:tyrian_mobile/systems/ship_preview.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    ModsState.instance.reset();
  });

  Vessel ship([HullSpec? hull]) {
    final v = Vessel()
      ..equipWeapon(DevType.generatorBasic, WeaponSlot.generator)
      ..fitWeapon(DevType.vulcanCannon, WeaponSlot.frontGun)
      ..fitWeapon(DevType.smallBubble, WeaponSlot.leftGun);
    if (hull != null) v.setHull(hull);
    v.refreshMods();
    return v;
  }

  List<int> read(Vessel v) => [
    v.hpMax,
    v.shieldMax.round(),
    v.genMax.round(),
    v.generatorLoad.round(),
    DpsPreview.powered(v).round(),
  ];

  /// The preview says what [act] then does; looking changes nothing.
  void check(Vessel v, ShipDelta d, void Function() act, String what) {
    final before = read(v);
    act();
    v.refreshMods();
    final after = read(v);
    final said = [d.hp, d.shield, d.gen, d.load, d.dps];
    for (var i = 0; i < said.length; i++) {
      // The copy's stats start from the save's rounded base.
      expect(said[i], closeTo(after[i] - before[i], 1), reason: '$what [$i]');
    }
  }

  test('every mod in every rack that takes it', () {
    for (final m in kMods) {
      for (final r in RackKind.values) {
        final v = ship();
        final i = ModInstance('u', m.id);
        if (v.racks[r]!.sockets == 0 || v.racks[r]!.refusal(m) != null) {
          continue;
        }
        final d = ShipPreview(v).mod(i, r);
        check(v, d, () => v.fitMod(i, r), '${m.id} in ${r.name}');
      }
    }
  });

  test('hulls, guns, upgrades and a sale', () {
    for (final h in kHulls) {
      final v = ship();
      check(v, ShipPreview(v).hull(h), () => v.setHull(h), h.id);
      for (final t in DevType.frontWeapons) {
        final v = ship(h);
        check(
          v,
          ShipPreview(v).fit(WeaponSlot.frontGun, t),
          () => v.fitWeapon(t, WeaponSlot.frontGun),
          '${t.name} on ${h.id}',
        );
      }
      for (final s in [WeaponSlot.frontGun, WeaponSlot.generator]) {
        final v = ship(h);
        check(
          v,
          ShipPreview(v).upgrade(s),
          () => v.getDevice(s)!.upgrade(),
          '${s.name} up on ${h.id}',
        );
      }
      final w = ship(h);
      check(
        w,
        ShipPreview(w).sell(WeaponSlot.frontGun),
        () => w.devices.removeWhere((d) => d.slot == WeaponSlot.frontGun),
        'sale on ${h.id}',
      );
    }
  });

  test('an empty front slot counts as empty', () {
    final v = ship()..devices.removeWhere((d) => d.slot == WeaponSlot.frontGun);
    final d = ShipPreview(v).fit(WeaponSlot.frontGun, DevType.bubbleGun);
    expect(d.dps, greaterThan(0));
  });

  test('neither the ship nor the vault changes', () {
    final v = ship();
    ModsState.instance.vault.add(const ModInstance('u', 'triple'));
    final before = jsonEncode([v.toSaveMap(), ModsState.instance.toJson()]);
    final p = ShipPreview(v);
    p.mod(const ModInstance('u', 'triple'), RackKind.front);
    p.hull(kHulls.last);
    p.sell(WeaponSlot.frontGun);
    p.upgrade(WeaponSlot.generator);
    p.fit(WeaponSlot.rightGun, DevType.smallVulcan);
    expect(jsonEncode([v.toSaveMap(), ModsState.instance.toJson()]), before);
  });
}
