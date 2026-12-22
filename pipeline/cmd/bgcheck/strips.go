package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"

	"tyrian-pipeline/internal/bgcheck"
)

// stripsFile mirrors cmd/bakebg's strips.json (version 2).
type stripsFile struct {
	Version int `json:"version"`
	Layers  []struct {
		Levels [][]string `json:"levels"`
		Tiers  [][]string `json:"tiers"`
	} `json:"layers"`
}

// strips checks the installed strips the way the game will draw them
// (Prompts/39 §6): every listed tile exists, each level's layers together
// keep clear of the enemy colour, the overlays get denser tier by tier,
// tone joins between a level's scenes stay small (reported, not fatal: the
// picker lists them as exceptions) and the backgrounds fit the budget.
func strips(args []string) error {
	fs := flag.NewFlagSet("strips", flag.ExitOnError)
	assets := fs.String("assets", "../tyrian_mobile/assets/skins", "skins directory")
	only := fs.String("skins", "", "comma-separated skins (default: every skin with strips.json)")
	budget := fs.Float64("budget-mb", 110, "budget for all backgrounds/ directories together")
	fs.Parse(args)

	entries, err := os.ReadDir(*assets)
	if err != nil {
		return err
	}
	var skins []string
	for _, e := range entries {
		if e.IsDir() {
			skins = append(skins, e.Name())
		}
	}
	if *only != "" {
		skins = strings.Split(*only, ",")
	}
	sort.Strings(skins)

	var total int64
	var fails []string
	checked := 0
	for _, skin := range skins {
		dir := filepath.Join(*assets, skin, "backgrounds")
		total += dirSize(dir)
		raw, err := os.ReadFile(filepath.Join(dir, "strips.json"))
		if err != nil {
			continue
		}
		checked++
		var sf stripsFile
		if err := json.Unmarshal(raw, &sf); err != nil {
			fails = append(fails, fmt.Sprintf("%s: strips.json: %v", skin, err))
			continue
		}
		f, warn := checkSkin(filepath.Join(*assets, skin), sf)
		for _, w := range warn {
			fmt.Printf("  %s: %s\n", skin, w)
		}
		fails = append(fails, f...)
	}
	mb := float64(total) / (1 << 20)
	fmt.Printf("%d skins with strips, backgrounds %.1f MB of %.0f\n", checked, mb, *budget)
	if mb > *budget {
		fails = append(fails, fmt.Sprintf("backgrounds %.1f MB over the %.0f MB budget", mb, *budget))
	}
	if len(fails) > 0 {
		return fmt.Errorf("%d problems:\n  %s", len(fails), strings.Join(fails, "\n  "))
	}
	return nil
}

func checkSkin(skinDir string, sf stripsFile) (fails, warn []string) {
	skin := filepath.Base(skinDir)
	if sf.Version != 2 || len(sf.Layers) != 4 {
		return []string{skin + ": want version 2 with 4 layers"}, nil
	}
	enemy, err := bgcheck.EnemyOf(skinDir)
	if err != nil {
		return []string{skin + ": " + err.Error()}, nil
	}
	tiles := map[string]bgcheck.Tile{}
	tile := func(name string) (bgcheck.Tile, bool) {
		if t, ok := tiles[name]; ok {
			return t, true
		}
		img, err := bgcheck.Load(filepath.Join(skinDir, "backgrounds", name))
		if err != nil {
			fails = append(fails, fmt.Sprintf("%s: %s: %v", skin, name, err))
			return bgcheck.Tile{}, false
		}
		t := bgcheck.Reduce(img)
		tiles[name] = t
		return t, true
	}
	for l := 0; l < 2; l++ {
		if len(sf.Layers[l].Levels) != bgcheck.Levels {
			fails = append(fails, fmt.Sprintf("%s: layer %d has %d levels", skin, l, len(sf.Layers[l].Levels)))
			return
		}
	}
	for l := 2; l < 4; l++ {
		if len(sf.Layers[l].Tiers) != bgcheck.Tiers {
			fails = append(fails, fmt.Sprintf("%s: layer %d has %d tiers", skin, l, len(sf.Layers[l].Tiers)))
			return
		}
	}
	for z := 0; z < bgcheck.Levels; z++ {
		g := bgcheck.TierOf(z + 1)
		var ls []bgcheck.Tile
		for _, names := range [][]string{
			sf.Layers[0].Levels[z], sf.Layers[1].Levels[z],
			sf.Layers[2].Tiers[g], sf.Layers[3].Tiers[g],
		} {
			if len(names) == 0 {
				fails = append(fails, fmt.Sprintf("%s: level %d has an empty layer", skin, z+1))
				continue
			}
			if t, ok := tile(names[0]); ok {
				ls = append(ls, t)
			}
		}
		c := bgcheck.Composite(ls).Clash(enemy)
		switch {
		case c > clashLimit(enemy):
			fails = append(fails, fmt.Sprintf("%s: level %d clashes with the enemies on %.0f %%", skin, z+1, c*100))
		case c > bgcheck.ClashMax:
			warn = append(warn, fmt.Sprintf("level %d clash %.0f %% (dark enemies, limit %.0f %%)", z+1, c*100, clashLimit(enemy)*100))
		}
		scenes := sf.Layers[0].Levels[z]
		for i := 0; i+1 < len(scenes); i++ {
			a, okA := tile(scenes[i])
			b, okB := tile(scenes[i+1])
			if okA && okB {
				if j := bgcheck.JoinGap(a, b); j > bgcheck.JoinMax {
					warn = append(warn, fmt.Sprintf("level %d join %s→%s %.0f", z+1, scenes[i], scenes[i+1], j))
				}
			}
		}
	}
	// Density: the mean overlay cover of a tier never drops below the last.
	prev := -1.0
	for g := 0; g < bgcheck.Tiers; g++ {
		sum, n := 0.0, 0
		for l := 2; l < 4; l++ {
			for _, name := range sf.Layers[l].Tiers[g] {
				if t, ok := tile(name); ok {
					sum += t.Coverage()
					n++
				}
			}
		}
		if n == 0 {
			continue
		}
		c := sum / float64(n)
		if c+0.01 < prev {
			fails = append(fails, fmt.Sprintf("%s: tier %d is sparser (%.0f %%) than tier %d (%.0f %%)", skin, g+1, c*100, g, prev*100))
		}
		prev = c
	}
	return fails, warn
}

// clashLimit is ClashMax, or 25 % for a skin whose enemies are dark: only
// a black screen would part them from the ground by brightness, and colour
// (pick's Enrich) cannot reach the darkest pixels.
func clashLimit(e bgcheck.Enemy) float64 {
	if e.Lab[0] < 40 {
		return 0.25
	}
	return bgcheck.ClashMax
}

func dirSize(dir string) int64 {
	var n int64
	filepath.Walk(dir, func(_ string, info os.FileInfo, err error) error {
		if err == nil && !info.IsDir() {
			n += info.Size()
		}
		return nil
	})
	return n
}
