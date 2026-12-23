from pathlib import Path

ROOT = Path("work/ged-reference-impact-03")
TASKS = [
    "C1 pool lane markers from two rolls of line that may be joined, convert units",
    "C2 full sessions on a recording device after reserving storage",
    "C3 full aquarium refills after subtracting a water reserve, convert units",
    "C4 full training rotations from combined time blocks after deducting setup",
    "P1 independent random selection of a library book and a bookmark, each meeting a category",
    "P2 independent random selection of a bus departure and a seat, use a time cutoff and seat property",
    "P3 independent random selection of a seed packet and a garden plot, each meeting a category",
    "P4 independent random selection of a photograph and a frame, use a size threshold and a style",
    "Q1 variable h, two positive rational roots including a noninteger",
    "Q2 variable k, two negative rational roots including a noninteger",
    "Q3 variable u, opposite signs and two noninteger rational roots",
    "Q4 variable v, opposite signs with one positive integer and one negative noninteger root",
]
BASE = """Write six original standalone GED Math practice questions in English. Text only. Basic calculator allowed. No difficulty labels needed. Invent fresh data. Four distinct choices, one defensible answer and an accurate learner explanation per item.
C asks maximum complete outputs with a nonintegral quotient. P asks exact joint probability. Both selections independent and uniform within their own finite lists. Both favorable counts are nontrivial. Q asks for the complete pair of real roots of a quadratic with nonzero linear and constant terms using both coefficient relations.
Make the intended reasoning necessary. Identify the needed inputs and shortest defensible solution. Build each distractor from a distinct realistic misconception. Prevent shortcuts through magnitude, signs, wording or option patterns. For probability keep a credible rival when either event is hidden, including under each single-event bound. For capacity require the complete-output constraint. For roots require checking the pair. Create genuinely new contexts or mathematical structures and avoid cosmetic swaps. Explain why the operation works.
Skill checks for all slots: C combine the specified quantities and enforce the whole count. P keep a rival even if both list sizes are known and just one favorable count is hidden. Q neither the sum nor product alone should select the key.
Submit once to the adjacent file with suffix .json. JSON array in slot order with slot, stem, choices (four strings, C integers, P exact fractions, Q comma-separated pairs of integers or fractions), answer (zero-based index), explanation. Use plain notation. Do not edit submissions.
"""
DESIGN = """Before writing questions, save a short JSON array in the adjacent .plan.json file with slot, skill, scenario, information, operations, expected_answer and shortcut_tests per item. Write it in a separate tool call before composing the final items. No changes to the plan.
"""
ERRORS = """For every wrong choice supply a specific reproducible mistaken calculation or misconception yielding that choice. Include a private errors field in each submitted object mapping each wrong choice string to its derivation. Keep these notes out of learner text.
"""
if __name__ == "__main__":
    for arm in "ABCD":
        for i in range(2):
            path = ROOT / "authors" / f"{arm}{i}.txt"
            with path.open("x") as f:
                f.write(BASE + (DESIGN if arm in "CD" else "") + (ERRORS if arm in "BD" else "")
                        + "\n".join(TASKS[i::2]) + "\n")
