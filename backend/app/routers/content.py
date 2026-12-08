from collections import defaultdict
from uuid import UUID

from fastapi import APIRouter, Depends, HTTPException, status

from app.auth import CurrentUser, get_optional_user
from app.schemas import LessonPack, QuestionItem, UnitPackResponse, UnitSummary
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(prefix="/content", tags=["content"])


@router.get("/units", response_model=list[UnitSummary])
async def list_units(
    _: CurrentUser | None = Depends(get_optional_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> list[UnitSummary]:
    rows = await db.list_published_units()
    return [UnitSummary.model_validate(row) for row in rows]


@router.get("/units/{unit_id}/pack", response_model=UnitPackResponse)
async def get_unit_pack(
    unit_id: UUID,
    _: CurrentUser | None = Depends(get_optional_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> UnitPackResponse:
    unit_row = await db.get_published_unit(unit_id)
    if unit_row is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail="Published unit not found",
        )

    lesson_rows = await db.list_lessons_for_unit(unit_id)
    lesson_ids = [str(row["id"]) for row in lesson_rows]
    question_rows = await db.list_published_questions_for_lessons(lesson_ids)

    questions_by_lesson: dict[str, list[QuestionItem]] = defaultdict(list)
    for row in question_rows:
        item = QuestionItem(
            id=row["id"],
            lesson_id=row["lesson_id"],
            sort_order=row["sort_order"],
            type=row["type"],
            skill=row["skill"],
            grammar_tag=row["grammar_tag"],
            prompt_ja=row["prompt_ja"],
            prompt_my=row["prompt_my"],
            options=row["options"],
            correct_answer=row["correct_answer"],
            explanation_my=row["explanation_my"],
            audio_url=db.public_audio_url(row.get("audio_path")),
        )
        questions_by_lesson[str(row["lesson_id"])].append(item)

    lessons = [
        LessonPack(
            id=row["id"],
            unit_id=row["unit_id"],
            sort_order=row["sort_order"],
            title_ja=row["title_ja"],
            title_my=row["title_my"],
            study_cards=row.get("study_cards") or [],
            questions=questions_by_lesson[str(row["id"])],
        )
        for row in lesson_rows
    ]

    return UnitPackResponse(
        unit=UnitSummary.model_validate(unit_row),
        lessons=lessons,
    )
