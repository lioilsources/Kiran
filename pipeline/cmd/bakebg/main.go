// Command bakebg writes the per-zone parallax backgrounds a user picked in the
// background picker into the game's skin folders.
//
// The picks come from several generation runs that live in different places
// (the shipped run, the B run, the FLUX/Qwen re-rolls), so the caller resolves
// each pick to a source file and hands bakebg a plan:
//
//	[{"skin": "default", "name": "layer_0_z3", "src": "/path/x.png", "seam": true}, ...]
//
// Each source is baked exactly like postprocess bakes a background (512x1024,
// opaque base plate, luminance-keyed overlays, grey-overlay rescue). "seam"
// adds the repeat guard (seam.go) the picker showed for that set.
//
// Usage:
//
//	go run ./cmd/bakebg -plan plan.json -assets ../tyrian_mobile/assets/skins
package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"image"
	_ "image/jpeg"
	_ "image/png"
	"os"
	"path/filepath"
	"strings"

	"tyrian-pipeline/internal/postprocess"
	"tyrian-pipeline/internal/skin"
)

type item struct {
	Skin string `json:"skin"`
	Name string `json:"name"`
	Src  string `json:"src"`
	Seam bool   `json:"seam"`
}

func main() {
	plan := flag.String("plan", "", "JSON plan of picks to bake (set S, one tile per zone)")
	assets := flag.String("assets", "../tyrian_mobile/assets/skins", "path to the game's skins directory")
	picks := flag.String("strips", "", "set V: install the strips baked by `bgcheck pick -out` from this directory")
	skins := flag.String("skins", "", "set V: comma-separated skins to install")
	budget := flag.Float64("budget-mb", 110, "set V: fail when the installed backgrounds of all skins exceed this")
	dry := flag.Bool("dry-run", false, "set V: report sizes without touching the game")
	flag.Parse()
	if *picks != "" {
		var total int64
		for _, id := range strings.Split(*skins, ",") {
			n, err := installStrips(*picks, *assets, strings.TrimSpace(id), *dry)
			if err != nil {
				fail(err)
			}
			total += n
			fmt.Printf("%-18s %6.1f MB\n", id, float64(n)/1e6)
		}
		// The skins not installed now count with what they have in the game.
		installed := map[string]bool{}
		for _, id := range strings.Split(*skins, ",") {
			installed[strings.TrimSpace(id)] = true
		}
		others, _ := filepath.Glob(filepath.Join(*assets, "*", "backgrounds", "*"))
		for _, f := range others {
			if installed[filepath.Base(filepath.Dir(filepath.Dir(f)))] {
				continue
			}
			if fi, err := os.Stat(f); err == nil {
				total += fi.Size()
			}
		}
		fmt.Printf("all skins          %6.1f MB (budget %.0f MB)\n", float64(total)/1e6, *budget)
		if float64(total)/1e6 > *budget {
			fail(fmt.Errorf("backgrounds are %.1f MB, over the %.0f MB budget", float64(total)/1e6, *budget))
		}
		return
	}
	if *plan == "" {
		flag.Usage()
		os.Exit(2)
	}
	raw, err := os.ReadFile(*plan)
	if err != nil {
		fail(err)
	}
	var items []item
	if err := json.Unmarshal(raw, &items); err != nil {
		fail(err)
	}
	for i, it := range items {
		palette := ""
		if def, ok := skin.GetSkin(it.Skin); ok {
			palette = def.PaletteDescription
		}
		f, err := os.Open(it.Src)
		if err != nil {
			fail(err)
		}
		img, _, err := image.Decode(f)
		f.Close()
		if err != nil {
			fail(fmt.Errorf("%s: %w", it.Src, err))
		}
		out, opaque := postprocess.BakeBackground(img, it.Name, palette, it.Seam)
		dst := filepath.Join(*assets, it.Skin, "backgrounds", it.Name+".webp")
		if err := postprocess.SaveBackgroundWebP(dst, out, opaque); err != nil {
			fail(err)
		}
		fmt.Printf("[%d/%d] %s/%s <- %s\n", i+1, len(items), it.Skin, it.Name, filepath.Base(it.Src))
	}
}

func fail(err error) {
	fmt.Fprintln(os.Stderr, "error:", err)
	os.Exit(1)
}
