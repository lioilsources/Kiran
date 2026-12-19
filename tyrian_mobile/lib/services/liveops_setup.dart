import 'package:flutter/foundation.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'telemetry_service.dart';

/// The game's core action, a run that ended: a level cleared or a death. Only
/// the cleared level is also the happy moment.
const kLiveOpsRunFinished = 'run_finished';

/// Kirian's App Store id (`apple_id` in StoreMetrics apps.yaml).
const kKirianAppStoreId = '6774868017';

/// [LiveOpsStore] over SharedPreferences. The package keeps only a few
/// `liveops_*` strings, nothing leaves the device.
class PrefsLiveOpsStore implements LiveOpsStore {
  const PrefsLiveOpsStore();

  @override
  Future<String?> read(String key) async =>
      (await SharedPreferences.getInstance()).getString(key);

  @override
  Future<void> write(String key, String value) async =>
      (await SharedPreferences.getInstance()).setString(key, value);

  @override
  Future<void> remove(String key) async =>
      (await SharedPreferences.getInstance()).remove(key);
}

/// Key of the review gate this package replaced (ReviewPromptService, 2.10.x).
const _legacyReviewKey = 'review_prompt_last_ms';

/// Carries the old gate's last request over, so a player asked shortly
/// before the update is not asked again within the package's 120 days.
@visibleForTesting
Future<void> migrateLegacyReview(LiveOpsStore store) async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final lastMs = prefs.getInt(_legacyReviewKey);
    if (lastMs == null) return;
    if (await store.read(LiveOpsReview.kRequests) == null) {
      final day = liveOpsDay(DateTime.fromMillisecondsSinceEpoch(lastMs));
      await store.write(LiveOpsReview.kRequests, '$day');
    }
    await prefs.remove(_legacyReviewKey);
  } catch (_) {}
}

/// The package names its events at runtime. Spelled out here so the telemetry
/// dictionary test sees each one, and an event a later package version adds
/// is dropped instead of sent undocumented.
void _meter(String event, Map<String, Object> props) {
  final telemetry = TelemetryService.instance;
  switch (event) {
    case 'core_action':
      telemetry.track('core_action', props);
    case 'review_requested':
      telemetry.track('review_requested', props);
    case 'store_review_link':
      telemetry.track('store_review_link', props);
  }
}

/// Starts the review rules. Never throws: a failure leaves the package idle
/// and the game runs on without rating prompts.
Future<void> initLiveOps() async {
  try {
    const store = PrefsLiveOpsStore();
    await migrateLegacyReview(store);
    await Ol1nLiveOps.init(LiveOpsConfig(
      app: 'kirian',
      appVersion: kTelemetryAppVersion,
      appStoreId: kKirianAppStoreId,
      store: store,
      coreActionThreshold: 5,
      meter: _meter,
    ));
  } catch (_) {}
}

/// The ship went down: the run counts, but a loss is no moment to ask.
void liveOpsRunLost() => Ol1nLiveOps.coreAction(kLiveOpsRunFinished);

/// A level was cleared: count it, then let the package decide whether the
/// native rating sheet shows (it waits 1.5 s, past the clear animation).
void liveOpsLevelCleared() {
  Ol1nLiveOps.coreAction(kLiveOpsRunFinished);
  Ol1nLiveOps.review.happyMoment(kLiveOpsRunFinished);
}
