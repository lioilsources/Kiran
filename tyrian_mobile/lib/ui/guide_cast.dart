import 'package:flutter/painting.dart';

import '../input/pad_scheme.dart';
import '../l10n/app_localizations.dart';
import '../systems/campaign_curriculum.dart';
import '../systems/sigils/sigil_spec.dart';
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

  /// One pair for every skin (the owner's pick, Prompts/40 §9).
  String get portrait => 'assets/ui/guide/$name.webp';
}

/// What the player holds for each part of the system, by the device in hand
/// ([PadFrame.read], KeyboardSigils.frame). Button names are never
/// translated.
abstract final class GuideButtons {
  static bool get _south => PadSettings.southpaw;

  static String layer(SigilLayer l, {required bool keys}) => switch (l) {
        SigilLayer.arms => keys ? 'Shift' : (_south ? 'RB' : 'LB'),
        SigilLayer.wing => keys ? 'Ctrl' : (_south ? 'LB' : 'RB'),
        SigilLayer.hull => '',
      };

  static String system(CampaignSystem s, {required bool keys}) => switch (s) {
        CampaignSystem.overstream => keys ? 'E' : (_south ? 'RT' : 'LT'),
        CampaignSystem.focus => keys ? 'Alt' : 'A',
        CampaignSystem.flow => keys ? 'F' : 'B',
        CampaignSystem.mega => keys ? 'Shift + Ctrl' : 'LB + RB',
      };

  /// What opens the stance a duel's sigils are drawn in, hull layer.
  static String get stance {
    final rt = PadSettings.duelBinding == DuelBinding.rtStance;
    return rt != _south ? 'RT' : 'LT';
  }
}

/// The words of [line]. [keys]: the player holds a keyboard, not a pad.
/// [about]: the sigil the line belongs to.
String guideText(GuideLine line, AppLocalizations l,
    {required bool keys, int count = 0, SigilKind? about, SigilLayer? layer}) {
  String sys(CampaignSystem s) => GuideButtons.system(s, keys: keys);
  final arms = GuideButtons.layer(SigilLayer.arms, keys: keys);
  final wing = GuideButtons.layer(SigilLayer.wing, keys: keys);
  return switch (line) {
    GuideLine.sigilJax => _sigil(about!, l).$1,
    GuideLine.sigilMira => _sigil(about!, l).$2,
    GuideLine.charge => l.guideCharge,
    GuideLine.armsJax => l.guideArmsJax(arms),
    GuideLine.armsMira => l.guideArmsMira,
    GuideLine.wingJax => l.guideWingJax(wing),
    GuideLine.wingMira => l.guideWingMira,
    GuideLine.overstreamJax => keys
        ? l.guideOverstreamJaxKeys
        : l.guideOverstreamJax(sys(CampaignSystem.overstream)),
    GuideLine.overstreamMira => l.guideOverstreamMira,
    GuideLine.focusJax => l.guideFocusJax(sys(CampaignSystem.focus)),
    GuideLine.focusMira => l.guideFocusMira,
    GuideLine.flowJax => l.guideFlowJax,
    GuideLine.flowMira => l.guideFlowMira,
    GuideLine.breakMira => l.guideBreakMira(sys(CampaignSystem.flow)),
    GuideLine.megaJax => l.guideMegaJax(sys(CampaignSystem.mega)),
    GuideLine.megaMira => l.guideMegaMira,
    GuideLine.throughJax => l.guideThroughJax,
    GuideLine.throughMira => l.guideThroughMira,
    GuideLine.firstSJax => l.guideFirstSJax,
    GuideLine.firstSMira => l.guideFirstSMira(arms, wing),
    GuideLine.finaleJax => l.guideFinaleJax,
    GuideLine.finaleMira => l.guideFinaleMira,
    GuideLine.duelJax => l.guideDuelJax,
    GuideLine.duelMira => keys ? l.guideDuelMiraKeys : l.guideDuelMira,
    GuideLine.duelDraw =>
      keys ? l.guideDuelDrawKeys : l.guideDuelDraw(GuideButtons.stance),
    GuideLine.drawFlick => keys ? l.guideDrawHopKeys : l.guideDrawHop,
    GuideLine.drawShape => keys ? l.guideDrawShapeKeys : l.guideDrawShape,
    GuideLine.drawHeld =>
      l.guideDrawHeld(layer == SigilLayer.wing ? wing : arms),
    GuideLine.drawAgain => l.guideDrawAgain,
    GuideLine.rulesRow => l.guideRulesRow,
    GuideLine.rulesReset => l.guideRulesReset,
    GuideLine.rulesMission => l.guideRulesMission,
    GuideLine.rulesFree => l.guideRulesFree,
    GuideLine.rulesAgain => l.guideRulesAgain,
    GuideLine.rulesNext => l.guideRulesNext,
    GuideLine.rulesStar => l.guideRulesStar,
    GuideLine.go => l.guideGo,
    GuideLine.goLayer => l.guideGoLayer(arms),
    GuideLine.goPing => l.guideGoPing(wing),
    GuideLine.goGear => keys ? l.guideGoGearKeys : l.guideGoGear,
    GuideLine.goGraze => l.guideGoGraze,
    GuideLine.goChain => l.guideGoChain,
    GuideLine.goMega => l.guideGoMega,
    GuideLine.goThrough => l.guideGoThrough,
    GuideLine.goFirstS => l.guideGoFirstS,
    GuideLine.hit => l.guideHit(count),
    GuideLine.slip => l.guideSlip,
    GuideLine.other => l.guideOther,
    GuideLine.alone => l.guideAlone,
    GuideLine.broken => l.guideBroken,
    GuideLine.doneJax => l.guideDoneJax,
    GuideLine.doneMira => l.guideDoneMira,
    GuideLine.doneSystem => l.guideDoneSystem,
  };
}

/// A sigil's two lines from the videos' script (bin/guide_to_arb.py). JAX
/// names it, MIRA says what it is for. Six of JAX's are never spoken in the
/// campaign: those sigils only come up in a layer's roll call.
(String, String) _sigil(SigilKind k, AppLocalizations l) => switch (k) {
      SigilKind.hop => (l.guideHopJax, l.guideHopMira),
      SigilKind.sidestep => (l.guideSidestepJax, l.guideSidestepMira),
      SigilKind.strike => (l.guideStrikeJax, l.guideStrikeMira),
      SigilKind.retreat => (l.guideRetreatJax, l.guideRetreatMira),
      SigilKind.dash => (l.guideDashJax, l.guideDashMira),
      SigilKind.roll => (l.guideRollJax, l.guideRollMira),
      SigilKind.shadow => (l.guideShadowJax, l.guideShadowMira),
      SigilKind.echo => (l.guideEchoJax, l.guideEchoMira),
      SigilKind.loop => (l.guideLoopJax, l.guideLoopMira),
      SigilKind.slalom => (l.guideSlalomJax, l.guideSlalomMira),
      SigilKind.corkscrew => (l.guideCorkscrewJax, l.guideCorkscrewMira),
      SigilKind.snapshot => (k.name, l.guideSnapshotMira),
      SigilKind.broadside => (k.name, l.guideBroadsideMira),
      SigilKind.volley => (l.guideVolleyJax, l.guideVolleyMira),
      SigilKind.caltrop => (k.name, l.guideCaltropMira),
      SigilKind.frenzy => (l.guideFrenzyJax, l.guideFrenzyMira),
      SigilKind.stasis => (l.guideStasisJax, l.guideStasisMira),
      SigilKind.halo => (l.guideHaloJax, l.guideHaloMira),
      SigilKind.radial => (l.guideRadialJax, l.guideRadialMira),
      SigilKind.storm => (l.guideStormJax, l.guideStormMira),
      SigilKind.ping => (l.guidePingJax, l.guidePingMira),
      SigilKind.wingman => (l.guideWingmanJax, l.guideWingmanMira),
      SigilKind.hunter => (k.name, l.guideHunterMira),
      SigilKind.warden => (k.name, l.guideWardenMira),
      SigilKind.formation => (k.name, l.guideFormationMira),
      SigilKind.whirl => (l.guideWhirlJax, l.guideWhirlMira),
      SigilKind.sacrifice => (l.guideSacrificeJax, l.guideSacrificeMira),
    };

/// The recording of what [guideText] says: the name of its text, and the
/// button when it names one. bin/guide_game_voice.py names the files the same
/// way; test/guide_voice_test.dart holds the two together.
String guideVoice(GuideLine line,
    {required bool keys, int count = 0, SigilKind? about, SigilLayer? layer}) {
  String cap(String s) => '${s[0].toUpperCase()}${s.substring(1)}';
  String file(String button) =>
      button.replaceAll(RegExp(r'\W+'), '').toLowerCase();
  String sys(CampaignSystem s) => file(GuideButtons.system(s, keys: keys));
  final arms = file(GuideButtons.layer(SigilLayer.arms, keys: keys));
  final wing = file(GuideButtons.layer(SigilLayer.wing, keys: keys));
  final name = 'guide${cap(line.name)}';
  final onKeys = keys ? 'Keys' : '';
  return switch (line) {
    GuideLine.sigilJax => 'guide${cap(about!.name)}Jax',
    GuideLine.sigilMira => 'guide${cap(about!.name)}Mira',
    GuideLine.armsJax => '${name}_$arms',
    GuideLine.wingJax || GuideLine.goPing => '${name}_$wing',
    GuideLine.goLayer => '${name}_$arms',
    GuideLine.drawHeld => '${name}_${layer == SigilLayer.wing ? wing : arms}',
    GuideLine.overstreamJax =>
      keys ? '${name}Keys' : '${name}_${sys(CampaignSystem.overstream)}',
    GuideLine.focusJax => '${name}_${sys(CampaignSystem.focus)}',
    GuideLine.breakMira => '${name}_${sys(CampaignSystem.flow)}',
    GuideLine.megaJax => '${name}_${sys(CampaignSystem.mega)}',
    GuideLine.firstSMira => '${name}_${arms}_$wing',
    GuideLine.duelDraw =>
      keys ? '${name}Keys' : '${name}_${file(GuideButtons.stance)}',
    GuideLine.drawFlick => 'guideDrawHop$onKeys',
    GuideLine.drawShape ||
    GuideLine.duelMira ||
    GuideLine.goGear =>
      '$name$onKeys',
    GuideLine.hit => '${name}_$count',
    _ => name,
  };
}
