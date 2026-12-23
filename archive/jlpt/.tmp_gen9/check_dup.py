import glob, json

EXISTING_STEMS = set()
EXISTING_SCRIPTS = set()
EXISTING_PASSAGES = set()

for p in glob.glob("questionbank/gen/jlpt_n5_generated_test_*.json"):
    with open(p, encoding="utf-8") as f:
        d = json.load(f)
    for q in d["questions"]:
        cat = q["category"]
        if cat not in ("Text Grammar", "Task-based Comprehension", "Comprehension of Key Points", "Verbal Expressions", "Quick Response"):
            EXISTING_STEMS.add(q["question"]["plainText"])
        if q.get("listeningScript"):
            EXISTING_SCRIPTS.add(q["listeningScript"])
        if q.get("passage"):
            EXISTING_PASSAGES.add(q["passage"]["plainText"])

if glob.glob("questionbank/jlpt_questions.json"):
    with open("questionbank/jlpt_questions.json", encoding="utf-8") as f:
        dq = json.load(f)
    qs = dq if isinstance(dq, list) else dq.get("questions", [])
    for q in qs:
        qt = q.get("question", {})
        pt = qt.get("plainText") if isinstance(qt, dict) else str(qt)
        if pt:
            EXISTING_STEMS.add(pt)

def verify_items(test_num, items):
    dups = []
    for idx, it in enumerate(items, 1):
        cat = it["category"]
        plain_q = it["question"].replace("<u>", "").replace("</u>", "")
        import re
        plain_q = re.sub(r"\([^\)]*\)", "", plain_q)
        if cat not in ("Text Grammar", "Task-based Comprehension", "Comprehension of Key Points", "Verbal Expressions", "Quick Response"):
            if plain_q in EXISTING_STEMS:
                dups.append((idx, cat, "STEM", plain_q))
            EXISTING_STEMS.add(plain_q)
        if it.get("listeningScript"):
            if it["listeningScript"] in EXISTING_SCRIPTS:
                dups.append((idx, cat, "SCRIPT", it["listeningScript"][:40]))
            EXISTING_SCRIPTS.add(it["listeningScript"])
    assert not dups, f"Test {test_num} duplicates found: {dups}"
