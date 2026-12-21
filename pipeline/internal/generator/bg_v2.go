package generator

import (
	"fmt"
	"text/template"

	"tyrian-pipeline/internal/bgcheck"
	"tyrian-pipeline/internal/skin"
)

// Background set V (Prompts/39): every layer becomes a strip of tiles instead
// of one mirrored tile. Layer 0 has three scenes per level named after the
// level, layer 1 three hazes per level, layers 2 and 3 a pool per density
// tier. Slot names and coverage targets live in internal/bgcheck so the
// generator, the checker and bakebg cannot drift apart.
//
// Generate with: go run ./cmd/generate -asset-type bg_v2 -comfyui-preset schnell -n 4

// bgScenes are the three layer-0 scenes of each level, after the level names
// in lib/systems/sector.dart. Every one is a straight-down view: a horizon or
// a planet's limb is a seam waiting to happen (sets S1–S3), a single straight
// channel turns into a static bar when it scrolls (river_raid in S3/S4), and
// the model fills an empty field with ships unless told otherwise (S2).
var bgScenes = [bgcheck.Levels][3]string{
	{ // System Perimeter
		"open empty expanse far from everything, almost nothing in it, a faint scatter of the most distant specks",
		"open expanse with one huge soft shape deep in the distance, blurred and quiet",
		"open expanse with the first few marker buoys and a light scatter of tiny debris",
	},
	{ // Inner Zone
		"a belt of tumbling boulders and rubble seen from above, gaps of open dark between them",
		"a worked mining field seen from above: cut blocks, spoil heaps, abandoned machinery",
		"a field of drifting ice shards and frozen fragments seen from above",
	},
	{ // Planet Perimeter
		"a vast ring system seen from above: broad concentric bands of ice and rock",
		"the top of a cloud deck seen from high above, soft billows",
		"a coastline seen from very high above, land and water in large shapes",
	},
	{ // Planet Patrol
		"a defence grid on the ground seen from above: geometric markings, beacons, perimeter lines",
		"a canyon country seen from above: a branching network of deep ravines, never one straight channel",
		"a radar field and a patrol outpost seen from above, dishes and pads",
	},
	{ // Planet Orbit
		"skimming low over the ground seen from above: big landforms rushing past",
		"deep canyons and sharp ridges seen from above, strong shadows",
		"an empty landing field seen from above: landing pads, taxi lines and markings, nothing parked on it",
	},
	{ // Industry Zone
		"a refinery seen from above: pipe runs, tanks and stacks",
		"molten channels and a foundry floor seen from above, glowing seams in dark slag",
		"docks and a freight yard seen from above: containers, cranes, rails",
	},
	{ // Deep Core
		"a rift in reality seen from above, an anomaly bleeding light into the dark",
		"the guts of a core seen from above: veins and tunnels of light in dark rock",
		"impossible geometry seen from above: shapes that should not exist, folded and wrong",
	},
}

// bgDetail is how busy the base plate is at each level.
var bgDetail = [bgcheck.Levels]string{
	"Calm and sparse: large quiet areas with very little detail.",
	"Quiet: a little detail, mostly calm areas.",
	"Moderate detail, calm areas still dominate.",
	"Moderate detail spread across the frame.",
	"Detailed: something of interest in most of the frame.",
	"Busy: dense detail across the whole frame.",
	"Very busy and intricate: detail everywhere, almost no calm space.",
}

// bgHazeForm and bgHazeAmount describe layer 1 per variant and per level.
var bgHazeForm = [3]string{
	"long soft streamers of luminous gas drifting at a slant",
	"billowing clumps of glowing haze with soft round edges",
	"thin luminous veils with a few brighter knots",
}

var bgHazeAmount = [bgcheck.Levels]string{
	"two or three faint thin wisps; about 6% of the frame is covered, the rest stays pure black",
	"a few thin wisps; about 10% of the frame is covered",
	"several soft wisps and one small cloud; about 15% of the frame is covered",
	"a handful of clouds and wisps; about a fifth of the frame is covered",
	"broad drifting bands; about a quarter of the frame is covered",
	"heavy bands and clumps; about a third of the frame is covered",
	"thick swirling masses with gaps of black between them; nearly 40% of the frame is covered",
}

var bgDustForm = [bgcheck.DustPerTier]string{
	"fine round glowing motes",
	"sharp glinting sparks and grit",
	"small crystalline glints and flecks",
}

var bgDustAmount = [bgcheck.Tiers]string{
	"a sparse sprinkle of about 40 tiny motes, evenly spread",
	"about 120 tiny motes, evenly scattered",
	"about 250 motes and specks, some gathered in drifting clusters",
	"about 400 motes, specks and sparks in crowded drifting clusters, still black between them",
}

var bgDebrisForm = [bgcheck.DebrisPerTier]string{
	"broken rock fragments",
	"twisted metal wreckage and torn plates",
	"angular shards of ice and crystal",
	"drifting cables, girders and bolts",
}

var bgDebrisAmount = [bgcheck.Tiers]string{
	"3 to 5 small pieces, widely spaced, each smaller than a twentieth of the frame width",
	"8 to 12 small pieces, each smaller than a fifteenth of the frame width",
	"15 to 25 pieces, small and a few medium, none wider than a tenth of the frame",
	"25 to 40 pieces of mixed sizes, none wider than an eighth of the frame",
}

// coldDangerMood replaces backgroundZones' dangerMood for skins whose enemies
// are red or orange (skin.EnemyColours Warm): the stock ramp heats the sky
// into exactly their colour. This one escalates through cold hues instead.
var coldDangerMood = [bgcheck.Levels]string{
	"hold the base palette at its coldest and calmest — desaturated, cool, low contrast, large areas of empty darkness",
	"the base palette barely shifted — still cool, a first faint teal highlight",
	"cool the base palette toward teal and cyan, moderate contrast",
	"shift toward deep teal and cold blue, contrast clearly raised",
	"push the palette into electric cyan and indigo, high contrast",
	"push into toxic acid green and deep violet, heavy saturation",
	"most aggressive: poisonous green and ultraviolet against near-black, extreme contrast, colours that read as wrong",
}

const bgV2Base = `Seamless tileable {{.SceneNoun}} background for a vertical scrolling shooter, seen straight down from high above: a top-down map view with no horizon, no sky line and no perspective.
This scene: {{.SceneDesc}}. Render it within the setting above.
Colours: {{.PaletteDescription}}. The ground uses the darker and less saturated of these, so that everything flying over it stands out; {{.EnemyColours}} appear nowhere in it, because those are the enemies' colours.
Layer: the opaque base plate, filling the whole frame edge to edge, soft and slightly unfocused. {{.Detail}} The middle third of the width is always the calmest part: the detail sits toward the left and right edges.
Style: {{.StyleKeywords}}.{{if .BgTechnique}}
{{.BgTechnique}}{{end}}
Base palette: {{.BackgroundMood}}. Palette shift: {{.DangerMood}}.
Even lighting across the whole frame: the top edge is exactly as bright as the bottom edge and continues it, so the image tiles top to bottom.
The place is empty and abandoned: only terrain, water, rock, plants, craters and old ruins, nothing that moves or flies, nobody there. No single straight river, road or beam running the full height. No text.
Tall portrait format.`

const bgV2Overlay = `Seamless tileable overlay layer for a vertical scrolling {{.SceneNoun}} shooter, seen straight down.
Layer: {{.Form}}. How much: {{.Amount}}.
Matte, unlit matter only: nothing glows, no lightning, no light streaks. Every element is drawn in the darker, quieter colours of this palette: {{.PaletteDescription}}; {{.EnemyColours}} appear nowhere, because those are the enemies' colours. Dim and soft, never as bright as a spaceship.
` + isolatedOnBlack + `.
Style: {{.StyleKeywords}}. Palette shift: {{.DangerMood}}.
Must tile seamlessly top to bottom: the top edge continues the bottom edge exactly. Keep the middle third of the width nearly empty: the elements gather toward the left and right edges, never in a line down the middle.
No ships, no vehicles, no projectiles, no laser beams, no characters, no UI, no text.
Tall portrait format.`

func init() {
	for name, src := range map[string]string{"bg_v2_base": bgV2Base, "bg_v2_overlay": bgV2Overlay} {
		compiledTemplates[name] = template.Must(template.New(name).Parse(src))
	}
}

func enemyWords(s skin.SkinDef) string {
	if e, ok := skin.EnemyColours[s.ID]; ok {
		return e.Words
	}
	return "the enemies' colours"
}

func dangerFor(s skin.SkinDef, level int) string {
	z := level - 1
	if e, ok := skin.EnemyColours[s.ID]; ok && e.Warm {
		return coldDangerMood[z]
	}
	return backgroundZones[z].dangerMood
}

// BgV2Specs returns the generation specs of background set V for one skin.
func BgV2Specs(s skin.SkinDef) []AssetSpec {
	var out []AssetSpec
	enemy := enemyWords(s)
	for _, sl := range bgcheck.Slots() {
		vars := map[string]string{"EnemyColours": enemy}
		spec := AssetSpec{Name: sl.Name, AssetType: "bg_v2", OutputDir: "backgrounds", AspectRatio: "1:2", Resolution: "1k", ExtraVars: vars}
		switch sl.Layer {
		case 0:
			spec.PromptKind = "bg_v2_base"
			spec.Resolution = "2k"
			vars["SceneDesc"] = bgScenes[sl.Level-1][sl.Index]
			vars["Detail"] = bgDetail[sl.Level-1]
			vars["DangerMood"] = dangerFor(s, sl.Level)
		case 1:
			spec.PromptKind = "bg_v2_overlay"
			vars["Form"] = bgHazeForm[sl.Index]
			vars["Amount"] = bgHazeAmount[sl.Level-1]
			vars["DangerMood"] = dangerFor(s, sl.Level)
		case 2:
			spec.PromptKind = "bg_v2_overlay"
			vars["Form"] = bgDustForm[sl.Index]
			vars["Amount"] = bgDustAmount[sl.Tier]
			vars["DangerMood"] = dangerFor(s, 2*sl.Tier+1)
		case 3:
			spec.PromptKind = "bg_v2_overlay"
			vars["Form"] = bgDebrisForm[sl.Index]
			vars["Amount"] = bgDebrisAmount[sl.Tier]
			vars["DangerMood"] = dangerFor(s, 2*sl.Tier+1)
		default:
			panic(fmt.Sprintf("layer %d", sl.Layer))
		}
		out = append(out, spec)
	}
	return out
}
