from datetime import datetime, timedelta, timezone
from typing import Any
from uuid import UUID, uuid4

import jwt
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app
from app.supabase_client import get_supabase_client

TEST_SECRET = "test-jwt-secret-with-sufficient-length-32b"


class FakeSyncSupabase:
    def __init__(self) -> None:
        self.batches: list[dict[str, Any]] = []
        self.restored_user_ids: list[UUID] = []

    async def restore_progress(self, user_id: UUID) -> dict[str, Any]:
        self.restored_user_ids.append(user_id)
        return {
            "exam_date": "2027-07-04",
            "daily_goal": 15,
            "lesson_results": [],
            "question_attempts": [],
            "daily_activity": [{"activity_date": "2026-11-26", "xp": 60, "minutes": 5}],
        }

    async def sync_progress(self, user_id: UUID, payload: dict[str, Any]) -> dict[str, int]:
        self.batches.append(payload)
        return {
            "synced_lessons": len(payload["lesson_results"]),
            "synced_attempts": len(payload["question_attempts"]),
            "synced_days": len(payload["daily_activity"]),
        }


def _token(sub: str) -> str:
    now = datetime.now(timezone.utc)
    return jwt.encode(
        {
            "sub": sub,
            "iss": "https://example.supabase.co/auth/v1",
            "aud": "authenticated",
            "iat": int(now.timestamp()),
            "exp": int((now + timedelta(hours=1)).timestamp()),
        },
        TEST_SECRET,
        algorithm="HS256",
    )


def test_progress_sync_requires_auth() -> None:
    app = create_app()
    client = TestClient(app)
    res = client.post("/progress/sync", json={})
    assert res.status_code == 401


def test_progress_restore_reads_the_authenticated_account() -> None:
    app = create_app()
    fake_db = FakeSyncSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)
    user_id = uuid4()

    assert client.get("/progress/restore").status_code == 401
    response = client.get(
        "/progress/restore",
        headers={"Authorization": f"Bearer {_token(str(user_id))}"},
        params={"user_id": str(uuid4())},
    )

    assert response.status_code == 200
    assert response.headers["cache-control"] == "private, no-store"
    assert response.json() == {
        "exam_date": "2027-07-04",
        "daily_goal": 15,
        "lesson_results": [],
        "question_attempts": [],
        "daily_activity": [{"activity_date": "2026-11-26", "xp": 60, "minutes": 5}],
    }
    assert fake_db.restored_user_ids == [user_id]


def test_progress_sync_persists_counts_and_preferences() -> None:
    app = create_app()
    fake_db = FakeSyncSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)
    headers = {"Authorization": f"Bearer {_token(str(uuid4()))}"}

    res = client.post(
        "/progress/sync",
        headers=headers,
        json={
            "exam_date": "2027-07-04",
            "daily_goal": 15,
            "lesson_results": [
                {
                    "id": "r1",
                    "lesson_id": str(uuid4()),
                    "xp": 60,
                    "accuracy": 90.0,
                    "completed_at": "2026-11-26T12:00:00Z",
                }
            ],
            "question_attempts": [
                {
                    "id": "a1",
                    "question_id": str(uuid4()),
                    "correct": False,
                    "attempted_at": "2026-11-26T12:00:00Z",
                    "next_review_at": "2026-11-27T12:00:00Z",
                    "review_stage": 0,
                }
            ],
            "daily_activity": [
                {"activity_date": "2026-11-26", "xp": 60, "minutes": 5}
            ],
        },
    )
    assert res.status_code == 200
    assert res.json() == {
        "synced_lessons": 1,
        "synced_attempts": 1,
        "synced_days": 1,
    }
    [batch] = fake_db.batches
    assert batch["exam_date"] == "2027-07-04"
    assert batch["daily_goal"] == 15
    assert batch["lesson_results"][0]["id"] == "r1"
    assert batch["question_attempts"][0]["id"] == "a1"
