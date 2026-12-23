"""Create an editable owner checklist without overwriting prior decisions."""

import json
from collections import defaultdict
from urllib.parse import quote
from .loop import DEST
from .sample import digest


def group(row):
    if row["decision"]["state"] == "candidate":
        return "Confirm supported rows"
    if not row["region"]["number"]:
        return "Check diagram labels and values"
    if row["region"]["page"].startswith("Language"):
        return "Check repeated numbers and question boundaries"
    if "text" not in row["decision"]:
        return "Resolve uncertain or conflicting readings"
    return "Check fractions without independent text evidence"


def readings(pair):
    out = []
    for name, v in zip(("A", "B"), pair, strict=True):
        if not isinstance(v, dict):
            out.append(f"{name}  [no valid response]")
            continue
        number = v.get("number") or ""
        note = " [uncertain]" if v.get("unclear") is not False else ""
        text = str(v.get("text") or "[empty]").replace("\n", "\n    ")
        out.append(f"{name}{note}  {number + '. ' if number else ''}{text}")
    return "\n".join(out)


def build(report):
    groups = defaultdict(list)
    for row in report["records"]:
        if not row["history"]:
            raise ValueError("Incomplete crop run")
        groups[group(row)].append(row)
    lines = [
        "# GED source review",
        "",
        "Check each crop against the full page. Mark the box after recording **keep**, **correct**, **image only** or **exclude** and any correction. Marking a box records review only. Nothing is published or applied automatically.",
        "",
    ]
    for name, items in sorted(groups.items(), key=lambda g: g[0].startswith("Confirm")):
        lines.append(f"- [{name} ({len(items)})](#{name.lower().replace(' ', '-')})")
    for name, items in sorted(groups.items(), key=lambda g: g[0].startswith("Confirm")):
        lines.extend(["", f"## {name}"])
        for row in items:
            region = row["region"]
            page = region["page"]
            key = row["key"]
            checkpoint = row["history"][-1]["checkpoint"]
            raw = json.loads((DEST / checkpoint).read_text())
            if (
                raw["sha"] != digest((DEST / row["crop"]).read_bytes())
                or raw["sha"] != region["sha"]
            ):
                raise ValueError(key)
            n = region["number"]
            label = f"printed number {n}" if n else "graphic"
            src = row["source"]
            original = quote(src["pdf"])
            lines.extend(
                [
                    "",
                    f"### {key}",
                    "",
                    f"- [ ] **{label}** · {row['decision']['reason']}",
                    "",
                    f"[Full page](../pages/{page}.jpg) · [Original PDF](../../../saved/{original}#page={src['page']}) · [Last attempt]({checkpoint})",
                    "",
                    f"![Source crop {key}]({row['crop']})",
                    "",
                    "Latest Qwen readings",
                    "",
                    "    " + readings(raw["pair"]).replace("\n", "\n    "),
                    "",
                    "**Decision and correction** — ",
                    "",
                ]
            )
    return "\n".join(lines)


def main():
    report = json.loads((DEST / "review.json").read_text())
    content = build(report)
    path = DEST / "CHECKLIST.md"
    if path.exists():
        print("Existing checklist preserved", path)
        return
    with path.open("x") as f:
        f.write(content)
    print("Owner checklist", path)


if __name__ == "__main__":
    main()
