"""Resume repair proposals separately from the original detection checkpoints."""

import argparse
import json
from pathlib import Path
from . import decisions
from .guards import check_scope, lock, reserve
from .github_source import COMMIT, read_tree
from .runner import OUT, ROOT, REVISION, digest, save, unique_fields

DIR = OUT / "repairs"
VERSION = digest(Path(decisions.__file__).read_bytes())


def load_inputs():
    snapshot = read_tree(ROOT / "work/ged-private/source")
    check_scope({f: digest((ROOT / f).read_bytes()) for f in snapshot})
    manifest = json.loads((OUT / "manifest.json").read_text())
    check_scope({k: v["sha256"] for k, v in manifest["files"].items()})
    if manifest["sections"]["pending"] or manifest["sections"]["rejected"]:
        raise ValueError("Finish scanning before repairs")
    issues = {}
    for filename in ("review", "unconfirmed"):
        for entry in json.loads((OUT / (filename + ".json")).read_text()):
            name, n = entry["file"], entry["line"]
            if (
                name not in snapshot
                or type(n) is not int
                or not 1 <= n <= len(snapshot[name].decode().splitlines())
            ):
                raise ValueError("Unexpected source position")
            issues.setdefault((name, n), set()).add(entry["kind"])
    return snapshot, issues


def key_for(name, n):
    return digest(json.dumps([COMMIT, VERSION, REVISION, name, n]).encode())


def read_decision(name, n):
    key = key_for(name, n)
    state = "retry"
    history = []
    for attempt in range(1, decisions.LIMIT + 1):
        path = DIR / f"{key}-{attempt}.json"
        if path.is_symlink():
            raise ValueError("Invalid checkpoint link")
        if not path.exists():
            continue
        data = json.loads(path.read_text(), object_pairs_hook=unique_fields)
        if (
            state != "retry"
            or len(history) + 1 != attempt
            or data != {"key": key, "attempt": attempt, "pair": data.get("pair")}
        ):
            raise ValueError("Inconsistent repair history")
        state = decisions.decision(data["pair"], attempt)
        history.append(data["pair"])
        if any(
            a in decisions.OPTIONS and a != "hold"
            for pair in history[:-1]
            for a in pair
            if a != state
        ):
            state = "hold"
    return state, history


def run_model(issues):
    from .worker import app, scan
    import modal

    todo = {}
    for name, n in sorted(issues):
        state, history = read_decision(name, n)
        if state == "retry":
            todo[key_for(name, n)] = (name, n, len(history))
    if not todo:
        return
    total = len(todo)
    reserve(OUT, "improve", total)
    print("Sending", total, "locations for proposals and blind checks", flush=True)
    with modal.enable_output(), app.run():
        for key, attempt, pair in scan.remote_gen(
            [(k, *v) for k, v in todo.items()], True
        ):
            name, n, done = todo[key]
            if attempt != done + 1:
                raise ValueError("Unexpected attempt")
            state = decisions.decision(pair, attempt)
            path = DIR / f"{key}-{attempt}.json"
            if path.exists():
                raise ValueError("Duplicate attempt")
            save(path, dict(key=key, attempt=attempt, pair=pair))
            if state == "retry":
                todo[key] = (name, n, attempt)
            else:
                todo.pop(key)
            print(f"Progress {total - len(todo)}/{total} · {state}", flush=True)
    if todo:
        raise RuntimeError("Unfinished locations")


def main():
    parser = argparse.ArgumentParser()
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--model", action="store_true")
    mode.add_argument("--build", action="store_true")
    mode.add_argument("--pending", action="store_true")
    args = parser.parse_args()
    if any(p.is_symlink() for p in [OUT.parent, OUT, DIR]):
        raise SystemExit("Refusing redirected output")
    DIR.mkdir(exist_ok=True)
    from collections import Counter

    if not args.model and not args.build:
        _, issues = load_inputs()
        counts = Counter(read_decision(*item)[0] for item in issues)
        if args.pending:
            print(counts["retry"])
        else:
            print(
                f"Repairs: {len(issues) - counts['retry']}/{len(issues)} decisions saved, {counts['retry']} pending"
            )
            latest = OUT / "latest.json"
            if latest.is_file():
                summary = json.loads(latest.read_text())
                print("Last verified edition:", OUT / "editions" / summary["edition"])
                print(summary["states"])
        return
    with lock(OUT):
        snapshot, issues = load_inputs()
        from .edition import check_pdfs, publish

        check_pdfs()
        if args.model:
            run_model(issues)
        else:
            publish(snapshot, issues, read_decision)


if __name__ == "__main__":
    main()
