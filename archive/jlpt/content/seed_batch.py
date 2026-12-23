#!/usr/bin/env python3
"""Generate idempotent Supabase SQL seed from a validated batch directory."""

import csv
import json
import sys
import uuid
from pathlib import Path

NAMESPACE = uuid.UUID("a4f3c8e0-7c2b-4d1a-9f6e-1234567890ab")

MICRO_LESSON_TITLES = {
    1: ("語彙と漢字", "ဝေါဟာရနှင့် ခန်းဂျီး"),
    2: ("文法と助詞", "သဒ္ဒါနှင့် ဝိဘတ်များ"),
    3: ("文の組み立て・読解", "ဝါကျတည်ဆောက်ပုံနှင့် စာဖတ်ခြင်း"),
    4: ("聴解", "နားထောင်မှုစွမ်းရည်"),
}


def sql_str(value: str | None) -> str:
    if value is None:
        return "null"
    escaped = value.replace("'", "''")
    return f"'{escaped}'"


def deterministic_id(key: str) -> str:
    return str(uuid.uuid5(NAMESPACE, key))


def main() -> int:
    if len(sys.argv) != 2:
        print("Usage: seed_batch.py <batch_dir>", file=sys.stderr)
        return 2
    batch_dir = Path(sys.argv[1])
    out_sql = batch_dir / f"seed_{batch_dir.name}.sql"

    lines: list[str] = [
        f"-- Idempotent seed generated from {batch_dir.name}",
        "begin;",
        "",
    ]

    for json_path in sorted(batch_dir.glob("*_learn_cards.json")):
        unit_data = json.loads(json_path.read_text(encoding="utf-8"))
        u_num = int(unit_data["unit_sort_order"])
        unit_id = deterministic_id(f"unit:{u_num}")
        lines.append(
            "insert into public.units (id, level, sort_order, title_ja, title_my, version, published)\n"
            f"values ({sql_str(unit_id)}, 'N5', {u_num}, {sql_str(unit_data['unit_title_ja'])}, "
            f"{sql_str(unit_data['unit_title_my'])}, 1, false)\n"
            "on conflict (id) do update set\n"
            "  title_ja = excluded.title_ja,\n"
            "  title_my = excluded.title_my,\n"
            "  sort_order = excluded.sort_order;\n"
        )

        cards_json = json.dumps(unit_data["cards"], ensure_ascii=False)
        csv_files = sorted(batch_dir.glob(f"u{u_num:02d}_l*_*.csv"))
        for csv_path in csv_files:
            l_num = int(csv_path.name.split("_")[1][1:])
            lesson_id = deterministic_id(f"unit:{u_num}:lesson:{l_num}")
            title_ja, title_my = MICRO_LESSON_TITLES.get(
                l_num, (f"Lesson {l_num}", f"သင်ခန်းစာ {l_num}")
            )
            lesson_cards = cards_json if l_num == 1 else "[]"
            lines.append(
                "insert into public.lessons (id, unit_id, sort_order, title_ja, title_my, study_cards)\n"
                f"values ({sql_str(lesson_id)}, {sql_str(unit_id)}, {l_num}, "
                f"{sql_str(title_ja)}, {sql_str(title_my)}, {sql_str(lesson_cards)}::jsonb)\n"
                "on conflict (id) do update set\n"
                "  title_ja = excluded.title_ja,\n"
                "  title_my = excluded.title_my,\n"
                "  study_cards = excluded.study_cards;\n"
            )

            with csv_path.open("r", encoding="utf-8", newline="") as f:
                rows = list(csv.DictReader(f))
            for q_idx, row in enumerate(rows, start=1):
                q_id = deterministic_id(f"unit:{u_num}:lesson:{l_num}:q:{q_idx}")
                raw_opts = row["options"].strip()
                opts = (
                    json.loads(raw_opts)
                    if raw_opts.startswith("[")
                    else [s.strip() for s in raw_opts.split("|") if s.strip()]
                )
                opts_json = json.dumps(opts, ensure_ascii=False)
                audio = row["audio_path"].strip() or None
                lines.append(
                    "insert into public.questions (\n"
                    "  id, lesson_id, sort_order, type, skill, grammar_tag,\n"
                    "  prompt_ja, prompt_my, options, correct_answer, explanation_my, audio_path, status\n"
                    ")\n"
                    f"values ({sql_str(q_id)}, {sql_str(lesson_id)}, {q_idx}, "
                    f"{sql_str(row['type'])}, {sql_str(row['skill'])}, {sql_str(row['grammar_tag'])},\n"
                    f"  {sql_str(row['prompt_ja'])}, {sql_str(row['prompt_my'])}, "
                    f"{sql_str(opts_json)}::jsonb, {sql_str(row['correct_answer'])}, "
                    f"{sql_str(row['explanation_my'])}, {sql_str(audio)}, {sql_str(row['status'])})\n"
                    "on conflict (id) do update set\n"
                    "  prompt_ja = excluded.prompt_ja,\n"
                    "  prompt_my = excluded.prompt_my,\n"
                    "  options = excluded.options,\n"
                    "  correct_answer = excluded.correct_answer,\n"
                    "  explanation_my = excluded.explanation_my,\n"
                    "  audio_path = excluded.audio_path;\n"
                )

    lines.append("commit;")
    out_sql.write_text("\n".join(lines), encoding="utf-8")
    print(f"Generated {out_sql}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
