package bgcheck

import "fmt"

// ColourWords names an enemy colour in words a prompt can carry: the hue's
// common name, the neighbouring hues the model tends to slide into, and the
// lightness.
func ColourWords(e Enemy) string {
	l := e.Lab[0]
	if e.Sat < 0.18 {
		switch {
		case l > 80:
			return "white and pale grey"
		case l > 45:
			return "mid grey and silver"
		default:
			return "dark grey"
		}
	}
	names := []struct {
		to   float64
		name string
	}{
		{15, "red and crimson"},
		{40, "orange and red-orange"},
		{65, "yellow and amber"},
		{90, "yellow-green and lime"},
		{150, "green"},
		{180, "teal and green-cyan"},
		{200, "cyan and aqua"},
		{240, "blue and sky blue"},
		{275, "indigo and blue-violet"},
		{300, "violet and purple"},
		{330, "magenta and pink"},
		{361, "red and crimson"},
	}
	name := names[0].name
	for _, n := range names {
		if e.Hue < n.to {
			name = n.name
			break
		}
	}
	switch {
	case l > 75:
		return "bright pale " + name
	case l < 35:
		return "deep dark " + name
	}
	return "saturated " + name
}

// GoLiteral prints one skin's entry for internal/skin/enemy_colours.go.
func GoLiteral(id string, e Enemy) string {
	return fmt.Sprintf("\t%q: {Hue: %.0f, Sat: %.2f, L: %.0f, Warm: %v, Words: %q},\n",
		id, e.Hue, e.Sat, e.Lab[0], e.Warm(), ColourWords(e))
}
