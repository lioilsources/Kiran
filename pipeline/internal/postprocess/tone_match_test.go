package postprocess

import (
	"image"
	"image/color"
	"math"
	"testing"
)

func TestMatchEdgeToneMeetsTarget(t *testing.T) {
	img := image.NewNRGBA(image.Rect(0, 0, 64, 256))
	for y := 0; y < 256; y++ {
		for x := 0; x < 64; x++ {
			img.Set(x, y, color.NRGBA{uint8(40 + y/4), 60, 90, 255})
		}
	}
	target := [3]float64{80, 70, 60}
	out := MatchEdgeTone(img, target)
	top, bot := EdgeTone(out)
	for c := 0; c < 3; c++ {
		if math.Abs(top[c]-target[c]) > 4 || math.Abs(bot[c]-target[c]) > 4 {
			t.Fatalf("channel %d: top %.1f bottom %.1f, want %.0f", c, top[c], bot[c], target[c])
		}
	}
	// The middle row keeps its colour.
	if got := out.NRGBAAt(10, 128).R; math.Abs(float64(got)-float64(40+128/4)) > 1 {
		t.Fatalf("middle moved to %d", got)
	}
}
