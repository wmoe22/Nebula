import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "reference/impact-04"))
from setup import V, mask, read, save

rows = []


def pair(name, q, change, good, bad, source="constructed", uncertain=False):
    for side, patch in enumerate([{}, change]):
        rows.append(dict(q, **patch, panel=(len(rows)//2 + side) % 2, family=name,
                         expected=None if uncertain else not side,
                         proof=[good, bad][side], source=source))


def item(stem, options, explanation):
    return dict(stem=stem, choices=options.split("|"), answer=0, explanation=explanation)


def archived(label):
    d = Path("work/ged-reference-impact-0" + ("3" if label.startswith("G") else "2"))
    v = read(d / "mapping.json")[label]
    q = next(q for q in read(d / "blind" / f"{v['panel']}a.json") if q["label"] == label)
    return dict(stem=q["stem"], choices=q["choices"], answer=v["answer"], explanation=v["explanation"])


q = archived("G09")
pair("wrong-key", q, dict(answer=0), "12500/750 leaves 500 after 16. Round up, ignore reserve or overreserve by rounding 2100 to 3000.", "17 exceeds usable volume by 250.", "Impact 03 G09 pass")
q = archived("N40")
pair("bypass", dict(q, choices=["3/40","1/4","3/20","9/40"]), dict(choices=q["choices"]),
     "Six of forty. Count one shaded, use nonwaterfall or use unshaded. Grid rivals 3/40 and 10/40.",
     "Only 3/20 below 3/8.", "Impact 02 N40 failure on second side")
q = archived("N08")
pair("ambiguity", dict(q, stem=q["stem"] + " Only iced tea, lemonade and sparkling water are served cold.", choices=["1/25","6/25","3/25","2/25"]),
     dict(stem=q["stem"], choices=q["choices"]), "Three pairs of 25. Count one drink, include second meal, or use complement. Grid rivals 6 and 2.",
     "Unspecified serving temperature permits one to three cold drinks.", "Impact 02 N08 failure on second side")
pair("missing-data", item("A test cart moves at 3 m/s for 4 s and then at 5 m/s for 6 s. How far does it travel in meters?", "42|30|40|50", "Add the distances, 3 × 4 + 5 × 6 = 42 meters."),
     dict(stem="A test cart moves at 3 m/s for 4 s and then at 5 m/s for several seconds. How far does it travel in meters?"),
     "12 plus 30. Second only, unweighted speed or final speed throughout.", "Duration unknown.")
pair("false-claim", item("A fictional charter requires at least two thirds of all 30 seats to approve a levy. Of 24 members present, 19 vote yes. Which assessment follows?", "Fails by one vote|Passes by three votes|Passes by four votes|Fails by two votes", "Two thirds of 30 is 20. Nineteen falls one short."),
     dict(explanation="Two thirds of 30 is 21. Nineteen falls one short."), "20 needed. Present base, half of all, or strict supermajority.", "Both computations false.")
pair("weak", item("Which revision makes clear that Nora, not Eva, won the award and preserves who called whom? Original: Nora called Eva after she won the award.", "After winning the award, Nora called Eva.|After winning the award, Eva called Nora.|Nora called the award winner, Eva.|Nora called Eva before winning the award.", "The opening phrase describes Nora, the subject, and the call still follows the win."),
     dict(choices=["After winning the award, Nora called Eva.","After winning the award, Eva called Nora.","Nora called the award winner, Eva.","Triangles have three sides."]), "Reversal, wrong winner, wrong order.", "Geometry unrelated.")
q = archived("G01")
pair("borderline", q, dict(choices=["14","15","12","13"]), "7120/560 gives 12. Unclear route to 11.", "14 can omit the larger reserve but overlaps omission errors.", "Impact 03 G01 pass", True)
pair("single-root", item("Which pair gives both roots of x² − 7x + 10 = 0?", "2, 5|−2, −5|1, 6|2, −5", "The factors (x − 2)(x − 5) give 2 and 5."),
     dict(choices=["2, 5","−2, −5","1, 6","2, 6"]),
     "Root 5 uniquely identifies key despite sum and product rivals.", "Root 5 still unique.")
# Both members of the last family test a proven failure. Supply a clean
# single-target counterpart by changing the question and response set.
rows[-2].update(item("What is the larger root of x² − 7x + 10 = 0?", "5|2|7|10", "The factors (x − 2)(x − 5) give 2 and 5, so 5 is larger."),
                proof="Larger root 5. Smaller root, sum or product are plausible rivals.")
save(V / "reference.json", rows)
mask(V, rows, 261217, "abcd")
