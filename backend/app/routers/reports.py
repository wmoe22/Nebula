from uuid import UUID

from fastapi import APIRouter, Depends, HTTPException, status

from app.auth import CurrentUser, get_current_user
from app.schemas import QuestionReportRequest, QuestionReportResponse
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(prefix="/questions", tags=["questions"])


@router.post(
    "/{question_id}/report",
    response_model=QuestionReportResponse,
    status_code=status.HTTP_201_CREATED,
)
async def report_question(
    question_id: UUID,
    body: QuestionReportRequest,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> QuestionReportResponse:
    created = await db.create_question_report(
        question_id=question_id,
        user_id=user.id,
        reason=body.reason,
        note=body.note,
    )
    if created["status"] == "not_found":
        raise HTTPException(status_code=404, detail="Question not found")
    if created["status"] == "rate_limited":
        raise HTTPException(
            status_code=429,
            detail="Too many reports. Try again later.",
            headers={"Retry-After": "3600"},
        )
    return QuestionReportResponse(
        id=created["id"],
        question_id=created["question_id"],
        reason=created["reason"],
        status=created["status"],
    )
