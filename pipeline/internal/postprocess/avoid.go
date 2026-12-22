package postprocess

import (
	"image"
	"math"
	"sort"
)

// AvoidHue pushes colours away from hue (degrees): every hue within 2·width
// of it is squeezed into the band between width and 2·width, so nothing in
// the image keeps the enemies' hue and the mapping stays continuous. Grey
// pixels barely move, since their hue carries little colour. Prompts/39 §3.4:
// the background must not share the enemies' colour.
func AvoidHue(src image.Image, hue, width float64) *image.NRGBA {
	img := toNRGBA(src)
	for i := 0; i < len(img.Pix); i += 4 {
		p := img.Pix[i : i+4]
		h, s, v := rgbToHsv(float64(p[0]), float64(p[1]), float64(p[2]))
		if s < 0.05 {
			continue
		}
		d := math.Mod(h-hue+540, 360) - 180
		if math.Abs(d) >= 2*width {
			continue
		}
		sign := 1.0
		if d < 0 {
			sign = -1
		}
		h = math.Mod(hue+sign*(width+math.Abs(d)/2)+360, 360)
		r, g, b := hsvToRgb(h, s, v)
		p[0], p[1], p[2] = clamp8(r), clamp8(g), clamp8(b)
	}
	return img
}

// CapBrightness scales an overlay's colour so that its 95th percentile
// brightness among drawn pixels is at most limit (0..255). Overlays sit
// behind the ships; a glowing rock as bright as an enemy competes with it.
func CapBrightness(src image.Image, limit float64) *image.NRGBA {
	img := toNRGBA(src)
	var lum []float64
	for i := 0; i < len(img.Pix); i += 4 {
		if img.Pix[i+3] > 64 {
			p := img.Pix[i : i+3]
			lum = append(lum, math.Max(float64(p[0]), math.Max(float64(p[1]), float64(p[2]))))
		}
	}
	if len(lum) == 0 {
		return img
	}
	sort.Float64s(lum)
	top := lum[len(lum)*95/100]
	k := 1.0
	if top > limit {
		k = limit / top
	}
	// The few pixels still brighter than the limit are thin glowing lines
	// (lightning, streaks) that read as shots in flight: a soft knee keeps
	// their shape but only a quarter of their glow above the limit.
	for i := 0; i < len(img.Pix); i += 4 {
		p := img.Pix[i : i+3]
		mx := math.Max(float64(p[0]), math.Max(float64(p[1]), float64(p[2]))) * k
		f := k
		if mx > limit {
			f = k * (limit + (mx-limit)*0.25) / mx
		}
		for c := 0; c < 3; c++ {
			p[c] = clamp8(float64(p[c]) * f)
		}
	}
	return img
}

func rgbToHsv(r, g, b float64) (h, s, v float64) {
	r, g, b = r/255, g/255, b/255
	mx := math.Max(r, math.Max(g, b))
	mn := math.Min(r, math.Min(g, b))
	v = mx
	d := mx - mn
	if mx > 0 {
		s = d / mx
	}
	if d == 0 {
		return 0, s, v
	}
	switch mx {
	case r:
		h = math.Mod((g-b)/d, 6)
	case g:
		h = (b-r)/d + 2
	default:
		h = (r-g)/d + 4
	}
	h *= 60
	if h < 0 {
		h += 360
	}
	return h, s, v
}

func hsvToRgb(h, s, v float64) (r, g, b float64) {
	c := v * s
	x := c * (1 - math.Abs(math.Mod(h/60, 2)-1))
	m := v - c
	switch {
	case h < 60:
		r, g, b = c, x, 0
	case h < 120:
		r, g, b = x, c, 0
	case h < 180:
		r, g, b = 0, c, x
	case h < 240:
		r, g, b = 0, x, c
	case h < 300:
		r, g, b = x, 0, c
	default:
		r, g, b = c, 0, x
	}
	return (r + m) * 255, (g + m) * 255, (b + m) * 255
}

// Enrich gives a background colour where its enemies are dark and grey or
// dark and red: at the same brightness a dark sprite still stands out from a
// saturated ground. Saturation is multiplied by f and lifted to at least
// minSat; pixels too grey to have a hue of their own take hue.
func Enrich(src image.Image, f, minSat, hue float64) *image.NRGBA {
	img := toNRGBA(src)
	for i := 0; i < len(img.Pix); i += 4 {
		p := img.Pix[i : i+3]
		h, s, v := rgbToHsv(float64(p[0]), float64(p[1]), float64(p[2]))
		if s < 0.08 {
			h = hue
		}
		s = math.Min(1, math.Max(s*f, minSat))
		r, g, b := hsvToRgb(h, s, v)
		p[0], p[1], p[2] = clamp8(r), clamp8(g), clamp8(b)
	}
	return img
}
