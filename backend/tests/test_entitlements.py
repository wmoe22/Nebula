from datetime import datetime, timedelta, timezone
from typing import Any
from uuid import UUID, uuid4

import jwt
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app
from app.supabase_client import get_supabase_client

TEST_SECRET = "test-jwt-secret-with-sufficient-length-32b"


class FakeEntitlementSupabase:
    def __init__(self, row: dict[str, Any] | None = None) -> None:
        self.row: dict[str, Any] = row or {
            "user_id": "",
            "plan_tier": "free",
            "diagnostic_completed": False,
            "expires_at": None,
        }

    async def get_user_entitlement(self, user_id: UUID) -> dict[str, Any]:
        return {**self.row, "user_id": str(user_id)}

    async def upsert_user_entitlement(
        self,
        user_id: UUID,
        *,
        plan_tier: str,
        diagnostic_completed: bool | None = None,
        expires_at: str | None = None,
        billing_provider: str | None = None,
        product_id: str | None = None,
        external_customer_id: str | None = None,
        last_verified_at: str | None = None,
    ) -> dict[str, Any]:
        self.row = {
            "user_id": str(user_id),
            "plan_tier": plan_tier,
            "diagnostic_completed": (
                diagnostic_completed
                if diagnostic_completed is not None
                else bool(self.row.get("diagnostic_completed"))
            ),
            "expires_at": expires_at,
            "billing_provider": billing_provider,
            "product_id": product_id,
            "external_customer_id": external_customer_id,
            "last_verified_at": last_verified_at,
        }
        return self.row


def _token(user_id: str) -> str:
    now = datetime.now(timezone.utc)
    payload = {
        "sub": user_id,
        "iss": "https://example.supabase.co/auth/v1",
        "aud": "authenticated",
        "iat": int(now.timestamp()),
        "exp": int((now + timedelta(hours=1)).timestamp()),
    }
    return jwt.encode(payload, TEST_SECRET, algorithm="HS256")


def test_expired_pro_entitlement_downgrades_to_free() -> None:
    app = create_app()
    expired = (datetime.now(timezone.utc) - timedelta(days=1)).isoformat()
    fake_db = FakeEntitlementSupabase(
        {
            "plan_tier": "pro",
            "diagnostic_completed": True,
            "expires_at": expired,
        }
    )
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)

    res = client.get(
        "/study-hub/entitlement",
        headers={"Authorization": f"Bearer {_token(str(uuid4()))}"},
    )
    assert res.status_code == 200
    body = res.json()
    assert body["plan_tier"] == "free"
    assert body["can_access_adaptive_drills"] is False


def test_verify_purchase_fails_closed_when_billing_unconfigured() -> None:
    app = create_app()
    fake_db = FakeEntitlementSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
        revenuecat_secret_key="",
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)

    res = client.post(
        "/study-hub/entitlement/verify",
        json={"provider": "revenuecat", "product_id": "jlpt_n5_pro_monthly"},
        headers={"Authorization": f"Bearer {_token(str(uuid4()))}"},
    )
    assert res.status_code == 503


def test_webhook_grants_and_revokes_pro() -> None:
    app = create_app()
    fake_db = FakeEntitlementSupabase()
    user_id = str(uuid4())
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
        billing_webhook_secret="whsec_test_123",
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)

    bad_res = client.post(
        "/study-hub/entitlement/webhook",
        json={"event": {"app_user_id": user_id, "type": "INITIAL_PURCHASE"}},
        headers={"Authorization": "Bearer wrong"},
    )
    assert bad_res.status_code == 401

    now = datetime.now(timezone.utc)
    now_ms = int(now.timestamp() * 1000)
    future_ms = int((now + timedelta(days=30)).timestamp() * 1000)
    grant_res = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "app_user_id": user_id,
                "type": "INITIAL_PURCHASE",
                "product_id": "jlpt_n5_pro_monthly",
                "expiration_at_ms": future_ms,
                "event_timestamp_ms": now_ms,
            }
        },
        headers={"Authorization": "Bearer whsec_test_123"},
    )
    assert grant_res.status_code == 200
    assert fake_db.row["plan_tier"] == "pro"

    revoke_res = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "app_user_id": user_id,
                "type": "EXPIRATION",
                "product_id": "jlpt_n5_pro_monthly",
                "event_timestamp_ms": now_ms + 1,
            }
        },
        headers={"Authorization": "Bearer whsec_test_123"},
    )
    assert revoke_res.status_code == 200
    assert fake_db.row["plan_tier"] == "free"
