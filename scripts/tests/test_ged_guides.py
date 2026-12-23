"""Exercise rotation and evidence checks without loading private material."""

import hashlib
from contextlib import redirect_stdout
from io import StringIO
import sqlite3
import unittest
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

from scripts.authoring import ged_guides
from scripts.authoring.ged_guides import (
    index,
    inspect_groups,
    record,
    reserve,
    schema,
    verified,
)


def sample(n, group=None, source="Exercises", visual=False):
    return (
        f"a.md|{n}|1",
        "01",
        source,
        "initial",
        group or str(n),
        "inspect" if visual else "unknown",
        "scan.jpg",
        "<p>sample</p>",
        "",
    )


class GuideTests(unittest.TestCase):
    def setUp(self):
        self.db = sqlite3.connect(":memory:")
        self.db.row_factory = sqlite3.Row
        self.addCleanup(self.db.close)
        schema(self.db)
        self.rows = [sample(i) for i in range(51)]
        index(self.db, self.rows)

    def test_pick_includes_design_guidance_even_with_a_saved_guide(self):
        with TemporaryDirectory() as folder:
            out = Path(folder)
            (out / "guides").mkdir()
            (out / "guides/01.md").write_text("# Saved guide")
            db = out / "test.sqlite3"
            with sqlite3.connect(db) as conn:
                schema(conn)
                index(conn, self.rows)
            guidance = (ged_guides.ROOT / "agent_prompts/QUESTION_DESIGN.md").read_text()
            for flags in (["--preview"], []):
                output = StringIO()
                args = ["ged_guides.py", "pick", "01", "trial", *flags]
                with (
                    patch.multiple(ged_guides, OUT=out, DB=db),
                    patch("sys.argv", args),
                    redirect_stdout(output),
                ):
                    ged_guides.main()
                self.assertIn("# Saved guide", output.getvalue())
                self.assertIn(guidance, output.getvalue())
                self.assertIn("20 pointers", output.getvalue())
                with sqlite3.connect(db) as conn:
                    count = conn.execute("SELECT COUNT(*) FROM batches").fetchone()[0]
                    self.assertEqual(count, 0 if flags else 1)

    def test_rotation_survives_rebuild_and_replay(self):
        a = reserve(self.db, "01", "one", 20)
        index(self.db, reversed(self.rows))
        self.assertEqual(a, reserve(self.db, "01", "one", 20))
        b = reserve(self.db, "01", "two", 20)
        c = reserve(self.db, "01", "three", 20)
        self.assertFalse(set(a) & set(b))
        self.assertEqual(len(set(a + b + c)), 51)
        self.assertEqual(len(set(c)), 20)
        with self.assertRaises(ValueError):
            reserve(self.db, "01", "one", 7)

    def test_source_mix_and_shared_passage(self):
        index(
            self.db,
            [
                sample(1, "A", "Full test"),
                sample(2, "A", "Full test"),
                sample(3, "B", "Pretest"),
                sample(4),
                sample(5, source="Worked"),
                sample(6, visual=True),
            ],
        )
        ids = reserve(self.db, "01", "one", 5)
        self.assertEqual(len(ids), 5)
        self.assertEqual(len(set(ids) & {"a.md|1|1", "a.md|2|1"}), 1)
        self.assertEqual(len(reserve(self.db, "01", "two", 20)), 6)

    def test_inspection_includes_siblings_once(self):
        a = list(sample(2, "shared"))
        b = list(sample(3, "shared"))
        c = list(sample(10, "shared"))
        a[8] = b[8] = c[8] = "Shared passage"
        b[1] = "02"
        index(self.db, [c, b, a])
        text = StringIO()
        with redirect_stdout(text):
            inspect_groups(self.db, "01", [a[0], c[0]])
        body = text.getvalue()
        self.assertEqual(body.count("Shared passage"), 1)
        self.assertEqual(body.count("<p>sample</p>"), 3)
        self.assertLess(body.index(b[0]), body.index(c[0]))

    def test_no_direct_match(self):
        self.assertEqual(reserve(self.db, "03", "one", 20), [])
        with self.assertRaises(ValueError):
            reserve(self.db, "01", "two", 0)

    def test_distinguish_selected_and_used(self):
        ref = reserve(self.db, "01", "one", 1)[0]
        self.assertEqual(self.db.execute("select count(*) from used").fetchone()[0], 0)
        for _ in range(2):
            record(self.db, "01", "one", "item", ref, "checked")
        self.assertEqual(self.db.execute("select count(*) from used").fetchone()[0], 1)
        with self.assertRaises(ValueError):
            record(self.db, "01", "one", "item", ref, "conflicting")
        with self.assertRaises(ValueError):
            record(self.db, "02", "one", "other", ref, "checked")

    def test_usage_requires_current_correct_catalog_group(self):
        with TemporaryDirectory() as tmp:
            root = Path(tmp)
            src = root / "Math Questions/a.md"
            src.parent.mkdir()
            src.write_text("one\ntwo")
            digest = hashlib.sha256(src.read_bytes()).hexdigest()
            catalog = root / "catalog.csv"
            catalog.write_text(
                "task,status,file,question,start,end,pages,sha256\n"
                f"01,verified,Math Questions/a.md,Q1,1,2,p1,{digest}\n"
                f"01,held,Math Questions/a.md,Q2,1,2,p1,{digest}\n"
            )

            def check(n=1, q="Q1"):
                return verified("01", f"Math Questions/a.md|{n}|1", q, catalog, root)

            self.assertEqual(check(2), digest)
            with self.assertRaises(ValueError):
                check(q="Q2")
            with self.assertRaises(ValueError):
                check(3)
            src.write_text("changed")
            with self.assertRaises(ValueError):
                check()
