import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/device.dart';
import 'package:tyrian_mobile/systems/mods/hull_spec.dart';

/// Hull and shield sold in the ComCenter (Prompts/45 §F).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  test('the price ladder is the generator\'s', () {
    final v = Vessel()..newGame();
    final gen = Device.fromType(DevType.generatorBasic, WeaponSlot.generator);
    for (var i = 0; i < 12; i++) {
      expect(v.defencePrice(Defence.hull), gen.price, reason: 'step $i');
      v.upgradeDefence(Defence.hull);
      gen.upgrade();
    }
    expect(v.defencePrice(Defence.shield), 2000, reason: 'each its own');
  });

  test('a step is a tenth of the hull, or of the shield and its recharge', () {
    final v = Vessel()..newGame();
    v.upgradeDefence(Defence.hull);
    expect((v.hpMax, v.hp, v.shieldMax), (138, 138, 100));
    v.upgradeDefence(Defence.shield);
    expect(v.shieldMax, closeTo(110, 1e-9));
    expect(v.shieldRegen, closeTo(0.11, 1e-9));
    expect(v.hpMax, 138);
  });

  test('it stops at the top level', () {
    final v = Vessel()..newGame();
    for (var i = 0; i < 40; i++) {
      v.upgradeDefence(Defence.hull);
    }
    expect(v.defence[Defence.hull], Device.maxLevel);
  });

  test('saves keep the steps, and the ship\'s base under a hull\'s multiplier',
      () {
    final v = Vessel()..newGame();
    v.setHull(HullSpec.byId('bastion'));
    v.upgradeDefence(Defence.hull);
    v.upgradeDefence(Defence.shield);
    v.upgradeDefence(Defence.shield);
    final map = v.toSaveMap();
    expect(map['hpMax'], closeTo(138, 1));
    final back = Vessel()..loadFromSave(map);
    expect(back.defence, v.defence);
    expect(back.defencePrice(Defence.shield), v.defencePrice(Defence.shield));
    expect(back.hpMax, closeTo(v.hpMax, 1));
    expect(back.shieldMax, closeTo(v.shieldMax, 1e-6));
    expect(back.shieldRegen, closeTo(v.shieldRegen, 1e-9));
  });

  test('a save from before the shop sold it loads as nothing bought', () {
    final map = (Vessel()..newGame()).toSaveMap()..remove('defence');
    final v = Vessel()..upgradeDefence(Defence.hull);
    v.loadFromSave(map);
    expect(v.defence, {Defence.hull: 0, Defence.shield: 0});
    expect(v.hpMax, 125);
  });

  test('a new game starts bare', () {
    final v = Vessel()..newGame();
    v.upgradeDefence(Defence.shield);
    v.newGame();
    expect(v.defence[Defence.shield], 0);
    expect(v.shieldMax, 100);
  });
}
