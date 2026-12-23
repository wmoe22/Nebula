"""Summarize the original slot verdicts linked from the pilot completion log."""
import re
from collections import Counter, defaultdict
from pathlib import Path

LOG = Path(__file__).resolve().parents[2] / "agent_prompts/finish/finish.md"
LEVELS = ["easy", "medium", "hard"]


def audit(log):
    totals = defaultdict(Counter)
    seen = set()
    for line in log.read_text().splitlines():
        if not line.startswith("| ["):
            continue
        prompt, report = [(log.parent / link).resolve() for link in re.findall(r"\]\(([^)]+)\)", line)]
        if prompt in seen:
            raise ValueError(f"Duplicate pilot for {prompt}")
        seen.add(prompt)
        counts = Counter(runs=1)
        for row in report.read_text().splitlines():
            if not re.match(r"^\| [A-Z]+\d+ \|", row):
                continue
            cells = row.split("|")
            verdict = cells[2].strip()
            if verdict == "Repair":
                intended, reviewed = map(str.strip, cells[-4].lower().split("/"))
                counts["repair"] += 1
                counts["easier"] += LEVELS.index(reviewed) < LEVELS.index(intended)
            elif verdict == "Pass" or verdict.startswith("Editorial pass."):
                counts["pass"] += 1
            else:
                raise ValueError(row)
        match = re.search(r" (\d+)/(\d+) ", line)
        if not match or (counts["pass"], counts["pass"] + counts["repair"]) != tuple(map(int, match.groups())):
            raise ValueError(f"Check log against {report}")
        totals[prompt.parent.name].update(counts)
    prompts = {p for d in ("math", "lan", "sci", "social") for p in (log.parents[1] / d).glob("*.md")}
    if seen != prompts:
        raise ValueError(f"Check prompt coverage: {prompts ^ seen}")
    return totals


if __name__ == "__main__":
    groups = audit(LOG)
    print("Subject | Runs | Editorial passes | Repairs | Repairs rated easier")
    for subject, counts in [*groups.items(), ("Total", sum(groups.values(), Counter()))]:
        print(subject, *(counts[k] for k in ("runs", "pass", "repair", "easier")), sep=" | ")
