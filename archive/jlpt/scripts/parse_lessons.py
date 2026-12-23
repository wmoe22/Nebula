import re
import json
from pathlib import Path

def guess_pos(ja, gloss):
    ja_s = ja.strip()
    if ja_s.startswith("〜") and any(c in ja_s for c in ["人", "歳", "時", "分", "日", "月", "年", "円", "番", "枚", "台", "つ", "回", "本", "冊", "階", "匹", "個", "杯", "度", "週間", "か月", "時間"]):
        return "counter"
    if any(p in gloss for p in ["particle", "ဝိဘတ်"]):
        return "particle"
    if ja_s.endswith("ます") or ja_s.endswith("う") or ja_s.endswith("く") or ja_s.endswith("ぐ") or ja_s.endswith("す") or ja_s.endswith("つ") or ja_s.endswith("ぬ") or ja_s.endswith("ぶ") or ja_s.endswith("む") or ja_s.endswith("る"):
        if "〜" not in ja_s and len(ja_s) >= 2:
            # Heuristic, refined later
            pass
    if ja_s.endswith("い") and ("［い］" in ja_s or "[い]" in ja_s):
        return "adj"
    if "［な］" in ja_s or "[な]" in ja_s or ja_s.endswith("（な）"):
        return "adj"
    if any(w in ja_s for w in ["は", "が", "を", "に", "へ", "で", "と", "から", "まで", "の", "も", "や", "か", "ね", "よ"]) and len(ja_s) <= 3:
        return "particle"
    return "noun"

def parse_lesson_md(text):
    lines = text.splitlines()
    title = lines[0].lstrip("#").strip("* ").strip() if lines else ""
    
    func_topic = ""
    section = None
    grammar_raw = []
    vocab_raw = []
    kanji_raw = []
    terms_raw = []
    notes_raw = []
    
    for line in lines[1:]:
        s = line.strip()
        if s.startswith("* **functional_topic:**") or s.startswith("* **functional_topic**:"):
            func_topic = re.sub(r'^\*\s*\*\*functional_topic:?\*\*:?\s*', '', s).strip()
            continue
        m_sec = re.match(r'^###\s+\*{0,2}(.+?)\*{0,2}\s*$', s)
        if m_sec:
            sec_name = m_sec.group(1).lower()
            if "grammar" in sec_name:
                section = "grammar"
            elif "vocab" in sec_name:
                section = "vocab"
            elif "kanji" in sec_name:
                section = "kanji"
            elif "burmese" in sec_name:
                section = "terms"
            elif "teaching" in sec_name:
                section = "notes"
            else:
                section = None
            continue
        
        if not s or s == "---":
            continue
            
        if section == "grammar":
            grammar_raw.append(s)
        elif section == "vocab":
            if s.startswith("|") and not re.match(r'^\|\s*[:\-]+\s*\|', s) and "Japanese" not in s:
                cols = [c.strip() for c in s.strip("|").split("|")]
                if len(cols) >= 3:
                    vocab_raw.append({
                        "ja": cols[0],
                        "reading": cols[1],
                        "my": cols[2]
                    })
        elif section == "kanji":
            # * **私** (わたし — I / me) or * **私** (わたし)
            m_k = re.match(r'^[\*\-]\s+\*{0,2}([^*\s(]+)\*{0,2}\s*\(([^)]+)\)', s)
            if m_k:
                ch = m_k.group(1).strip()
                inner = m_k.group(2).split("—")[0].split("-")[0].strip()
                readings = [r.strip() for r in re.split(r'[/,、]', inner) if r.strip()]
                kanji_raw.append({"char": ch, "readings": readings})
            else:
                # Fallback if no kanji or special note
                m_k2 = re.match(r'^[\*\-]\s+(.+)$', s)
                if m_k2 and len(m_k2.group(1)) < 30:
                    pass
        elif section == "terms":
            # * **ဝိဘတ် (/ပစ္စည်း)** — Particle
            m_t = re.match(r'^[\*\-]\s+\*{0,2}(.+?)\*{0,2}\s*[—\-–:]+\s*(.+)$', s)
            if m_t:
                terms_raw.append({"term_my": m_t.group(1).strip("* "), "concept": m_t.group(2).strip()})
        elif section == "notes":
            notes_raw.append(s)
            
    return {
        "title": title,
        "functional_topic": func_topic,
        "grammar_raw": grammar_raw,
        "vocab_raw": vocab_raw,
        "kanji_raw": kanji_raw,
        "terms_raw": terms_raw,
        "notes_raw": notes_raw
    }

idx = json.loads(Path("work/chunk_index.json").read_text(encoding="utf-8"))
out_dir = Path("work/parsed")
out_dir.mkdir(parents=True, exist_ok=True)

for book in ["learn1", "learn2"]:
    for lkey, chunks in sorted(idx[book].items(), key=lambda x: int(x[0])):
        parts = []
        src_files = []
        for c in chunks:
            src_files.append(c["file"])
            lines = (Path("work") / book / c["file"]).read_text(encoding="utf-8").splitlines()
            parts.append("\n".join(lines[c["start_line"] - 1 : c["end_line"]]))
        parsed = parse_lesson_md("\n".join(parts))
        parsed["book"] = book
        parsed["lesson"] = int(lkey)
        parsed["source_chunks"] = sorted(list(set(src_files)))
        (out_dir / f"{book}_{lkey}.json").write_text(json.dumps(parsed, ensure_ascii=False, indent=2), encoding="utf-8")

print("Parsed all 37 lessons into work/parsed/")
