"""Freeze mixed editorial review packets and verify the reference calibration."""
import argparse
import csv
import hashlib
import json
import random
import shutil
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
TRIAL = ROOT / "improve/question-generation/reference/v1"
PRIVATE = TRIAL / "private"
RUNS = {
    "DP": "math-data-and-probability/runs/v2-data-01",
    "SE": "sci-scientific-evidence/runs/v2-evidence-01",
    "RE": "lan-reading-evidence/runs/v2-reading-01",
    "SA": "social-source-analysis/runs/v2-source-01",
}


def load(path):
    return json.loads(path.read_text())


def save(path, data):
    with path.open("x") as out:
        json.dump(data, out, ensure_ascii=False, indent=2)
        out.write("\n")


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def rows(path):
    with path.open(newline="") as stream:
        return list(csv.DictReader(stream))


def require(condition, detail):
    if not condition:
        raise ValueError(detail)


def sources():
    drafts = {q["slot"]: q["v2_id"] for q in rows(TRIAL.parent.parent / "v2/pairs.csv")}
    files = [TRIAL / "PROTOCOL.md", ROOT / "saved/GED Answer Explanations.pdf"]
    seen = set()
    items, index = {}, []
    for code, name in RUNS.items():
        run = ROOT / "questionbank/ged_original/pilots" / name
        book = PRIVATE / f"{code}.json"
        bank = run / ("review/first-snapshot.json" if code == "RE" else "bank/batches/submission.json")
        files.extend([book, bank])
        anchors, batch = load(book), load(bank)
        require(len(anchors) == len(batch) == 6, code)
        for i, (a, b) in enumerate(zip(anchors, batch), 1):
            slot = code + str(i)
            require(a["slot"] == slot and b["id"] == drafts[slot], slot)
            identity = (a["pdf"], tuple(a["pages"]), str(a["number"]))
            require(identity not in seen and a["check"] and a["fit"], identity)
            require(all(p and all(isinstance(n, int) and n > 0 for n in p)
                        for p in [a["pages"], a["keyPages"]]), slot)
            seen.add(identity)
            files.append(ROOT / "saved" / a["pdf"])
            index.append({k: a[k] for k in ("slot", "pdf", "pages", "number", "keyPages", "fit")}
                         | dict(draft=b["id"], target=b["difficulty"]))
            for origin, q in [("reference", a), ("draft", b)]:
                key = q.get("solution", q)
                choices = q["choices"]
                require(key["answer"] and key["explanation"] and q["prompt"], slot)
                require(not choices or choices.count(key["answer"]) == 1, slot)
                image = None
                if fig := q.get("figure"):
                    image = PRIVATE / fig if origin == "reference" else run / "bank/media" / fig["file"]
                    files.append(image)
                items[slot, origin] = (q, key, image)
    return items, index, set(files)


def answer_code(choices, answer):
    return "ABCDEFGH"[choices.index(answer)] if choices else str(answer)


def make_trial():
    items, index, files = sources()
    folder = PRIVATE / "packets"
    require(not (TRIAL / "freeze.json").exists(), "Already frozen")
    folder.mkdir()
    rng = random.SystemRandom()
    solutions, mapping = {}, {}
    for group, codes in [("X", ("DP", "SE")), ("Y", ("SA", "RE"))]:
        ids = [k for k in items if k[0][:2] in codes]
        rng.shuffle(ids)
        packet, reverse = {}, {}
        for i, (slot, origin) in enumerate(ids, 1):
            q, key, image = items[slot, origin]
            label = f"{group}{i:02}"
            reverse[slot, origin] = label
            shown = dict(prompt=q["prompt"], passage=q.get("passage") or "", choices=q["choices"][:])
            if slot.startswith("SE") and not shown["passage"]:
                text = shown["prompt"]
                pos = max(text.rfind(". "), text.rfind("\n\n")) + 2
                shown.update(passage=text[:pos].strip(), prompt=text[pos:])
            rng.shuffle(shown["choices"])
            if image:
                shown["figure"] = label + ".png"
                shutil.copyfile(image, folder / shown["figure"])
            packet[label] = shown
            solutions[label] = dict(answer=answer_code(shown["choices"], key["answer"]),
                                    explanation=key["explanation"])
            mapping[label] = dict(slot=slot, origin=origin)
        save(folder / f"{group}.json", packet)
        slots = sorted({s for s, _ in ids})
        rng.shuffle(slots)
        flip = rng.randrange(2)
        pairs = []
        for i, slot in enumerate(slots):
            pair = [reverse[slot, origin] for origin in ("reference", "draft")]
            if (i + flip) % 2:
                pair.reverse()
            pairs.append(pair)
        save(folder / f"{group}-pairs.json", pairs)
        save(folder / f"{group}-keys.json", {x: solutions[x] for x in packet})
    for prefix in ("M", "N"):
        ids = list(items)
        rng.shuffle(ids)
        masked = {}
        for i, (slot, origin) in enumerate(ids, 1):
            q, key, _ = items[slot, origin]
            label = f"{prefix}{i:02}"
            choices = q["choices"][:]
            rng.shuffle(choices)
            prompt = q["prompt"]
            if slot[:2] in ("DP", "SE") and not q.get("passage"):
                prompt = prompt.removesuffix(" Enter a number.").rsplit(". ", 1)[-1].split("\n")[-1]
            if slot == "RE6" and origin == "reference":
                prompt = prompt[prompt.index("Based on this information"):]
            masked[label] = dict(prompt=prompt, choices=choices)
            mapping[label] = dict(slot=slot, origin=origin, answer=answer_code(choices, key["answer"]))
        save(folder / f"{prefix}.json", masked)
    save(folder / "mapping.json", mapping)
    files.update(folder.iterdir())
    save(TRIAL / "freeze.json", dict(index=index, files={
        str(f.relative_to(ROOT)): digest(f) for f in sorted(files)}))


DIMENSIONS = ("skill", "clarity", "answer_design", "explanation")
# Known structural gaps identified during source curation, before reviewer results.
GAPS = {"DP4", "DP6", "SA6", "SE6"}


def verdict(marks, draft_side, eligible):
    require(draft_side in ("L", "R") and len(marks) == 4, "Invalid comparison")
    require(set(marks) <= {"L", "R", "="}, "Use L, R or = for each dimension")
    if not eligible:
        return "unmatched"
    if any(m not in (draft_side, "=") for m in marks):
        return "weaker"
    return "stronger" if draft_side in marks else "comparable"


def indexed(path, expected, key="label"):
    data = rows(path)
    result = {r[key]: r for r in data}
    require(len(result) == len(data) and set(result) == set(expected), f"Unexpected rows in {path}")
    for r in data:
        require(None not in r and all(v and v.strip() for v in r.values()), (path, r))
    return result


def verify_files():
    freeze = load(TRIAL / "freeze.json")
    for name, expected in freeze["files"].items():
        require(digest(ROOT / name) == expected, f"Frozen input changed: {name}")
    items, index, _ = sources()
    require(index == freeze["index"], "Anchor or draft changed")
    folder = PRIVATE / "packets"
    mapping = load(folder / "mapping.json")
    require(len(mapping) == 144, "Missing mapping")
    for prefix in "XYMN":
        packet = load(folder / f"{prefix}.json")
        full = prefix in "XY"
        keys = load(folder / f"{prefix}-keys.json") if full else mapping
        seen = set()
        for label, q in packet.items():
            entry = mapping[label]
            k = entry["slot"], entry["origin"]
            require(label.startswith(prefix) and k not in seen, label)
            seen.add(k)
            raw, key, image = items[k]
            require(sorted(raw["choices"]) == sorted(q["choices"]), label)
            require(keys[label]["answer"] == answer_code(q["choices"], key["answer"]), label)
            if full:
                require(key["explanation"] == keys[label]["explanation"], label)
                original = (raw.get("passage") or "") + raw["prompt"]
                require("".join(original.split()) == "".join((q["passage"] + q["prompt"]).split()), label)
                if image:
                    require(digest(image) == digest(folder / q["figure"]), label)
            else:
                require(set(q) == {"prompt", "choices"} and q["prompt"] in raw["prompt"], label)
        require(len(seen) == (24 if full else 48), prefix)
    return mapping


def evaluate():
    mapping = verify_files()
    folder = PRIVATE / "packets"
    second = indexed(TRIAL / "second.csv", [k for k in mapping if k[0] in "XY"])
    reversed_pairs = load(PRIVATE / "reverse.json")
    expected = [pair[::-1] for group in "XY" for pair in load(folder / f"{group}-pairs.json")]
    require(sorted(reversed_pairs) == sorted(expected), "Invalid reverse-order check")
    reverse_matches = indexed(TRIAL / "second-match.csv", [p[0] for p in expected], "left")
    reverse_reviews = indexed(TRIAL / "second-review.csv", reverse_matches, "left")
    masked, scores, outcomes = {}, [], []
    for prefix in "MN":
        packet = load(folder / f"{prefix}.json")
        for label, r in indexed(TRIAL / f"{prefix}.csv", packet).items():
            entry = mapping[label]
            if packet[label]["choices"]:
                require(r["answer"] in list("ABCD") and r["confidence"] in
                        ("decisive", "lean", "guess"), label)
                status = "hit" if r["answer"] == entry["answer"] else "miss"
            else:
                require((r["answer"], r["confidence"]) == ("NA", "unknown"), label)
                status = "unknown"
            masked[entry["slot"], entry["origin"], prefix] = (label, status, r["confidence"])
    for group in "XY":
        keys = load(folder / f"{group}-keys.json")
        full = indexed(TRIAL / f"{group}.csv", keys)
        pairs = load(folder / f"{group}-pairs.json")
        require(sorted(x for pair in pairs for x in pair) == sorted(keys), group)
        matches = indexed(TRIAL / f"{group}-match.csv", [p[0] for p in pairs], "left")
        judgments = indexed(TRIAL / f"{group}-review.csv", matches, "left")
        for left, right in pairs:
            match, review = matches[left], judgments[left]
            slot = mapping[left]["slot"]
            require(mapping[right]["slot"] == slot and mapping[left]["origin"] != mapping[right]["origin"], slot)
            require(match["right"] == review["right"] == right and match["match"] in ("yes", "no"), slot)
            side = "L" if mapping[left]["origin"] == "draft" else "R"
            eligible = match["match"] == "yes" and slot not in GAPS
            for label in (left, right):
                r = full[label]
                require(r["difficulty"] in ("easy", "medium", "hard") and
                        {r["bypass"], r["recognized"]} <= {"yes", "no"}, label)
                origin = mapping[label]["origin"]
                correct = r["answer"] == keys[label]["answer"]
                repeat = second[label]
                require(repeat["difficulty"] in ("easy", "medium", "hard") and
                        {repeat["bypass"], repeat["recognized"]} <= {"yes", "no"}, label)
                eligible &= r["recognized"] == repeat["recognized"] == "no"
                record = dict(slot=slot, origin=origin, label=label, correct=correct,
                              difficulty=r["difficulty"], bypass=r["bypass"],
                              second_correct=repeat["answer"] == keys[label]["answer"],
                              second_difficulty=repeat["difficulty"], second_bypass=repeat["bypass"])
                for prefix in "MN":
                    probe, status, confidence = masked[slot, origin, prefix]
                    record.update({prefix: probe, prefix+"_result": status, prefix+"_confidence": confidence})
                scores.append(record)
            marks = [review[d] for d in DIMENSIONS]
            match2, review2 = reverse_matches[right], reverse_reviews[right]
            require(match2["right"] == review2["right"] == left and match2["match"] in ("yes", "no"), slot)
            eligible2 = match2["match"] == "yes" and slot not in GAPS and all(
                full[k]["recognized"] == second[k]["recognized"] == "no" for k in (left, right))
            first = verdict(marks, side, eligible)
            other = verdict([review2[d] for d in DIMENSIONS], "R" if side == "L" else "L", eligible2)
            if "unmatched" in (first, other):
                agreement = "unmatched"
            else:
                agreement = first if first == other else "disputed"
            outcomes.append(dict(slot=slot, left=left, right=right, draft_side=side,
                                 outcome=first, reversed_outcome=other, agreement=agreement))
    require(len({r["slot"] for r in outcomes}) == 24, "Incomplete set")
    return scores, outcomes


def followup():
    run = ROOT / "questionbank/ged_original/pilots/verification/reference-calibration-01"
    folder = PRIVATE / "followup"
    for name, expected in load(run / "freeze.json").items():
        require(digest(ROOT / name) == expected, f"Follow-up changed: {name}")
    packet, keys, pairs, mapping = [load(folder / f"{n}.json")
                                    for n in ("full", "keys", "pairs", "mask-map")]
    full = indexed(TRIAL / "P.csv", packet)
    matches = indexed(TRIAL / "P-match.csv", [p[0] for p in pairs], "left")
    judgments = indexed(TRIAL / "P-review.csv", matches, "left")
    probe = {}
    for g in "TU":
        stimuli = load(folder / f"{g}.json")
        for label, r in indexed(TRIAL / f"{g}.csv", stimuli).items():
            data = mapping[label]
            source = data["source"]
            expected = packet[source]["choices"][ord(keys[source]["answer"])-65]
            require(answer_code(stimuli[label]["choices"], expected) == data["answer"], label)
            require(r["answer"] in list("ABCD") and r["confidence"] in ("decisive", "lean", "guess"), label)
            probe[source, g] = (label, r["answer"] == data["answer"], r["confidence"])
    outputs = []
    references = sources()[0]
    batch = load(run / "bank/batches/submission.json")
    drafts = dict(zip(["DP4", "DP6", "SA1", "SA4"], batch, strict=True))
    require(sorted(k for pair in pairs for k in pair) == sorted(packet) and len(packet) == 8, "Follow-up pairs")
    for left, right in pairs:
        slot = mapping[left]["slot"]
        require(mapping[right]["slot"] == slot and mapping[left]["origin"] != mapping[right]["origin"], slot)
        match, review = matches[left], judgments[left]
        require(match["right"] == review["right"] == right and match["match"] in ("yes", "no"), slot)
        eligible = match["match"] == "yes"
        side = "L" if mapping[left]["origin"] == "draft" else "R"
        for k in (left, right):
            origin = mapping[k]["origin"]
            raw = drafts[slot] if origin == "draft" else references[slot, origin][0]
            solution = raw.get("solution", raw)
            q = packet[k]
            require(q["prompt"] == raw["prompt"] and q["passage"] == (raw.get("passage") or "")
                    and sorted(q["choices"]) == sorted(raw["choices"]), k)
            require(answer_code(q["choices"], solution["answer"]) == keys[k]["answer"]
                    and solution["explanation"] == keys[k]["explanation"], k)
            require(full[k]["answer"] == keys[k]["answer"], f"Investigate solve disagreement {k}")
            eligible &= full[k]["recognized"] == "no"
        result = verdict([review[d] for d in DIMENSIONS], side, eligible)
        for k in (left, right):
            record = dict(slot=slot, label=k, origin=mapping[k]["origin"], outcome=result,
                          difficulty=full[k]["difficulty"], bypass=full[k]["bypass"])
            for g in "TU":
                label, hit, confidence = probe[k, g]
                record.update({g: label, g+"_hit": hit, g+"_confidence": confidence})
            outputs.append(record)
    require({r["slot"] for r in outputs} == set(drafts), "Follow-up coverage")
    return outputs


def summarize(write=False):
    scores, outcomes = evaluate()
    for name, data in [("scores", scores), ("outcomes", outcomes), ("followup", followup())]:
        ordered = sorted(data, key=lambda r: (r["slot"], r.get("origin", "")))
        path = TRIAL / f"{name}.csv"
        if write:
            with path.open("x", newline="") as out:
                writer = csv.DictWriter(out, fieldnames=list(ordered[0]), lineterminator="\n")
                writer.writeheader()
                writer.writerows(ordered)
        require(rows(path) == [{k: str(v) for k, v in r.items()} for r in ordered], path)
    for column in ("outcome", "reversed_outcome", "agreement"):
        print(column, dict(Counter(r[column] for r in outcomes)))
    for origin in ("reference", "draft"):
        group = [r for r in scores if r["origin"] == origin]
        print(origin, "full correct", sum(r["correct"] for r in group),
              "bypass flags", sum(r["bypass"] == "yes" for r in group),
              "difficulty", dict(Counter(r["difficulty"] for r in group)))
        print("second correct", sum(r["second_correct"] for r in group),
              "difficulty agreement", sum(r["difficulty"] == r["second_difficulty"] for r in group),
              "bypass agreement", sum(r["bypass"] == r["second_bypass"] for r in group))
        for p in "MN":
            print(p, dict(Counter((r[p+"_result"], r[p+"_confidence"]) for r in group)))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("freeze", "verify", "record", "check"), default="check", nargs="?")
    action = parser.parse_args().action
    if action == "freeze":
        make_trial()
    elif action == "verify":
        verify_files()
        print("Verified 24 sources, 24 original drafts, full and masked packets.")
    else:
        summarize(action == "record")
