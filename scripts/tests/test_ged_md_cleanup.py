import unittest
from scripts.ged_md_cleanup.build import clean, canonical, START, END


class MarkdownCleanup(unittest.TestCase):
    def test_split(self):
        body, stats, edits, _ = clean(
            ["   - A. $45 B. $33", "C. $23", "D. $10"], {"split": {1}}
        )
        self.assertEqual(
            body, "- **A.** $45\n- **B.** $33\n- **C.** $23\n- **D.** $10\n"
        )
        self.assertEqual(stats["choice_rows"], 4)
        self.assertEqual(edits, [(1, "split")])

    def test_guard_join(self):
        lines = [
            "1. Find the rate",
            "",
            "of the car.",
            "2. Keep this item",
            "A. now",
            "B. never",
        ]
        body, stats, _, _ = clean(lines, {"join": set(range(1, 7))})
        self.assertIn("rate of the car.", body)
        self.assertEqual(stats["joined"], 1)

    def test_math_and_table(self):
        lines = [
            "|A. 1 B. 2|",
            "|---|",
            "|x<sup>2</sup>|",
            START,
            "x/2<br>+1<br>" + END,
        ]
        body, _, _, _ = clean(lines, {"join": set(range(1, 6)), "split": {1}})
        self.assertIn("\n".join(lines[:3]), body)
        self.assertIn("x/2\n+1", body)
        self.assertNotEqual(canonical(body), canonical(body.replace("x/2", "x/3")))

    def test_empty_options(self):
        body, _, _, flags = clean(["- A. ", "B.", "C.", "D."], {})
        self.assertEqual(len(flags), 4)
        self.assertIn("D.", body)

    def test_ocr_page(self):
        body, _, _, _ = clean(["O A. text", "O B. other", "July       22"], {}, 1)
        self.assertIn("- **A.** text\n- **B.** other", body)
        self.assertIn("July       22", body)

    def test_inline_options(self):
        body, _, _, _ = clean(["1. Which value? A. 5 B. 6 C. 7 D. 8"], {})
        self.assertIn("Which value?\n\n- **A.** 5\n- **B.** 6", body)
        body, _, _, flags = clean(["A. 1 B. 2 D. 4"], {"split": {1}})
        self.assertIn(1, flags)
        self.assertIn("A. 1 B. 2 D. 4", body)

    def test_repeated_labels_block_export(self):
        with self.assertRaisesRegex(ValueError, "Repeated answer"):
            clean(["- a. one", "- a. two", "- a. three", "- a. four"], {})

    def test_original_letters_survive_with_no_sorting(self):
        body, _, _, _ = clean(["- C. cat", "- D. dog"], {})
        self.assertEqual(body, "- **C.** cat\n- **D.** dog\n")
