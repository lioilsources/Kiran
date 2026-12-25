import 'sigil_spec.dart';

/// What of the sigil system a ship may use now (Prompts/40 §4). The campaign
/// opens it piece by piece; everywhere else it is [all]. Read in one place,
/// the caster: nothing else in the game asks what is unlocked.
class SigilAccess {
  /// Shapes that cast, or null for every shape. A flick's shape is null, so
  /// it is tracked by [flick].
  final List<List<int>>? shapes;
  final bool flick;
  final Set<SigilLayer> layers;
  final bool overstream, focus, mega;

  /// FLOW and BREAK, one lesson.
  final bool flow;

  const SigilAccess({
    this.shapes = const [],
    this.flick = false,
    this.layers = const {SigilLayer.hull},
    this.overstream = false,
    this.focus = false,
    this.mega = false,
    this.flow = false,
  });

  static const all = SigilAccess(
    shapes: null,
    flick: true,
    layers: {SigilLayer.hull, SigilLayer.arms, SigilLayer.wing},
    overstream: true,
    focus: true,
    mega: true,
    flow: true,
  );

  static const none = SigilAccess(layers: {});

  /// Anything to draw at all; without it the pad and CHARGE stay hidden.
  bool get any => flick || shapes == null || shapes!.isNotEmpty;

  bool allows(SigilSpec s) {
    if (!layers.contains(s.layer)) return false;
    final shape = s.shape;
    if (shape == null) return flick;
    return shapes == null || shapes!.any((x) => sameDots(x, shape));
  }

  static bool sameDots(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  /// The same drawing, whatever the layer: what the campaign teaches.
  static bool sameShape(SigilSpec a, SigilSpec b) {
    final x = a.shape, y = b.shape;
    if (x == null || y == null) return x == null && y == null;
    return sameDots(x, y);
  }
}
