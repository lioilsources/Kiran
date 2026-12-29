import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../game/platform_config.dart' as platform;
import '../input/gamepad_input.dart';
import '../services/asset_library.dart';
import '../systems/campaign.dart';
import '../systems/campaign_tracker.dart';
import 'format.dart';
import 'ui_theme.dart';
import '../l10n/l10n.dart';
import '../systems/mods/hull_spec.dart';
import '../systems/mods/mod_rewards.dart';
import 'mod_text.dart';
import '../rendering/sigil_hud.dart';
import '../systems/campaign_curriculum.dart';
import 'sigil_glyph.dart';

/// The objective list, shown twice: as a briefing on the map (no progress
/// yet) and as the score sheet on the result card.
class ObjectiveLines extends StatelessWidget {
  final UiTheme theme;
  final List<ObjectiveSpec> specs;
  final List<ObjectiveStatus>? statuses;
  final bool compact;

  const ObjectiveLines.briefing(this.specs,
      {super.key, required this.theme, this.compact = true})
      : statuses = null;

  const ObjectiveLines.result(this.statuses,
      {super.key, required this.theme, this.compact = false})
      : specs = const [];

  @override
  Widget build(BuildContext context) {
    final rows = statuses ??
        [for (final s in specs) ObjectiveStatus(s, 0, s.amount, false)];
    final graded = statuses != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final o in rows)
          Padding(
            padding: EdgeInsets.symmetric(vertical: compact ? 1 : 3),
            child: Row(
              children: [
                SizedBox(
                  width: 18,
                  child: Text(
                    graded ? (o.met ? '✓' : '✗') : (o.required ? '•' : '★'),
                    style: theme.styled(TextStyle(
                      color: graded
                          ? (o.met ? theme.success : theme.danger)
                          : (o.required ? theme.accent : theme.upgrade),
                      fontSize: compact ? 12 : 15,
                      fontWeight: FontWeight.bold,
                    )),
                  ),
                ),
                Expanded(
                  child: Text(
                    o.spec.localizedText(context.l10n),
                    style: theme.styled(TextStyle(
                      color: graded && !o.met
                          ? theme.textSecondary
                          : theme.textPrimary,
                      fontSize: compact ? 12 : 14,
                    )),
                  ),
                ),
                if (!o.required && !graded)
                  Text(
                    context.l10n.objectiveStar,
                    style: theme.styled(TextStyle(
                      color: theme.upgrade.withAlpha(170),
                      fontSize: compact ? 9 : 11,
                      letterSpacing: 1,
                    )),
                  ),
                if (graded && o.tally.isNotEmpty)
                  Text(
                    o.tally,
                    style: theme.styled(TextStyle(
                      color: o.met ? theme.success : theme.textSecondary,
                      fontSize: compact ? 11 : 13,
                    )),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}

/// End-of-node score sheet: which tasks came in, how many stars, what the run
/// paid, and where to go next.
class CampaignResultCard extends StatefulWidget {
  final CampaignNode node;
  final NodeResult result;
  final int creditsEarned;

  /// Weapons this node's boss just opened in the shop, if any.
  final String? unlocked;

  /// The gun the boss put into the hangar, if any.
  final String? gift;

  /// Mods and hulls the node paid out (Prompts/27 §4).
  final ModReward reward;

  /// Back to the map — only offered once the node is actually cleared.
  final VoidCallback onContinue;
  final VoidCallback onRetry;

  /// The sigil lesson this clear opened: CONTINUE leads into it.
  final CurriculumStep? newLesson;

  /// Repeats the lesson of a sigil task that was not met.
  final VoidCallback? onLessonAgain;

  const CampaignResultCard({
    super.key,
    required this.node,
    required this.result,
    required this.creditsEarned,
    this.unlocked,
    this.gift,
    this.reward = ModReward.nothing,
    required this.onContinue,
    required this.onRetry,
    this.newLesson,
    this.onLessonAgain,
  });

  @override
  State<CampaignResultCard> createState() => _CampaignResultCardState();
}

class _CampaignResultCardState extends State<CampaignResultCard> {
  /// What the lesson behind CONTINUE teaches.
  Widget _sigilBlock(BuildContext context, CurriculumStep step) {
    final sigils = CampaignCurriculum.sigilsOf(step);
    final hue = SigilHud.layerColors[step.spec?.layer] ??
        const Color(0xFFFFE070);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: hue.withAlpha(24),
        borderRadius: BorderRadius.circular(_theme.cornerRadius),
        border: Border.all(color: hue.withAlpha(150)),
      ),
      child: Row(children: [
        if (step.spec case final spec?) ...[
          SigilGlyph(spec: spec, size: 52),
          const SizedBox(width: 12),
        ],
        Expanded(
          child: Text(
            sigils.isEmpty
                ? '${context.l10n.newSkill}\n${step.title}'
                : '${context.l10n.newSigil}\n'
                    '${sigils.map((s) => s.name).join(' · ')}',
            style: _theme.styled(TextStyle(
              color: hue,
              fontSize: 15,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            )),
          ),
        ),
      ]),
    );
  }

  /// The mods as cards in their rarity colour, then any new hull.
  Widget _rewardBlock(BuildContext context) {
    final l = context.l10n;
    final mods = [
      for (final i in widget.reward.mods)
        if (i.spec != null) i.spec!,
    ];
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: _theme.accent.withAlpha(22),
        borderRadius: BorderRadius.circular(_theme.cornerRadius),
        border: Border.all(color: _theme.accent.withAlpha(150)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.rewardTitle,
            style: _theme.styled(TextStyle(
              color: _theme.accent,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            )),
          ),
          for (final m in mods)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 6,
                    height: 30,
                    margin: const EdgeInsetsDirectional.only(end: 8),
                    color: ModText.colorOf(m),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${m.name} · ${ModText.rarity(m.rarity, l)}',
                          style: _theme.styled(TextStyle(
                            color: ModText.colorOf(m),
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          )),
                        ),
                        Text(
                          ModText.effectLines(m.effects, l).join(' · '),
                          style: _theme.styled(TextStyle(
                            color: _theme.textSecondary,
                            fontSize: 10,
                          )),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          for (final h in widget.reward.hulls)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                l.newHull(HullSpec.byId(h).name),
                style: _theme.styled(TextStyle(
                  color: _theme.upgrade,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                )),
              ),
            ),
        ],
      ),
    );
  }

  late UiTheme _theme;
  final _focusNode = FocusNode();
  final GamepadInput _gamepad = GamepadInput();
  Timer? _pollTimer;
  int _index = 0;
  bool _prevUp = false, _prevDown = false;
  // Start true so the shot that killed the last enemy is not read as a press.
  bool _prevConfirm = true;

  List<(String, VoidCallback)> get _items => [
        if (widget.result.requiredMet) (context.l10n.continueButton, widget.onContinue),
        (widget.result.requiredMet ? context.l10n.replayNode : context.l10n.retry,
            widget.onRetry),
        if (widget.onLessonAgain != null)
          (context.l10n.lessonAgain, widget.onLessonAgain!),
      ];

  @override
  void initState() {
    super.initState();
    _theme = UiTheme.forSkin(AssetLibrary.instance.skinId);
    if (platform.padCapable) {
      _pollTimer = Timer.periodic(
          const Duration(milliseconds: 16), (_) => _pollGamepad());
    }
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _focusNode.dispose();
    super.dispose();
  }

  void _pollGamepad() async {
    await _gamepad.poll();
    if (!mounted) return;
    final gp = _gamepad.primary;
    final up = gp.dpadUp || GamepadInput.deadzone(gp.leftStickY) < -0.5;
    final down = gp.dpadDown || GamepadInput.deadzone(gp.leftStickY) > 0.5;
    final confirm = gp.buttonB || gp.buttonA || gp.start;
    final items = _items;
    if (up && !_prevUp) {
      setState(() => _index = (_index - 1).clamp(0, items.length - 1));
    }
    if (down && !_prevDown) {
      setState(() => _index = (_index + 1).clamp(0, items.length - 1));
    }
    if (confirm && !_prevConfirm) items[_index.clamp(0, items.length - 1)].$2();
    _prevUp = up;
    _prevDown = down;
    _prevConfirm = confirm;
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final k = event.logicalKey;
    final items = _items;
    if (k == LogicalKeyboardKey.arrowUp) {
      setState(() => _index = (_index - 1).clamp(0, items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.arrowDown) {
      setState(() => _index = (_index + 1).clamp(0, items.length - 1));
      return KeyEventResult.handled;
    }
    if (k == LogicalKeyboardKey.enter || k == LogicalKeyboardKey.space) {
      items[_index.clamp(0, items.length - 1)].$2();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final cleared = r.requiredMet;
    final items = _items;

    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: _onKey,
      child: Container(
        color: Colors.black.withAlpha(220),
        alignment: Alignment.center,
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            padding: const EdgeInsets.all(22),
            constraints: const BoxConstraints(maxWidth: 460),
            decoration: BoxDecoration(
              color: _theme.surfaceDark,
              borderRadius: BorderRadius.circular(_theme.cornerRadius),
              border: Border.all(
                  color: cleared ? _theme.success : _theme.danger, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cleared ? context.l10n.nodeCleared : context.l10n.nodeFailed,
                  style: _theme.styled(TextStyle(
                    color: cleared ? _theme.success : _theme.danger,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 3,
                  )),
                ),
                const SizedBox(height: 2),
                Text(
                  '${widget.node.index + 1}. ${widget.node.caption}',
                  style: _theme.styled(TextStyle(
                    color: _theme.textSecondary,
                    fontSize: 13,
                    letterSpacing: 1,
                  )),
                ),
                const SizedBox(height: 16),
                ObjectiveLines.result(r.objectives, theme: _theme),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      '★ ${r.starCount} / ${r.starTotal}',
                      style: _theme.styled(TextStyle(
                        color: _theme.upgrade,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )),
                    ),
                    const Spacer(),
                    Text(
                      '+${fmtNum(widget.creditsEarned)} cr',
                      style: _theme.styled(TextStyle(
                        color: _theme.success,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      )),
                    ),
                  ],
                ),
                if (widget.newLesson case final step?) ...[
                  const SizedBox(height: 12),
                  _sigilBlock(context, step),
                ],
                if (!widget.reward.isEmpty) ...[
                  const SizedBox(height: 12),
                  _rewardBlock(context),
                ],
                if (widget.unlocked != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: _theme.upgrade.withAlpha(28),
                      borderRadius: BorderRadius.circular(_theme.cornerRadius),
                      border: Border.all(color: _theme.upgrade.withAlpha(150)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.l10n.weaponTierUnlocked,
                          style: _theme.styled(TextStyle(
                            color: _theme.upgrade,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2,
                          )),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          widget.unlocked!,
                          style: _theme.styled(TextStyle(
                            color: _theme.textPrimary,
                            fontSize: 14,
                          )),
                        ),
                        Text(
                          context.l10n.onSaleInComCenter,
                          style: _theme.styled(TextStyle(
                            color: _theme.textSecondary,
                            fontSize: 11,
                          )),
                        ),
                        if (widget.gift case final gift?) ...[
                          const SizedBox(height: 6),
                          Text(
                            context.l10n.weaponGift(gift),
                            style: _theme.styled(TextStyle(
                              color: _theme.textPrimary,
                              fontSize: 13,
                            )),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                if (!cleared) ...[
                  const SizedBox(height: 10),
                  Text(
                    context.l10n.requiredTasksHint,
                    style: _theme.styled(TextStyle(
                      color: _theme.textSecondary,
                      fontSize: 12,
                    )),
                  ),
                ],
                const SizedBox(height: 18),
                for (var i = 0; i < items.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: items[i].$2,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: i == _index
                              ? _theme.surfaceLight
                              : _theme.surfaceMid,
                          borderRadius:
                              BorderRadius.circular(_theme.cornerRadius),
                          border: Border.all(
                            color: i == _index
                                ? _theme.accent
                                : _theme.accentDim.withAlpha(120),
                            width: i == _index ? 2 : 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            items[i].$1,
                            style: _theme.styled(TextStyle(
                              color: i == _index
                                  ? _theme.accent
                                  : _theme.textSecondary,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            )),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
