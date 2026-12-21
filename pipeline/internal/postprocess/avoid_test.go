package postprocess

import (
	"image"
	"image/color"
	"math"
	"testing"
)

func TestAvoidHueMovesEnemyColourAway(t *testing.T) {
	img := image.NewNRGBA(image.Rect(0, 0, 3, 1))
	img.SetNRGBA(0, 0, color.NRGBA{0, 200, 220, 255}) // cyan, the enemy
	img.SetNRGBA(1, 0, color.NRGBA{220, 40, 40, 255}) // red, far away
	img.SetNRGBA(2, 0, color.NRGBA{90, 90, 90, 255})  // grey
	out := AvoidHue(img, 185, 35)
	c := out.NRGBAAt(0, 0)
	h, _, _ := rgbToHsv(float64(c.R), float64(c.G), float64(c.B))
	if d := math.Abs(math.Mod(h-185+540, 360) - 180); d < 34 {
		t.Errorf("cyan only moved to hue %.0f", h)
	}
	if out.NRGBAAt(1, 0) != (color.NRGBA{220, 40, 40, 255}) || out.NRGBAAt(2, 0) != (color.NRGBA{90, 90, 90, 255}) {
		t.Error("colours outside the band changed")
	}
}

func TestCapBrightness(t *testing.T) {
	img := image.NewNRGBA(image.Rect(0, 0, 10, 10))
	for i := 0; i < 100; i++ {
		img.SetNRGBA(i%10, i/10, color.NRGBA{250, 250, 250, 255})
	}
	if got := CapBrightness(img, 150).NRGBAAt(5, 5).R; got > 151 {
		t.Errorf("brightness %d", got)
	}
}
