from fastapi import APIRouter, Depends

from app.auth import CurrentUser, get_current_user
from app.readiness import compute_readiness
from app.schemas import ReadinessResponse
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(tags=["progress"])


@router.get("/readiness", response_model=ReadinessResponse)
async def get_readiness(
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> ReadinessResponse:
    attempts = await db.list_recent_attempts_for_user(user.id)
    overall, skills = compute_readiness(attempts)
    return ReadinessResponse(overall=overall, skills=skills)
