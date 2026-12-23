package generator

import (
	"text/template"
)

// Plan 39 §4: icons that read at chip size in the ComCenter.

// modRacks is the rack scope of each mod in lib/systems/mods/mod_spec.dart
// (kMods): guns = front and side, side, gen, hull. Keep in step with kMods.
var modRacks = map[string][]string{
	"guns": {"double", "triple", "hydra", "salvo", "wide", "orbit", "rate", "rate_plus", "overdrive", "heavy", "heavy_plus", "crit", "crit_plus", "deadeye", "pierce", "lance", "homing", "seeker", "swift", "fork", "chain", "split", "bounce", "pinball", "frost", "bigshot", "furnace"},
	"side": {"crossfire", "rearguard"},
	"gen":  {"coil", "coil_plus", "reactor", "cell", "cell_plus", "surge", "siphon", "flux"},
	"hull": {"plate", "aegis", "regen", "leech", "magnet", "magnet_plus", "reflect", "mirror", "ghost", "nova", "afterburn", "scavenger", "bounty", "satellite", "timewarp", "gambler", "glass", "anchor"},
}

// modRackColour is the main colour of a mod icon by rack, so a glance at the
// vault tells weapon mods from generator and hull mods. The card frame keeps
// the rarity colour.
var modRackColour = map[string]string{
	"guns": "hot orange-red",
	"side": "gold",
	"gen":  "electric cyan",
	"hull": "emerald green",
}

func modRack(id string) string {
	for r, ids := range modRacks {
		for _, m := range ids {
			if m == id {
				return r
			}
		}
	}
	return "guns"
}

// weaponIconSpecs are the weapon family icons on the loadout chips: the
// family's shot in flight, in the family colour of lib/ui/comcenter/weapon_look.dart.
// Violet shots are drawn on green, the rest on magenta, so the key never
// eats the icon.
var weaponIconSpecs = []struct{ id, directive, colour, bg string }{
	{"bubble", "a big round energy bubble shot with a glossy translucent shell and a bright core", "bright blue", "pure magenta (#FF00FF)"},
	{"vulcan", "a burst of three heavy tracer rounds flying forward with short flame tails", "hot orange", "pure magenta (#FF00FF)"},
	{"blaster", "a thick plasma bolt shaped like an arrowhead, crackling at the edges", "vivid violet", "pure green (#00FF00)"},
	{"starg", "a spinning star-shaped shot with five sharp points and a motion trail", "golden yellow", "pure magenta (#FF00FF)"},
	{"laser", "a short thick laser lance with a white-hot core and a glowing tip", "bright cyan", "pure magenta (#FF00FF)"},
	{"gen", "a compact power generator: a glowing energy cell with heavy terminals and a lightning spark", "electric white and gold", "pure magenta (#FF00FF)"},
}

// Flux draws what a prompt names, also after "no": the first batch asked for
// "no ring, no circle frame, no badge" and got discs behind a third of the
// icons, and the skin's art directive in front turned some into scenes
// (river_raid maps, thunder_force clouds). So the prompt names only what is
// wanted, and the skin comes in through its style keywords and palette.
const weaponIconPrompt = `A single game ICON of one weapon shot: {{.WeaponDirective}}.
Exactly one object, pointing straight up, centred, filling about 80% of the frame, floating alone in empty space. Drawn as bold flat shapes with a thick dark outline, two or three flat colours, the main colour {{.WeaponColour}}. Chunky enough to read at 24 pixels.
Style: {{.StyleKeywords}}. Color palette: {{.PaletteDescription}}.
Everything behind the object is one flat solid {{.WeaponBg}} color, perfectly even, reaching all four edges and all four corners of the picture.`

func init() {
	compiledTemplates["weapon_icon"] = template.Must(template.New("weapon_icon").Parse(weaponIconPrompt))
}

// WeaponIconSpecs returns the weapon family icon specs of a skin.
func WeaponIconSpecs() []AssetSpec {
	var out []AssetSpec
	for _, w := range weaponIconSpecs {
		out = append(out, AssetSpec{
			Name: "weapon_" + w.id, AssetType: "weapon_icon", OutputDir: "ui", AspectRatio: "1:1", Resolution: "1k",
			ExtraVars: map[string]string{"WeaponDirective": w.directive, "WeaponColour": w.colour, "WeaponBg": w.bg},
		})
	}
	return out
}
