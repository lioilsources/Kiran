import '../../input/pad_scheme.dart';
import '../campaign_curriculum.dart';
import 'arena_ghost.dart';

/// The ghost for the parts of the sigil system that are held, not drawn
/// (Prompts/40 §3.5): it squeezes the trigger or holds the button the lesson
/// is about, once around, and says it is done. Only OVERSTREAM is about the
/// guns, so only there does it fire.
class SystemGhost extends ArenaGhost {
  SystemGhost(this.system) : super(const []);

  final CampaignSystem system;
  double _s = 0;
  bool _told = false;

  static const double length = 4;

  @override
  PadFrame frame(double dt) {
    _s += dt;
    if (_s >= length) {
      _s -= length;
      if (!_told) {
        _told = true;
        onDrawn?.call();
      }
    }
    return switch (system) {
      // One stream, two, three.
      CampaignSystem.overstream => PadFrame(
          fire: true, stream: _s < 1 ? 0 : (_s < 2.4 ? 0.5 : 1)),
      CampaignSystem.focus => PadFrame(focus: _s > 1),
      CampaignSystem.mega => PadFrame(
          arms: _s > 0.8 && _s < 2.6, wing: _s > 0.8 && _s < 2.6),
      CampaignSystem.flow => PadFrame.idle,
    };
  }
}
