import csv
from pathlib import Path
import tempfile
import unittest

from scripts.benchmarking.ged_diagnostic import GROUPS, summary
from scripts.benchmarking.ged_quality import CURRENT_FIELDS, CRITERIA


class DiagnosticTest(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.path = Path(temp.name) / "review.csv"
        refs = ["brief_ref", "blind_ref", "second_ref", "audit_ref", "editor_ref"]
        for ref in refs:
            (self.path.parent / ref).write_text("test only")
        self.rows = []
        for subject, groups in GROUPS.items():
            for group in groups:
                for slot in group.split():
                    row = dict.fromkeys(CURRENT_FIELDS, "")
                    row.update(dict.fromkeys(CRITERIA, "5"))
                    row.update({ref: ref for ref in refs})
                    row.update(item_id=slot, slot=slot, subject=subject, revision="1", skill="fixture",
                               first_pass="new", critical="none", evidence="verified",
                               reference_verdict="COMPARABLE", reference_id="fixture",
                               reference_evidence="common operation", dependency_result="essential",
                               reasoning_steps="steps", required_inputs="data", stimulus_dependency="tested",
                               surviving_rival="alternative", reasoning_pattern=slot, operation_id=slot,
                               family_check="compared", review_a="PASS", review_b="PASS",
                               audit_result="PASS", set_result="PASS")
                    self.rows.append(row)

    def report(self):
        with self.path.open("w", newline="") as stream:
            writer = csv.DictWriter(stream, fieldnames=sorted(CURRENT_FIELDS))
            writer.writeheader()
            writer.writerows(self.rows)
        return summary(self.path)

    def test_fixed_denominator_and_safe_groups(self):
        self.assertEqual(self.report()["first_pass"], 24)
        self.rows.pop()
        self.rows[0]["set_result"] = "HOLD"
        self.rows[6]["review_b"] = "REPAIR"
        self.rows[7]["audit_result"] = "CRITICAL"
        self.rows[8]["audit_ref"] = "missing"
        r = self.report()
        self.assertEqual((r["denominator"], r["agreement"], r["first_pass"]), (24, 22, 14))
        self.assertEqual(r["critical_audits"], ["M12"])
        self.assertIn("M17", r["audit_or_evidence_pending"])

    def test_no_repaired_or_duplicate_first_pass(self):
        self.rows[0]["revision"] = "2"
        with self.assertRaises(ValueError):
            self.report()
        self.rows[0]["revision"] = "1"
        self.rows[1]["slot"] = self.rows[0]["slot"]
        with self.assertRaises(ValueError):
            self.report()

    def test_reused_review_and_missing_dependency(self):
        self.rows[6]["second_ref"] = "blind_ref"
        self.rows[7]["surviving_rival"] = ""
        self.rows[8]["operation_id"] = self.rows[9]["operation_id"]
        r = self.report()
        self.assertEqual((r["agreement"], r["first_pass"]), (23, 20))
