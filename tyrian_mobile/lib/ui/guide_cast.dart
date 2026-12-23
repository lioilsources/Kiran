import 'package:flutter/painting.dart';

import '../l10n/app_localizations.dart';
import '../systems/training/campaign_lesson.dart';

/// JAX and MIRA of the Kirian Field Guide, as the videos show them
/// (store/guides/guides.json, `voices`). Names are never translated.
extension GuideCast on GuideSpeaker {
  String get label => switch (this) {
        GuideSpeaker.jax => 'JAX',
        GuideSpeaker.mira => 'MIRA',
      };

  Color get color => switch (this) {
        GuideSpeaker.jax => const Color(0xFFFFB347),
        GuideSpeaker.mira => const Color(0xFF7FD8FF),
      };
}

/// The words of [line]. [keys]: the player holds a keyboard, not a pad.
String guideText(GuideLine line, AppLocalizations l,
        {required bool keys, int count = 0}) =>
    switch (line) {
      GuideLine.hopJax => l.guideHopJax,
      GuideLine.hopMira => l.guideHopMira,
      GuideLine.charge => l.guideCharge,
      GuideLine.sidestepJax => l.guideSidestepJax,
      GuideLine.sidestepMira => l.guideSidestepMira,
      GuideLine.drawHop => keys ? l.guideDrawHopKeys : l.guideDrawHop,
      GuideLine.drawSidestep =>
        keys ? l.guideDrawSidestepKeys : l.guideDrawSidestep,
      GuideLine.drawAgain => l.guideDrawAgain,
      GuideLine.rulesRow => l.guideRulesRow,
      GuideLine.rulesReset => l.guideRulesReset,
      GuideLine.rulesMission => l.guideRulesMission,
      GuideLine.rulesFree => l.guideRulesFree,
      GuideLine.rulesAgain => l.guideRulesAgain,
      GuideLine.go => l.guideGo,
      GuideLine.hit => l.guideHit(count),
      GuideLine.slip => l.guideSlip,
      GuideLine.other => l.guideOther,
      GuideLine.doneJax => l.guideDoneJax,
      GuideLine.doneMira => l.guideDoneMira,
    };
