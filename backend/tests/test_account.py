from datetime import datetime, timedelta, timezone
from uuid import UUID, uuid4

import httpx
import jwt
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app
from app.supabase_client import get_supabase_client


def test_delete_account_uses_verified_identity_and_hides_upstream_errors() -> None:
    user_id = uuid4()
    settings = Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret="test-account-signing-secret-long-enough",
    )
    token = jwt.encode(
        {
            "sub": str(user_id),
            "iss": "https://example.supabase.co/auth/v1",
            "aud": "authenticated",
            "exp": datetime.now(timezone.utc) + timedelta(minutes=5),
        },
        settings.supabase_jwt_secret,
        algorithm="HS256",
    )
    deleted: list[UUID] = []

    class AuthAdmin:
        async def delete_auth_user(self, target: UUID) -> None:
            deleted.append(target)
            if len(deleted) > 1:
                raise httpx.ConnectError("internal upstream address")

    app = create_app()
    app.dependency_overrides[get_settings] = lambda: settings
    app.dependency_overrides[get_supabase_client] = AuthAdmin
    client = TestClient(app)
    headers = {"Authorization": f"Bearer {token}"}
    assert client.delete("/account").status_code == 401
    assert deleted == []

    response = client.request(
        "DELETE",
        "/account",
        headers=headers,
        json={"user_id": str(uuid4())},
    )
    assert response.status_code == 204
    assert deleted == [user_id]
    assert response.content == b""

    failed = client.delete("/account", headers=headers)
    assert failed.status_code == 502
    assert failed.json() == {"detail": "Unable to delete account"}
