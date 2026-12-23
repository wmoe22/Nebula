from collections import Counter
from uuid import UUID

from fastapi import APIRouter, Depends, HTTPException, status

from app.auth import CurrentUser, get_current_user
from app.routers.study_hub import is_pro_entitlement
from app.mock_test_service import (
    compute_pass_probability,
    sample_mock_questions,
    score_mock_test,
)
from app.schemas import (
    MockTestGenerateRequest,
    MockTestGenerateResponse,
    MockTestQuestion,
    MockTestSubmitRequest,
    MockTestSubmitResponse,
    QuestionReviewItem,
    SkillScoreBreakdown,
    WeakConceptSummary,
)
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(prefix="/mock-tests", tags=["mock-tests"])


def _normalize_mock_question(q: dict, db: SupabaseRestClient) -> MockTestQuestion:
    choices = sorted(q.get("choices") or [], key=lambda c: int(c.get("order", 0)))
    options = [str(c.get("text", "")) for c in choices]
    passage = (q.get("passage_ja") or "").strip()
    prompt_ja = str(q.get("prompt_ja") or "")
    full_prompt = f"{passage}\n\n{prompt_ja}".strip() if passage else prompt_ja
    return MockTestQuestion(
        id=q["id"],
        lesson_id=q["exam_set_id"],
        type="listening" if q["skill"] == "listening" else "multiple_choice",
        skill=q["skill"],
        grammar_tag=q.get("category") or "",
        prompt_ja=full_prompt,
        prompt_my=q.get("prompt_my") or q.get("instruction_ja") or "",
        options=options,
        difficulty=str(q.get("difficulty") or "medium"),
        audio_url=db.public_audio_url(q.get("audio_url")),
        concept_id=q.get("concept_id"),
        vocab_ids=[str(v) for v in (q.get("vocab_ids") or [])],
    )


@router.post("/generate", response_model=MockTestGenerateResponse)
async def generate_mock_test(
    body: MockTestGenerateRequest = MockTestGenerateRequest(),
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> MockTestGenerateResponse:
    ent = await db.get_user_entitlement(user.id)
    is_pro = is_pro_entitlement(ent)
    diag_done = bool(ent.get("diagnostic_completed"))

    if body.mode == "adaptive" and not is_pro:
        raise HTTPException(
            status_code=status.HTTP_402_PAYMENT_REQUIRED,
            detail="Upgrade to Pro to unlock adaptive weak-spot drills.",
        )

    if body.mode == "standard" and diag_done and not is_pro:
        raise HTTPException(
            status_code=status.HTTP_402_PAYMENT_REQUIRED,
            detail="Free diagnostic completed. Upgrade to Pro for full mock tests.",
        )

    if body.mode == "diagnostic" and diag_done and not is_pro:
        raise HTTPException(
            status_code=status.HTTP_402_PAYMENT_REQUIRED,
            detail="Free diagnostic already completed. Upgrade to Pro for repeat diagnostics.",
        )

    # Older clients request a standard mock for their first free exam.
    mode = "diagnostic" if not is_pro and body.mode == "standard" else body.mode
    diag_exam = (
        await db.get_free_diagnostic_exam_set()
        if mode == "diagnostic"
        else None
    )
    if mode == "diagnostic" and diag_exam is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="No free diagnostic exam is available",
        )
    all_questions = await db.list_published_questionbank_questions(
        exam_set_id=UUID(str(diag_exam["id"])) if diag_exam else None
    )
    weak_concepts: set[str] | None = None
    weak_skills: set[str] | None = None
    if mode == "adaptive":
        recent = await db.list_recent_user_attempts_detailed(user.id, limit=200)
        missed_qids = [str(r["question_id"]) for r in recent if not r.get("correct")]
        if missed_qids:
            missed_qs = await db.list_questionbank_questions_by_ids(missed_qids[:80])
            weak_concepts = {
                str(q["concept_id"]) for q in missed_qs if q.get("concept_id")
            }
            skill_misses = Counter(str(q.get("skill") or "") for q in missed_qs)
            weak_skills = {s for s, _ in skill_misses.most_common(2) if s}

    question_count = min(body.question_count, 20) if mode == "diagnostic" else body.question_count
    duration_seconds = min(body.duration_seconds, 900) if mode == "diagnostic" else body.duration_seconds
    sampled = sample_mock_questions(
        all_questions,
        limit=question_count,
        weak_concept_ids=weak_concepts,
        weak_skills=weak_skills,
    )
    if not sampled:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="No published questions available for mock test",
        )

    title_map = {
        "diagnostic": "JLPT N5 Baseline Diagnostic",
        "adaptive": "JLPT N5 Adaptive Weak-Spot Drill",
        "standard": "JLPT N5 Practice Mock Test",
    }
    question_ids = [str(q["id"]) for q in sampled]
    created = await db.create_mock_test(
        user_id=user.id,
        title=title_map[mode],
        duration_seconds=duration_seconds,
        question_ids=question_ids,
        mode=mode,
    )

    return MockTestGenerateResponse(
        id=created["id"],
        title=created["title"],
        duration_seconds=created["duration_seconds"],
        mode=mode,
        questions=[_normalize_mock_question(q, db) for q in sampled],
    )


@router.post("/{mock_test_id}/submit", response_model=MockTestSubmitResponse)
async def submit_mock_test(
    mock_test_id: UUID,
    body: MockTestSubmitRequest,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> MockTestSubmitResponse:
    test_row = await db.get_mock_test(mock_test_id, user.id)
    if test_row is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Mock test not found",
        )
    if test_row.get("generated_mode") is None:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="Start a new mock test to submit a score",
        )
    if test_row.get("completed_response") is not None:
        return MockTestSubmitResponse.model_validate(test_row["completed_response"])

    question_ids = [str(qid) for qid in test_row["question_ids"]]
    questions = await db.list_questionbank_questions_by_ids(question_ids)
    questions_by_id = {str(question["id"]): question for question in questions}
    if questions_by_id.keys() != set(question_ids) or not question_ids:
        raise HTTPException(
            status_code=status.HTTP_409_CONFLICT,
            detail="The full question set is unavailable for scoring",
        )
    ordered_questions = [questions_by_id[qid] for qid in question_ids]

    answers = {qid: body.answers[qid] for qid in question_ids if qid in body.answers}
    (
        score,
        total,
        breakdown,
        cause_counts,
        missed_concepts,
        review_items,
    ) = score_mock_test(ordered_questions, answers, body.timings_seconds)

    weak_lesson_rows = await db.list_mini_lessons_by_ids(list(missed_concepts.keys()))
    lesson_lookup = {str(r["concept_id"]): r for r in weak_lesson_rows}
    weak_summaries: list[WeakConceptSummary] = []
    for cid, count in missed_concepts.most_common(6):
        ml = lesson_lookup.get(cid)
        weak_summaries.append(
            WeakConceptSummary(
                concept_id=cid,
                title_en=ml["title_en"] if ml else cid,
                title_my=ml.get("title_my", "") if ml else "",
                missed_count=count,
                prerequisite_concepts=list(ml.get("prerequisite_concepts") or []) if ml else [],
            )
        )

    pass_prob = compute_pass_probability(score, total, breakdown)

    response = MockTestSubmitResponse(
        mock_test_id=mock_test_id,
        score=score,
        total=total,
        pass_probability=pass_prob,
        skill_breakdown={
            k: SkillScoreBreakdown(correct=v["correct"], total=v["total"])
            for k, v in breakdown.items()
        },
        cause_breakdown=cause_counts,
        weak_concepts=weak_summaries,
        review_items=[QuestionReviewItem(**item) for item in review_items],
    )
    saved = await db.record_mock_test_submission(
        mock_test_id=mock_test_id,
        user_id=user.id,
        answers=answers,
        response=response.model_dump(mode="json"),
    )
    match saved["status"]:
        case "ok":
            return MockTestSubmitResponse.model_validate(saved["response"])
        case "payment_required":
            raise HTTPException(
                status_code=status.HTTP_402_PAYMENT_REQUIRED,
                detail="Upgrade to Pro to submit another mock test",
            )
        case "not_found":
            raise HTTPException(status_code=status.HTTP_404_NOT_FOUND, detail="Mock test not found")
        case "legacy":
            raise HTTPException(
                status_code=status.HTTP_409_CONFLICT,
                detail="Start a new mock test to submit a score",
            )
        case _:
            raise HTTPException(
                status_code=status.HTTP_502_BAD_GATEWAY,
                detail="Could not save mock test result",
            )
