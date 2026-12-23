"""Read exactly one pinned, private GED tree without checking it out."""

import hashlib
import json
import os
from pathlib import Path
import subprocess
import tempfile

COMMIT = "90940fc14f74844414f86e108eebdcd3ae673b29"
REPO = "ssh://git@ssh.github.com:443/wmoe22/nebula-ged-references.git"
HOST = "[ssh.github.com]:443 ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOMqqnkVzrm0SdG6UOoqKLsabgH5C9okWi0dh2l9GKJl"


def git(folder, *args, ssh=""):
    env = {
        "PATH": "/usr/bin:/bin",
        "HOME": str(folder),
        "GIT_CONFIG_NOSYSTEM": "1",
        "GIT_TERMINAL_PROMPT": "0",
        "GIT_SSH_COMMAND": ssh,
    }
    return subprocess.check_output(["git", *args], cwd=folder, env=env, timeout=55)


def read_tree(folder):
    manifest = Path(__file__).with_name("sources.json").read_bytes()
    approved = json.loads(manifest)
    tree = git(folder, "ls-tree", "-rz", COMMIT).decode().rstrip("\0").split("\0")
    blobs = {}
    for entry in tree:
        info, name = entry.split("\t", 1)
        mode, kind, sha = info.split()
        if mode != "100644" or kind != "blob":
            raise ValueError("Unexpected object in reference snapshot")
        blobs[name] = sha
    if set(blobs) != set(approved) | {"sources.json"}:
        raise ValueError("Reference files differ from the approved list")
    if git(folder, "cat-file", "blob", blobs.pop("sources.json")) != manifest:
        raise ValueError("Reference manifest changed")
    result = {}
    for name, sha in blobs.items():
        raw = git(folder, "cat-file", "blob", sha)
        if hashlib.sha256(raw).hexdigest() != approved[name]:
            raise ValueError("Reference checksum mismatch")
        result[name] = raw
    return result


def download():
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        key = folder / "deploy"
        key.write_text(os.environ["GED_DEPLOY_KEY"])
        key.chmod(0o600)
        (folder / "hosts").write_text(HOST + "\n")
        ssh = (
            f"ssh -F /dev/null -i {key} -o IdentitiesOnly=yes -o BatchMode=yes "
            f"-o UserKnownHostsFile={folder}/hosts -o StrictHostKeyChecking=yes "
            "-o HostKeyAlgorithms=ssh-ed25519 -o ConnectTimeout=15"
        )
        git(folder, "init", "--bare", "--quiet")
        git(folder, "fetch", "--quiet", "--no-tags", "--depth=1", REPO, COMMIT, ssh=ssh)
        return read_tree(folder)


def packets(snapshot, requests):
    from .runner import ROOT, chunks, digest, identify, MAX_ATTEMPTS

    result = []
    for key, name, start, end, pilot, done in requests:
        raw = snapshot[name]
        lines = raw.decode().splitlines(True)
        if (start, end) not in chunks(lines) or not 0 <= done < MAX_ATTEMPTS:
            raise ValueError("Out-of-scope reference request")
        expected, _, payload, _ = identify(
            (ROOT / name, digest(raw), lines, start, end), pilot
        )
        if key != expected:
            raise ValueError(
                "Remote packet differs from local checkpoint specification"
            )
        result.append((key, payload, start, end, pilot, done))
    return result
