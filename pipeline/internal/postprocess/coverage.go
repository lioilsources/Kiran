package postprocess

import (
	"image"
	"math"
	"sort"
)

// FitCoverage reshapes an overlay's alpha with a power curve so that the
// share of pixels drawn above alpha 0.25 comes out at target (Prompts/39
// §3.3). The model is told how dense a layer should be and gets it roughly
// right; this makes the density rise with the level exactly. The exponent is
// held between 0.3 and 10, so a layer far off its target stays off it and the
// checker still reports it. Colour is untouched.
func FitCoverage(src image.Image, target float64) (*image.NRGBA, float64) {
	img := toNRGBA(src)
	n := len(img.Pix) / 4
	if n == 0 || target <= 0 || target >= 1 {
		return img, 1
	}
	alphas := make([]int, 0, n)
	for i := 3; i < len(img.Pix); i += 4 {
		alphas = append(alphas, int(img.Pix[i]))
	}
	sort.Ints(alphas)
	// The alpha that splits off the densest target share of the pixels.
	q := float64(alphas[int(float64(n)*(1-target))]) / 255
	if q <= 0.001 || q >= 0.999 {
		return img, 1
	}
	p := math.Log(0.25) / math.Log(q)
	p = math.Max(0.3, math.Min(10, p))
	var lut [256]uint8
	for a := range lut {
		lut[a] = uint8(math.Round(255 * math.Pow(float64(a)/255, p)))
	}
	for i := 3; i < len(img.Pix); i += 4 {
		img.Pix[i] = lut[img.Pix[i]]
	}
	return img, p
}
