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
	plan := flag.String("plan", "", "JSON plan of picks to bake (required)")
	assets := flag.String("assets", "../tyrian_mobile/assets/skins", "path to the game's skins directory")
	flag.Parse()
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
