import 'package:flutter_test/flutter_test.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tyrian_mobile/services/liveops_setup.dart';
import 'package:tyrian_mobile/services/telemetry_dictionary.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('prefs store reads back what it wrote and removes it', () async {
    const store = PrefsLiveOpsStore();
    expect(await store.read('liveops_x'), isNull);
    await store.write('liveops_x', '42');
    expect(await store.read('liveops_x'), '42');
    await store.remove('liveops_x');
    expect(await store.read('liveops_x'), isNull);
  });

  test('the old gate\'s last request becomes the package\'s', () async {
    final asked = DateTime(2026, 11, 20, 18);
    SharedPreferences.setMockInitialValues(
        {'review_prompt_last_ms': asked.millisecondsSinceEpoch});
    final store = MemoryLiveOpsStore();
    await migrateLegacyReview(store);
    expect(store.values[LiveOpsReview.kRequests], '${liveOpsDay(asked)}');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey('review_prompt_last_ms'), isFalse);
  });

  test('migration keeps requests the package already has', () async {
    SharedPreferences.setMockInitialValues({'review_prompt_last_ms': 1});
    final store = MemoryLiveOpsStore({LiveOpsReview.kRequests: '20000'});
    await migrateLegacyReview(store);
    expect(store.values[LiveOpsReview.kRequests], '20000');
  });

  test('no old gate, nothing written', () async {
    final store = MemoryLiveOpsStore();
    await migrateLegacyReview(store);
    expect(store.values, isEmpty);
  });

  test('the telemetry dictionary knows every liveops event', () {
    const extra = <String, Object>{};
    for (final (event, props) in [
      ('core_action', {'action': kLiveOpsRunFinished}),
      ('review_requested', {'moment': kLiveOpsRunFinished}),
      ('store_review_link', extra),
    ]) {
      expect(TelemetryDictionary.events, contains(event));
      expect(TelemetryDictionary.events[event]!.keys.toSet(),
          props.keys.toSet(),
          reason: event);
    }
  });
}
