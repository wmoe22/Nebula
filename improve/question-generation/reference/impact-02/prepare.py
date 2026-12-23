"""Build only the eight isolated author briefs. Run from repository root once."""
from pathlib import Path

ROOT = Path("work/ged-reference-impact-02")
TASKS = [
    "C1 pottery glaze for complete tile sets", "C2 potting mix for complete planter trays",
    "C3 wax for complete candle packs", "C4 printing ink for complete poster runs",
    "P1 two independent random picks from a music playlist and a lighting preset list",
    "P2 separate random draws of a trail route and a picnic area",
    "P3 independent random assignments of an exhibit hall and a tour time",
    "P4 separate random draws of a meal voucher and a drink voucher",
    "Q1 variable m, positive linear coefficient", "Q2 variable t, negative linear coefficient",
    "Q3 variable w, negative linear coefficient", "Q4 variable z, positive linear coefficient",
]
BASE = """Write six original standalone GED Math practice questions in English for the assigned slots. Basic calculator allowed. Use concise text only. For each give four distinct choices, one defensible correct answer and an accurate learner explanation. Provide plausible wrong choices. Invent your own data. No difficulty labels needed.
C asks for the maximum whole number of complete outputs from a limited supply at a fixed amount per output. P asks for the exact probability of both specified independent events with equally likely outcomes within each list. Q asks for the complete pair of real roots of a quadratic in the specified variable.
Use plain numeric choices for C, exact fractions for P, two numbers separated by a comma for Q. Write a JSON array in slot order, each object with slot, stem, choices (four strings), answer (zero-based index), explanation. No other fields. Deliver your first submissions once without revisions.
"""
CUES = """Use these reference features. C uses whole-number supply and whole-number use per output with a nonintegral quotient, and states how many individual units each output contains. P combines one specified outcome from one list with a category covering multiple outcomes in the other, and both lists have equal length. Q has a monic quadratic with a nonzero constant alone on the right and the quadratic and linear terms on the left, and two opposite-sign integer roots.
"""
REASON = """Make the intended reasoning necessary. Identify the needed inputs and shortest defensible solution. Build each distractor from a distinct realistic misconception. Prevent shortcuts through magnitude, signs, wording or option patterns. For probability keep a credible rival when either event is hidden, including under each single-event bound. For capacity require the complete-output constraint. For roots require checking the pair. Create genuinely new contexts or mathematical structures and avoid cosmetic swaps. Explain why the operation works.
"""
if __name__ == "__main__":
    for arm in "BCRT":
        for i in range(2):
            prompt = BASE + (CUES if arm in "CT" else "") + (REASON if arm in "RT" else "")
            path = ROOT / "authors" / f"{arm}{i}.txt"
            with path.open("x") as stream:
                stream.write(prompt + "\n".join(TASKS[i::2]) + "\n")
