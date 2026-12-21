package postprocess

import (
	"image"
	"math"
)

// ThinCentre fades an overlay's alpha down the middle of the tile, where the
// ship flies and the enemies come at it: at the centre line alpha is kept at
// (1-strength), easing back to full by a third of the width either side.
// The owner's rule (Prompts/39): the middle of the field is always sparser
// than its edges.
func ThinCentre(src image.Image, strength float64) *image.NRGBA {
	img := toNRGBA(src)
	w, h := img.Rect.Dx(), img.Rect.Dy()
	if w == 0 {
		return img
	}
	k := make([]float64, w)
	for x := range k {
		d := math.Abs((float64(x)+0.5)/float64(w)-0.5) / (1.0 / 3) // 0 at centre, 1 a third out
		if d > 1 {
			d = 1
		}
		e := 0.5 - 0.5*math.Cos(math.Pi*d) // smooth 0..1
		k[x] = 1 - strength*(1-e)
	}
	for y := 0; y < h; y++ {
		row := img.Pix[y*img.Stride:]
		for x := 0; x < w; x++ {
			row[x*4+3] = clamp8(float64(row[x*4+3]) * k[x])
		}
	}
	return img
}

// CalmCentre softens the detail of an opaque base plate down the middle:
// there it is blended with a heavily blurred copy of itself (up to strength
// at the centre line, nothing a third of the width out), so the sky behind
// the ship is quieter than at the edges while the tone stays the same.
func CalmCentre(src image.Image, strength float64) *image.NRGBA {
	img := toNRGBA(src)
	w, h := img.Rect.Dx(), img.Rect.Dy()
	if w < 8 || h < 8 {
		return img
	}
	blur := toNRGBA(ResizeExact(ResizeExact(img, w/16, h/16), w, h))
	for x := 0; x < w; x++ {
		d := math.Abs((float64(x)+0.5)/float64(w)-0.5) / (1.0 / 3)
		if d >= 1 {
			continue
		}
		k := strength * (0.5 + 0.5*math.Cos(math.Pi*d))
		for y := 0; y < h; y++ {
			i := y*img.Stride + x*4
			for c := 0; c < 3; c++ {
				img.Pix[i+c] = clamp8(float64(img.Pix[i+c])*(1-k) + float64(blur.Pix[i+c])*k)
			}
		}
	}
	return img
}
