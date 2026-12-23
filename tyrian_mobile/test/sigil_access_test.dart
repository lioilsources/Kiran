import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/entities/vessel.dart';
import 'package:tyrian_mobile/game/tyrian_game.dart';
import 'package:tyrian_mobile/input/pad_scheme.dart';
import 'package:tyrian_mobile/systems/campaign_curriculum.dart';
import 'package:tyrian_mobile/systems/dev_type.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_access.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_catalog.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_spec.dart';
import 'package:tyrian_mobile/systems/sigils/sigil_streak.dart';

SigilSpec s(SigilKind k) => SigilCatalog.of(k);

/// What a ship may use, and the rule of three in a row (Prompts/40).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('access', () {
    test('all opens every sigil, none opens nothing', () {
      expect(SigilCatalog.all.every(SigilAccess.all.allows), isTrue);
      expect(SigilCatalog.all.any(SigilAccess.none.allows), isFalse);
      expect(SigilAccess.none.any, isFalse);
    });

    test('a learned shape works only in the open layers', () {
      final hop = CampaignCurriculum.taught({'hop'});
      expect(hop.allows(s(SigilKind.hop)), isTrue);
      expect(hop.allows(s(SigilKind.snapshot)), isFalse, reason: 'ARMS is shut');
      expect(hop.allows(s(SigilKind.sidestep)), isFalse);
      expect(hop.overstream || hop.focus || hop.mega || hop.breaks, isFalse);
    });
  });

  group('three in a row', () {
    test('three straight casts do it, and it stays done', () {
      final r = SigilStreak(s(SigilKind.hop));
      r..onCast(s(SigilKind.hop))..onCast(s(SigilKind.hop));
      expect(r.done, isFalse);
      r.onCast(s(SigilKind.hop));
      expect(r.done, isTrue);
      r..onSlip()..onCast(s(SigilKind.loop));
      expect(r.done, isTrue);
    });

    test('a slip starts over', () {
      final r = SigilStreak(s(SigilKind.hop));
      r..onCast(s(SigilKind.hop))..onCast(s(SigilKind.hop))..onSlip();
      expect((r.count, r.best), (0, 2));
    });

    test('another sigil in between starts over', () {
      final r = SigilStreak(s(SigilKind.sidestep));
      r..onCast(s(SigilKind.sidestep))..onCast(s(SigilKind.hop));
      expect(r.count, 0);
    });

    test('the shape counts in any layer', () {
      final r = SigilStreak(s(SigilKind.sidestep));
      expect(r.onCast(s(SigilKind.broadside)), isTrue);
      expect(r.onCast(s(SigilKind.wingman)), isTrue);
    });
  });

  group('the caster', () {
    late Vessel v;

    setUp(() {
      SharedPreferences.setMockInitialValues({});
      v = Vessel()
        ..equipWeapon(DevType.generatorBasic, WeaponSlot.generator)
        ..fitWeapon(DevType.bubbleGun, WeaponSlot.frontGun);
      TyrianGame().vessel = v;
      v.caster.enabled = true;
    });

    final across = s(SigilKind.sidestep).shape!;

    test('a locked shape does nothing, costs nothing and is not reported', () {
      final c = v.caster..access = CampaignCurriculum.taught({'hop'});
      var reported = 0, cast = 0;
      c
        ..onReading = ((_) => reported++)
        ..onCast = ((_) => cast++);
      final before = c.meter.charge;
      c.inputDots(across, SigilLayer.hull, 0.3);
      expect(c.lastLocked, isTrue);
      expect((reported, cast, c.run, c.meter.charge), (0, 0, null, before));
    });

    test('a shoulder of a shut layer reads as not held', () {
      final c = v.caster
        ..access = CampaignCurriculum.taught({'hop', 'sidestep'});
      c.inputDots(across, SigilLayer.arms, 0.3);
      expect(c.lastReading!.spec!.kind, SigilKind.sidestep);
      expect(c.run, isNotNull);
    });

    test('shut systems stay still', () {
      final c = v.caster..access = CampaignCurriculum.taught({'hop'});
      c.input(const PadFrame(stream: 1, focus: true, arms: true, wing: true),
          0, 0, 2);
      expect((c.gear, c.focus, c.megaCharging), (1, false, false));
    });

    test('everything open plays as before', () {
      final c = v.caster;
      expect(c.access, same(SigilAccess.all));
      c.input(const PadFrame(stream: 1, focus: true), 0, 0, 0.016);
      expect((c.gear, c.focus), (3, true));
    });

    test('a practice cast is free even with an empty meter', () {
      final c = v.caster..meter.charge = 0;
      c.inputDots(across, SigilLayer.hull, 0.3);
      expect((c.lastDry, c.run), (true, null));
      c.freeCast = (x) => x.kind == SigilKind.sidestep;
      c.inputDots(across, SigilLayer.hull, 0.3);
      expect(c.lastDry, isFalse);
      expect(c.run, isNotNull);
      expect(c.meter.charge, 0);
    });
  });
}
