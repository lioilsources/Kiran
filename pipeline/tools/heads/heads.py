"""Boss head close-ups: a full-screen backdrop of each skin's boss.

    COMFYUI_API_URL=http://127.0.0.1:18188 \
      python3 heads.py <out-dir> <t2i|i2i> <skin>[,<skin>…] [seeds=1,2,3,4] [denoise=0.55] [shade=1]

t2i  FLUX.1-schnell (Apache 2.0) draws a new close-up in the skin's style.
i2i  the same model redraws the head cut from the boss sprite the game ships
     (assets/skins/<skin>/sprites/rododendron.png), so it stays that creature.

Writes <out-dir>/<skin>/<mode>_<seed>.png, 1344x768.
"""
import io, json, os, re, subprocess, sys, time, urllib.parse
from PIL import Image, ImageDraw, ImageFilter

API = os.environ.get("COMFYUI_API_URL", "")
HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "../../.."))
SKINS = os.path.join(REPO, "tyrian_mobile/assets/skins")
DEFS = open(os.path.join(REPO, "pipeline/internal/skin/definitions.go")).read()
W, H = 1344, 768

SPECIES = {
 'abadox':'dragon','fantasy_zone':'dragon','rtype':'dragon','space_invaders':'dragon',
 'gradius_v':'hydra','lords_of_thunder':'hydra','solar_striker':'hydra','zaxxon':'hydra',
 'ikaruga':'wyvern','nex_machina':'wyvern','tempest':'wyvern',
 'axelay':'chimera','geometry_wars':'chimera','river_raid':'chimera','twinbee':'chimera',
 'asteroids':'kraken','blazing_lazers':'kraken','galaga':'kraken','luftrausers':'kraken',
 'nuclear_throne':'kraken','star_fox':'kraken','thunder_force':'kraken','tyrian_dos':'kraken',
 'default':'beholder'}
HEAD = {
 'dragon': "the horned armored head of a great dragon, fanged jaws slightly open, both burning eyes fixed on the viewer",
 'hydra': "the fanged serpent heads of a hydra on armored necks, crowding toward the viewer, every head with its own glowing eyes",
 'wyvern': "the lean horned head of a wyvern with a bony crest, bat-wing shoulders behind it, eyes fixed on the viewer",
 'chimera': "the lion head of a chimera with a mane of armor plates, a ram horn and a snake head rising behind it, eyes fixed on the viewer",
 'kraken': "the huge domed head of a kraken with one giant central eye staring at the viewer, the thick bases of its tentacles curling at the edges of the frame",
 'beholder': "the enormous central eye of a floating eye tyrant staring at the viewer, armored lids around it, smaller eyes on stalks at the edges of the frame",
}
# Where the head sits in the 1024 sprite: centre x, centre y, width, as fractions.
BOX = {'beholder': (0.50, 0.52, 0.80), 'dragon': (0.50, 0.30, 0.62), 'hydra': (0.50, 0.30, 0.90),
       'wyvern': (0.50, 0.28, 0.62), 'chimera': (0.50, 0.28, 0.70), 'kraken': (0.50, 0.34, 0.74)}
# Skins whose head sits elsewhere than its species' usual place.
SKIN_BOX = {'luftrausers': (0.50, 0.42, 0.80), 'nuclear_throne': (0.50, 0.42, 0.85), 'tyrian_dos': (0.51, 0.47, 0.80),
            'asteroids': (0.50, 0.44, 0.85), 'zaxxon': (0.50, 0.26, 1.00), 'solar_striker': (0.50, 0.27, 1.00),
            'tempest': (0.50, 0.34, 0.60), 'nex_machina': (0.50, 0.36, 0.72)}


def skin_def(sid):
    b = re.search(r'ID:\s+"%s",(.*?)\n\t\},' % re.escape(sid), DEFS, re.S).group(1)
    f = lambda k: re.search(k + r':\s+"(.*?)",\n', b).group(1)
    return f("ArtDirective"), f("StyleKeywords"), f("PaletteDescription")


def prompt_for(sid):
    art, style, palette = skin_def(sid)
    return (f"{art}\n"
            f"A detailed close-up shot of a boss monster's head: {HEAD[SPECIES[sid]]}. "
            "A colossal BIOMECHANICAL FANTASY CREATURE, living flesh and bone fused with machinery: "
            "armor plates grown over muscle, cables for sinew, glowing vents and veins. "
            "The head fills the frame, centered, cropped by the edges of the image, drawn in the setting's own art style. "
            "Low-key dramatic lighting, the eyes glow, rim light on the armor, the rest falls into deep shadow. "
            f"Style: {style}. Color palette: {palette}.\n"
            "Menacing and imposing, sharp readable details. Plain very dark background, no scenery. "
            "No text, no UI, no frame, no border.")


def curl(*args, binary=False):
    out = subprocess.run(["curl", "-s", "-m", "180", *args], capture_output=True, check=True).stdout
    return out if binary else json.loads(out)


def head_plate(sid, shade=False):
    """The sprite's head on a dark plate, 16:9, as the i2i start image."""
    im = Image.open(f"{SKINS}/{sid}/sprites/rododendron.png").convert("RGBA")
    cx, cy, w = SKIN_BOX.get(sid) or BOX[SPECIES[sid]]
    bw = w * im.width; bh = bw * H / W
    box = (cx * im.width - bw / 2, cy * im.height - bh / 2, cx * im.width + bw / 2, cy * im.height + bh / 2)
    head = im.crop(tuple(int(v) for v in box)).resize((W, H), Image.LANCZOS)
    plate = Image.new("RGBA", (W, H), (6, 6, 10, 255))
    plate.alpha_composite(head)
    if not shade:
        return plate.convert("RGB")
    # Low-key: only the middle keeps its light, the rest falls into shadow.
    mask = Image.new("L", (W, H), 0)
    ImageDraw.Draw(mask).ellipse((W * 0.26, H * 0.10, W * 0.74, H * 0.90), fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(120))
    dark = Image.new("RGB", (W, H), (4, 4, 8))
    dim = Image.blend(plate.convert("RGB"), dark, 0.80)
    return Image.composite(plate.convert("RGB"), dim, mask)


def run(graph, save_node):
    r = curl("-H", "Content-Type: application/json", "--data-binary", json.dumps({"prompt": graph}), API + "/prompt")
    if r.get("node_errors") or "prompt_id" not in r:
        raise SystemExit("rejected: " + json.dumps(r)[:900])
    pid = r["prompt_id"]
    while True:
        time.sleep(2)
        h = curl(f"{API}/history/{pid}")
        if pid in h:
            st = h[pid]["status"]
            if st.get("status_str") != "success":
                raise SystemExit("failed: " + json.dumps(st)[:900])
            return h[pid]["outputs"][save_node]["images"]


def fetch(im):
    q = urllib.parse.urlencode({"filename": im["filename"], "subfolder": im["subfolder"], "type": "output"})
    return curl(f"{API}/view?{q}", binary=True)


def main():
    out, mode, skins = sys.argv[1], sys.argv[2], sys.argv[3].split(",")
    opt = dict(a.split("=", 1) for a in sys.argv[4:])
    seeds = [int(s) for s in opt.get("seeds", "1,2,3,4").split(",")]
    denoise = float(opt.get("denoise", "0.55"))
    for sid in skins:
        os.makedirs(f"{out}/{sid}", exist_ok=True)
        text = prompt_for(sid)
        open(f"{out}/{sid}/prompt.txt", "w").write(text + "\n")
        start = None
        shade = opt.get("shade") == "1"
        if mode == "i2i":
            pname = "plate_dark" if shade else "plate"
            plate = head_plate(sid, shade); plate.save(f"{out}/{sid}/{pname}.png")
            up = curl("-F", f"image=@{out}/{sid}/{pname}.png;filename=kirian_head_{sid}_{pname}.png",
                      "--form-string", "overwrite=true", API + "/upload/image")
            start = up["name"]
        for seed in seeds:
            tag = mode if mode == "t2i" else f"i2i{int(denoise * 100)}" + ("d" if shade else "")
            dst = f"{out}/{sid}/{tag}_{seed}.png"
            if os.path.exists(dst):
                continue
            g = {
             "1": {"class_type": "CheckpointLoaderSimple", "inputs": {"ckpt_name": "flux1-schnell-fp8.safetensors"}},
             "2": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["1", 1], "text": text}},
             "3": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["1", 1], "text": ""}},
             "6": {"class_type": "VAEDecode", "inputs": {"samples": ["5", 0], "vae": ["1", 2]}},
             "7": {"class_type": "SaveImage", "inputs": {"images": ["6", 0], "filename_prefix": f"kirian_heads/{sid}_{tag}_{seed}"}},
            }
            if start:
                g["8"] = {"class_type": "LoadImage", "inputs": {"image": start}}
                g["4"] = {"class_type": "VAEEncode", "inputs": {"pixels": ["8", 0], "vae": ["1", 2]}}
            else:
                g["4"] = {"class_type": "EmptySD3LatentImage", "inputs": {"width": W, "height": H, "batch_size": 1}}
            g["5"] = {"class_type": "KSampler", "inputs": {
                "model": ["1", 0], "positive": ["2", 0], "negative": ["3", 0], "latent_image": ["4", 0],
                "seed": seed, "steps": 4, "cfg": 1.0, "sampler_name": "euler", "scheduler": "simple",
                "denoise": denoise if start else 1.0}}
            t0 = time.time()
            imgs = run(g, "7")
            open(dst, "wb").write(fetch(imgs[0]))
            print(sid, tag, seed, round(time.time() - t0, 1), "s", flush=True)


if __name__ == "__main__":
    main()
