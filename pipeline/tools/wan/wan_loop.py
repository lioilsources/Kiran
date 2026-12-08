"""Wan 2.2 I2V (Apache 2.0) + lightx2v 4-step LoRA: first frame = last frame
= the boss on magenta, so the clip loops. Writes PNG frames to ComfyUI
output/kirian_boss/<name>_*."""
import json, os, subprocess, sys, time, urllib.parse

API = os.environ["COMFYUI_API_URL"]  # e.g. http://<host>:8188
name, image, prompt = sys.argv[1], sys.argv[2], sys.argv[3]
seed = int(sys.argv[4]) if len(sys.argv) > 4 else 7
length = int(sys.argv[5]) if len(sys.argv) > 5 else 49

# curl, not urllib: this Python has no macOS local-network permission.
def curl(*args, binary=False):
    out = subprocess.run(["curl", "-s", "-m", "120", *args], capture_output=True, check=True).stdout
    return out if binary else json.loads(out)

# Upload the start image.
up = curl("-F", f"image=@{image};filename=kirian_{name}.png", "--form-string", "overwrite=true", API + "/upload/image")

NEG = ("camera movement, zoom, pan, background change, gradient background, scenery, "
       "text, watermark, blurry, extra creatures, new objects, morphing, deformed")
g = {
 "1": {"class_type": "UNETLoader", "inputs": {"unet_name": "wan2.2_i2v_high_noise_14B_fp8_scaled.safetensors", "weight_dtype": "default"}},
 "2": {"class_type": "LoraLoaderModelOnly", "inputs": {"model": ["1", 0], "lora_name": "Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1_high_noise_model.safetensors", "strength_model": 1.0}},
 "3": {"class_type": "ModelSamplingSD3", "inputs": {"model": ["2", 0], "shift": 5.0}},
 "4": {"class_type": "UNETLoader", "inputs": {"unet_name": "wan2.2_i2v_low_noise_14B_fp8_scaled.safetensors", "weight_dtype": "default"}},
 "5": {"class_type": "LoraLoaderModelOnly", "inputs": {"model": ["4", 0], "lora_name": "Wan2.2-I2V-A14B-4steps-lora-rank64-Seko-V1_low_noise_model.safetensors", "strength_model": 1.0}},
 "6": {"class_type": "ModelSamplingSD3", "inputs": {"model": ["5", 0], "shift": 5.0}},
 "7": {"class_type": "CLIPLoader", "inputs": {"clip_name": "umt5_xxl_fp8_e4m3fn_scaled.safetensors", "type": "wan", "device": "default"}},
 "8": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["7", 0], "text": prompt}},
 "9": {"class_type": "CLIPTextEncode", "inputs": {"clip": ["7", 0], "text": NEG}},
 "10": {"class_type": "VAELoader", "inputs": {"vae_name": "wan_2.1_vae.safetensors"}},
 "11": {"class_type": "LoadImage", "inputs": {"image": up["name"]}},
 "12": {"class_type": "WanFirstLastFrameToVideo", "inputs": {"positive": ["8", 0], "negative": ["9", 0], "vae": ["10", 0],
        "width": 640, "height": 640, "length": length, "batch_size": 1, "start_image": ["11", 0], "end_image": ["11", 0]}},
 "13": {"class_type": "KSamplerAdvanced", "inputs": {"model": ["3", 0], "positive": ["12", 0], "negative": ["12", 1], "latent_image": ["12", 2],
        "add_noise": "enable", "noise_seed": seed, "steps": 4, "cfg": 1.0, "sampler_name": "euler", "scheduler": "simple",
        "start_at_step": 0, "end_at_step": 2, "return_with_leftover_noise": "enable"}},
 "14": {"class_type": "KSamplerAdvanced", "inputs": {"model": ["6", 0], "positive": ["12", 0], "negative": ["12", 1], "latent_image": ["13", 0],
        "add_noise": "disable", "noise_seed": seed, "steps": 4, "cfg": 1.0, "sampler_name": "euler", "scheduler": "simple",
        "start_at_step": 2, "end_at_step": 4, "return_with_leftover_noise": "disable"}},
 "15": {"class_type": "VAEDecode", "inputs": {"samples": ["14", 0], "vae": ["10", 0]}},
 "16": {"class_type": "SaveImage", "inputs": {"images": ["15", 0], "filename_prefix": f"kirian_boss/{name}"}},
}
r = curl("-H", "Content-Type: application/json", "--data-binary", json.dumps({"prompt": g}), API + "/prompt")
if r.get("node_errors"):
    print("node_errors", r["node_errors"]); sys.exit(1)
pid = r["prompt_id"]; print("queued", pid, flush=True)
t0 = time.time()
while True:
    time.sleep(15)
    h = curl(f"{API}/history/{pid}")
    if pid in h:
        st = h[pid]["status"]
        if st.get("status_str") != "success":
            print("failed", json.dumps(st)[:800]); sys.exit(1)
        imgs = h[pid]["outputs"]["16"]["images"]
        print("done", len(imgs), "frames in", round(time.time() - t0), "s", flush=True)
        for im in imgs:
            q = urllib.parse.urlencode({"filename": im["filename"], "subfolder": im["subfolder"], "type": "output"})
            open(f"out/{name}/{im['filename']}", "wb").write(curl(f"{API}/view?{q}", binary=True))
        break
