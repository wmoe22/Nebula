from fastapi import APIRouter, Depends

from app.auth import CurrentUser, get_current_user
from app.schemas import ProgressSyncRequest, ProgressSyncResponse
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(prefix="/progress", tags=["progress"])


@router.post("/sync", response_model=ProgressSyncResponse)
async def sync_progress(
    body: ProgressSyncRequest,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> ProgressSyncResponse:
    counts = await db.sync_progress(user.id, body.model_dump(mode="json"))
    return ProgressSyncResponse.model_validate(counts)
