"""Recheck the two specific market shortcuts on archived calibration choices."""
import json
import re
from collections import Counter
from pathlib import Path

runs = Path(__file__).resolve().parents[2]
items = json.loads((runs / 'v2-source-01/review/calibration.json').read_text())
for index, expected in [(0, ('ABD', 'BD')), (2, ('D', 'D'))]:
    choices = items[index]['choices']
    rows = {}
    for letter, text in zip("ABCD", choices, strict=True):
        start, end = map(int, re.findall(r'\d+', text))
        rows[letter] = (start, end, 'Cedar Market moving ahead' in text)
    leader = ''.join(k for k, v in rows.items() if v[2])
    july = ''.join(k for k, v in rows.items() if v[1:] == (1, True))
    if (leader, july) != expected:
        raise ValueError(rows)
    common = tuple(Counter(col).most_common(1)[0][0] for col in zip(*rows.values()))
    print(index + 1, 'leader only', leader, 'July gap and leader', july,
          'most frequent components', [k for k, v in rows.items() if v == common])
