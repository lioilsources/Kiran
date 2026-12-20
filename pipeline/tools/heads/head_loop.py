"""A living loop of a boss head close-up: Wan 2.2 I2V A14B (Apache 2.0) with
the lightx2v 4-step LoRA, first frame = last frame, so the clip loops.

    COMFYUI_API_URL=http://127.0.0.1:18188 \
      python3 head_loop.py <still.png> <out-dir> <species> [seed=7] [length=49]

Writes <out-dir>/f_00001.png … at 832x480.
"""
import json, os, subprocess, sys, time, urllib.parse

API = os.environ["COMFYUI_API_URL"]
still, out, species = sys.argv[1], sys.argv[2], sys.argv[3]
opt = dict(a.split("=", 1) for a in sys.argv[4:])
seed, length = int(opt.get("seed", "7")), int(opt.get("length", "49"))
W, H = 832, 480

MOTION = {
 'dragon': "its eyes blink once and glow brighter, its jaw opens slightly and closes, its nostrils flare as it breathes",
 'hydra': "its heads sway slowly on their necks, each blinks in turn, jaws snap once",
 'wyvern': "its eyes blink once, its head tilts slightly and returns, it breathes slowly",
 'chimera': "its eyes blink once, the mane of plates shifts as it breathes, the snake head sways",
 'kraken': "its giant eye blinks once slowly and the pupil narrows, the tentacle bases curl slowly",
 'beholder': "its giant eye blinks once slowly, the pupil narrows and widens, the small eyes on stalks blink and sway gently",
}
PROMPT = (f"Extreme close-up of a biomechanical monster's head, staring at the viewer: {MOTION[species]}. "
          "Glowing vents pulse with light. The creature stays in place, always the same size. "
          "Static camera, dark background.")
NEG = ("camera movement, zoom, pan, background change, scenery, text, watermark, blurry, "
       "extra creatures, new objects, morphing, deformed, bright background")


def curl(*args, binary=False):
    o = subprocess.run(["curl", "-s", "-m", "180", *args], capture_output=True, check=True).stdout
    return o if binary else json.loads(o)


name = os.path.basename(os.path.normpath(out))
up = curl("-F", f"image=@{still};filename=kirian_headloop_{name}.png", "--form-string", "overwrite=true", API + "/upload/image")
g = {
 "1": {"class_type": "UNETLoader", "inputs": {"unet_name": "wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors", "weight_dtype": "default"}},
 "2": {"class_type": "LoraLoaderModelOnly", "inputs": {"model": ["1", 0], "lora_name": "Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1_high_noise_model.safetensors", "strength_model": 1.0}},
 "3": {"class_type": "ModelSamplingSD3", "inputs": {"model": ["2", 0], "shift": 5.0}},
 "4": {"class_type": "UNETLoader", "inputs": {"unet_name": "wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors", "weight_dtype": "default"}},
 "5": {"class_type": "LoraLoaderModelOnly", "inputs": {"model": ["4", 0], "lora_name": "Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1_low_noise_model.safetensors", "strength_model": 1.0}},
 "6": {"class_type": "ModelSamplingSD3", "inputs": {"model": ["5", 0], "shift": 5.0}},
 "7": {"class_type": "CLIPLoader", "inputs": {"clip_name": "umt5_xxl_fp8_e4m3fn_scaled.safetensors", "type": "wan", "device": "default"}},
 "8": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["7", 0], "text": PROMPT}},
 "9": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["7", 0], "text": NEG}},
 "10": {"class_type": "VAELoader", "inputs": {"vae_name": "wan_2.1_vae.safetensors"}},
 "11": {"class_type": "LoadImage", "inputs": {"image": up["name"]}},
 "17": {"class_type": "ImageScale", "inputs": {"image": ["11", 0], "upscale_method": "lanczos", "width": W, "height": H, "crop": "center"}},
 "12": {"class_type": "WanFirstLastFrameToVideo", "inputs": {"positive": ["8", 0], "negative": ["9", 0], "vae": ["10", 0],
        "width": W, "height": H, "length": length, "batch_size": 1, "start_image": ["17", 0], "end_image": ["17", 0]}},
 "13": {"class_type": "KSamplerAdvanced", "inputs": {"model": ["3", 0], "positive": ["12", 0], "negative": ["12", 1], "latent_image": ["12", 2],
        "add_noise": "enable", "noise_seed": seed, "steps": 4, "cfg": 1.0, "sampler_name": "euler", "scheduler": "simple",
        "start_at_step": 0, "end_at_step": 2, "return_with_leftover_noise": "enable"}},
 "14": {"class_type": "KSamplerAdvanced", "inputs": {"model": ["6", 0], "positive": ["12", 0], "negative": ["12", 1], "latent_image": ["13", 0],
        "add_noise": "disable", "noise_seed": seed, "steps": 4, "cfg": 1.0, "sampler_name": "euler", "scheduler": "simple",
        "start_at_step": 2, "end_at_step": 4, "return_with_leftover_noise": "disable"}},
 "15": {"class_type": "VAEDecode", "inputs": {"samples": ["14", 0], "vae": ["10", 0]}},
 "16": {"class_type": "SaveImage", "inputs": {"images": ["15", 0], "filename_prefix": f"kirian_heads/loop_{name}"}},
}
r = curl("-H", "Content-Type: application/json", "--data-binary", json.dumps({"prompt": g}), API + "/prompt")
if r.get("node_errors") or "prompt_id" not in r:
    raise SystemExit("rejected: " + json.dumps(r)[:900])
pid = r["prompt_id"]; t0 = time.time()
while True:
    time.sleep(10)
    h = curl(f"{API}/history/{pid}")
    if pid in h:
        st = h[pid]["status"]
        if st.get("status_str") != "success":
            raise SystemExit("failed: " + json.dumps(st)[:900])
        imgs = h[pid]["outputs"]["16"]["images"]
        os.makedirs(out, exist_ok=True)
        for i, im in enumerate(imgs):
            q = urllib.parse.urlencode({"filename": im["filename"], "subfolder": im["subfolder"], "type": "output"})
            open(f"{out}/f_{i + 1:05d}.png", "wb").write(curl(f"{API}/view?{q}", binary=True))
        print(name, len(imgs), "frames in", round(time.time() - t0), "s", flush=True)
        break
