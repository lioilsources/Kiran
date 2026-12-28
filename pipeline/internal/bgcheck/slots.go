package bgcheck

import "fmt"

// Levels is the number of authored art levels (BgZones.count in the game).
const Levels = 7

// Tiers is the number of density tiers (BgZones.densityFor in the game).
const Tiers = 4

// SceneTags name the three scenes of a level (layer 0) and the three haze
// variants (layer 1). Part I of a level starts its strip on "a".
var SceneTags = []string{"a", "b", "c"}

// DustPerTier and DebrisPerTier are how many variants layers 2 and 3 get in
// each density tier.
const (
	DustPerTier   = 3
	DebrisPerTier = 4
)

// TierOf is the density tier of a 1-based level: 1-2 → 0, 3-4 → 1, 5-6 → 2,
// 7+ → 3. Must match BgZones.densityFor in tyrian_mobile/lib/rendering/bg_zones.dart.
func TierOf(level int) int {
	switch {
	case level <= 2:
		return 0
	case level <= 4:
		return 1
	case level <= 6:
		return 2
	}
	return 3
}

// Coverage targets of Prompts/39 §3.3: share of pixels with alpha above
// 0.25 after baking. HazeCover is per level (index = level-1); dust and
// debris per density tier. Tolerance is ±CoverTol of the target: the bake
// fits the alpha curve to the target, so what is left over is solid art the
// curve cannot thin, and only a gross miss fails.
var (
	HazeCover   = []float64{0.06, 0.10, 0.15, 0.20, 0.26, 0.32, 0.38}
	DustCover   = []float64{0.04, 0.08, 0.13, 0.20}
	DebrisCover = []float64{0.03, 0.06, 0.10, 0.15}
	CoverTol    = 0.5
)

// Slot is one tile of a skin's strips: what is generated, picked and baked.
type Slot struct {
	Name   string  // file stem, e.g. layer_0_z3_b, layer_2_d1_2
	Layer  int     // 0..3
	Level  int     // 1..7 for layers 0 and 1, 0 otherwise
	Tier   int     // density tier for layers 2 and 3, -1 otherwise
	Index  int     // scene or variant index within its level or tier
	Target float64 // coverage target, 0 for the opaque base plate
}

// Slots lists every tile of one skin, in strip order.
func Slots() []Slot {
	var out []Slot
	for l := 0; l < 2; l++ {
		for z := 0; z < Levels; z++ {
			for i, t := range SceneTags {
				s := Slot{Name: fmt.Sprintf("layer_%d_z%d_%s", l, z, t), Layer: l, Level: z + 1, Tier: -1, Index: i}
				if l == 1 {
					s.Target = HazeCover[z]
				}
				out = append(out, s)
			}
		}
	}
	for g := 0; g < Tiers; g++ {
		for i := 0; i < DustPerTier; i++ {
			out = append(out, Slot{Name: fmt.Sprintf("layer_2_d%d_%d", g, i+1), Layer: 2, Tier: g, Index: i, Target: DustCover[g]})
		}
	}
	for g := 0; g < Tiers; g++ {
		for i := 0; i < DebrisPerTier; i++ {
			out = append(out, Slot{Name: fmt.Sprintf("layer_3_d%d_%d", g, i+1), Layer: 3, Tier: g, Index: i, Target: DebrisCover[g]})
		}
	}
	return out
}

// CoverOK reports whether a coverage sits within tolerance of the target.
func (s Slot) CoverOK(c float64) bool {
	if s.Target == 0 {
		return true
	}
	return c >= s.Target*(1-CoverTol) && c <= s.Target*(1+CoverTol)
}
