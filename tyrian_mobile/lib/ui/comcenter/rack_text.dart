import '../../l10n/l10n.dart';
import '../../systems/mods/mod_rack.dart';
import '../../systems/mods/mod_spec.dart';

String rackLabel(RackKind r, AppLocalizations l) => switch (r) {
  RackKind.front => l.slotFront,
  RackKind.side => l.rackSide,
  RackKind.gen => l.slotGen,
  RackKind.hull => l.rackHull,
};

String refusalText(FitRefusal r, AppLocalizations l) => switch (r) {
  FitRefusal.wrongRack => l.modWrongRack,
  FitRefusal.full => l.modRackFull,
  FitRefusal.duplicate => l.modAlreadyFitted,
};
