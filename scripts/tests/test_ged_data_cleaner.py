import json
import unittest

from scripts.ged_data_cleaner.local import suggestions, verify
from scripts.ged_data_cleaner.runner import chunks, validate, identify, BANK


class CleanerTest(unittest.TestCase):
    def test_protected_format(self):
        text = (
            "~~~text\n##Practice Questions\nA sentence inside a fixed block. \n\n\n~~~\n"
            "    An indented sentence in code. \n"
            "> Visual needed — sample.pdf, PDF page 6, Question 2 \n"
            "| a | b | \nA sentence with a hard break.  \n"
            "A sentence ending in a slash.\\\n##Unknown\n"
        )
        self.assertEqual({}, suggestions(text.splitlines(True)))

    def test_allowlist(self):
        lines = ["##Practice Questions\r\n", "Here is a plain prose sentence. \r\n"]
        self.assertEqual(
            verify(lines, suggestions(lines)),
            ["## Practice Questions\r\n", "Here is a plain prose sentence.\r\n"],
        )
        for change in [{1: "Edited"}, {0: "## Practice  Questions\r\n"}, {0: ""}]:
            with self.assertRaises(ValueError):
                verify(lines, change)

    def test_chunks(self):
        lines = ["abc\n", "\n", "hello\n", "x" * 40, "last"]
        parts = list(chunks(lines, 8))
        self.assertEqual([s for a, b in parts for s in lines[a:b]], lines)
        self.assertTrue(all(b > a for a, b in parts))

    def test_checkpoint_tracks_source(self):
        job = (BANK / "a.md", "hash", ["text"], 0, 1)
        self.assertNotEqual(identify(job)[0], identify((job[0], "new", *job[2:]))[0])

    def test_model_cannot_supply_text(self):
        good = {"line": 2, "kind": "ocr"}

        def parse(events):
            return validate(json.dumps({"events": events}), ["a", "b", "\n", "c"], 1, 3)

        self.assertEqual(parse([good]), [good])
        for events in [
            [good, good],
            [dict(good, text="new")],
            [dict(good, kind="rewrite")],
            *[[dict(good, line=n)] for n in (True, 1, 3, 4, "2")],
        ]:
            with self.assertRaises(ValueError):
                parse(events)

    def test_unclosed_fence(self):
        self.assertEqual(
            {}, suggestions(["```text\n", "##Practice Questions\n", "\n", "\n"])
        )

    def test_pilot_is_separate(self):
        job = (BANK / "b.md", "hash", ["text"], 0, 1)
        pilot = identify(job, pilot=True)
        full = identify(job)
        self.assertNotEqual(pilot[0], full[0])
        self.assertNotIn("question_start", json.dumps(full[2]))
        self.assertIn("question_start", json.dumps(pilot[2]))

    def test_numbered_lines(self):
        from scripts.ged_data_cleaner.local import stem_candidates

        source = [
            "#### Question 3",
            "",
            "*Source: book*",
            "",
            "First stem?",
            "**Question 4** · GED example",
            "~~~text",
            "4. Second stem?",
            "**5.** Third stem?",
            "Questions 6 through 8 refer to the passage.",
        ]
        self.assertEqual([5, 8, 9], list(stem_candidates(source)))

    def test_guard_limits(self):
        from tempfile import TemporaryDirectory
        from pathlib import Path
        from scripts.ged_data_cleaner.guards import lock, reserve, check_scope

        with TemporaryDirectory() as d:
            folder = Path(d)
            with lock(folder), self.assertRaises(SystemExit):
                lock(folder)
            with self.assertRaises(SystemExit):
                check_scope({"new.md": "unknown"})
            with self.assertRaises(SystemExit):
                reserve(folder, "all", 379)
            for _ in range(2):
                reserve(folder, "all", 4)
            with self.assertRaises(SystemExit):
                reserve(folder, "all", 4)

    def test_invalid_checkpoint_is_never_reused(self):
        from tempfile import TemporaryDirectory
        from pathlib import Path
        from unittest.mock import patch
        from scripts.ged_data_cleaner import runner

        job = (BANK / "test.md", "hash", ["first"], 0, 1)
        with TemporaryDirectory() as d, patch.object(runner, "OUT", Path(d)):
            (Path(d) / "sections").mkdir()
            _, meta, _, result = identify(job)
            self.assertEqual("pending", runner.checkpoint_state(job)[0])
            for data in [
                {"meta": meta},
                {"meta": meta, "events": [{"line": 2, "kind": "ocr"}]},
                {"meta": meta, "events": [], "rejected": True},
                {"meta": {}, "events": []},
                {"meta": meta, "events": [{"line": 1, "kind": "passage_start"}]},
            ]:
                runner.save(result, data)
                with self.assertRaises(ValueError):
                    runner.checkpoint_state(job)
            runner.save(result, {"meta": meta, "rejected": True})
            self.assertEqual("rejected", runner.checkpoint_state(job)[0])
            runner.save(result, {"meta": meta, "events": []})
            self.assertEqual("valid", runner.checkpoint_state(job)[0])

    def test_prioritization_requires_physical_evidence(self):
        from scripts.ged_data_cleaner.local import evidence

        def check(kind, *lines):
            return evidence(lines, {"line": 1, "kind": kind})

        self.assertIsNone(
            check("duplicate", "An ordinary sentence with no visible repetition.")
        )
        self.assertIsNone(check("choice_sequence", "A. One", "B. Two", "C. Three"))
        self.assertIsNone(
            check(
                "missing_text", "A sentence   with a gap.", "> Visual needed — Test.pdf"
            )
        )
        self.assertTrue(check("missing_text", "A sentence   with a gap."))
        self.assertTrue(check("ocr", "ABCrDE"))
        self.assertTrue(check("choice_sequence", "A. One", "C. Three"))
        self.assertTrue(
            check(
                "duplicate", *(["Repeated passage with more than thirty letters."] * 2)
            )
        )

    def test_duplicate_json_fields_and_oversized_response(self):
        for raw in ('{"events":[],"events":[]}', " " * 33000 + '{"events":[]}', None):
            with self.assertRaises(ValueError):
                validate(raw, ["abc"], 0, 1)

    def test_retries(self):
        from scripts.ged_data_cleaner.runner import attempts, packet

        lines = ["one", "two"]
        good = '{"events":[]}'
        for done, values, numbers in [
            (0, [good], [1]),
            (1, ["invalid", good], [2, 3]),
            (0, ["bad"] * 5, [1, 2, 3]),
            (3, [], []),
        ]:

            def generate(payload):
                return values.pop(0), "stop"

            results = list(
                attempts(packet(lines, 0, 2), lines, 0, 2, False, done, generate)
            )
            self.assertEqual([r[0] for r in results], numbers)
            if done == 1:
                self.assertEqual(results[-1][2], "stop")

    def test_resume_attempt_history(self):
        from tempfile import TemporaryDirectory
        from pathlib import Path
        from unittest.mock import patch
        from scripts.ged_data_cleaner import runner

        job = (BANK / "test.md", "hash", ["first"], 0, 1)
        with TemporaryDirectory() as d, patch.object(runner, "OUT", Path(d)):
            (Path(d) / "sections").mkdir()
            _, meta, _, result = identify(job)
            runner.save(result, dict(meta=meta, rejected=True))
            self.assertEqual(runner.history(job), ("rejected", [], 1))
            runner.save(runner.attempt_path(result, 2), dict(meta=meta, events=[]))
            self.assertEqual(runner.history(job), ("valid", [], 2))
            runner.save(runner.attempt_path(result, 3), dict(meta=meta, rejected=True))
            with self.assertRaises(ValueError):
                runner.history(job)

    def test_remote_packet_must_match_pinned_input(self):
        from scripts.ged_data_cleaner.github_source import packets
        from scripts.ged_data_cleaner.runner import ROOT, digest

        file = "questionbank/Math Questions/Pretest.md"
        raw = b"Example excerpt\n"
        key, _, payload, _ = identify((ROOT / file, digest(raw), [raw.decode()], 0, 1))
        request = (key, file, 0, 1, False, 0)
        self.assertEqual(packets({file: raw}, [request])[0][1], payload)
        with self.assertRaises(ValueError):
            packets({file: b"Different text\n"}, [request])
        with self.assertRaises(ValueError):
            packets({file: raw}, [(key, file, 0, 2, False, 0)])

    def test_page_text_is_only_evidence(self):
        from unittest.mock import patch
        from scripts.ged_data_cleaner.references import locate

        lines = ["Source: GED Math.pdf, PDF page 2.", "Some   symbols are absent."]
        with patch(
            "scripts.ged_data_cleaner.references.pages",
            return_value=("sha", ["", "Some symbols are absent."]),
        ):
            self.assertEqual(locate(lines, 2)["matches"], [2])
            self.assertEqual(
                locate([lines[0], "Different sentence here."], 2)["status"],
                "not_located",
            )
            self.assertEqual(
                locate([lines[0], "## New section", lines[1]], 3)["status"], "uncited"
            )
