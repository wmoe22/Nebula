"""GitHub credentials are available only to the CPU reader."""

from pathlib import Path

import modal

app = modal.App("nebula-ged-cleaner", include_source=False)


def attach_code(image):
    package = Path(__file__).parent
    for name in (
        "__init__.py",
        "runner.py",
        "local.py",
        "guards.py",
        "references.py",
        "worker.py",
        "fetch.py",
        "decisions.py",
        "github_source.py",
        "sources.json",
    ):
        image = image.add_local_file(
            package / name, "/root/scripts/ged_data_cleaner/" + name
        )
    return image


@app.function(
    image=attach_code(
        modal.Image.debian_slim(python_version="3.12").apt_install(
            "git", "openssh-client"
        )
    ),
    secrets=[
        modal.Secret.from_name(
            "nebula-ged-references-readonly", required_keys=["GED_DEPLOY_KEY"]
        )
    ],
    timeout=120,
    max_containers=1,
    scaledown_window=2,
)
def fetch(requests, repair=False):
    from .github_source import download, packets, COMMIT

    snapshot = download()
    if repair:
        return {name: snapshot[name] for name in {row[1] for row in requests}}
    ready = packets(snapshot, requests)
    print(
        "Verified GitHub snapshot",
        COMMIT,
        len(snapshot),
        "files",
        len(ready),
        "packets",
    )
    return ready


def check():
    from .runner import ROOT, chunks, digest, identify
    import json

    requests = []
    for name in json.loads(Path(__file__).with_name("sources.json").read_text()):
        raw = (ROOT / name).read_bytes()
        lines = raw.decode().splitlines(True)
        for a, b in chunks(lines):
            key = identify((ROOT / name, digest(raw), lines, a, b))[0]
            requests.append((key, name, a, b, False, 0))
    with modal.enable_output(), app.run():
        results = fetch.remote(requests)
        if [item[0] for item in results] != [item[0] for item in requests]:
            raise ValueError("Unexpected packet mapping")
        print("Verified", len(results), "packets without a GPU")
