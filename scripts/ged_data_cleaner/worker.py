"""Single, time-limited Modal invocation. No persistent service or remote volume."""

import hashlib
import json
import subprocess
import time
import urllib.error
import urllib.request

import modal
from .guards import TIMEOUT

from .fetch import app, attach_code, fetch

image = (
    modal.Image.from_registry(
        "ghcr.io/ggml-org/llama.cpp:server-cuda", add_python="3.12"
    )
    .entrypoint([])
    .pip_install("huggingface_hub>=1,<2")
)
REPO = "unsloth/Qwen4-35B-A3B-GGUF"
REVISION = "3260a77d6f04ad2a5b227b1915b6a1d148140fad"
SHARDS = [
    "d37d19099ff3c2eebc58c0bea9e0919fb4a1a4697d61e6081660762489b5f433",
    "419b93856e79a6f2338160d98d3b6b75042c57786af92c3010405b7b808dc4b4",
]


def weights():
    from huggingface_hub import hf_hub_download

    paths = []
    for number, expected in enumerate(SHARDS, 1):
        filename = f"UD-Q4_K_M/Qwen4-35B-A3B-UD-Q4_K_M-{number:05d}-of-00002.gguf"
        path = hf_hub_download(REPO, filename, revision=REVISION)
        with open(path, "rb") as f:
            if hashlib.file_digest(f, "sha256").hexdigest() != expected:
                raise ValueError("Model checksum mismatch")
        paths.append(path)
        print("Verified shard", number, flush=True)
    return paths[0]


def request(path, payload=None, timeout=3):
    body = json.dumps(payload).encode() if payload else None
    req = urllib.request.Request(
        "http://127.0.0.1:8080/" + path, body, {"Content-Type": "application/json"}
    )
    with urllib.request.urlopen(req, timeout=timeout) as response:
        return json.load(response)


@app.function(
    image=attach_code(image),
    gpu="A100-80GB",
    cpu=4,
    memory=49152,
    timeout=TIMEOUT,
    startup_timeout=180,
    max_containers=1,
    scaledown_window=2,
)
def scan(requests, repair=False):
    start = time.monotonic()
    packets = fetch.remote(requests, repair)
    model = weights()
    server = subprocess.Popen(
        [
            "/app/llama-server",
            "-m",
            model,
            "-lv",
            "4",
            "-ngl",
            "all",
            "-c",
            "8192",
            "-np",
            "1",
            "--host",
            "127.0.0.1",
            "--port",
            "8080",
            "--jinja",
            "--reasoning",
            "off",
        ]
    )
    try:
        while time.monotonic() - start < 840:
            if server.poll() is not None:
                raise RuntimeError("llama-server exited before readiness")
            try:
                request("health")
                break
            except (urllib.error.URLError, TimeoutError):
                time.sleep(2)
        else:
            raise TimeoutError("No server ready")
        subprocess.run(
            [
                "nvidia-smi",
                "--query-gpu=name,memory.used,utilization.gpu",
                "--format=csv",
            ],
            check=False,
        )
        from .runner import attempts

        def generate(payload):
            if time.monotonic() - start > 1250:
                raise TimeoutError("Run budget exhausted. Resume pending sections.")
            result = request("v1/chat/completions", payload, timeout=240)
            choice = result["choices"][0]
            return choice["message"]["content"], choice["finish_reason"]

        if repair:
            from .decisions import propose

            yield from propose(packets, requests, generate)
            return
        for key, payload, first, last, pilot, done in packets:
            lines = [""] * last
            for row in payload["messages"][1]["content"].split("\n"):
                label, _, body = row.partition(" ")
                lines[int(label) - 1] = body
            for number, raw, reason in attempts(
                payload, lines, first, last, pilot, done, generate
            ):
                yield key, number, raw, reason
    finally:
        server.terminate()
