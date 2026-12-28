package bgcheck

import (
	"image"
	"image/color"
	"testing"
)

func fill(w, h int, f func(x, y int) color.NRGBA) image.Image {
	img := image.NewNRGBA(image.Rect(0, 0, w, h))
	for y := 0; y < h; y++ {
		for x := 0; x < w; x++ {
			img.SetNRGBA(x, y, f(x, y))
		}
	}
	return img
}

func flat(x, y int) color.NRGBA { return color.NRGBA{60, 70, 90, 255} }

func TestFlatTilePasses(t *testing.T) {
	tl := Reduce(fill(256, 512, flat))
	if s := tl.Seam(); s > 1 {
		t.Errorf("seam %.1f", s)
	}
	if h := tl.Horizon(); h > 1 {
		t.Errorf("horizon %.1f", h)
	}
	if s := tl.Stripe(); s > 1 {
		t.Errorf("stripe %.1f", s)
	}
}

func TestHorizonFound(t *testing.T) {
	// Dark sky over bright ground, split at 40 % of the height.
	tl := Reduce(fill(256, 512, func(x, y int) color.NRGBA {
		if y < 205 {
			return color.NRGBA{20, 25, 40, 255}
		}
		return color.NRGBA{170, 160, 120, 255}
	}))
	if h := tl.Horizon(); h < HorizonMax {
		t.Errorf("horizon %.1f not caught", h)
	}
	if s := tl.Seam(); s < SeamMax {
		t.Errorf("seam %.1f not caught", s)
	}
}

func TestStripeFound(t *testing.T) {
	// A bright river running the whole height down the middle.
	tl := Reduce(fill(256, 512, func(x, y int) color.NRGBA {
		if x > 110 && x < 146 {
			return color.NRGBA{120, 180, 230, 255}
		}
		return color.NRGBA{30, 60, 30, 255}
	}))
	if s := tl.Stripe(); s < StripeMax {
		t.Errorf("stripe %.1f not caught", s)
	}
	if h := tl.Horizon(); h > HorizonMax {
		t.Errorf("false horizon %.1f", h)
	}
}

func TestCoverageAndClash(t *testing.T) {
	// A quarter of the tile drawn in pure red, the rest transparent.
	tl := Reduce(fill(256, 512, func(x, y int) color.NRGBA {
		if x < 128 && y < 256 {
			return color.NRGBA{255, 0, 0, 255}
		}
		return color.NRGBA{}
	}))
	if c := tl.Coverage(); c < 0.23 || c > 0.27 {
		t.Errorf("coverage %.2f, want 0.25", c)
	}
	// The game dims red to 60 %; an enemy in that dimmed red clashes.
	red := Enemy{Lab: ToLab(255*Dim, 0, 0)}
	if c := tl.Clash(red); c < 0.9 {
		t.Errorf("clash with red %.2f", c)
	}
	blue := Enemy{Lab: ToLab(0, 80, 255)}
	if c := tl.Clash(blue); c > 0.01 {
		t.Errorf("clash with blue %.2f", c)
	}
}

func TestSlotsAndTiers(t *testing.T) {
	sl := Slots()
	if len(sl) != 70 {
		t.Fatalf("%d slots, want 70", len(sl))
	}
	want := []int{0, 0, 1, 1, 2, 2, 3, 3}
	for l, g := range want {
		if TierOf(l+1) != g {
			t.Errorf("level %d tier %d, want %d", l+1, TierOf(l+1), g)
		}
	}
	for i := 1; i < len(HazeCover); i++ {
		if HazeCover[i] <= HazeCover[i-1] {
			t.Errorf("haze cover does not grow at level %d", i+1)
		}
	}
}

func TestWarm(t *testing.T) {
	if !(Enemy{Hue: 5, Sat: 0.8}).Warm() || (Enemy{Hue: 200, Sat: 0.8}).Warm() || (Enemy{Hue: 5, Sat: 0.1}).Warm() {
		t.Error("Warm misclassifies")
	}
}
