import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;

/// What a demo lets through. Everything that differs between a demo and the
/// full game asks [demo] here; nothing else knows the numbers.
///
/// A demo only shuts doors, it never rewrites a save: the Steam demo and the
/// full game keep theirs in the same place, so progress carries over, and a
/// save from deeper in the full game must come out of the demo unharmed.
class DemoLimits {
  /// Campaign missions open from the start of the route. 0: no campaign.
  final int missions;

  /// Endless sectors, from the first one.
  final int sectors;

  /// The skins that can be flown; the rest show locked.
  final Set<String> skins;

  /// Bosses in the boss fight on the main menu. 0: no such button.
  final int bosses;

  const DemoLimits({
    required this.missions,
    required this.sectors,
    required this.skins,
    this.bosses = 0,
  });

  /// The last mission of the demo: its end, not the way to the next one.
  bool isLastMission(int node) => node == missions - 1;
}

/// The Steam demo (`--dart-define=STEAM_DEMO=true`, Prompts/44).
const bool steamDemo = bool.fromEnvironment('STEAM_DEMO');

/// The first five missions end with the first boss.
const steamDemoLimits = DemoLimits(
  missions: 5,
  sectors: 3,
  skins: {'default', 'galaga', 'geometry_wars'},
  bosses: 3,
);

/// The browser demo (lib/web/web_demo.dart): one skin and level 1, which is
/// three parts (Sector._parts).
const webDemoLimits = DemoLimits(missions: 0, sectors: 3, skins: {'default'});

/// This build's limits, or null in the full game.
DemoLimits? get demo =>
    demoOverride ??
    (kIsWeb
        ? webDemoLimits
        : steamDemo
        ? steamDemoLimits
        : null);

@visibleForTesting
DemoLimits? demoOverride;
