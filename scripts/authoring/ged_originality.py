"""Local overlap leads for the GED supervisor. Never assigns editorial approval."""

import argparse
import json
import re
import unicodedata
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
LIBRARY = ROOT / "keep/library"
BANK = ROOT / "questionbank/ged_original/batches"
LABEL = re.compile(r"^\s*(?:[-+]\s*)?(?:\*\*)?(?:[A-Da-d]|\d{1,3})[.)](?:\*\*)?\s+")
SUBJECTS = ("math", "languageArts", "science", "socialStudies")


@dataclass
class Text:
    location: str
    words: list[str]
    lines: list[int]

    def masked(self):
        return ["#" if w.isdecimal() else w for w in self.words]


def text(location, raw, start=1):
    words, lines = [], []
    for n, line in enumerate(raw.splitlines(), start):
        if line.startswith(
            ("<a id=", "*Source —", "[View original page]", "PDF page ")
        ):
            continue
        clean = unicodedata.normalize("NFKC", LABEL.sub("", line)).casefold()
        tokens = re.findall(r"[^\W_]+", clean)
        words.extend(tokens)
        lines.extend([n] * len(tokens))
    return Text(str(location), words, lines)


def markdown(path):
    # A shared passage is checked once, independently of its questions.
    section = "intro"
    start = 1
    lines = []
    for n, line in enumerate(path.read_text().splitlines(), 1):
        if re.match(r"^#{1,3} ", line):
            if lines:
                yield text(f"{path} {section}", "\n".join(lines), start)
            section = f"L{n}"
            if re.match(r"^### [0-9]+[.] ", line):
                section += " Q" + line.split(".")[0].split()[-1]
            elif line.startswith("### "):
                lines = [line[4:]]
                start = n
                continue
            start, lines = n + 1, []
        else:
            lines.append(line)
    if lines:
        yield text(f"{path} {section}", "\n".join(lines), start)


def bank_texts(paths, *, approved_only=False):
    seen = set()
    for path in paths:
        for item in json.loads(path.read_text()):
            if approved_only and item.get("status") != "approved":
                continue
            prefix = f"{path} {item['id']}"
            for field, value in (
                ("passage", item.get("passage")),
                ("figure", (item.get("figure") or {}).get("description")),
            ):
                group = (item.get("passageGroup"), field, value)
                if value and (not group[0] or group not in seen):
                    yield text(f"{prefix} {field}", value)
                    seen.add(group)
            parts = [
                item["prompt"],
                *(item.get("choices") or []),
                *(item.get("orderOptions") or []),
            ]
            yield text(prefix, "\n".join(parts))
            if explanation := item.get("solution", {}).get("explanation"):
                yield text(f"{prefix} explanation", explanation)


def drafts(path):
    if path.is_file() and path.suffix == ".md":
        yield from markdown(path)
    elif path.is_file() and path.suffix == ".json":
        yield from bank_texts([path])
    elif path.is_dir():
        for subject in SUBJECTS:
            if (file := path / f"{subject}.md").is_file():
                yield from markdown(file)
                keys = path / f"{subject}.keys.md"
                if keys.is_file():
                    yield from markdown(keys)
        yield from bank_texts(sorted((path / "batches").glob("*.json")))
    else:
        raise ValueError(
            f"Expected an editorial folder, subject Markdown or bank JSON: {path}"
        )


def grams(words):
    return zip(words, words[1:], words[2:])


def compare(targets, sources):
    """Locate exact runs, value swaps and clusters of shared three-word phrases."""
    index = defaultdict(list)
    masked = [part.masked() for part in targets]
    for i, words in enumerate(masked):
        for position, gram in enumerate(grams(words)):
            if gram != ("#", "#", "#"):
                index[gram].append((i, position))
    own = {id(x) for x in targets}
    for source in sources:
        other = source.masked()
        matches = defaultdict(list)
        for pos, gram in enumerate(grams(other)):
            for i, start in index.get(gram, ()):
                if source is not targets[i]:
                    matches[i].append((pos, start))
        for i, hits in matches.items():
            candidate = targets[i]
            # Compare only once within a submission.
            if id(source) in own and source.location <= candidate.location:
                continue
            words = masked[i]
            window = Counter()
            left = 0
            longest = {}
            for pos, start in hits:
                window[start] += 1
                while pos - hits[left][0] > len(words) + 4:
                    previous = hits[left][1]
                    window[previous] -= 1
                    if not window[previous]:
                        del window[previous]
                    left += 1
                for kind, a, b in (
                    ("wording", candidate.words, source.words),
                    ("number-normalized", words, other),
                ):
                    if a[start : start + 3] != b[pos : pos + 3]:
                        continue
                    if start and pos and a[start - 1] == b[pos - 1]:
                        continue
                    size = 3
                    while (
                        start + size < len(a)
                        and pos + size < len(b)
                        and a[start + size] == b[pos + size]
                    ):
                        size += 1
                    full_line = (
                        not start
                        or candidate.lines[start - 1] != candidate.lines[start]
                    ) and (
                        start + size == len(a)
                        or candidate.lines[start + size] != candidate.lines[start]
                    )
                    if (size >= 8 or (full_line and size >= 5)) and len(
                        set(a[start : start + size]) - {"#"}
                    ) >= 4:
                        if (
                            kind == "number-normalized"
                            and candidate.words[start : start + size]
                            == source.words[pos : pos + size]
                        ):
                            continue
                        if size > longest.get(kind, (0,))[0]:
                            longest[kind] = size, start, pos
                if len(words) >= 10 and len(window) >= 0.55 * (len(words) - 2):
                    if len(window) > longest.get("phrase cluster", (0,))[0]:
                        longest["phrase cluster"] = (
                            len(window),
                            min(window),
                            hits[left][0],
                        )
            if "wording" in longest or "number-normalized" in longest:
                longest.pop("phrase cluster", None)
            for kind, (size, start, pos) in longest.items():
                yield {
                    "draft": candidate.location,
                    "draft_line": candidate.lines[start],
                    "compare_with": source.location,
                    "source_line": source.lines[pos],
                    "signal": kind,
                    "matched_trigrams" if kind == "phrase cluster" else "tokens": size,
                }


def screen(path, library=LIBRARY, bank=BANK, inventory=()):
    targets = [x for x in drafts(path) if x.words]
    if not targets:
        raise ValueError("No question text found in submission")
    files = sorted(library.glob("* Questions/*.md"))
    if not files:
        raise ValueError("No private reference files found")
    batches = [
        f
        for f in sorted(bank.glob("*.json"))
        if f.resolve() != path.resolve()
        and f.parent.resolve() != (path / "batches").resolve()
    ]
    pools = {
        "reference": [text(f, f.read_text()) for f in files],
        "bank": list(bank_texts(batches, approved_only=True)),
        "within_batch": targets,
    }
    for other in inventory:
        if other.resolve() == path.resolve():
            raise ValueError("Inventory repeats the submission")
        parts = list(drafts(other))
        if not parts:
            raise ValueError(f"No inventory text found in {other}")
        pools[f"inventory:{other}"] = parts
    return {
        "status": "manual_review_required",
        "text_blocks": {k: len(v) for k, v in pools.items()},
        "leads": [
            dict(pool=k, **hit) for k, v in pools.items() for hit in compare(targets, v)
        ],
    }


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("submission", type=Path)
    parser.add_argument("--inventory", type=Path, action="append", default=[])
    args = parser.parse_args()
    print(json.dumps(screen(args.submission, inventory=args.inventory), indent=2))
