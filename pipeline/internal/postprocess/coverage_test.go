package postprocess

import (
	"image"
	"image/color"
	"testing"
)

func cover(img *image.NRGBA) float64 {
	n, hit := 0, 0
	for i := 3; i < len(img.Pix); i += 4 {
		n++
		if img.Pix[i] > 64 {
			hit++
		}
	}
	return float64(hit) / float64(n)
}

func TestFitCoverageHitsTarget(t *testing.T) {
	img := image.NewNRGBA(image.Rect(0, 0, 100, 100))
	for y := 0; y < 100; y++ {
		for x := 0; x < 100; x++ {
			img.SetNRGBA(x, y, color.NRGBA{200, 100, 50, uint8(255 * float64((x*7+y*13)%100) * float64((x*7+y*13)%100) * float64((x*7+y*13)%100) / 1e6)})
		}
	}
	for _, target := range []float64{0.05, 0.15, 0.4} {
		out, _ := FitCoverage(img, target)
		if c := cover(out); c < target*0.75 || c > target*1.25 {
			t.Errorf("target %.2f: coverage %.3f", target, c)
		}
	}
}
