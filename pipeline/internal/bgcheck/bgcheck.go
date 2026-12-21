// Package bgcheck measures parallax background tiles against the rules of
// Prompts/39: no visible seam, no horizon, no wide vertical stripe, the
// coverage its density tier asks for, and as little of the enemies' colour as
// possible. The game draws every layer at 60 % over black (parallax_bg.dart),
// so every colour judgement here is made on the colour the player sees.
package bgcheck

import (
	"image"
	"image/color"
	"math"
	"os"
	"path/filepath"
	"sort"

	_ "image/jpeg"
	_ "image/png"

	_ "golang.org/x/image/webp"
)

// Dim is the alpha every layer is drawn with in the game (0x99).
const Dim = 0x99 / 255.0

// Limits from Prompts/39 §3.4 and §3.5.
const (
	SeamMax      = 12.0 // RGB distance between the top and bottom bands
	ClashMax     = 0.15 // share of the drawn background near the enemy colour
	ClashDE      = 25.0 // what "near" means, CIE76
	HorizonMax   = 16.0 // L* step between the upper and lower part of a tile
	StripeMax    = 14.0 // L* departure of a column band from the tile's median
	JoinMax      = 12.0 // tone gap where two tiles of one strip meet
	coverAlpha   = 0.25 // alpha that counts as covered
	analyseW     = 128
	analyseH     = 256
	stripeWindow = 0.08 // column band width, share of the tile width
	horizonBand  = 0.12 // row band height on each side of a candidate horizon
)

// Lab is a CIE L*a*b* colour (D65).
type Lab [3]float64

// ToLab converts 8-bit sRGB to Lab.
func ToLab(r, g, b float64) Lab {
	lin := func(c float64) float64 {
		c /= 255
		if c > 0.04045 {
			return math.Pow((c+0.055)/1.055, 2.4)
		}
		return c / 12.92
	}
	R, G, B := lin(r), lin(g), lin(b)
	x := (0.4124*R + 0.3576*G + 0.1805*B) / 0.95047
	y := 0.2126*R + 0.7152*G + 0.0722*B
	z := (0.0193*R + 0.1192*G + 0.9505*B) / 1.08883
	f := func(t float64) float64 {
		if t > 0.008856 {
			return math.Cbrt(t)
		}
		return 7.787*t + 16.0/116
	}
	fx, fy, fz := f(x), f(y), f(z)
	return Lab{116*fy - 16, 500 * (fx - fy), 200 * (fy - fz)}
}

// DE is the CIE76 distance.
func (a Lab) DE(b Lab) float64 {
	return math.Sqrt(sq(a[0]-b[0]) + sq(a[1]-b[1]) + sq(a[2]-b[2]))
}

func sq(v float64) float64 { return v * v }

// Enemy is the colour signature of a skin's enemies and their shots.
type Enemy struct {
	Lab  Lab
	Hue  float64 // degrees, of the mean of the saturated half
	Sat  float64 // 0..1
	RGB  [3]float64
	Seen int // pixels sampled
}

// EnemyOf reads sprites/falcon*.png and sprites/bubble.png (the enemy shot)
// of one skin and returns the median Lab of their more saturated half.
func EnemyOf(skinDir string) (Enemy, error) {
	files, _ := filepath.Glob(filepath.Join(skinDir, "sprites", "falcon*.png"))
	files = append(files, filepath.Join(skinDir, "sprites", "bubble.png"))
	type px struct {
		lab Lab
		rgb [3]float64
		sat float64
	}
	var all []px
	for _, f := range files {
		img, err := Load(f)
		if err != nil {
			continue
		}
		b := img.Bounds()
		for y := b.Min.Y; y < b.Max.Y; y++ {
			for x := b.Min.X; x < b.Max.X; x++ {
				c := color.NRGBAModel.Convert(img.At(x, y)).(color.NRGBA)
				if c.A < 128 {
					continue
				}
				r, g, bl := float64(c.R), float64(c.G), float64(c.B)
				mx := math.Max(r, math.Max(g, bl))
				mn := math.Min(r, math.Min(g, bl))
				all = append(all, px{ToLab(r, g, bl), [3]float64{r, g, bl}, (mx - mn) / 255})
			}
		}
	}
	if len(all) == 0 {
		return Enemy{}, os.ErrNotExist
	}
	sort.Slice(all, func(i, j int) bool { return all[i].sat > all[j].sat })
	half := all[:(len(all)+1)/2]
	var ls [3][]float64
	var m [3]float64
	for _, p := range half {
		for k := 0; k < 3; k++ {
			ls[k] = append(ls[k], p.lab[k])
			m[k] += p.rgb[k]
		}
	}
	for k := range m {
		m[k] /= float64(len(half))
	}
	h, s, _ := hsv(m[0], m[1], m[2])
	return Enemy{Lab{median(ls[0]), median(ls[1]), median(ls[2])}, h, s, m, len(half)}, nil
}

func median(v []float64) float64 {
	if len(v) == 0 {
		return 0
	}
	s := append([]float64(nil), v...)
	sort.Float64s(s)
	return s[len(s)/2]
}

func hsv(r, g, b float64) (h, s, v float64) {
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

// Warm reports whether the enemies sit within 40° of red or orange, the
// colours the stock danger ramp escalates into.
func (e Enemy) Warm() bool {
	return e.Sat >= 0.25 && (e.Hue >= 320 || e.Hue <= 50)
}

// Load decodes a PNG, JPEG or WebP.
func Load(path string) (image.Image, error) {
	f, err := os.Open(path)
	if err != nil {
		return nil, err
	}
	defer f.Close()
	img, _, err := image.Decode(f)
	return img, err
}

// Tile is one baked layer tile reduced for analysis: the colour the player
// sees (already dimmed to 60 % over black) and the alpha it is drawn with.
type Tile struct {
	W, H  int
	Seen  [][3]float64 // row-major, 0..255
	Alpha []float64    // 0..1, before the 60 % dim
	Lum   []float64    // L* of Seen
}

// Reduce samples a baked tile (any size) down to the analysis grid.
func Reduce(img image.Image) Tile {
	b := img.Bounds()
	t := Tile{W: analyseW, H: analyseH}
	n := analyseW * analyseH
	t.Seen = make([][3]float64, n)
	t.Alpha = make([]float64, n)
	t.Lum = make([]float64, n)
	sx := float64(b.Dx()) / analyseW
	sy := float64(b.Dy()) / analyseH
	for y := 0; y < analyseH; y++ {
		for x := 0; x < analyseW; x++ {
			// Box-average the source cell.
			x0, x1 := b.Min.X+int(float64(x)*sx), b.Min.X+int(float64(x+1)*sx)
			y0, y1 := b.Min.Y+int(float64(y)*sy), b.Min.Y+int(float64(y+1)*sy)
			if x1 <= x0 {
				x1 = x0 + 1
			}
			if y1 <= y0 {
				y1 = y0 + 1
			}
			var r, g, bl, a, k float64
			for yy := y0; yy < y1; yy++ {
				for xx := x0; xx < x1; xx++ {
					c := color.NRGBAModel.Convert(img.At(xx, yy)).(color.NRGBA)
					al := float64(c.A) / 255
					r += float64(c.R) * al
					g += float64(c.G) * al
					bl += float64(c.B) * al
					a += al
					k++
				}
			}
			i := y*analyseW + x
			t.Alpha[i] = a / k
			// Premultiplied colour over black, then the game's 60 % dim.
			t.Seen[i] = [3]float64{r / k * Dim, g / k * Dim, bl / k * Dim}
			t.Lum[i] = ToLab(t.Seen[i][0], t.Seen[i][1], t.Seen[i][2])[0]
		}
	}
	return t
}

// Coverage is the share of the tile drawn with alpha above 0.25.
func (t Tile) Coverage() float64 {
	n := 0
	for _, a := range t.Alpha {
		if a > coverAlpha {
			n++
		}
	}
	return float64(n) / float64(len(t.Alpha))
}

// Clash is the share of the tile's drawn pixels within ClashDE of the enemy
// colour. Overlays count only what they draw.
func (t Tile) Clash(e Enemy) float64 {
	n, hit := 0, 0
	for i, a := range t.Alpha {
		if a <= coverAlpha {
			continue
		}
		n++
		if ToLab(t.Seen[i][0], t.Seen[i][1], t.Seen[i][2]).DE(e.Lab) < ClashDE {
			hit++
		}
	}
	if n == 0 {
		return 0
	}
	return float64(hit) / float64(n)
}

// MedianL is the median L* of the drawn pixels.
func (t Tile) MedianL() float64 {
	var v []float64
	for i, a := range t.Alpha {
		if a > coverAlpha {
			v = append(v, t.Lum[i])
		}
	}
	return median(v)
}

func (t Tile) bandMean(y0, y1 int) [3]float64 {
	var m [3]float64
	var w float64
	for y := y0; y < y1; y++ {
		for x := 0; x < t.W; x++ {
			i := y*t.W + x
			a := t.Alpha[i]
			for k := 0; k < 3; k++ {
				m[k] += t.Seen[i][k] * a
			}
			w += a
		}
	}
	if w == 0 {
		return m
	}
	for k := range m {
		m[k] /= w
	}
	return m
}

func dist(a, b [3]float64) float64 {
	return math.Sqrt(sq(a[0]-b[0]) + sq(a[1]-b[1]) + sq(a[2]-b[2]))
}

// Seam is the tone gap between the tile's own top and bottom bands, measured
// on the undimmed colour like postprocess.EdgeToneGap.
func (t Tile) Seam() float64 {
	band := t.H / 32
	return dist(t.bandMean(0, band), t.bandMean(t.H-band, t.H)) / Dim
}

// JoinGap is the tone step where tile a's bottom meets tile b's top.
func JoinGap(a, b Tile) float64 {
	band := a.H / 32
	return dist(a.bandMean(a.H-band, a.H), b.bandMean(0, band)) / Dim
}

// Horizon is the largest L* step between the band above and the band below
// any row: a horizon, a planet's limb or a shoreline across the tile.
func (t Tile) Horizon() float64 {
	rows := make([]float64, t.H)
	for y := 0; y < t.H; y++ {
		var s float64
		for x := 0; x < t.W; x++ {
			s += t.Lum[y*t.W+x]
		}
		rows[y] = s / float64(t.W)
	}
	h := int(float64(t.H) * horizonBand)
	best := 0.0
	for y := h; y < t.H-h; y++ {
		var up, dn float64
		for k := 1; k <= h; k++ {
			up += rows[y-k]
			dn += rows[y+k-1]
		}
		if d := math.Abs(up-dn) / float64(h); d > best {
			best = d
		}
	}
	return best / Dim
}

// Stripe is the largest departure of a column band from the tile's median
// column: a river, a road or a beam running the whole height, which the
// scroll turns into a static bar.
func (t Tile) Stripe() float64 {
	cols := make([]float64, t.W)
	for x := 0; x < t.W; x++ {
		var s float64
		for y := 0; y < t.H; y++ {
			s += t.Lum[y*t.W+x]
		}
		cols[x] = s / float64(t.H)
	}
	med := median(cols)
	w := int(float64(t.W) * stripeWindow)
	best := 0.0
	for x := 0; x+w <= t.W; x++ {
		var s float64
		for k := 0; k < w; k++ {
			s += cols[x+k]
		}
		if d := math.Abs(s/float64(w) - med); d > best {
			best = d
		}
	}
	return best / Dim
}

// Edges is the mean absolute L* step between neighbours, a cheap measure of
// how busy a base plate is.
func (t Tile) Edges() float64 {
	var s float64
	n := 0
	for y := 0; y < t.H-1; y++ {
		for x := 0; x < t.W-1; x++ {
			i := y*t.W + x
			s += math.Abs(t.Lum[i]-t.Lum[i+1]) + math.Abs(t.Lum[i]-t.Lum[i+t.W])
			n++
		}
	}
	return s / float64(n) / Dim
}

// Composite draws the four layers the way parallax_bg.dart does — each at
// 60 % over what is already there, starting from black — and returns the
// result as a flat tile.
func Composite(layers []Tile) Tile {
	out := Tile{W: analyseW, H: analyseH}
	n := analyseW * analyseH
	out.Seen = make([][3]float64, n)
	out.Alpha = make([]float64, n)
	out.Lum = make([]float64, n)
	for i := 0; i < n; i++ {
		var c [3]float64
		for _, l := range layers {
			a := l.Alpha[i] * Dim
			for k := 0; k < 3; k++ {
				// Seen is premultiplied and dimmed; undo the dim to blend.
				src := 0.0
				if l.Alpha[i] > 0 {
					src = l.Seen[i][k] / Dim / l.Alpha[i]
				}
				c[k] = c[k]*(1-a) + src*a
			}
		}
		out.Seen[i] = c
		out.Alpha[i] = 1
		out.Lum[i] = ToLab(c[0], c[1], c[2])[0]
	}
	return out
}

// CentreRatio is how dense the middle third of a tile is next to its outer
// thirds (coverage over coverage). Below 1 the middle is the sparser part.
func (t Tile) CentreRatio() float64 {
	var mid, out, nm, no float64
	for y := 0; y < t.H; y++ {
		for x := 0; x < t.W; x++ {
			c := 0.0
			if t.Alpha[y*t.W+x] > coverAlpha {
				c = 1
			}
			if x >= t.W/3 && x < 2*t.W/3 {
				mid += c
				nm++
			} else {
				out += c
				no++
			}
		}
	}
	if out == 0 {
		return 0
	}
	return (mid / nm) / (out / no)
}
