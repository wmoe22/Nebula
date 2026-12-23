"""Idempotent seeding script for questionbank.exam_sets and questionbank.questions."""

from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import sys

import httpx

PRACTICE_SET_SLUGS = {f"jlpt_n5_generated_test_{number}" for number in (38, 39, 40)}

CATEGORY_TO_SKILL: dict[str, str] = {
    "Kanji Reading": "vocab",
    "Orthography": "vocab",
    "Contextually-defined Expressions": "vocab",
    "Paraphrases": "vocab",
    "Sentential Grammar 1": "grammar",
    "Sentential Grammar 1 (Selecting grammar form)": "grammar",
    "Sentential Grammar 2": "grammar",
    "Sentential Grammar 2 (Sentence composition)": "grammar",
    "Text Grammar": "grammar",
    "Comprehension (Short/Mid-size passages)": "reading",
    "Comprehension (Short passages)": "reading",
    "Comprehension (Mid-size passages)": "reading",
    "Information Retrieval": "reading",
    "Task-based Comprehension": "listening",
    "Comprehension of Key Points": "listening",
    "Verbal Expressions": "listening",
    "Quick Response": "listening",
}


def _load_env_defaults(repo_root: Path) -> None:
    for rel in (".env.local", "backend/.env", ".env"):
        fp = repo_root / rel
        if not fp.exists():
            continue
        for line in fp.read_text(encoding="utf-8").splitlines():
            stripped = line.strip()
            if not stripped or stripped.startswith("#") or "=" not in stripped:
                continue
            k, v = stripped.split("=", 1)
            k = k.strip()
            v = v.strip().strip("\"'")
            if k and k not in os.environ:
                os.environ[k] = v


def _resolve_supabase_creds() -> tuple[str, str]:
    url = os.environ.get("SUPABASE_URL") or os.environ.get("NEXT_PUBLIC_SUPABASE_URL")
    key = os.environ.get("SUPABASE_SERVICE_ROLE_KEY")
    if not url or not key:
        raise RuntimeError(
            "Missing SUPABASE_URL (or NEXT_PUBLIC_SUPABASE_URL) and "
            "SUPABASE_SERVICE_ROLE_KEY."
        )
    return url.rstrip("/"), key


def build_question_rows(exam_set_id: str, items: list[dict]) -> list[dict]:
    """Transform questionbank/gen JSON items into questionbank.questions rows."""
    rows: list[dict] = []
    for idx, q in enumerate(items, start=1):
        category = q["category"]
        if category not in CATEGORY_TO_SKILL:
            raise ValueError(f"Unknown category '{category}' in question '{q.get('id')}'.")

        choices = [
            {"order": str(c["order"]), "text": c["plainText"]}
            for c in q["choices"]
        ]
        answer_order = str(q["answer"])
        correct_text = next(
            (c["text"] for c in choices if c["order"] == answer_order),
            None,
        )
        if correct_text is None:
            raise ValueError(
                f"Answer order '{answer_order}' not found in choices for '{q.get('id')}'."
            )

        q_obj = q.get("question") or {}
        sub_obj = q.get("subsection") or {}
        inst_obj = sub_obj.get("instruction") or {}
        passage_obj = q.get("passage") or {}
        difficulty = str(q.get("difficulty") or "medium").strip().lower()
        if difficulty not in {"easy", "medium", "hard"}:
            raise ValueError(f"Invalid difficulty '{difficulty}' for '{q.get('id')}'.")

        rows.append(
            {
                "source_id": q["id"],
                "exam_set_id": exam_set_id,
                "order_index": int(q.get("order", idx)),
                "skill": CATEGORY_TO_SKILL[category],
                "category": category,
                "difficulty": difficulty,
                "instruction_ja": inst_obj.get("plainText"),
                "passage_ja": passage_obj.get("plainText"),
                "prompt_ja": q_obj["plainText"],
                "choices": choices,
                "correct_order": answer_order,
                "correct_answer": correct_text,
                "audio_url": q.get("audio"),
                "listening_script": q.get("listeningScript"),
                "image_urls": q.get("images") or q_obj.get("images") or [],
                "explanation": q.get("explanation"),
                "distractor_explanations": q.get("distractorExplanations") or {},
                "error_cause_map": q.get("errorCauseMap") or {},
                "concept_id": q.get("conceptId"),
                "vocab_ids": q.get("vocabIds") or [],
                "is_published": True,
            }
        )
    return rows


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--apply", action="store_true", help="Write to the configured Supabase project.")
    args = parser.parse_args()

    repo_root = Path(__file__).resolve().parent.parent
    paths = sorted((repo_root / "questionbank" / "gen").glob("*.json"))
    if not paths:
        print("No JSON files found under questionbank/gen/", file=sys.stderr)
        return 1

    batches = {}
    for path in paths:
        raw = json.loads(path.read_text(encoding="utf-8"))
        items = raw if isinstance(raw, list) else raw.get("questions", [])
        if not items:
            raise ValueError(f"{path.name} has no questions")
        batches[path.stem] = build_question_rows("", items)
    print(f"Validated {sum(map(len, batches.values()))} questions in {len(batches)} sets.")
    if not args.apply:
        return 0

    _load_env_defaults(repo_root)
    base_url, api_key = _resolve_supabase_creds()
    headers = {
        "apikey": api_key,
        "Authorization": f"Bearer {api_key}",
        "Content-Type": "application/json",
        "Accept-Profile": "questionbank",
        "Content-Profile": "questionbank",
    }

    with httpx.Client(timeout=30.0) as client:
        for slug, rows in batches.items():
            metadata = {
                "slug": slug,
                "title": slug.replace("_", " ").upper(),
                "jlpt_level": "N5",
                "is_free_diagnostic": slug.endswith("_test_1"),
                "is_practice": slug in PRACTICE_SET_SLUGS,
                "total_questions": len(rows),
                "time_limit_minutes": 90,
            }
            exam_url = f"{base_url}/rest/v1/exam_sets"
            lookup = {"slug": f"eq.{slug}"}
            # Preserve existing sets on retries. A new set stays hidden until
            # all of its questions are accepted in the bulk write below.
            create = client.post(
                exam_url,
                headers={**headers, "Prefer": "resolution=ignore-duplicates"},
                params={"on_conflict": "slug"},
                json={**metadata, "is_published": False},
            )
            create.raise_for_status()
            exam = client.get(exam_url, headers=headers, params={**lookup, "select": "id"})
            exam.raise_for_status()
            exam_id = exam.json()[0]["id"]

            questions = client.post(
                f"{base_url}/rest/v1/questions",
                headers={**headers, "Prefer": "resolution=merge-duplicates"},
                params={"on_conflict": "source_id"},
                json=[{**row, "exam_set_id": exam_id} for row in rows],
            )
            questions.raise_for_status()
            publish = client.patch(
                exam_url,
                headers=headers,
                params=lookup,
                json={**metadata, "is_published": True},
            )
            publish.raise_for_status()
            print(f"Published {len(rows)} questions for {slug}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
