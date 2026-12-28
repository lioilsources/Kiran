package main

import (
	"encoding/json"
	"fmt"
	"image"
	"math"
	"os"
	"path/filepath"
	"sort"
	"strings"

	"tyrian-pipeline/internal/bgcheck"
	"tyrian-pipeline/internal/postprocess"
	"tyrian-pipeline/internal/skin"
)

// Candidate is one generated variant of a slot, baked and measured.
type Candidate struct {
	V       string   `json:"v"` // v1..vN
	Src     string   `json:"src"`
	Seam    float64  `json:"seam"`
	Horizon float64  `json:"horizon"`
	Stripe  float64  `json:"stripe"`
	Cover   float64  `json:"cover"`
	Clash   float64  `json:"clash"`
	MedianL float64  `json:"medianL"`
	Centre  float64  `json:"centre"`
	Edges   float64  `json:"edges"`
	Score   float64  `json:"score"`
	Fails   []string `json:"fails,omitempty"`
}

// SlotReport is the measured candidates of one slot and the one picked.
type SlotReport struct {
	bgcheck.Slot
	Candidates []Candidate `json:"candidates"`
	Pick       string      `json:"pick"`
	Pass       bool        `json:"pass"`
}

// Report is what pick writes per skin: every slot, then the strip checks.
type Report struct {
	Skin   string         `json:"skin"`
	Enemy  string         `json:"enemy"`
	Slots  []SlotReport   `json:"slots"`
	Levels []LevelReport  `json:"levels"`
	Joins  map[string]any `json:"joins"`
}

// LevelReport is the composite of a level's first tiles, as the player sees
// it at the start of part I.
type LevelReport struct {
	Level int     `json:"level"`
	Clash float64 `json:"clash"`
	Cover float64 `json:"cover"` // summed overlay coverage
}

func measure(sl bgcheck.Slot, t bgcheck.Tile, e bgcheck.Enemy) Candidate {
	c := Candidate{Seam: t.Seam(), Cover: t.Coverage(), Clash: t.Clash(e), MedianL: t.MedianL(), Centre: t.CentreRatio()}
	if sl.Layer == 0 {
		c.Horizon, c.Stripe, c.Edges = t.Horizon(), t.Stripe(), t.Edges()
	}
	if sl.Layer == 0 && c.Seam > bgcheck.SeamMax {
		c.Fails = append(c.Fails, "seam")
	}
	if sl.Layer == 0 && c.Horizon > bgcheck.HorizonMax {
		c.Fails = append(c.Fails, "horizon")
	}
	if sl.Layer == 0 && c.Stripe > bgcheck.StripeMax {
		c.Fails = append(c.Fails, "stripe")
	}
	if !sl.CoverOK(c.Cover) {
		c.Fails = append(c.Fails, "cover")
	}
	// An overlay is judged on the few pixels it draws, so its own share says
	// little; the level composite below holds the 15 % limit.
	if sl.Layer == 0 && c.Clash > bgcheck.ClashMax {
		c.Fails = append(c.Fails, "clash")
	}
	// The middle of the field is always the sparser part (owner, 21 Dec).
	if sl.Layer > 0 && c.Cover > 0.01 && c.Centre > 0.9 {
		c.Fails = append(c.Fails, "centre")
	}
	dev := 0.0
	if sl.Target > 0 {
		dev = math.Abs(c.Cover-sl.Target) / sl.Target
	}
	seam := c.Seam
	if sl.Layer > 0 {
		seam *= 0.2
	}
	c.Score = 100*c.Clash + 50*dev + 20*c.Centre + seam + 0.5*(c.Horizon+c.Stripe) + 25*float64(len(c.Fails))
	return c
}

// overlayBrightness caps each overlay's brightness (95th percentile, 0..255)
// so dust, haze and debris stay behind the ships.
const baseBrightness = 170.0

var overlayBrightness = map[int]float64{1: 150, 2: 170, 3: 130}

// centreThin is how much of an overlay's alpha the middle of the field loses.
var centreThin = map[int]float64{1: 0.85, 2: 0.8, 3: 0.9}

// finish is what the bake adds to postprocess.BakeBackground for set V: the
// enemies' hue moved out of the background, overlays capped in brightness
// and fitted to their tier's coverage.
func finish(img image.Image, sl bgcheck.Slot, e bgcheck.Enemy, opaque bool) image.Image {
	if e.Sat >= 0.25 {
		img = postprocess.AvoidHue(img, e.Hue, 35)
	}
	if opaque {
		img = postprocess.CalmCentre(img, 0.55)
		// The ground stays under the things that fly over it; its few
		// glowing streaks keep their shape but lose most of their glare.
		img = postprocess.CapBrightness(img, baseBrightness)
	}
	if !opaque {
		img = postprocess.CapBrightness(img, overlayBrightness[sl.Layer])
		// Thin the middle first, then fit the tier's coverage, so the
		// density the tier promises is what the player sees.
		img = postprocess.ThinCentre(img, centreThin[sl.Layer])
		if sl.Target > 0 {
			img, _ = postprocess.FitCoverage(img, sl.Target)
		}
	}
	return img
}

// darkLimit is the brightness (0..255, before the game's 60 % dim) under
// which a background reads 32 L* darker than the enemies; 0 when the
// enemies are too dark for that to help.
func darkLimit(e bgcheck.Enemy) float64 {
	l := e.Lab[0] - 32
	if l < 8 {
		return 0
	}
	y := math.Pow((l+16)/116, 3)
	v := 1.055*math.Pow(y, 1/2.4) - 0.055
	return math.Min(255, v*255/bgcheck.Dim)
}

// levelNames are the tiles a level draws: the first tile of each layer
// (what the composite checks), then the rest of its scenes.
func levelNames(z int) []string {
	g := bgcheck.TierOf(z + 1)
	return []string{
		fmt.Sprintf("layer_0_z%d_a", z), fmt.Sprintf("layer_1_z%d_a", z),
		fmt.Sprintf("layer_2_d%d_1", g), fmt.Sprintf("layer_3_d%d_1", g),
		fmt.Sprintf("layer_0_z%d_b", z), fmt.Sprintf("layer_0_z%d_c", z),
		fmt.Sprintf("layer_1_z%d_b", z), fmt.Sprintf("layer_1_z%d_c", z),
	}
}

func clashTrigger(sl bgcheck.Slot) float64 {
	if sl.Layer == 0 {
		return bgcheck.ClashMax
	}
	return 0.35
}

func pick(args []string) error {
	fs := flagSet("pick")
	skinID := fs.String("skin", "", "skin id (required)")
	src := fs.String("src", "output/bg_c/skins", "generated candidates: <src>/<skin>/backgrounds/<slot>_vN.jpg")
	assets := fs.String("assets", "../tyrian_mobile/assets/skins", "the game's skins directory (for the enemy colour)")
	out := fs.String("out", "output/bg_c/picks", "report, baked picks and candidate previews go to <out>/<skin>/")
	choose := fs.String("choose", "", "JSON of the owner's choices, {slot: \"v2\"}, from the picker's bgpicks v2_<skin> doc; they win over the automatic pick")
	fs.Parse(args)
	forced := map[string]string{}
	if *choose != "" {
		raw, err := os.ReadFile(*choose)
		if err != nil {
			return err
		}
		if err := json.Unmarshal(raw, &forced); err != nil {
			return fmt.Errorf("%s: %w", *choose, err)
		}
	}
	def, ok := skin.GetSkin(*skinID)
	if !ok {
		return fmt.Errorf("unknown skin %q", *skinID)
	}
	enemy, err := bgcheck.EnemyOf(filepath.Join(*assets, *skinID))
	if err != nil {
		return fmt.Errorf("enemy colour: %w", err)
	}
	dir := filepath.Join(*out, *skinID)
	for _, d := range []string{"cand", "baked"} {
		if err := os.MkdirAll(filepath.Join(dir, d), 0o755); err != nil {
			return err
		}
	}
	rep := Report{Skin: *skinID, Enemy: bgcheck.ColourWords(enemy), Joins: map[string]any{}}
	picked := map[string]bgcheck.Tile{}
	bakedImg := map[string]image.Image{}
	bakedOpaque := map[string]bool{}
	for _, sl := range bgcheck.Slots() {
		files, _ := filepath.Glob(filepath.Join(*src, *skinID, "backgrounds", sl.Name+"_v*.jpg"))
		sort.Strings(files)
		sr := SlotReport{Slot: sl}
		var bestTile bgcheck.Tile
		var bestImg image.Image
		bestOpaque := false
		best := math.Inf(1)
		for _, f := range files {
			img, err := bgcheck.Load(f)
			if err != nil {
				continue
			}
			baked, opaque := postprocess.BakeBackground(img, fmt.Sprintf("layer_%d", sl.Layer), def.PaletteDescription, true)
			baked = finish(baked, sl, enemy, opaque)
			t := bgcheck.Reduce(baked)
			// Hue alone cannot part a one-colour skin from its enemies
			// (luftrausers is sepia on sepia): there the background steps
			// down in brightness, well below the enemies (Prompts/39 §3.4).
			if lim := darkLimit(enemy); lim > 0 && t.Clash(enemy) > clashTrigger(sl) {
				baked = postprocess.CapBrightness(baked, lim)
				t = bgcheck.Reduce(baked)
			}
			c := measure(sl, t, enemy)
			c.Src = f
			c.V = strings.TrimSuffix(filepath.Base(f)[len(sl.Name)+1:], ".jpg")
			prev := postprocess.ResizeExact(baked, 256, 512)
			if err := postprocess.SaveBackgroundWebP(filepath.Join(dir, "cand", sl.Name+"_"+c.V+".webp"), prev, opaque); err != nil {
				return err
			}
			sr.Candidates = append(sr.Candidates, c)
			if f, ok := forced[sl.Name]; (ok && f == c.V) || (!ok && c.Score < best) {
				if ok {
					c.Score = math.Inf(-1)
				}
				best, sr.Pick, sr.Pass, bestTile, bestImg, bestOpaque = c.Score, c.V, len(c.Fails) == 0, t, baked, opaque
			}
		}
		if bestImg != nil {
			bakedImg[sl.Name], bakedOpaque[sl.Name] = bestImg, bestOpaque
			picked[sl.Name] = bestTile
		}
		rep.Slots = append(rep.Slots, sr)
	}
	// A level whose layers mix into the enemies' colour, though no single
	// tile does, steps all of its tiles down in brightness.
	if lim := darkLimit(enemy); lim > 0 {
		for z := 0; z < bgcheck.Levels; z++ {
			names := levelNames(z)
			var ls []bgcheck.Tile
			for _, n := range names[:4] {
				if t, ok := picked[n]; ok {
					ls = append(ls, t)
				}
			}
			if len(ls) == 0 || bgcheck.Composite(ls).Clash(enemy) <= bgcheck.ClashMax {
				continue
			}
			for _, n := range names {
				if im, ok := bakedImg[n]; ok {
					bakedImg[n] = postprocess.CapBrightness(im, lim)
					picked[n] = bgcheck.Reduce(bakedImg[n])
				}
			}
		}
	}
	// Scenes of one level meet at one tone (Prompts/39 §3.5 b), after any
	// darkening, which scales each tile by its own brightest part. Two
	// rounds, since easing toward mid-height leaves a little of the gap.
	for round := 0; round < 2; round++ {
		for z := 0; z < bgcheck.Levels; z++ {
			var sum [3]float64
			n := 0.0
			for _, t := range bgcheck.SceneTags {
				if im, ok := bakedImg[fmt.Sprintf("layer_0_z%d_%s", z, t)]; ok {
					top, bot := postprocess.EdgeTone(im)
					for c := 0; c < 3; c++ {
						sum[c] += top[c] + bot[c]
					}
					n += 2
				}
			}
			for _, t := range bgcheck.SceneTags {
				name := fmt.Sprintf("layer_0_z%d_%s", z, t)
				if im, ok := bakedImg[name]; ok {
					target := [3]float64{sum[0] / n, sum[1] / n, sum[2] / n}
					m := postprocess.MatchEdgeTone(im, target)
					bakedImg[name] = m
					picked[name] = bgcheck.Reduce(m)
				}
			}
		}
	}
	// save writes a baked tile and measures it again as the game will load
	// it: WebP's compression takes some colour away, and a level that
	// passed in memory can clash once on disk.
	save := func(name string) error {
		path := filepath.Join(dir, "baked", name+".webp")
		var err error
		if bakedOpaque[name] {
			err = postprocess.SaveBackgroundWebP(path, bakedImg[name], true)
		} else {
			err = postprocess.SaveOverlayWebP(path, bakedImg[name])
		}
		if err != nil {
			return err
		}
		img, err := bgcheck.Load(path)
		if err != nil {
			return err
		}
		picked[name] = bgcheck.Reduce(img)
		return nil
	}
	for name := range bakedImg {
		if err := save(name); err != nil {
			return err
		}
	}
	// Dark enemies cannot be parted from the ground by brightness without
	// a black screen: give the level's tiles colour instead, step by step,
	// until the level stops clashing on disk.
	if darkLimit(enemy) == 0 {
		hue := 200.0
		if enemy.Sat >= 0.25 {
			hue = math.Mod(enemy.Hue+180, 360)
		}
		for z := 0; z < bgcheck.Levels; z++ {
			names := levelNames(z)
			for _, step := range [][2]float64{{1.6, 0.3}, {2.2, 0.45}, {3, 0.6}, {4, 0.8}} {
				var ls []bgcheck.Tile
				for _, n := range names[:4] {
					if t, ok := picked[n]; ok {
						ls = append(ls, t)
					}
				}
				if len(ls) == 0 || bgcheck.Composite(ls).Clash(enemy) <= bgcheck.ClashMax {
					break
				}
				for _, n := range names {
					if im, ok := bakedImg[n]; ok {
						bakedImg[n] = postprocess.Enrich(im, step[0], step[1], hue)
						if err := save(n); err != nil {
							return err
						}
					}
				}
			}
		}
	}
	for z := 0; z < bgcheck.Levels; z++ {
		g := bgcheck.TierOf(z + 1)
		var ls []bgcheck.Tile
		cover := 0.0
		for _, n := range []string{
			fmt.Sprintf("layer_0_z%d_a", z), fmt.Sprintf("layer_1_z%d_a", z),
			fmt.Sprintf("layer_2_d%d_1", g), fmt.Sprintf("layer_3_d%d_1", g),
		} {
			if t, ok := picked[n]; ok {
				ls = append(ls, t)
				if !strings.HasPrefix(n, "layer_0") {
					cover += t.Coverage()
				}
			}
		}
		if len(ls) > 0 {
			rep.Levels = append(rep.Levels, LevelReport{z + 1, bgcheck.Composite(ls).Clash(enemy), cover})
		}
		for _, l := range []int{0, 1} {
			for i, a := range bgcheck.SceneTags {
				b := bgcheck.SceneTags[(i+1)%len(bgcheck.SceneTags)]
				ta, oka := picked[fmt.Sprintf("layer_%d_z%d_%s", l, z, a)]
				tb, okb := picked[fmt.Sprintf("layer_%d_z%d_%s", l, z, b)]
				if oka && okb && l == 0 {
					rep.Joins[fmt.Sprintf("z%d_%s%s", z, a, b)] = math.Round(bgcheck.JoinGap(ta, tb)*10) / 10
				}
			}
		}
	}
	js, _ := json.MarshalIndent(rep, "", " ")
	if err := os.WriteFile(filepath.Join(dir, "report.json"), js, 0o644); err != nil {
		return err
	}
	pass := 0
	for _, s := range rep.Slots {
		if s.Pass {
			pass++
		}
	}
	fmt.Printf("%s: %d/%d slots pass\n", *skinID, pass, len(rep.Slots))
	for _, l := range rep.Levels {
		fmt.Printf("  level %d: clash %3.0f %%, overlay cover %3.0f %%\n", l.Level, 100*l.Clash, 100*l.Cover)
	}
	return nil
}
