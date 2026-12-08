from collections import Counter, defaultdict
from random import shuffle
from typing import Any


def sample_mock_questions(
    questions: list[dict[str, Any]],
    limit: int = 20,
    weak_concept_ids: set[str] | None = None,
    weak_skills: set[str] | None = None,
) -> list[dict[str, Any]]:
    by_skill: dict[str, list[dict[str, Any]]] = defaultdict(list)
    for q in questions:
        # Mock tests only render option-based and reorder exercises; drawing prompts have no options.
        if str(q.get("type") or "") == "kanji_draw":
            continue
        by_skill[str(q.get("skill") or "vocab")].append(q)

    def _priority_rank(item: dict[str, Any]) -> tuple[int, int]:
        cid = str(item.get("concept_id") or "")
        skill = str(item.get("skill") or "")
        weak_boost = 0
        if weak_concept_ids and cid in weak_concept_ids:
            weak_boost += 10
        if weak_skills and skill in weak_skills:
            weak_boost += 3

        raw = item.get("difficulty")
        if isinstance(raw, int):
            diff = raw
        else:
            mapping = {"easy": 1, "medium": 2, "hard": 3}
            s = str(raw or "1").strip().lower()
            diff = mapping[s] if s in mapping else (int(s) if s.isdigit() else 1)
        return (weak_boost, diff)

    # Prefer weak concepts and harder items with distinct grammar/concept tags within each skill bucket.
    ordered_buckets: dict[str, list[dict[str, Any]]] = {}
    for skill, items in by_skill.items():
        shuffle(items)
        ranked = sorted(items, key=_priority_rank, reverse=True)
        seen_tags: set[str] = set()
        primary: list[dict[str, Any]] = []
        secondary: list[dict[str, Any]] = []
        for item in ranked:
            tag = str(item.get("concept_id") or item.get("grammar_tag") or "")
            if tag and tag not in seen_tags:
                seen_tags.add(tag)
                primary.append(item)
            else:
                secondary.append(item)
        ordered_buckets[skill] = primary + secondary

    selected: list[dict[str, Any]] = []
    skill_cycle = ["vocab", "grammar", "reading", "listening"]
    if weak_skills:
        skill_cycle = sorted(
            skill_cycle,
            key=lambda s: 0 if s in weak_skills else 1,
        )
    while len(selected) < limit:
        added_in_round = False
        for skill in skill_cycle:
            bucket = ordered_buckets.get(skill, [])
            if bucket and len(selected) < limit:
                selected.append(bucket.pop(0))
                added_in_round = True
        if not added_in_round:
            break
    return selected


def score_mock_test(
    questions: list[dict[str, Any]],
    answers: dict[str, str],
    timings_seconds: dict[str, int] | None = None,
) -> tuple[int, int, dict[str, dict[str, int]], dict[str, int], Counter[str], list[dict[str, Any]]]:
    breakdown: dict[str, dict[str, int]] = {
        skill: {"correct": 0, "total": 0}
        for skill in ("vocab", "grammar", "reading", "listening")
    }
    cause_counts: dict[str, int] = {}
    missed_concepts: Counter[str] = Counter()
    review_items: list[dict[str, Any]] = []
    timings = timings_seconds or {}
    score = 0

    for q in questions:
        qid = str(q["id"])
        skill = str(q.get("skill") or "vocab")
        if skill not in breakdown:
            breakdown[skill] = {"correct": 0, "total": 0}
        breakdown[skill]["total"] += 1

        submitted = (answers.get(qid) or "").strip()
        expected = str(q.get("correct_answer") or "").strip()
        is_correct = bool(submitted and submitted == expected)
        elapsed = timings.get(qid)
        concept_id = q.get("concept_id")
        vocab_ids = q.get("vocab_ids") or []
        explanation = str(q.get("explanation_my") or q.get("explanation") or "")

        error_cause: str | None = None
        distractor_rationale: str | None = None

        if is_correct:
            score += 1
            breakdown[skill]["correct"] += 1
        else:
            cause_map = q.get("error_cause_map") or {}
            dist_map = q.get("distractor_explanations") or {}
            if not submitted:
                error_cause = "unanswered"
                distractor_rationale = "No option was selected before submission."
            else:
                error_cause = cause_map.get(submitted) or f"{skill}_error"
                distractor_rationale = dist_map.get(submitted)
            cause_counts[error_cause] = cause_counts.get(error_cause, 0) + 1
            if concept_id:
                missed_concepts[str(concept_id)] += 1

        review_items.append(
            {
                "question_id": qid,
                "skill": skill,
                "category": str(q.get("category") or q.get("grammar_tag") or ""),
                "prompt_ja": str(q.get("prompt_ja") or ""),
                "submitted_choice": submitted,
                "correct_answer": expected,
                "is_correct": is_correct,
                "error_cause": error_cause,
                "distractor_rationale": distractor_rationale,
                "explanation": explanation,
                "concept_id": str(concept_id) if concept_id else None,
                "vocab_ids": [str(v) for v in vocab_ids],
                "elapsed_seconds": int(elapsed) if elapsed is not None else None,
            }
        )

    return score, len(questions), breakdown, cause_counts, missed_concepts, review_items


def compute_pass_probability(score: int, total: int, breakdown: dict[str, dict[str, int]]) -> int:
    if total <= 0:
        return 0
    overall_pct = (score / total) * 100.0
    # JLPT N5 requires passing both overall (~80/180 = 44.4%) and sectional thresholds (~32%).
    sectional_ok = True
    for stats in breakdown.values():
        t = stats.get("total", 0)
        c = stats.get("correct", 0)
        if t > 0 and (c / t) < 0.32:
            sectional_ok = False
    prob = int(round(min(99.0, max(5.0, (overall_pct - 25.0) * 1.45))))
    if not sectional_ok:
        prob = min(prob, 45)
    return prob
