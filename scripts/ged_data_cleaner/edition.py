"""Produce a private, immutable candidate edition from verified repair checkpoints."""

from collections import Counter
import difflib
import json
from pathlib import Path
import re
from tempfile import TemporaryDirectory
from urllib.parse import quote

from .github_source import COMMIT
from .local import suggestions, verify
from .references import SAVED, locate
from .proof import row_proof, split_proof, GAP, render
from .runner import ROOT, OUT, digest, save
from .guards import check_scope


def check_pdfs():
    for name, expected in json.loads(
        Path(__file__).with_name("pdfs.json").read_text()
    ).items():
        path = SAVED / name
        if path.is_symlink() or digest(path.read_bytes()) != expected:
            raise ValueError(f"Source PDF differs from pinned edition: {name}")


def block_ends(lines):
    inside = None
    marker = None
    result = {}
    for n, line in enumerate(lines, 1):
        if inside is not None:
            if line.strip() == marker:
                result.update((i, n) for i in range(inside + 1, n))
                inside = None
        elif m := re.match(r"^\s*(~{3,}|`{3,})", line):
            marker = m[1]
            inside = n
    if inside is not None:
        raise ValueError("Unclosed fence")
    return result


def verdict(line, ref, action, kind, inside):
    if action == "hold":
        return "review", "uncertain or conflicting readings", None
    if action == "retry":
        raise ValueError("Repair pass is incomplete")
    if action == "keep":
        if (
            ref["status"] == "text_found"
            and "spacing_gap" not in kind
            and not GAP.search(line)
            and not (
                kind & {"broken_layout", "duplicate", "choice_sequence", "missing_text"}
            )
        ):
            return "preserved", "matches cited text layer", None
        return "review", "text match alone cannot settle this issue", None
    if action == "restore" and inside:
        proof = row_proof(line, ref)
        if proof:
            return "restored", "printed row with matching embedded image", proof
        return "review", "no unique image and word alignment", None
    if action == "reflow" and not inside and "broken_layout" in kind:
        parts = split_proof(line, ref)
        if parts:
            return "reflowed", "separate printed example labels", parts
    return "review", "no permitted source-backed edit", None


def check_edition(original, output, additions, assets):
    # Strip only full, generated blocks at the exact positions where they were inserted.
    for block in additions:
        if output.count(block) != 1:
            raise ValueError("Missing or repeated source attachment")
        output = output.replace(block, "", 1)
    if "".join(original.split()) != "".join(output.split()):
        raise ValueError("Text was rewritten")
    if re.findall(r"^> Visual needed.*$", original, re.M) != re.findall(
        r"^> Visual needed.*$", output, re.M
    ):
        raise ValueError("Visual placeholder changed")
    fence = r"(?ms)^(~{3,}|`{3,})[^\n]*\n.*?^\1[ \t]*\r?$"
    if [m[0] for m in re.finditer(fence, original)] != [
        m[0] for m in re.finditer(fence, output)
    ]:
        raise ValueError("Protected block changed")
    for path, sha in assets.items():
        if path.is_symlink() or digest(path.read_bytes()) != sha:
            raise ValueError("Damaged source image")


def build(folder, snapshot, issues, decide):
    check_scope({k: digest(v) for k, v in snapshot.items()})
    check_pdfs()
    rows = []
    patch = []
    files = {}
    edits = 0
    for name, raw in sorted(snapshot.items()):
        original = raw.decode()
        lines = original.splitlines(True)
        ends = block_ends(lines)
        fmt = suggestions(lines)
        verify(lines, fmt)
        new = [fmt.get(i, s) for i, s in enumerate(lines)]
        edits += len(fmt)
        additions = []
        assets = {}
        for (source, n), kinds in sorted(issues.items()):
            if source != name:
                continue
            line = lines[n - 1].rstrip("\r\n")
            ref = locate(lines, n)
            action, history = decide(name, n)
            state, reason, proof = verdict(line, ref, action, kinds, n in ends)
            record = dict(
                file=name,
                line=n,
                kinds=sorted(kinds),
                attempts=history,
                proposal=action,
                state=state,
                reason=reason,
                reference=ref,
            )
            if state == "restored":
                info, png = proof
                asset = folder / "questionbank" / "assets" / info["asset"]
                asset.parent.mkdir(exist_ok=True, parents=True)
                asset.write_bytes(png)
                # Re-render independently from the recorded coordinates. Never trust a cached preview.
                if render(ref["pdf"], info["page"], info["box"]) != asset.read_bytes():
                    raise ValueError("Source render mismatch")
                assets[asset] = digest(png)
                record.update(info)
                nl = "\r\n" if lines[n - 1].endswith("\r\n") else "\n"
                block = f"{nl}![Printed row for source line {n}, PDF page {info['page']}](../assets/{info['asset']}){nl}"
                additions.append(block)
                new[ends[n] - 1] += block
            elif state == "reflowed":
                nl = "\r\n" if lines[n - 1].endswith("\r\n") else "\n"
                if " ".join(proof) != line:
                    raise ValueError("Non-whitespace edit")
                new[n - 1] = (nl + nl).join(proof) + lines[n - 1][len(line) :]
            rows.append(record)
        edited = "".join(new)
        check_edition(original, edited, additions, assets)
        target = folder / name
        target.parent.mkdir(exist_ok=True, parents=True)
        target.write_bytes(edited.encode())
        files[name] = digest(edited.encode())
        patch.extend(
            difflib.unified_diff(
                lines, edited.splitlines(True), "a/" + name, "b/" + name
            )
        )
    if len(rows) != len(issues):
        raise ValueError("Unaccounted findings")
    stats = dict(
        states=dict(Counter(r["state"] for r in rows)),
        locations=len(rows),
        model_requests=sum(2 * len(r["attempts"]) for r in rows),
        format_edits=edits,
        changed_files=sum(files[k] != digest(v) for k, v in snapshot.items()),
    )
    save(folder / "decisions.json", rows)
    save(folder / "summary.json", dict(commit=COMMIT, **stats, files=files))
    (folder / "changes.patch").write_text("".join(patch))
    review = [
        "# Private candidate edition",
        "",
        f"{len(rows)} flagged locations. All line numbers below refer to the original Markdown.",
        "The rendered rows preserve the source image alongside the original transcription. Inspect before using any item.",
        "",
    ]
    for state in ("review", "restored", "reflowed", "preserved"):
        group = [r for r in rows if r["state"] == state]
        if not group:
            continue
        review.extend([f"## {state.title()} · {len(group)}", ""])
        for r in group:
            name, n, ref = r["file"], r["line"], r["reference"]
            link = f"../../../../{quote(name)}#L{n}"
            note = f"- [{Path(name).stem} L{n}]({link}) · {r['reason']}"
            if "pdf" in ref:
                page = ref.get("matches") or [ref["first"]]
                note += f" · [PDF p. {page[0]}](../../../../saved/{quote(ref['pdf'])}#page={page[0]})"
            note += f" · [candidate]({quote(name)})"
            if "asset" in r:
                note += f"\n\n  ![Printed row](questionbank/assets/{r['asset']})"
            review.extend([note, ""])
    (folder / "REVIEW.md").write_text("\n".join(review))
    check_pdfs()
    check_scope({f: digest((ROOT / f).read_bytes()) for f in snapshot})
    return stats


def publish(snapshot, issues, decide):
    base = OUT / "editions"
    if base.is_symlink():
        raise ValueError("Refusing redirected editions")
    base.mkdir(exist_ok=True)
    with TemporaryDirectory(dir=base) as tmp:
        folder = Path(tmp)
        summary = build(folder, snapshot, issues, decide)

        def inventory(path):
            return {
                str(p.relative_to(path)): digest(p.read_bytes())
                for p in sorted(path.rglob("*"))
                if p.is_file()
            }

        index = inventory(folder)
        dest = base / digest(json.dumps(index, sort_keys=True).encode())[:16]
        if dest.is_symlink():
            raise ValueError("Invalid destination")
        if dest.exists():
            if inventory(dest) != index:
                raise ValueError("Existing edition changed. Preserved for inspection.")
        else:
            folder.rename(dest)
        save(OUT / "latest.json", dict(edition=dest.name, **summary))
        print("Verified edition", dest, summary, flush=True)
        return dest
