from fastapi import APIRouter, Depends, Response

from app.auth import CurrentUser, get_current_user
from app.schemas import ProgressRestoreResponse, ProgressSyncRequest, ProgressSyncResponse
from app.supabase_client import SupabaseRestClient, get_supabase_client

router = APIRouter(prefix="/progress", tags=["progress"])


@router.get("/restore", response_model=ProgressRestoreResponse)
async def restore_progress(
    response: Response,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> ProgressRestoreResponse:
    snapshot = await db.restore_progress(user.id)
    response.headers["Cache-Control"] = "private, no-store"
    return ProgressRestoreResponse.model_validate(snapshot)


@router.post("/sync", response_model=ProgressSyncResponse)
async def sync_progress(
    body: ProgressSyncRequest,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> ProgressSyncResponse:
    counts = await db.sync_progress(user.id, body.model_dump(mode="json"))
    return ProgressSyncResponse.model_validate(counts)
