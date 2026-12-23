"""Run `modal run flux3_klein_modal.py::bulk` to render the listening image bank."""

import hashlib
import io
import json
import os
import re
import struct
import subprocess
import sys
from pathlib import Path
from tempfile import NamedTemporaryFile
from time import monotonic, sleep

import modal

app = modal.App("testtake-flux3-klein")
comfy_dir = Path("/opt/ComfyUI")
model_dir = Path("/model-weights")
weights = modal.Volume.from_name("testtake-flux3-klein-weights", create_if_missing=True)
model_repo = "black-forest-labs/flux-3-image-klein-comfy"
transformer = "flux3-image-klein-int8-convrot.safetensors"
encoder = "qwen3vl_4b_int8_convrot.safetensors"
upsampler = "qwen3.5_9b_flux3_prompt_upsampler_w4a8.safetensors"
vae = "flux2-vae.safetensors"
model_files = [
    f"diffusion_models/{transformer}",
    f"text_encoders/{encoder}",
    f"vae/{vae}",
]

caption = (
    "A single original monochrome vector-like line drawing for a Japanese beginner "
    "listening exam. View a Japanese home entryway at eye level from inside the house. "
    "On the left, a middle-aged father in a plain work jacket steps through the open "
    "front door onto the lowered tiled entry floor. He carries a small rectangular "
    "work briefcase at his side. His body and shoes face into the house. On the right, "
    "one school-age child stands on the raised interior floor and turns to face him "
    "with empty hands. A dark patch of night is visible outside the open doorway. "
    "Empty white walls and a single clean step make the inside and outside clear. "
    "Both people are fully visible and separated by open space. Use consistent dark "
    "outlines, flat light gray fills, a white page, and a restrained textbook "
    "illustration style. No lettering, labels, signs, arrows, speech bubbles, logos, or frames."
)

download_image = modal.Image.debian_slim(python_version="3.12").uv_pip_install(
    "huggingface_hub"
)
if os.environ.get("HF_TOKEN"):
    hf_secret = modal.Secret.from_local_environ(["HF_TOKEN"])
else:
    hf_secret = modal.Secret.from_name("huggingface-secret", required_keys=["HF_TOKEN"])

render_image = (
    modal.Image.debian_slim(python_version="3.12")
    .apt_install("git")
    .run_commands(
        "git clone --depth 1 --branch v0.41.3 "
        f"https://github.com/Comfy-Org/ComfyUI.git {comfy_dir}"
    )
    .run_commands(f"python -m pip install --no-cache-dir -r {comfy_dir / 'requirements.txt'}")
)


@app.function(
    image=download_image,
    volumes={str(model_dir): weights},
    secrets=[hf_secret],
    timeout=1200,
)
def download_weights(use_upsampler: bool = False):
    from huggingface_hub import snapshot_download

    files = required_files(use_upsampler)
    if all((model_dir / file).is_file() for file in files):
        print("Using FLUX.3 Klein weights from the Modal Volume.")
        return

    snapshot_download(model_repo, allow_patterns=files, local_dir=model_dir)
    weights.commit()
    print("Saved FLUX.3 Klein weights to the Modal Volume.")


def required_files(use_upsampler):
    return [*model_files, f"text_encoders/{upsampler}"] if use_upsampler else model_files


def node(class_type, **inputs):
    return {"class_type": class_type, "inputs": inputs}


@app.function(
    image=render_image,
    gpu=os.environ.get("TESTTAKE_MODAL_GPU", "A100-80GB"),
    volumes={str(model_dir): weights},
    timeout=7200,
)
def render(jobs, use_upsampler: bool = False):
    import requests
    import torch

    weights.reload()
    for file in required_files(use_upsampler):
        cached_file = model_dir / file
        if not cached_file.is_file():
            raise FileNotFoundError(f"Missing cached model file: {cached_file}")
        model_file = comfy_dir / "models" / file
        model_file.parent.mkdir(parents=True, exist_ok=True)
        if not model_file.exists():
            model_file.symlink_to(cached_file)

    props = torch.cuda.get_device_properties(0)
    print(f"{props.name}, {props.total_memory / 2**30:.1f} GiB GPU memory.", flush=True)
    base = "http://127.0.0.1:8188"
    log_path = Path("/tmp/testtake-comfy.log")
    with log_path.open("w") as log:
        server = subprocess.Popen(
            [
                sys.executable, "main.py", "--listen", "127.0.0.1", "--port", "8188",
                "--disable-auto-launch", "--disable-all-custom-nodes", "--disable-api-nodes",
            ],
            cwd=comfy_dir, stdout=log, stderr=subprocess.STDOUT,
        )

    try:
        for _ in range(90):
            if server.poll() is not None:
                raise RuntimeError("ComfyUI exited during startup.")
            try:
                if requests.get(f"{base}/system_stats", timeout=2).ok:
                    break
            except requests.ConnectionError:
                pass
            sleep(1)
        else:
            raise TimeoutError("ComfyUI did not start.")

        if use_upsampler:
            nodes = requests.get(f"{base}/object_info/TextGenerate", timeout=10)
            nodes.raise_for_status()
            if "TextGenerate" not in nodes.json():
                raise RuntimeError("The caption generator is unavailable in this ComfyUI build.")

        for question_id, description, seed in jobs:
            png, elapsed, final_caption = render_one(
                base, server, question_id, description, seed,
                use_upsampler and question_id != "gen-n5-t46-081",
            )
            print(f"{question_id} rendered in {elapsed:.1f}s", flush=True)
            yield question_id, png, elapsed, final_caption
    except Exception:
        print(log_path.read_text(errors="replace")[-4000:], flush=True)
        raise
    finally:
        server.terminate()
        try:
            server.wait(timeout=10)
        except subprocess.TimeoutExpired:
            server.kill()
            server.wait()


def render_one(base, server, question_id, description, seed, use_upsampler):
    import requests
    from PIL import Image

    graph = {
        "1": node("UNETLoader", unet_name=transformer, weight_dtype="default"),
        "2": node("CLIPLoader", clip_name=encoder, type="flux3"),
        "3": node("VAELoader", vae_name=vae),
        "4": node("CLIPTextEncode", clip=["2", 0], text=description),
        "5": node("ConditioningZeroOut", conditioning=["4", 0]),
        "6": node("EmptyFlux2LatentImage", width=1024, height=1024, batch_size=1),
        "7": node(
            "KSampler", model=["1", 0], positive=["4", 0], negative=["5", 0],
            latent_image=["6", 0], seed=seed, steps=16, cfg=1.0,
            sampler_name="euler", scheduler="simple", denoise=1.0,
        ),
        "8": node("VAEDecode", samples=["7", 0], vae=["3", 0]),
        "9": node("SaveImage", filename_prefix=question_id, images=["8", 0]),
    }
    if use_upsampler:
        graph["10"] = node("CLIPLoader", clip_name=upsampler, type="flux3")
        graph["11"] = node(
            "TextGenerate", clip=["10", 0], prompt=description, max_length=256,
            sampling_mode="off", system_prompt=caption_instructions, thinking=False,
            use_default_template=True, mtp="off",
        )
        graph["12"] = node("PreviewAny", source=["11", 0])
        graph["4"]["inputs"]["text"] = ["11", 0]
    started = monotonic()
    queued = requests.post(f"{base}/prompt", json={"prompt": graph}, timeout=20)
    if not queued.ok:
        raise RuntimeError(queued.text[:3500])
    prompt_id = queued.json()["prompt_id"]
    while monotonic() - started < 420:
        if server.poll() is not None:
            raise RuntimeError("ComfyUI exited during rendering.")
        response = requests.get(f"{base}/history/{prompt_id}", timeout=10)
        response.raise_for_status()
        job = response.json().get(prompt_id)
        if job is not None:
            outputs = job.get("outputs", {}).get("9", {}).get("images", [])
            if not outputs:
                raise RuntimeError(f"Render failed: {job.get('status')}")
            output = outputs[0]
            path = comfy_dir / "output" / output["subfolder"] / output["filename"]
            png = io.BytesIO()
            with Image.open(path) as image:
                if image.size != (1024, 1024):
                    raise ValueError(f"Unexpected image size: {image.size}")
                image.convert("L").save(png, format="PNG")
            elapsed = monotonic() - started
            path.unlink()
            final_caption = description
            if use_upsampler:
                preview = job["outputs"].get("12", {}).get("text", [])
                final_caption = preview[0] if preview else None
            return png.getvalue(), elapsed, final_caption
        sleep(1)
    raise TimeoutError("ComfyUI did not finish the render within seven minutes.")


@app.local_entrypoint()
def main(output: str = ""):
    path = Path(output) if output else Path(__file__).with_name("flux3-klein-modal-sample.png")
    if path.exists():
        raise FileExistsError(f"Choose a new path with --output. Already exists: {path}")
    download_weights.remote()
    for _, png, elapsed, _ in render.remote_gen([("gen-n5-t46-081", caption, 46081)]):
        save_png(path, png)
        print(f"Saved {path.resolve()} after a {elapsed:.1f}-second render.")


image_marker = re.compile(r"^(?:\[Visual:\s*(.*?)\]|[（(]え\s*[:：]\s*(.*?)[）)]|【え】\s*([^\n]+))", re.I)
caption_instructions = (
    "Turn the scene brief, which may be in Japanese or English, into a single English "
    "image caption of 85 to 130 words. Begin with the medium. Describe a simple monochrome "
    "line drawing with black outlines, flat gray fills, and a plain white background. "
    "Keep the people, moment, props, and gesture specified by the brief. Assign clear "
    "left and right positions and distinguish the two people by age or clothing. When "
    "one person indicates an object, describe what their finger is pointing at and where "
    "the object sits. When the brief describes a desire, show the gesture that makes it "
    "clear before it is fulfilled. Keep backgrounds sparse, with blank surfaces and open "
    "space around the people. Describe visible things only. Omit all questions, dialogue, "
    "legends, labels, arrows, and typography. Output only the caption."
)


def load_drafts(source):
    items = []
    paths = sorted(
        source.glob("jlpt_n5_generated_test_*.json"),
        key=lambda path: int(path.stem.rsplit("_", 1)[1]),
    )
    if not paths:
        raise FileNotFoundError(f"No generated question sets in {source}")
    for path in paths:
        for question in json.loads(path.read_text())["questions"]:
            script = (question.get("listeningScript") or "").lstrip()
            match = image_marker.match(script)
            is_scene = question["category"] == "Verbal Expressions"
            if not match and not is_scene:
                continue
            brief = next(part for part in match.groups() if part is not None) if match else None
            status = "needs_scene_brief"
            if match:
                status = "scene_draft" if is_scene else "exact_choices"
            elif script:
                brief = script.splitlines()[0]
                status = "scene_draft_from_narration"
            items.append({
                "question_id": question["id"],
                "source": path.name,
                "status": status,
                "brief": brief,
            })
    if len({item["question_id"] for item in items}) != len(items):
        raise ValueError("Duplicate question IDs in the image plan")
    return items


def prompt_for(item):
    if item["question_id"] == "gen-n5-t46-081":
        return caption, 46081
    scene = item["brief"].lstrip("→ ").strip()
    seed = int.from_bytes(hashlib.sha256(item["question_id"].encode()).digest()[:4], "big")
    return scene, seed


def is_sample_png(data):
    return (
        data.startswith(b"\x89PNG\r\n\x1a\n")
        and len(data) >= 45
        and struct.unpack(">IIBB", data[16:26]) == (1024, 1024, 8, 0)
        and data[-12:-4] == b"\x00\x00\x00\x00IEND"
    )


def save_png(path, png):
    if not is_sample_png(png):
        raise ValueError(f"Expected a complete 1024 × 1024 grayscale PNG for {path}")
    with NamedTemporaryFile(dir=path.parent, suffix=".png.part", delete=False) as temporary:
        partial = Path(temporary.name)
        try:
            temporary.write(png)
            temporary.flush()
            partial.replace(path)
        finally:
            partial.unlink(missing_ok=True)


def prepare_bulk():
    from listening_choice_art import render_choices

    questionbank = Path(__file__).resolve().parents[2]
    target = questionbank / "media" / "listening-drafts"
    target.mkdir(parents=True, exist_ok=True)
    items = load_drafts(questionbank / "gen")
    jobs = []
    draft_statuses = {"scene_draft", "scene_draft_from_narration"}
    for item in sorted(items, key=lambda item: item["status"] != "scene_draft"):
        question_id = item["question_id"]
        if item["status"] == "exact_choices":
            path = target / f"{question_id}.svg"
            artwork = render_choices(question_id)
            if not path.exists() or path.read_text(encoding="utf-8") != artwork:
                path.write_text(artwork, encoding="utf-8")
            item["asset"] = path.name
        if item["status"] not in draft_statuses:
            continue
        prompt, seed = prompt_for(item)
        path = target / f"{question_id}.png"
        item.update(
            prompt=prompt, seed=seed, asset=path.name,
            uses_upsampler=question_id != "gen-n5-t46-081",
        )
        if path.exists() and is_sample_png(path.read_bytes()):
            continue
        jobs.append((question_id, prompt, seed))

    (target / "manifest.json").write_text(
        json.dumps(items, ensure_ascii=False, indent=2) + "\n", encoding="utf-8",
    )
    print(f"{sum(item['status'] == 'exact_choices' for item in items)} exact-choice SVGs in {target}.")
    print(f"{len(jobs)} listening scene drafts remaining.", flush=True)
    return target, jobs


@app.local_entrypoint()
def bulk(limit: int = 0, question_ids: str = ""):
    if limit < 0:
        raise ValueError("--limit must be zero or a positive number")
    target, jobs = prepare_bulk()
    if not jobs:
        return
    if question_ids:
        selected = {question_id.strip() for question_id in question_ids.split(",")}
        jobs = [job for job in jobs if job[0] in selected]
        if not jobs:
            raise ValueError("None of the requested questions has a pending scene draft")
    download_weights.remote(True)
    selected_jobs = jobs[:limit] if limit else jobs
    for question_id, data, elapsed, final_caption in render.remote_gen(selected_jobs, True):
        if final_caption:
            (target / f"{question_id}.caption.txt").write_text(
                final_caption + "\n", encoding="utf-8",
            )
        save_png(target / f"{question_id}.png", data)
        print(f"Saved {question_id}.png ({elapsed:.1f}s)", flush=True)


if __name__ == "__main__":
    if sys.argv[1:] != ["--plan-only"]:
        raise SystemExit(f"Use: modal run {__file__}::bulk\nLocal preview: {__file__} --plan-only")
    prepare_bulk()
