package generator

import (
	"fmt"

	"tyrian-pipeline/internal/skin"
)

// AssetSpec describes a single image asset to generate.
type AssetSpec struct {
	Name        string
	AssetType   string // ship, explosion, bullet, background, hud_icon, preview, enemy, structure
	OutputDir   string // relative subdirectory (sprites/, backgrounds/, ui/)
	AspectRatio string // "1:1" or "1:2"
	Resolution  string // "1k" or "2k"
	ExtraVars   map[string]string
	PromptKind  string // template to render when it differs from AssetType
}

// Prompt names the prompt template for the spec: its AssetType unless the
// spec needs its own wording while keeping that type's postprocess.
func (a AssetSpec) Prompt() string {
	if a.PromptKind != "" {
		return a.PromptKind
	}
	return a.AssetType
}

// hullSpecs are the four player hulls besides falcon (falcon is ship_frames).
// Each directive sets the archetype and proportions; the skin supplies style
// and palette, so the four read as one fleet with the falcon. Pipeline name
// hull_<id> postprocesses to vessel_<id>_0..N like ship_frames does to vessel_N.
var hullSpecs = []struct{ id, directive string }{
	{"dart", "Hull archetype: INTERCEPTOR — slim, long, needle-like fuselage, swept-back narrow wings, two oversized engines at the rear, almost no armor plating, built for speed. Overall proportions taller than wide (about 5:4)."},
	{"bastion", "Hull archetype: BULWARK — squat, wide, heavily armored hull with layered plating, short stubby wings, a thick frontal shield prow, four small engines. Overall proportions wider than tall (about 3:2). Looks like it can take a hit."},
	{"dynamo", "Hull archetype: REACTOR SHIP — mid-size hull dominated by a large glowing power core in the centre, visible energy conduits running from the core to the wingtips and nose, radiator fins along the sides, one big engine. Roughly square."},
	{"colossus", "Hull archetype: DREADNOUGHT — massive, broad, multi-tiered hull, two heavy outer pylons with hardpoints, central superstructure, six engines across the rear, flat empty mounting pads on the nose and both wings where weapon pods will be attached. Widest of all, about 3:2, filling the frame."},
}

// podSpecs are the weapon pods drawn on a hull for each equipped gun family
// (front on the nose, side on the left wing, mirrored on the right), plus the
// SATELLITE drone. Each pod shares its family's colour with bulletSpecs so a
// pod and its shot belong together.
var podSpecs = []struct{ name, directive string }{
	{"pod_front_bubble", "Bubble emitter seen from above: a round glass dome over a glowing blue orb, one short wide nozzle at the top, soft blue energy color"},
	{"pod_front_vulcan", "Rotary vulcan seen from above: a tight bundle of parallel barrels running straight up from a rectangular housing, hot orange muzzle tips at the top"},
	{"pod_front_blaster", "Heavy blaster seen from above: one thick straight barrel wrapped in coils, a wide bright purple charge ring near the top muzzle"},
	{"pod_front_laser", "Laser projector seen from above: a long narrow straight housing with focusing rings, cyan crystal emitter at the top tip"},
	{"pod_front_starg", "Star launcher seen from above: a round magazine with yellow star-shaped shells visible through a slot, two parallel rails pointing straight up"},
	{"pod_side_bubble", "Small narrow bubble emitter seen from above: a single glass bead at the top of a slim capsule, blue glow"},
	{"pod_side_vulcan", "Small narrow twin autocannon seen from above: two thin parallel barrels pointing straight up from a slim capsule, orange tracer glow at the muzzles"},
	{"pod_side_blaster", "Small narrow blaster seen from above: one short coiled barrel pointing straight up from a slim capsule, purple charge ring"},
	{"pod_side_laser", "Small narrow laser seen from above: a thin straight lens tube pointing straight up, cyan emitter tip"},
	{"pod_side_starg", "Small narrow star launcher seen from above: a slim capsule with one yellow star shell visible at the top"},
	{"drone", "Tiny autonomous gun drone seen from above: round body, one small barrel pointing straight up, a glowing eye-sensor, no wings"},
}

// creatureSpecs are the boss candidates: biomechanical fantasy beasts instead
// of capital ships, drawn in each skin's own style. Every body is bilaterally
// symmetric with large eyes (the blink and twitch frames are edited from the
// picked art). The core carries separate boss_part modules, so each beast
// keeps broad flanks, a back and a tail where those can bolt on.
var creatureSpecs = []struct{ id, directive string }{
	{"dragon", "A great winged dragon: horned armored head at the top, two huge membrane wings spread wide to the left and right, a scaled back with a ridge of spines, and a long barbed tail at the bottom"},
	{"hydra", "A hydra: five long serpent necks fanning out upward from one broad armored torso, each neck ending in a fanged head with its own glowing eyes, the torso wide at the bottom with a short tail"},
	{"wyvern", "A wyvern: a lean horned head at the top, bat-like wings with bony fingers spread wide, two clawed legs tucked under the body, a long whip tail with a barbed tip at the bottom"},
	{"chimera", "A winged chimera: a lion head with a mane of plates at the top flanked by a ram head and a snake head, feathered wings spread wide, a scorpion tail curling at the bottom"},
	{"kraken", "A flying kraken: a huge domed head with one giant central eye at the top, eight thick tentacles splayed out around it and below, suckers and spines along each tentacle"},
	{"beholder", "A floating eye tyrant: a huge round fleshy body with one enormous central eye and a wide fanged mouth, ten stalked smaller eyes radiating outward in a ring, short leathery wings"},
}

// modIconSpecs are the hangar icons, one per mod in lib/systems/mods/mod_spec.dart
// (keep the ids in step with kMods). Each directive says what the mod does as a
// single symbol; rarity only decides how ornate the emblem is, because the game
// frames the icon in the rarity colour itself.
var modIconSpecs = []struct{ id, name, rarity, directive string }{
	{"double", "DOUBLE", "common", "two identical bright energy bolts flying side by side, parallel"},
	{"triple", "TRIPLE", "rare", "three energy bolts fanning out from one point"},
	{"hydra", "HYDRA", "mythic", "five energy bolts fanning out from one root like the necks of a hydra"},
	{"salvo", "SALVO", "rare", "a burst of four energy bolts fired one behind another in a line"},
	{"wide", "WIDE", "common", "one energy bolt between two outward-curving arrows, a widening beam"},
	{"crossfire", "CROSSFIRE", "rare", "two energy bolts crossing each other to form an X"},
	{"rearguard", "REARGUARD", "mythic", "an energy bolt pointing backwards over a small shield"},
	{"orbit", "ORBIT", "mythic", "an energy bolt swinging around a small moon on a curved trail"},
	{"rate", "RATE", "common", "a stopwatch with one lightning bolt, meaning faster firing"},
	{"rate_plus", "RATE+", "rare", "a stopwatch with two lightning bolts, meaning much faster firing"},
	{"overdrive", "OVERDRIVE", "mythic", "an overheated gun mechanism glowing white-hot, venting flame"},
	{"heavy", "HEAVY", "common", "one massive heavy cannon shell, thick and weighty"},
	{"heavy_plus", "HEAVY+", "rare", "two massive heavy cannon shells side by side, even bigger"},
	{"crit", "CRIT", "common", "a cut gem with a bright star spark on its tip"},
	{"crit_plus", "CRIT+", "rare", "a gem shattering in a star burst"},
	{"deadeye", "DEADEYE", "mythic", "one glaring eye with a slit pupil, locked forward"},
	{"pierce", "PIERCE", "rare", "an arrow passing through a stack of three plates"},
	{"lance", "LANCE", "mythic", "a long lance piercing a long row of plates"},
	{"homing", "HOMING", "common", "a missile curving along a dotted arc toward a target marker"},
	{"seeker", "SEEKER", "rare", "a missile with a sensor eye, locking onto a target marker"},
	{"swift", "SWIFT", "common", "a winged bolt with speed lines streaming behind it"},
	{"fork", "FORK", "rare", "one energy bolt splitting into two at a fork"},
	{"chain", "CHAIN", "mythic", "lightning leaping between three linked nodes like chain links"},
	{"split", "SPLIT", "rare", "a shell cracking open and bursting into several fragments"},
	{"bounce", "BOUNCE", "rare", "an energy bolt rebounding off a wall along a sharp arc"},
	{"pinball", "PINBALL", "mythic", "a round pinball bumper with ricochet lines flying off it"},
	{"frost", "FROST", "rare", "a crystalline snowflake"},
	{"bigshot", "BIGSHOT", "common", "one huge swollen glowing energy orb"},
	{"furnace", "FURNACE", "rare", "a furnace mouth full of fire and embers, a dangerous bargain"},
	{"coil", "COIL", "common", "a single copper coil like a small tesla coil, with a spark"},
	{"coil_plus", "COIL+", "rare", "two tesla coils with an electric arc between them"},
	{"reactor", "REACTOR", "mythic", "a radiant reactor core inside a heavy cage of bars"},
	{"cell", "CELL", "common", "a battery cell with one charge bar"},
	{"cell_plus", "CELL+", "rare", "a large battery with a full set of charge bars"},
	{"surge", "SURGE", "rare", "a capacitor discharging a crackling lightning arc"},
	{"siphon", "SIPHON", "rare", "a tube drawing a glowing droplet of energy into a vial"},
	{"flux", "FLUX", "mythic", "an endless swirling loop of energy, an infinity vortex"},
	{"plate", "PLATE", "common", "a single riveted armour plate"},
	{"aegis", "AEGIS", "common", "a tall kite shield with a simple emblem"},
	{"regen", "REGEN", "rare", "a cross sprouting new growth, circled by two arrows"},
	{"leech", "LEECH", "rare", "a fanged leech mouth draining a drop"},
	{"magnet", "MAGNET", "common", "a horseshoe magnet pulling in a coin"},
	{"magnet_plus", "MAGNET+", "rare", "a big horseshoe magnet with wide field lines pulling in many coins"},
	{"reflect", "REFLECT", "rare", "a mirror shield deflecting an incoming bolt"},
	{"mirror", "MIRROR", "mythic", "an ornate mirror throwing a bolt back, doubled"},
	{"ghost", "GHOST", "rare", "a translucent ghostly spaceship silhouette, fading out"},
	{"nova", "NOVA", "mythic", "a star going nova, long rays bursting outward"},
	{"afterburn", "AFTERBURN", "common", "an engine nozzle with a long flame trail"},
	{"scavenger", "SCAVENGER", "common", "a grabbing claw holding a piece of scrap"},
	{"bounty", "BOUNTY", "rare", "a heavy bag of credits marked with a star"},
	{"satellite", "SATELLITE", "mythic", "a small orbiting satellite drone with a dish"},
	{"timewarp", "TIMEWARP", "mythic", "an hourglass wrapped in swirling clockwork"},
	{"gambler", "GAMBLER", "mythic", "a pair of dice with a spark between them"},
	{"glass", "GLASS", "rare", "a cannon made of cracked glass, powerful and fragile"},
	{"anchor", "ANCHOR", "rare", "a heavy anchor on a chain, weighing everything down"},
}

// modIconRarity is how ornate each rarity's emblem is drawn.
var modIconRarity = map[string]string{
	"common": "Plain and simple: matte material, one restrained accent, no ornament.",
	"rare":   "Refined: polished material and a bright glowing accent.",
	"mythic": "Legendary: ornate and radiant, elaborate detail and a blazing glow.",
}

var bulletSpecs = []struct{ name, directive string }{
	{"laser", "Laser beam projectile, thin vertical line with intense glow core"},
	{"bubble", "Energy bubble projectile, round glowing orb with translucent shell"},
	{"vulcan", "Rapid-fire vulcan bullet, small dense round pellet with motion trail"},
	{"blaster", "Blaster bolt, elongated energy pulse with bright leading edge"},
	{"starg", "Star-shaped projectile, spinning multi-pointed star with energy glow"},
}

// enemySpecs describe each enemy by silhouette and theme only. Absolute size and
// proportion words (small, narrow, wide, bulky, large, oversized) are deliberately
// avoided: every enemy is normalized to a uniform square reference footprint in
// postprocess, so non-square art would just get letterboxed and render small.
// No plain "falcon" and no "bouncer": HostType maps to falcon1..6 and the
// falconx family, and the boss is always rododendron (Boss.spriteName's
// bouncer fallback is unreachable — pack_atlas.dart now fails the build if a
// skin lacks rododendron). Generating them cost 4 diffusion runs per skin and
// a slice of every atlas for art nothing ever drew.
var enemySpecs = []struct{ name, directive string }{
	{"falcon1", "scout fighter, swept-back wings"},
	{"falcon2", "armored interceptor, reinforced hull plates"},
	{"falcon3", "bomber variant, visible weapon pods"},
	{"falcon4", "stealth fighter, dark angular paneling"},
	{"falcon5", "assault craft, twin engine pods"},
	{"falcon6", "elite fighter, ornate markings, advanced design"},
	{"falconx", "experimental prototype, unusual geometry, glowing accents"},
	{"falconx2", "experimental mark III, tri-wing layout, plasma conduits"},
	{"falconx3", "experimental mark IV, heavily armed, prominent cannons"},
	{"falconxb", "experimental command vessel, ornate heavy detailing"},
	{"falconxt", "experimental turret carrier, rotating weapon platform"},
	// The boss core carries four separate modules (boss_part) at its flanks,
	// bow and stern, so it needs a capital-ship hull with room for them. It
	// renders through the "boss" prompt: under the enemy one, even this
	// directive came back as one more fighter.
	{"rododendron", "boss dreadnought: a broad, heavy capital-ship hull far more massive than any fighter, layered armor plating, an ornate command superstructure at its center, and flat empty armored hardpoints on the left flank, the right flank, the bow and the stern where separate weapon modules bolt on"},
}

// bossPartSpecs are the modules that bolt onto the dreadnought. They get their
// own prompt kind rather than riding the enemy one: that template insists on a
// "single craft" with a nose and a menacing hostile design, which is exactly
// what a part must not be. The first pass through the enemy template produced
// four complete fighters, engine plumes and all.
var bossPartSpecs = []struct{ name, directive string }{
	{"boss_turret", "a round armored gun drum seen from directly above, two short muzzle openings breaking its top rim"},
	{"boss_shield", "a shield emitter: a dish ringed by coils around a glowing projector core"},
	{"boss_thruster", "an engine block: a cluster of exhaust bells behind cooling fins"},
	// Deliberately not the word "cannon": it drags in wheeled field artillery
	// no matter how the template argues. A launch-tube bank is the same thing
	// for the game — the part fires spread volleys — and reads from above.
	{"boss_cannon", "an armored launch-tube bank, a rectangular block of vertical tubes with their open mouths facing the top edge"},
}

var structureSpecs = []struct{ name, directive string }{
	{"asteroid", "large rocky asteroid, cratered surface, irregular shape"},
	{"asteroid1", "medium asteroid fragment, jagged edges, mineral veins"},
	{"asteroid2", "small asteroid chunk, rough texture, tumbling debris"},
	{"asteroid3", "tiny asteroid shard, sharp angular fragment"},
}

// isolatedOnBlack is the composition contract for every chroma-keyed layer.
// Postprocess derives their alpha by keying out whatever sits within a colour
// distance of the corner pixels (postprocess/bgremove.go), so anything the
// model draws dark is deleted, not made translucent.
//
// Both halves are load-bearing, and both were learned the hard way: asking only
// for "isolated on a flat pure black background" got dark full-frame landscapes
// that the key erased outright — one layer came back 100% transparent. The
// elements have to be explicitly luminous, and the scene words have to be
// explicitly banned, or the model reaches for a horizon every time.
//
// The last clause is load-bearing for the same reason the rest is. "Bright" and
// "luminous" with no hue attached mean white to the model: measured on the v3
// batch, layer_2 came back #8D8D8D on the four-shade green handheld and
// #75706C on the neon vector skin. Naming the palette in a later sentence does
// not reach the elements — the constraint has to sit on the elements
// themselves, in the same breath as the word bright.
const isolatedOnBlack = "The elements float in an empty pure black void with " +
	"nothing behind them — no horizon, no ground, no terrain, no landscape, " +
	"no skyline, no planet surface. Every element is bright and clearly " +
	"separated from the black; the background stays pure flat black everywhere. " +
	"Each element glows in one of the colours listed above, at full saturation, " +
	"as if lit from within by that colour"

// backgroundLayers describe the four parallax planes. Layers 1-3 are composited
// over layer_0 with alpha derived by chroma key, hence isolatedOnBlack; layer_0
// is the opaque plate and is free to be a full scene.
//
// perZone layers are generated once per entry in backgroundZones; the rest are
// generated once per skin and reused across every zone. layer_0 and layer_1
// carry the colour, so they are the two worth varying.
var backgroundLayers = []struct {
	name      string
	layerDesc string
	perZone   bool
}{
	{"layer_0", "the sky/void itself — the opaque base plate, fills the entire frame edge to edge with no gaps, furthest away, low detail, soft and unfocused", true},
	{"layer_1", "mid-distance atmosphere — luminous gas clouds and glowing haze, self-lit and much brighter than the void behind them, soft feathered edges fading out to pure black. " + isolatedOnBlack, true},
	{"layer_2", "mid-detail particulate — densely scattered bright motes, dust and glowing specks, each one clearly luminous. " + isolatedOnBlack, false},
	{"layer_3", "foreground pass — larger near objects, brightly lit debris chunks and fragments catching the light, sparse. " + isolatedOnBlack, false},
}

// backgroundZones mirror the seven hand-scripted sectors in
// tyrian_mobile/lib/systems/sector.dart (System Perimeter .. Unknown Space).
// The zone index is the game's currentSectorIndex; sectors past the last zone
// clamp to it and keep escalating through a runtime tint instead. The count
// must stay in sync with BgZones.count in tyrian_mobile/lib/rendering/bg_zones.dart.
//
// zoneDesc is deliberately domain-neutral ("territory", "large body",
// "surface" rather than "space", "planet", "orbit") so one table serves skins
// that are not set in space at all — river_raid's river valley, luftrausers'
// wartime sky. The domain word comes from the skin's SceneNoun instead.
//
// dangerMood is a *shift* of the skin's own BackgroundMood, never a replacement
// palette: that is what lets the danger ramp escalate without erasing the skin's
// identity. It climbs on three axes at once — temperature (indigo -> teal ->
// amber -> orange -> red -> crimson), saturation and density.
var backgroundZones = []struct {
	zoneDesc   string
	dangerMood string
}{
	{
		"the outermost frontier of the territory, far from everything, almost empty — a vast open expanse, a few tiny distant landmarks, nothing threatening in sight",
		"hold the base palette at its coldest and calmest — desaturated, cool, low contrast, large areas of empty darkness, only the faintest cold highlights",
	},
	{
		"further inside the territory, lightly travelled — scattered mining debris and drifting rubble, the first signs the place is used",
		"the base palette barely shifted — still cool, a first faint highlight, density and contrast one notch up",
	},
	{
		"the outer boundary of a huge body — its curved edge entering the frame, a boundary ring or shoreline crossing the scene, a thin haze layer where the open expanse meets the body",
		"cool the base palette toward green-teal, with the first warm accent on the boundary line, moderate contrast, distance softened by haze",
	},
	{
		"a contested patrol corridor above the surface — a defence grid, marker beacons, sweeping searchlight cones from below, geometric perimeter markings on the ground",
		"shift the base palette warmer — alert amber and gold cutting into the cold shadows, hard-edged pools of light, contrast clearly raised",
	},
	{
		"skimming low and fast over the body — the surface fills the frame, defence platforms and the terminator line between lit and unlit ground, upper atmosphere burning past",
		"push the base palette hot — strong orange rim light against deep shadow, high saturation, dramatic directional light, a sense of speed",
	},
	{
		"a heavy industrial region — refinery stacks, molten channels, slag heaps and pipe runs, thick pollution haze, drifting embers and smoke",
		"push the base palette into burning red-orange and toxic yellow-green through black smoke, heavy saturation, harsh contrast, glowing hot spots, dirty and oppressive",
	},
	{
		"unmapped hostile territory — nothing here matches the charts, wrong geometry, torn voids and structures that should not exist, an anomaly bleeding light",
		"push the base palette to its most aggressive — malignant crimson and violet-magenta against near-black, extreme saturation and contrast, colours that read as wrong and hostile, dense, almost no calm space left",
	},
}

// Fillers for the shared layers, which are reused under every zone and so must
// commit to none of them.
//
// sharedDangerMood used to read "the base palette held neutral, mid-tone, no
// strong colour cast". It meant "add no sector-specific cast"; the model read
// it as "be grey", and next to isolatedOnBlack's "bright" that won outright.
// Measured on the v3 batch: layer_2 came back #868686 on the four-shade green
// handheld and #585554 on the neon vector skin, while the same layer on
// space_invaders is #41AA37 and on luftrausers #B88A60 — the older skins
// survived only because their base palette is loud enough to outshout it.
// It now says what it always meant: hold the skin's own palette, refuse the
// zone's. Shipped skins are unaffected — generation skips assets that exist.
const (
	sharedZoneDesc   = "generic mid-territory, no distinctive landmarks — ambient detail that must sit believably over any sector of this setting"
	sharedDangerMood = "stay on the base palette exactly as described above, at mid intensity — take none of the sector-specific colour shifts, but never fall back to grey or white: every element keeps the palette's own hues"
)

// AssetsForSkin returns all asset specs needed for a given skin.
func AssetsForSkin(s skin.SkinDef) []AssetSpec {
	specs := make([]AssetSpec, 0, 48)

	// Ship: ONE craft on a square canvas. The N animation frames are synthesized
	// in postprocess by glow modulation — generating multi-frame strips in one
	// image is unreliable (models can't count cells or keep silhouettes identical).
	specs = append(specs, AssetSpec{
		Name:        "ship_frames",
		AssetType:   "ship",
		OutputDir:   "sprites",
		AspectRatio: "1:1",
		Resolution:  "1k",
	})

	for _, h := range hullSpecs {
		specs = append(specs, AssetSpec{
			Name:        "hull_" + h.id,
			AssetType:   "hull",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"HullDirective": h.directive},
		})
	}
	for _, pd := range podSpecs {
		specs = append(specs, AssetSpec{
			Name:        pd.name,
			AssetType:   "pod",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"PodDirective": pd.directive},
		})
	}

	for _, c := range creatureSpecs {
		specs = append(specs, AssetSpec{
			Name:        "creature_" + c.id,
			AssetType:   "creature",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"CreatureDirective": c.directive},
		})
	}

	for _, m := range modIconSpecs {
		specs = append(specs, AssetSpec{
			Name:        "mod_" + m.id,
			AssetType:   "mod_icon",
			OutputDir:   "ui",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"ModName": m.name, "ModDirective": m.directive, "RarityDirective": modIconRarity[m.rarity], "RackColour": modRackColour[modRack(m.id)]},
		})
	}

	// No explosion sheet: entities/explosion.dart draws them procedurally, so
	// the four 720x720 frames postprocess used to slice out of it were a
	// quarter of every atlas that nothing ever sampled.

	// Projectiles (match game imgNames)
	for _, b := range bulletSpecs {
		specs = append(specs, AssetSpec{
			Name:        b.name,
			AssetType:   "bullet",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"BulletDirective": b.directive},
		})
	}

	// Enemies
	for _, e := range enemySpecs {
		spec := AssetSpec{
			Name:        e.name,
			AssetType:   "enemy",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"EnemyDirective": e.directive},
		}
		if e.name == "rododendron" {
			spec.PromptKind = "boss"
		}
		specs = append(specs, spec)
	}

	// Boss parts
	for _, bp := range bossPartSpecs {
		specs = append(specs, AssetSpec{
			Name:        bp.name,
			AssetType:   "boss_part",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"PartDirective": bp.directive},
		})
	}

	// Structures
	for _, st := range structureSpecs {
		specs = append(specs, AssetSpec{
			Name:        st.name,
			AssetType:   "structure",
			OutputDir:   "sprites",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"StructureDirective": st.directive},
		})
	}

	// Background layers. Per-zone layers get a "_z<N>" suffix on the asset name;
	// that name is what the orchestrator, the manifest and postprocess all key
	// on, so the zone dimension propagates end to end without a new field.
	for _, layer := range backgroundLayers {
		bg := func(name, zoneDesc, dangerMood string) AssetSpec {
			return AssetSpec{
				Name:        name,
				AssetType:   "background",
				OutputDir:   "backgrounds",
				AspectRatio: "1:2",
				Resolution:  "2k",
				ExtraVars: map[string]string{
					"LayerDesc":  layer.layerDesc,
					"ZoneDesc":   zoneDesc,
					"DangerMood": dangerMood,
				},
			}
		}
		if !layer.perZone {
			specs = append(specs, bg(layer.name, sharedZoneDesc, sharedDangerMood))
			continue
		}
		for z, zone := range backgroundZones {
			specs = append(specs, bg(
				fmt.Sprintf("%s_z%d", layer.name, z), zone.zoneDesc, zone.dangerMood))
		}
	}

	// HUD icons
	for _, icon := range []struct{ name, desc string }{
		{"icon_life", "extra life heart or ship silhouette"},
		{"icon_bomb", "bomb or special weapon explosive"},
		{"icon_shield", "shield or protective barrier"},
		{"icon_credit", "coin or credit currency symbol, money bonus"},
		{"icon_gen", "energy generator or power core, lightning bolt or reactor symbol"},
	} {
		specs = append(specs, AssetSpec{
			Name:        icon.name,
			AssetType:   "hud_icon",
			OutputDir:   "ui",
			AspectRatio: "1:1",
			Resolution:  "1k",
			ExtraVars:   map[string]string{"IconType": icon.desc},
		})
	}

	// Preview
	specs = append(specs, AssetSpec{
		Name:        "preview",
		AssetType:   "preview",
		OutputDir:   "ui",
		AspectRatio: "1:1",
		Resolution:  "1k",
	})

	// ComCenter UI assets — skin-themed background and interactive panel sprites
	specs = append(specs, AssetSpec{
		Name:        "comcenter_bg",
		AssetType:   "comcenter_bg",
		OutputDir:   "ui",
		AspectRatio: "1:2",
		Resolution:  "2k",
	})
	for _, uiSpec := range []struct{ name, assetType, aspect string }{
		{"ui_button", "ui_button", "4:1"},
	} {
		specs = append(specs, AssetSpec{
			Name:        uiSpec.name,
			AssetType:   uiSpec.assetType,
			OutputDir:   "ui",
			AspectRatio: uiSpec.aspect,
			Resolution:  "1k",
		})
	}

	// Background set V (Prompts/39), generated with -asset-type bg_v2.
	specs = append(specs, BgV2Specs(s)...)
	specs = append(specs, WeaponIconSpecs()...)

	return specs
}
