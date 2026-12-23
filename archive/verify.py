"""Check the complete local JLPT archive without modifying it."""

import hashlib
import json
import os
from pathlib import Path
from zipfile import ZipFile

base = Path(__file__).resolve().parent / "jlpt"
local = base / "_local"
manifest = json.loads((local / "manifest.json").read_text())


def digest(path):
    if path.is_symlink():
        return "link:" + os.readlink(path)
    with path.open("rb") as stream:
        return hashlib.file_digest(stream, "sha256").hexdigest()


for name, expected in manifest["entries"].items():
    if digest(base / name) != expected:
        raise SystemExit(f"Archive mismatch at {name}")

snapshot = local / "shared-source.zip"
if digest(snapshot) != manifest["shared_source"]:
    raise SystemExit("Shared snapshot checksum mismatch")
with ZipFile(snapshot) as bundle:
    if damaged := bundle.testzip():
        raise SystemExit(f"Unreadable snapshot member {damaged}")
    print(
        len(manifest["entries"]),
        "archived entries and",
        len(bundle.namelist()),
        "shared files verified",
    )
