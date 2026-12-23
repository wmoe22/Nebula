import csv
import tempfile
import unittest
from pathlib import Path

from scripts.benchmarking.ged_benchmark import joint_probability_probe
from scripts.benchmarking.ged_quality import BLOCKERS, CRITERIA, CRITICAL, V1, WEIGHTS, evaluate, score


def replay(row):
    return score(row, historical=True)


class QualityTest(unittest.TestCase):
    def setUp(self):
        self.row = dict.fromkeys(WEIGHTS, "4")
        self.row.update(first_pass="new", evidence="Independent calculation", critical="none")

    def test_weights_and_routing(self):
        self.assertEqual(sum(WEIGHTS.values()), 100)
        self.assertEqual(replay(self.row), (80, "human check"))
        self.row.update(accuracy="5", explanation="5")
        self.assertEqual(replay(self.row), (85, "human review"))
        self.row.update(first_pass="repair")
        self.assertEqual(replay(self.row), (85, "revise"))

    def test_critical_overrides_total(self):
        self.row.update(dict.fromkeys(WEIGHTS, "5"))
        for code in BLOCKERS:
            self.assertEqual(replay(dict(self.row, critical=code)), (None, "block"))
        self.assertEqual(replay(dict(self.row, accuracy="2")), (91, "revise"))

    def test_labels_and_structural_match_never_change_routing(self):
        self.assertNotIn("difficulty", WEIGHTS)
        for changes in ({}, {"accuracy": "5", "explanation": "5"}, {"first_pass": "repair"},
                        {"critical": "bypass"}, {"evidence": ""}):
            row = dict(self.row, **changes)
            expected = replay(row)
            for label in ("", "easy", "medium", "hard", "0", "5"):
                self.assertEqual(replay(dict(row, difficulty=label, difficulty_observation=label,
                                            intended_difficulty="medium", structural_fidelity="missed")), expected)

    def test_correct_key_with_one_event_shortcut_is_blocked(self):
        row = dict.fromkeys(WEIGHTS, "5")
        flag = joint_probability_probe(["1/10", "3/10", "2/5", "1/2"], "1/10", "1/5")
        row.update(first_pass="pass", critical=flag,
                   evidence="P(A)=0.2 alone leaves only 0.1 among 0.1, 0.3, 0.4, 0.5 for P(A and B).")
        self.assertEqual(replay(row), (None, "block"))

    def test_csv_template_and_legacy_column_use_active_weights(self):
        with (V1.parent / "review.csv").open() as stream:
            current = next(csv.reader(stream))
        self.assertTrue(set(CRITERIA) <= set(current))
        fields = [k for k in current if k != "dependency"] + ["realism", "presentation"]
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "review.csv"
            for extra in ([], ["difficulty"]):
                with path.open("w", newline="") as stream:
                    writer = csv.DictWriter(stream, fieldnames=fields + extra)
                    writer.writeheader()
                    for i, label in enumerate(("", "easy", "medium", "hard")):
                        writer.writerow(dict(self.row, item_id=str(i), difficulty_observation=label,
                                             **dict.fromkeys(extra, "0")))
                self.assertEqual(list(evaluate(path, historical=True)), [(str(i), 80, "human check") for i in range(4)])

    def test_missing_and_invalid(self):
        for field in [*WEIGHTS, "evidence", "critical"]:
            self.assertEqual(replay(dict(self.row, **{field: ""})), (None, "pending"))
        with self.assertRaises(ValueError):
            replay(dict(self.row, reasoning="6"))

    def test_current_template(self):
        with (V1.parent / "review.csv").open() as stream:
            fields = next(csv.reader(stream))
        row = dict.fromkeys(fields, "")
        row.update(dict.fromkeys(CRITERIA, "5"))
        row.update(revision="1", brief_ref="brief", blind_ref="solve", operation_id="control",
                   skill="experimental-design", slot="1", family_check="Compared with prior ramps",
                   surviving_rival="Surface alone could explain the difference", item_id="q1", critical="none", evidence="Checked solution", first_pass="new",
                   reference_id="Science 16", reference_verdict="COMPARABLE",
                   reference_evidence="Both require isolating a second variable",
                   architecture_evidence="", subject="science", dependency_result="essential",
                   reasoning_pattern="identify confound", reasoning_steps="Compare trial conditions",
                   required_inputs="Height and surface", repeat_reason="",
                   stimulus_dependency="Without ramp heights the confound disappears")
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "review.csv"
            with path.open("w", newline="") as stream:
                writer = csv.DictWriter(stream, fieldnames=fields)
                writer.writeheader()
                writer.writerow(row)
            self.assertEqual(list(evaluate(path)), [("q1", 40, "PASS")])
            with path.open("a", newline="") as stream:
                csv.DictWriter(stream, fieldnames=fields).writerow(
                    dict(row, item_id="q2", operation_id="compare", reasoning_pattern=" Identify  CONFOUND ",
                         repeat_reason="Transfer from ramp height to temperature"))
            report = {}
            self.assertEqual(list(evaluate(path, report=report)),
                             [("q1", 40, "HOLD"), ("q2", 40, "PASS")])
            self.assertEqual(report, {("science", "identify confound"): ["q1", "q2"]})
        for field in ("reasoning_pattern", "reasoning_steps", "required_inputs",
                      "dependency_result", "stimulus_dependency"):
            self.assertEqual(score(dict(row, **{field: " "})), (40, "HOLD"))
        self.assertEqual(score(dict(row, dependency_result="bypass")), (None, "REJECT"))
        self.assertEqual(score(dict(row, dependency_result="unresolved")), (40, "HOLD"))
        self.assertEqual(score(dict(row, dependency_result="standalone",
                                    stimulus_dependency="Stem alone supplies dimensions")), (40, "PASS"))
        for code in CRITICAL:
            self.assertEqual(score(dict(row, critical=code)), (None, "REJECT"))
        for field in (*CRITERIA, "evidence", "critical"):
            self.assertEqual(score(dict(row, **{field: ""})), (None, "HOLD"))
        self.assertEqual(score(dict(row, first_pass="repair")), (40, "REPAIR"))
        self.assertEqual(score(dict(row, dependency="2")), (37, "REPAIR"))
        with self.assertRaises(ValueError):
            score(dict(row, alignment="6"))
        for marks, action in [("44445555", "PASS"), ("44444555", "REPAIR"),
                              ("33444444", "REPAIR"), ("33344444", "REJECT")]:
            row.update(zip(CRITERIA, marks))
            for label in ("", "easy", "hard"):
                self.assertEqual(score(dict(row, difficulty_observation=label)),
                                 (sum(map(int, marks)), action))

    def test_reference_decisions(self):
        row = dict.fromkeys(CRITERIA, "5")
        row.update(first_pass="new", critical="none", evidence="Verified",
                   reference_id="Math 31", reference_verdict="ABOVE",
                   reference_evidence="Reconciles counts across both displays",
                   architecture_evidence="")
        for verdict, action in [("ABOVE", "PASS"), ("COMPARABLE", "PASS"),
                                ("BELOW", "REPAIR"), ("", "HOLD"), ("UNMATCHED", "HOLD")]:
            self.assertEqual(replay(dict(row, reference_verdict=verdict)), (40, action))
        for field in ("reference_id", "reference_evidence"):
            self.assertEqual(replay(dict(row, **{field: " "})), (40, "HOLD"))
        row.update(reference_verdict="UNMATCHED", reference_id="",
                   reference_evidence="No matching response format",
                   architecture_evidence="Math profile permits plotting points")
        self.assertEqual(replay(row), (40, "PASS"))
        self.assertEqual(replay(dict(row, critical="wrong-key")), (None, "REJECT"))
        self.assertEqual(replay(dict(row, accuracy="2")), (37, "REPAIR"))
        with self.assertRaises(ValueError):
            replay(dict(row, reference_verdict="BETTER"))
        del row["reference_id"]
        with self.assertRaises(ValueError):
            replay(row)

    def test_current_header_is_mandatory(self):
        with (V1.parent / "review.csv").open() as stream:
            header = next(csv.reader(stream))
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "review.csv"
            for fields in [[f for f in header if not f.startswith("reference_")],
                           [f for f in header if f not in {"dependency_result", "reasoning_pattern", "repeat_reason"}],
                           header[:header.index("dependency_result")], header + ["critical"]]:
                path.write_text(",".join(fields) + "\n")
                with self.assertRaisesRegex(ValueError, "header"):
                    list(evaluate(path))
            with self.assertRaisesRegex(ValueError, "template"):
                score(self.row)
