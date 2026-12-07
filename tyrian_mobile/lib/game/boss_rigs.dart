import '../entities/boss_rig.dart';

/// Every skin's boss, rigged by hand from its `rododendron` sprite.
/// Coordinates are sprite fractions (0..1, y down). A skin missing here
/// keeps a still boss.
const Map<String, BossRig> kBossRigs = {
  // ── Dragons: wings beat, tail whips ──
  'abadox': BossRig(BossSpecies.dragon,
      wingInner: 0.17, wingTop: 0.08, wingBottom: 0.5,
      tailTop: 0.55, tailX: 0.56, tailHalfW: 0.2),
  'fantasy_zone': BossRig(BossSpecies.dragon,
      wingInner: 0.15, wingTop: 0.05, wingBottom: 0.65,
      tailTop: 0.62, tailHalfW: 0.08),
  'rtype': BossRig(BossSpecies.dragon,
      wingInner: 0.17, wingTop: 0.05, wingBottom: 0.6,
      tailTop: 0.55, tailX: 0.53, tailHalfW: 0.14),
  'space_invaders': BossRig(BossSpecies.dragon,
      wingInner: 0.15, wingTop: 0.0, wingBottom: 0.45,
      tailTop: 0.5, tailX: 0.45, tailHalfW: 0.24),

  // ── Hydras: the necks writhe ──
  'gradius_v': BossRig(BossSpecies.hydra, hubY: 0.45, hubR: 0.2),
  'lords_of_thunder': BossRig(BossSpecies.hydra, hubY: 0.45, hubR: 0.15),
  'solar_striker': BossRig(BossSpecies.hydra, hubY: 0.48, hubR: 0.17),
  'zaxxon': BossRig(BossSpecies.hydra, hubY: 0.5, hubR: 0.14, hubBodyHalfW: 0.1),

  // ── Wyverns: wings beat, legs kick ──
  'ikaruga': BossRig(BossSpecies.wyvern,
      wingInner: 0.12, wingTop: 0.0, wingBottom: 0.55,
      legs: [LegRig(0.33, 0.68, 0.09), LegRig(0.68, 0.68, 0.09)]),
  'nex_machina': BossRig(BossSpecies.wyvern,
      wingInner: 0.15, wingTop: 0.05, wingBottom: 0.45,
      legs: [LegRig(0.33, 0.62, 0.1), LegRig(0.67, 0.62, 0.1)]),
  'tempest': BossRig(BossSpecies.wyvern,
      wingInner: 0.12, wingTop: 0.0, wingBottom: 0.55,
      legs: [LegRig(0.34, 0.72, 0.09), LegRig(0.66, 0.72, 0.09)]),

  // ── Chimeras: wings beat, the head turns ──
  'axelay': BossRig(BossSpecies.chimera,
      wingInner: 0.2, wingTop: 0.2, wingBottom: 0.55,
      headY: 0.16, headR: 0.12),
  'geometry_wars': BossRig(BossSpecies.chimera,
      wingInner: 0.17, wingTop: 0.0, wingBottom: 0.45,
      headY: 0.3, headR: 0.1),
  'river_raid': BossRig(BossSpecies.chimera,
      wingInner: 0.17, wingTop: 0.2, wingBottom: 0.45,
      headY: 0.17, headR: 0.12),
  'twinbee': BossRig(BossSpecies.chimera,
      wingInner: 0.2, wingTop: 0.05, wingBottom: 0.5,
      headY: 0.37, headR: 0.12),

  // ── Krakens: tentacles writhe, the eye blinks ──
  'asteroids': BossRig(BossSpecies.kraken, hubY: 0.42, hubR: 0.2,
      eyes: [EyeRig(0.415, 0.5, 0.035, 0.03), EyeRig(0.585, 0.5, 0.035, 0.03)]),
  'blazing_lazers': BossRig(BossSpecies.kraken, hubY: 0.5, hubR: 0.2,
      eyes: [EyeRig(0.49, 0.18, 0.06), EyeRig(0.4, 0.51, 0.025), EyeRig(0.6, 0.51, 0.025)]),
  'galaga': BossRig(BossSpecies.kraken, hubY: 0.38, hubR: 0.2,
      eyes: [EyeRig(0.5, 0.33, 0.065)]),
  'luftrausers': BossRig(BossSpecies.kraken, hubY: 0.45, hubR: 0.2,
      eyes: [EyeRig(0.5, 0.46, 0.06)]),
  'nuclear_throne': BossRig(BossSpecies.kraken, hubY: 0.45, hubR: 0.2,
      eyes: [EyeRig(0.5, 0.47, 0.055), EyeRig(0.5, 0.2, 0.04)]),
  'star_fox': BossRig(BossSpecies.kraken, hubY: 0.35, hubR: 0.2,
      eyes: [EyeRig(0.41, 0.46, 0.03), EyeRig(0.585, 0.46, 0.03),
             EyeRig(0.415, 0.36, 0.02), EyeRig(0.585, 0.36, 0.02)]),
  'thunder_force': BossRig(BossSpecies.kraken, hubY: 0.42, hubR: 0.22,
      eyes: [EyeRig(0.5, 0.32, 0.06), EyeRig(0.38, 0.62, 0.025), EyeRig(0.63, 0.62, 0.025)]),
  'tyrian_dos': BossRig(BossSpecies.kraken, hubY: 0.35, hubR: 0.2,
      eyes: [EyeRig(0.415, 0.62, 0.035), EyeRig(0.59, 0.62, 0.035)]),

  // ── Beholder: every eye blinks, the stalks sway a little ──
  'default': BossRig(BossSpecies.beholder, hubY: 0.5, hubR: 0.28,
      eyes: [
        EyeRig(0.445, 0.53, 0.09),
        EyeRig(0.37, 0.23, 0.03), EyeRig(0.535, 0.23, 0.03),
        EyeRig(0.25, 0.29, 0.03), EyeRig(0.645, 0.29, 0.03),
        EyeRig(0.115, 0.37, 0.04), EyeRig(0.773, 0.373, 0.04),
        EyeRig(0.078, 0.598, 0.035), EyeRig(0.81, 0.588, 0.035),
        EyeRig(0.125, 0.82, 0.05), EyeRig(0.765, 0.82, 0.05),
        EyeRig(0.29, 0.91, 0.045), EyeRig(0.6, 0.91, 0.045),
      ]),
};
