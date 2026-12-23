"""Offline comparison. Model agreement never approves reference material."""

from collections import Counter, defaultdict
import json
import re
import subprocess
import unicodedata

from scripts.ged_data_cleaner.github_source import read_tree, COMMIT
from scripts.ged_data_cleaner.references import CITATION
from scripts.ged_data_cleaner.proof import layout
from .sample import OUT, ROOT, ids, digest, pdf


def tokens(s):
    return re.findall(r"\w+", unicodedata.normalize("NFKC", s).casefold())


def windows(s):
    words = tokens(s)
    return set(zip(*(words[i:] for i in range(5))))


def scoped_markdown(sample):
    indexed = defaultdict(list)
    for name, raw in read_tree(ROOT / "work/ged-private/source").items():
        targets = []
        for number, line in enumerate(raw.decode().splitlines(), 1):
            if line.startswith("> Visual needed"):
                continue
            if line.startswith(("## ", "### ")):
                targets = []
            if match := CITATION.search(line):
                book, a, b = match.groups()
                targets = [
                    k
                    for k, v in sample.items()
                    if v["pdf"] == book and int(a) <= v["page"] <= int(b or a)
                ]
                continue
            if line.strip():
                for k in targets:
                    indexed[k].append((name, number, line))
    return indexed


def crops(key, info):
    _, boxes, _, width, height = layout(info["pdf"], info["page"])
    assets = []
    for i, (x, y, r, b) in enumerate(boxes):
        x, y = max(0, x), max(0, y)
        w, h = min(width, r) - x, min(height, b) - y
        if min(w, h) < 5:
            continue
        dest = OUT / "pages" / f"{key}-asset-{i}.png"
        if not dest.exists() or not dest.stat().st_size:
            n = str(info["page"])
            data = subprocess.check_output(
                [
                    "pdftoppm",
                    "-f",
                    n,
                    "-l",
                    n,
                    "-r",
                    "144",
                    "-x",
                    str(x * 2),
                    "-y",
                    str(y * 2),
                    "-W",
                    str(2 * w),
                    "-H",
                    str(2 * h),
                    "-singlefile",
                    "-png",
                    str(pdf(key)),
                ]
            )
            if not data.startswith(b"\x89PNG"):
                raise ValueError(dest)
            dest.write_bytes(data)
        assets.append(
            dict(
                path=str(dest.relative_to(OUT)),
                box_pt=[x, y, w, h],
                sha256=digest(dest.read_bytes()),
            )
        )
    return assets


def strings(value):
    if isinstance(value, str):
        yield value
    elif isinstance(value, list):
        for row in value:
            yield from strings(row)
    elif isinstance(value, dict):
        for k, row in value.items():
            if k not in ("for", "id", "kind", "unclear"):
                yield from strings(row)


def compare(results, native, md):
    first, second = results
    a, b = first["data"], second["data"]
    flags = []
    counts = Counter(pages=1)
    if any(r["finish"] != "stop" or not isinstance(r["data"], dict) for r in results):
        return counts, ["incomplete response"]
    required = {
        "passages": list,
        "questions": list,
        "continuation": str,
        "visuals": list,
        "unclear": list,
    }
    inventory = {
        "starts": list,
        "choices": dict,
        "visuals": list,
        "math": list,
        "unclear": list,
    }
    for data, shape, label in (
        (a, required, "transcription"),
        (b, inventory, "inventory"),
    ):
        if any(not isinstance(data.get(k), t) for k, t in shape.items()):
            flags.append(label + " fields")
    questions = a.get("questions") or []
    if any(
        not isinstance(q.get("choices"), dict)
        or not isinstance(q.get("stem"), str)
        or not {"id", "answer", "explanation"} <= q.keys()
        for q in questions
    ):
        flags.append("question fields")
    if not flags:
        counts["basic_shape"] = 1
    counts["passages"] = len(a.get("passages") or [])
    counts["tables"] = sum(bool(v.get("rows")) for v in (a.get("visuals") or []))
    counts["has_transcription_visuals"] = int(bool(a.get("visuals")))
    counts["has_inventory_visuals"] = int(bool(b.get("visuals")))
    counts["has_both_visuals"] = int(bool(a.get("visuals") and b.get("visuals")))
    has_starts = isinstance(a.get("questions"), list) and isinstance(
        b.get("starts"), list
    )
    a = a.copy()
    b = b.copy()
    for data, shape in ((a, required), (b, inventory)):
        for k, t in shape.items():
            if data.get(k) is None:
                data[k] = t()
    starts = [str(q["id"]) for q in questions]
    choices = {str(q["id"]): list(q.get("choices") or {}) for q in questions}
    other = [str(s) for s in b["starts"]]
    # A PDF page may contain both examples and a new exercise sequence.
    markers = re.findall(r"^\s*(\d{1,2})\.\s", native, re.M)
    if markers and "1" in markers[1:]:
        suffix = markers[len(markers) - 1 - markers[::-1].index("1") :]
        counts["restart_pages"] = 1
        counts["restart_lines"] = len(suffix)
        counts["restart_hits"] = len(set(suffix) & set(starts))
        if suffix != starts:
            flags.append("check restarted sequence")
    if len(b["math"]) > 3:
        flags.append("extra math probes")
    if (
        markers
        and len(set(markers)) == len(markers)
        and all(int(y) == int(x) + 1 for x, y in zip(markers, markers[1:]))
    ):
        counts["numbered_pages"] = 1
        counts["numbered_lines"] = len(markers)
        for label, values in (("transcript", starts), ("inventory", other)):
            counts[label + "_number_hits"] = len(set(markers) & set(values))
            counts[label + "_number_extra"] = len(set(values) - set(markers))
            if markers == values:
                counts[label + "_sequence"] = 1
            else:
                flags.append(label + " numbering")
    counts["answers_supplied"] = sum(q.get("answer") is not None for q in questions)
    counts["explanations_supplied"] = sum(
        q.get("explanation") is not None for q in questions
    )
    counts["choice_texts"] = sum(len(v) for v in choices.values())
    counts.update(
        questions=len(starts),
        check_questions=len(other),
        visuals=len(a["visuals"]),
        check_visuals=len(b["visuals"]),
    )
    if not has_starts or starts != other or len(starts) != len(set(starts)):
        flags.append("question starts")
    else:
        counts["starts_match"] = 1
    if (
        not has_starts
        or starts != other
        or any(
            choices.get(k, []) != b["choices"].get(k, [])
            for k in set(choices) | set(b["choices"])
        )
    ):
        flags.append("choice labels")
    else:
        counts["labels_match"] = 1
    if len(a["visuals"]) != len(b["visuals"]):
        flags.append("visual count")
    if a["unclear"] or b["unclear"]:
        flags.append("unclear")
    if a["continuation"]:
        flags.append("continuation")
    if any(
        q.get("answer") is not None or q.get("explanation") is not None
        for q in questions
    ):
        flags.append("check printed solution")
    text = " ".join(strings(a))
    for label, items, haystack in (
        (
            "probe",
            [v.get("probe") for v in b["visuals"]],
            " ".join(strings(a["visuals"])),
        ),
        ("math", b["math"][:3], text),
    ):
        for s in items:
            if not s:
                continue
            counts[label] += 1
            if "".join(s.split()) in "".join(haystack.split()):
                counts[label + "_match"] += 1
            else:
                flags.append(label)
    for q in questions:
        stem = tokens(q.get("stem") or "")
        if not stem:
            flags.append("empty stem")
        elif len(stem) >= 5:
            counts["long_stems"] += 1
            for source, raw in (("native", native), ("markdown", md)):
                if " " + " ".join(stem) + " " in " " + " ".join(tokens(raw)) + " ":
                    counts[source + "_stem"] += 1
                else:
                    flags.append(source + " stem mismatch")
    n, m, v = map(windows, (native, md, text))
    counts.update(
        native=len(n),
        native_md=len(n & m),
        native_vision=len(n & v),
        native_both=len(n & m & v),
        vision=len(v),
        vision_md=len(v & m),
    )
    return counts, sorted(set(flags))


def main():
    sample = json.loads((OUT / "sample.json").read_text())
    md = scoped_markdown(sample)
    totals = defaultdict(Counter)
    records = []
    verified = set()
    for key in ids():
        info = sample[key]
        if pdf(key) not in verified:
            if digest(pdf(key).read_bytes()) != info["pdf_hash"]:
                raise ValueError(key)
            verified.add(pdf(key))
        assets = crops(key, info)
        file = OUT / "vision" / (key + ".json")
        if not file.exists():
            continue
        record = json.loads(file.read_text())
        native = (OUT / "pages" / (key + ".txt")).read_bytes()
        if (
            digest(native) != info["native"]
            or record["render"] != info["render"]
            or digest((OUT / "pages" / (key + ".jpg")).read_bytes()) != info["render"]
        ):
            raise ValueError(key)
        lines = md[key]
        try:
            counts, flags = compare(
                record["results"], native.decode(), "\n".join(row[2] for row in lines)
            )
        except (TypeError, AttributeError, KeyError, IndexError) as e:
            counts, flags = Counter(pages=1), ["invalid schema " + str(e)]
        counts["crops"] = len(assets)
        counts["seconds"] = sum(r["seconds"] for r in record["results"])
        if not lines:
            flags.append("missing Markdown scope")
        if assets:
            counts["asset_pages"] = 1
            counts["asset_visual_pages"] = int(bool(counts["visuals"]))
        if assets and not counts["visuals"]:
            flags.append("check PDF graphics")
        if flags:
            counts["flagged"] = 1
        for group in (key.split("-")[0], "All"):
            totals[group].update(counts)
        records.append(
            dict(
                key=key,
                source=info,
                image=f"pages/{key}.jpg",
                assets=assets,
                markdown_commit=COMMIT,
                markdown_lines=[row[:2] for row in lines],
                extraction=record["results"][0]["data"],
                check=record["results"][1]["data"],
                metrics=counts,
                flags=flags,
                status="unverified",
            )
        )
    (OUT / "comparison.json").write_text(
        json.dumps(dict(totals=totals, pages=records), indent=2, ensure_ascii=False)
    )
    print(json.dumps(totals))
    print(Counter(f for row in records for f in row["flags"]))


if __name__ == "__main__":
    main()
