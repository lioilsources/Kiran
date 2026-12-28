package postprocess

import (
	"image"
	"image/color"
	"testing"
)

func TestThinCentre(t *testing.T) {
	img := image.NewNRGBA(image.Rect(0, 0, 90, 4))
	for y := 0; y < 4; y++ {
		for x := 0; x < 90; x++ {
			img.SetNRGBA(x, y, color.NRGBA{200, 200, 200, 200})
		}
	}
	out := ThinCentre(img, 0.7)
	if a := out.NRGBAAt(45, 1).A; a > 70 {
		t.Errorf("centre alpha %d", a)
	}
	if a := out.NRGBAAt(2, 1).A; a != 200 {
		t.Errorf("edge alpha %d", a)
	}
}
