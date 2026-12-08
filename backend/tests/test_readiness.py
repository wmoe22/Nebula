from datetime import datetime, timedelta, timezone
from typing import Any
from uuid import UUID, uuid4

import jwt
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app
from app.supabase_client import get_supabase_client

TEST_SECRET = "test-jwt-secret-with-sufficient-length-32b"


class FakeReadinessSupabase:
    def __init__(self, attempts: list[dict[str, Any]]) -> None:
        self._attempts = attempts

    async def list_recent_attempts_for_user(self, user_id: UUID) -> list[dict[str, Any]]:
        return self._attempts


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


def test_readiness_requires_auth() -> None:
    app = create_app()
    client = TestClient(app)
    response = client.get("/readiness")
    assert response.status_code == 401


def test_readiness_computes_per_skill_and_overall() -> None:
    app = create_app()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: FakeReadinessSupabase(
        [
            {"skill": "vocab", "correct": True},
            {"skill": "vocab", "correct": True},
            {"skill": "grammar", "correct": True},
            {"skill": "grammar", "correct": False},
        ]
    )
    client = TestClient(app)
    response = client.get(
        "/readiness",
        headers={"Authorization": f"Bearer {_token(str(uuid4()))}"},
    )
    assert response.status_code == 200
    body = response.json()
    assert body["overall"] == 75
    by_skill = {item["skill"]: item for item in body["skills"]}
    assert by_skill["vocab"]["accuracy"] == 100
    assert by_skill["grammar"]["accuracy"] == 50
    assert by_skill["reading"]["attempts"] == 0
