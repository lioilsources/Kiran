package postprocess

import "image"

// EdgeTone is the mean colour of a tile's top and bottom bands.
func EdgeTone(img image.Image) (top, bottom [3]float64) {
	b := img.Bounds()
	band := seamBand(b.Dy())
	return bandMean(img, b.Min.Y, b.Min.Y+band), bandMean(img, b.Max.Y-band, b.Max.Y)
}

// MatchEdgeTone shifts a tile's colour so that both its top and bottom bands
// average target, with the shift easing to nothing at mid-height. Scenes of
// one level stacked in a strip then meet at the same tone, so the crossfade
// between them shows no step of brightness (Prompts/39 §3.5 b).
func MatchEdgeTone(src image.Image, target [3]float64) *image.NRGBA {
	img := toNRGBA(src)
	w, h := img.Rect.Dx(), img.Rect.Dy()
	if w == 0 || h < 2 {
		return img
	}
	top, bot := EdgeTone(img)
	mid := float64(h-1) / 2
	for y := 0; y < h; y++ {
		var edge [3]float64
		var k float64
		if float64(y) <= mid {
			edge, k = top, 1-float64(y)/mid
		} else {
			edge, k = bot, (float64(y)-mid)/mid
		}
		k = k * k * (3 - 2*k) // smoothstep
		off := y * img.Stride
		for x := 0; x < w; x++ {
			p := img.Pix[off+x*4 : off+x*4+4]
			for c := 0; c < 3; c++ {
				p[c] = clamp8(float64(p[c]) + k*(target[c]-edge[c]))
			}
		}
	}
	return img
}
