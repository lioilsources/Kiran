// Command bossloop turns a Wan 2.2 idle loop of a boss into the sheet the
// game plays (lib/services/boss_loop.dart): every frame keyed off its flat
// background, scaled to one cell and packed into boss_loop.webp, with
// boss_loop.json beside it.
//
// The render is the boss sprite at 560 px on a 640 px canvas of flat
// magenta (or green, for pink and red art), its first frame pinned to its
// last by WanFirstLastFrameToVideo, so the last frame is dropped and the
// loop closes on the first. The whole canvas is kept: wings beat past the
// sprite's box, and the game draws the cell at pad = 640/560 of the boss.
//
//	go run ./cmd/bossloop -frames out/abadox -key magenta \
//	    -out ../tyrian_mobile/assets/skins/abadox
package main

import (
	"encoding/json"
	"flag"
	"fmt"
	"image"
	"image/color"
	"image/draw"
	"image/png"
	"math"
	"os"
	"os/exec"
	"path/filepath"
	"sort"

	"tyrian-pipeline/internal/postprocess"
)

func main() {
	framesDir := flag.String("frames", "", "directory of the Wan render's PNG frames")
	key := flag.String("key", "magenta", "background the render was made on: magenta or green")
	out := flag.String("out", "", "skin directory to write boss_loop.webp/json into")
	cell := flag.Int("cell", 320, "frame size in the sheet, px")
	cols := flag.Int("cols", 8, "frames per sheet row")
	fps := flag.Float64("fps", 16, "playback rate (Wan renders 16 fps)")
	quality := flag.Int("q", 88, "cwebp quality")
	canvas := flag.Float64("canvas", 640, "render canvas, px")
	sprite := flag.Float64("sprite", 560, "sprite size inside the canvas, px")
	flag.Parse()
	if *framesDir == "" || *out == "" {
		fmt.Fprintln(os.Stderr, "usage: bossloop -frames dir -key magenta|green -out skindir")
		os.Exit(2)
	}

	paths, _ := filepath.Glob(filepath.Join(*framesDir, "*.png"))
	sort.Strings(paths)
	if len(paths) < 3 {
		fail(fmt.Errorf("%s: only %d frames", *framesDir, len(paths)))
	}
	paths = paths[:len(paths)-1] // the last frame is the first again

	n := len(paths)
	rows := (n + *cols - 1) / *cols
	sheet := image.NewNRGBA(image.Rect(0, 0, *cols**cell, rows**cell))
	for i, p := range paths {
		im, err := load(p)
		if err != nil {
			fail(err)
		}
		keyed := keyOut(im, *key)
		small := postprocess.FitInside(keyed, *cell, *cell)
		at := image.Pt((i%*cols)**cell, (i / *cols)**cell)
		off := image.Pt((*cell-small.Bounds().Dx())/2, (*cell-small.Bounds().Dy())/2)
		draw.Draw(sheet, small.Bounds().Add(at.Add(off)), small, small.Bounds().Min, draw.Over)
	}

	tmp := filepath.Join(os.TempDir(), "bossloop.png")
	f, err := os.Create(tmp)
	if err != nil {
		fail(err)
	}
	if err := png.Encode(f, sheet); err != nil {
		fail(err)
	}
	f.Close()
	defer os.Remove(tmp)
	webp := filepath.Join(*out, "boss_loop.webp")
	cmd := exec.Command("cwebp", "-quiet", "-q", fmt.Sprint(*quality), "-alpha_q", "100",
		"-m", "6", "-metadata", "none", tmp, "-o", webp)
	cmd.Stderr = os.Stderr
	if err := cmd.Run(); err != nil {
		fail(fmt.Errorf("cwebp: %w", err))
	}
	meta, _ := json.MarshalIndent(map[string]any{
		"frames": n, "cols": *cols, "cell": *cell, "fps": *fps,
		"pad": math.Round(*canvas / *sprite * 10000) / 10000,
		"source": "Wan 2.2 I2V A14B + lightx2v 4-step LoRA (Apache 2.0)",
	}, "", " ")
	if err := os.WriteFile(filepath.Join(*out, "boss_loop.json"), append(meta, '\n'), 0o644); err != nil {
		fail(err)
	}
	st, _ := os.Stat(webp)
	fmt.Printf("%s: %d frames, %dx%d sheet, %d KB\n", webp, n, sheet.Bounds().Dx(), sheet.Bounds().Dy(), st.Size()/1024)
}

// keyOut removes the flat key colour by chroma, as bossart's keyMagenta
// does: m is how far the pixel leans toward the key over the other
// channels. Opaque at m <= 35, clear at m >= 75, with the spill taken out.
func keyOut(im *image.NRGBA, key string) *image.NRGBA {
	const lo, hi = 35.0, 75.0
	out := image.NewNRGBA(im.Bounds())
	for y := im.Bounds().Min.Y; y < im.Bounds().Max.Y; y++ {
		for x := im.Bounds().Min.X; x < im.Bounds().Max.X; x++ {
			c := im.NRGBAAt(x, y)
			r, g, b := float64(c.R), float64(c.G), float64(c.B)
			var m float64
			if key == "green" {
				m = g - math.Max(r, b)
			} else {
				m = math.Min(r, b) - g
			}
			a := 1 - math.Min(1, math.Max(0, (m-lo)/(hi-lo)))
			if a == 0 {
				continue
			}
			if m > 0 { // despill
				if key == "green" {
					g -= m
				} else {
					r, b = r-m, b-m
				}
			}
			out.SetNRGBA(x, y, color.NRGBA{clamp(r), clamp(g), clamp(b), uint8(a * 255)})
		}
	}
	return out
}

func clamp(v float64) uint8 { return uint8(math.Max(0, math.Min(255, v))) }

func load(path string) (*image.NRGBA, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	im, _, err := image.Decode(f)
	if err != nil {
		return nil, fmt.Errorf("%s: %w", path, err)
	}
	n := image.NewNRGBA(im.Bounds())
	draw.Draw(n, n.Bounds(), im, im.Bounds().Min, draw.Src)
	return n, nil
}

func fail(err error) {
	fmt.Fprintln(os.Stderr, err)
	os.Exit(1)
}
