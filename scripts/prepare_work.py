import re
import json
from pathlib import Path

def unescape_md(text):
    # Unescape common markdown escapes from exported markdown: \_, \), \!, \(
    text = text.replace('\\_', '_')
    text = text.replace('\\)', ')')
    text = text.replace('\\(', '(')
    text = text.replace('\\!', '!')
    return text

for book in ["learn1", "learn2"]:
    out_dir = Path("work") / book
    out_dir.mkdir(parents=True, exist_ok=True)
    for f in sorted(Path(book).glob("batch*.md")):
        raw = f.read_text(encoding="utf-8")
        cleaned = unescape_md(raw)
        (out_dir / f.name).write_text(cleaned, encoding="utf-8")

# Stitch learn1 Lesson 1 into work/pilot_learn1_1.md
idx = json.loads(Path("work/chunk_index.json").read_text(encoding="utf-8"))
l1_chunks = idx["learn1"]["1"]
stitched_parts = []
for c in l1_chunks:
    lines = (Path("work/learn1") / c["file"]).read_text(encoding="utf-8").splitlines()
    stitched_parts.append("\n".join(lines[c["start_line"] - 1 : c["end_line"]]))

Path("work/pilot_learn1_1.md").write_text("\n".join(stitched_parts), encoding="utf-8")
print("Prepared work/learn1, work/learn2, and work/pilot_learn1_1.md")
