from unittest import TestCase
from scripts.authoring.ged_visual_index import cues


class VisualIndexTests(TestCase):
    def test_image_and_ocr(self):
        for source in (
            "![a figure](asset.jpg)",
            "**Picture text (unverified OCR)**",
            '<img src="scan">',
        ):
            self.assertIn("picture/OCR", cues(source))

    def test_source_types(self):
        self.assertIn("table", cues("Units\n| x | y |"))
        self.assertIn("graph/chart", cues("Refer to the scatterplot."))
        self.assertIn("document/image", cues("Use the two photographs."))
        self.assertIn("diagram", cues("Use this diagram."))

    def test_no_cue(self):
        self.assertEqual(cues("Read the paragraph again."), [])
