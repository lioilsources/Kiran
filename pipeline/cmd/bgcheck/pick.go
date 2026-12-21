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
	c := Candidate{Seam: t.Seam(), Cover: t.Coverage(), Clash: t.Clash(e), MedianL: t.MedianL()}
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
	dev := 0.0
	if sl.Target > 0 {
		dev = math.Abs(c.Cover-sl.Target) / sl.Target
	}
	seam := c.Seam
	if sl.Layer > 0 {
		seam *= 0.2
	}
	c.Score = 100*c.Clash + 50*dev + seam + 0.5*(c.Horizon+c.Stripe) + 25*float64(len(c.Fails))
	return c
}

// overlayBrightness caps each overlay's brightness (95th percentile, 0..255)
// so dust, haze and debris stay behind the ships.
var overlayBrightness = map[int]float64{1: 150, 2: 170, 3: 130}

// finish is what the bake adds to postprocess.BakeBackground for set V: the
// enemies' hue moved out of the background, overlays capped in brightness
// and fitted to their tier's coverage.
func finish(img image.Image, sl bgcheck.Slot, e bgcheck.Enemy, opaque bool) image.Image {
	if e.Sat >= 0.25 {
		img = postprocess.AvoidHue(img, e.Hue, 35)
	}
	if !opaque {
		img = postprocess.CapBrightness(img, overlayBrightness[sl.Layer])
		if sl.Target > 0 {
			img, _ = postprocess.FitCoverage(img, sl.Target)
		}
	}
	return img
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
	// Scenes of one level meet at one tone (Prompts/39 §3.5 b).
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
	for name, im := range bakedImg {
		save := func() error { return postprocess.SaveOverlayWebP(filepath.Join(dir, "baked", name+".webp"), im) }
		if bakedOpaque[name] {
			save = func() error {
				return postprocess.SaveBackgroundWebP(filepath.Join(dir, "baked", name+".webp"), im, true)
			}
		}
		if err := save(); err != nil {
			return err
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

func strips(args []string) error { return fmt.Errorf("strips: not implemented yet") }
