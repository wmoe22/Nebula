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

    async def get_user_entitlement(self, user_id: UUID, exam="ged") -> dict[str, Any]:
        return {**self.row, "user_id": str(user_id)}

    async def upsert_user_entitlement(
        self,
        user_id: UUID,
        *,
        exam: str = "ged",
        plan_tier: str,
        diagnostic_completed: bool | None = None,
        expires_at: str | None = None,
        billing_provider: str | None = None,
        product_id: str | None = None,
        external_customer_id: str | None = None,
        store_transaction: str | None = None,
        last_verified_at: str | None = None,
    ) -> dict[str, Any]:
        self.row = {
            "exam": exam,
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
            "store_transaction": store_transaction,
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
        json={"provider": "revenuecat", "product_id": "monthly"},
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
        revenuecat_product_id="annual,monthly",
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
                "product_id": "monthly",
                "expiration_at_ms": future_ms,
                "event_timestamp_ms": now_ms,
            }
        },
        headers={"Authorization": "Bearer whsec_test_123"},
    )
    assert grant_res.status_code == 200
    assert fake_db.row["plan_tier"] == "pro"

    previous_plan = client.post(
        "/study-hub/entitlement/webhook",
        json={"event": {
            "app_user_id": user_id, "type": "EXPIRATION", "product_id": "annual",
            "event_timestamp_ms": now_ms + 1,
        }},
        headers={"Authorization": "Bearer whsec_test_123"},
    )
    assert previous_plan.json() == {"status": "ignored"}
    assert fake_db.row["plan_tier"] == "pro"

    revoke_res = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "app_user_id": user_id,
                "type": "EXPIRATION",
                "product_id": "monthly",
                "event_timestamp_ms": now_ms + 1,
            }
        },
        headers={"Authorization": "Bearer whsec_test_123"},
    )
    assert revoke_res.status_code == 200
    assert fake_db.row["plan_tier"] == "free"


def test_verify_forwards_receipt_and_requires_active_entitlement(monkeypatch):
    import httpx

    app = create_app()
    db = FakeEntitlementSupabase()
    user = str(uuid4())
    app.dependency_overrides[get_supabase_client] = lambda: db
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co", supabase_jwt_secret=TEST_SECRET,
        revenuecat_secret_key="private", revenuecat_product_id="monthly, annual",
        revenuecat_ios_key="ios_key", revenuecat_android_key="android_key",
    )
    calls = []

    async def post(self, url, *, headers, json):
        assert url == "https://api.revenuecat.com/v1/receipts"
        assert json == {"app_user_id": user, "product_id": "annual", "fetch_token": "receipt"}
        platform = headers["X-Platform"]
        assert headers["Authorization"] == f"Bearer {platform}_key"
        calls.append(platform)
        expiry = datetime.now(timezone.utc) + timedelta(days=1 if platform == "ios" else -1)
        return httpx.Response(200, json={"subscriber": {"entitlements": {"pro": {
            "product_identifier": "annual", "expires_date": expiry.isoformat()
        }}}})

    monkeypatch.setattr(httpx.AsyncClient, "post", post)
    with TestClient(app) as client:
        def verify(provider, receipt):
            return client.post(
                "/study-hub/entitlement/verify",
                headers={"Authorization": f"Bearer {_token(user)}"},
                json={"product_id": "annual", "provider": provider, "receipt_data": receipt},
            )

        assert verify("apple", "").status_code == 400
        assert verify("google", "receipt").status_code == 402
        assert db.row["plan_tier"] == "free"
        assert verify("apple", "receipt").json()["plan_tier"] == "pro"
        assert calls == ["android", "ios"]


def test_sat_billing_scope(monkeypatch):
    import httpx

    app = create_app()
    db = FakeEntitlementSupabase()
    user = str(uuid4())
    settings = Settings(
        supabase_url="https://example.supabase.co", supabase_jwt_secret=TEST_SECRET,
        revenuecat_secret_key="private", revenuecat_product_id="monthly",
        revenuecat_sat_product_id="sat_month", billing_webhook_secret="test_hook",
        revenuecat_ios_key="ios_key",
    )
    app.dependency_overrides[get_supabase_client] = lambda: db
    app.dependency_overrides[get_settings] = lambda: settings
    now = datetime.now(timezone.utc)
    expiry = now + timedelta(days=30)
    grants = {"pro": {"product_identifier": "monthly", "expires_date": expiry.isoformat()}}

    store = {"is_sandbox": True, "store": "play_store", "store_transaction_id": "order1"}

    async def subscriber(self, url, **kwargs):
        return httpx.Response(200, json={"subscriber": {
            "entitlements": grants, "subscriptions": {"sat_month": store},
        }})

    monkeypatch.setattr(httpx.AsyncClient, "get", subscriber)
    monkeypatch.setattr(httpx.AsyncClient, "post", subscriber)
    path = "/study-hub/entitlement"
    headers = {"Authorization": f"Bearer {_token(user)}"}
    with TestClient(app) as client:
        def verify(exam, product):
            return client.post(path + "/verify?exam=" + exam, headers=headers, json={
                "product_id": product, "provider": "apple", "receipt_data": "receipt",
            })

        assert client.get(path + "?exam=unknown", headers=headers).status_code == 422
        assert verify("ged", "sat_month").status_code == 400
        assert verify("sat", "monthly").status_code == 400
        assert verify("sat", "sat_month").status_code == 402
        grants["sat_pro"] = {"product_identifier": "sat_month", "expires_date": expiry.isoformat()}
        store["store"] = "app_store"
        store["store_transaction_id"] = ""
        assert verify("sat", "sat_month").status_code == 502
        store["store_transaction_id"] = "order1"
        assert verify("sat", "sat_month").json()["exam"] == db.row["exam"] == "sat"
        assert client.post(path + "/restore?exam=sat", headers=headers).json()["plan_tier"] == "pro"
        assert db.row["store_transaction"] == "app_store:SANDBOX:order1"
        del grants["sat_pro"]
        assert client.post(path + "/restore?exam=sat", headers=headers).json()["plan_tier"] == "free"
        assert db.row["exam"] == "sat"
        event = dict(app_user_id=user, product_id="sat_month", type="RENEWAL", environment="SANDBOX",
                     event_timestamp_ms=int(now.timestamp()*1000),
                     expiration_at_ms=int(expiry.timestamp()*1000))

        def hook():
            return client.post(path + "/webhook", headers={"Authorization": "Bearer test_hook"},
                               json={"event": event}).json()["status"]

        assert hook() == "ignored"
        event["entitlement_ids"] = ["sat_pro"]
        # Late renewal for an account that no longer owns the purchase.
        assert hook() == "ok" and db.row["plan_tier"] == "free"
        grants["sat_pro"] = {"product_identifier": "sat_month", "expires_date": expiry.isoformat()}
        assert hook() == "ok"
        assert db.row["exam"] == "sat" and db.row["plan_tier"] == "pro"
        event["type"] = "EXPIRATION"
        del grants["sat_pro"]
        assert hook() == "ok"
        assert db.row["exam"] == "sat" and db.row["plan_tier"] == "free"
        event["type"] = "RENEWAL"
        event["environment"] = "PRODUCTION"
        assert hook() == "ignored"
        grants["sat_pro"] = {"product_identifier": "sat_month", "expires_date": expiry.isoformat()}
        store["is_sandbox"] = False
        assert verify("sat", "sat_month").status_code == 409
        settings.app_env = "production"
        event["environment"] = "SANDBOX"
        assert hook() == "ignored"
        # Production SAT must never use shared sandbox credentials.
        assert verify("sat", "sat_month").status_code == 503
        settings.app_env = "development"
        store["is_sandbox"] = True
        assert verify("sat", "sat_month").status_code == 200
        event.update(type="CANCELLATION", environment="SANDBOX")
        assert hook() == "ok" and db.row["plan_tier"] == "pro"
        store["refunded_at"] = now.isoformat()
        assert hook() == "ok" and db.row["plan_tier"] == "free"
        assert verify("sat", "sat_month").status_code == 402
        settings.revenuecat_sat_product_id = "monthly"
        assert not settings.products_for("ged") and not settings.products_for("sat")


def test_sat_transfer_checks_both_subscribers_and_exact_base_plan(monkeypatch):
    import httpx

    old, new = str(uuid4()), str(uuid4())
    app = create_app()
    settings = Settings(
        revenuecat_secret_key="mock", billing_webhook_secret="mock",
        revenuecat_sat_product_id="sat", revenuecat_sat_android_base_plan="month",
    )
    assert settings.products_for("sat") == {"sat", "sat:month"}
    assert not settings.sat_android_production_ready()
    db = FakeEntitlementSupabase()
    app.dependency_overrides[get_settings] = lambda: settings
    app.dependency_overrides[get_supabase_client] = lambda: db
    calls = []
    expiry = (datetime.now(timezone.utc) + timedelta(days=1)).isoformat()

    async def subscriber(self, url, **kwargs):
        account = url.split("/")[-1]
        calls.append(account)
        if account == old:
            return httpx.Response(200, json={"subscriber": {"entitlements": {}}})
        assert db.row["user_id"] == old and db.row["plan_tier"] == "free"
        return httpx.Response(200, json={"subscriber": {
            "entitlements": {"sat_pro": {"product_identifier": "sat:month", "expires_date": expiry}},
            "subscriptions": {"sat:month": {"is_sandbox": True, "store": "play_store", "store_transaction_id": "order1"}},
        }})

    monkeypatch.setattr(httpx.AsyncClient, "get", subscriber)
    event = {"type": "TRANSFER", "transferred_from": [old, old, "$RCAnonymousID:fixture"],
             "transferred_to": [new], "environment": "SANDBOX"}
    with TestClient(app) as client:
        invalid = client.post("/study-hub/entitlement/webhook",
                              json={"event": {**event, "transferred_to": new}},
                              headers={"Authorization": "Bearer mock"})
        assert invalid.status_code == 400
        assert calls == []
        res = client.post("/study-hub/entitlement/webhook", json={"event": event},
                          headers={"Authorization": "Bearer mock"})
        assert res.json() == {"status": "ok"}
        assert calls == [old, new]
        assert db.row["store_transaction"] == "play_store:SANDBOX:order1"
        assert db.row["exam"] == "sat" and db.row["user_id"] == new
        assert db.row["plan_tier"] == "pro"


def test_sat_refresh_recovers_missed_renewal_and_stops_after_lapse(monkeypatch):
    import httpx

    user = str(uuid4())
    now = datetime.now(timezone.utc)
    old = (now - timedelta(minutes=1)).isoformat()
    renewed = (now + timedelta(minutes=4)).isoformat()
    db = FakeEntitlementSupabase({
        "plan_tier": "pro", "expires_at": old, "product_id": "sat_month",
    })
    settings = Settings(
        supabase_url="https://example.supabase.co", supabase_jwt_secret=TEST_SECRET,
        revenuecat_secret_key="test", revenuecat_sat_product_id="sat_month",
    )
    app = create_app()
    app.dependency_overrides[get_supabase_client] = lambda: db
    app.dependency_overrides[get_settings] = lambda: settings
    calls = []
    grant = {"product_identifier": "sat_month", "expires_date": renewed}

    async def subscriber(self, url, **kwargs):
        assert url == f"https://api.revenuecat.com/v1/subscribers/{user}"
        calls.append(url)
        if len(calls) == 1:
            raise httpx.ConnectTimeout("unavailable")
        return httpx.Response(200, json={"subscriber": {
            "entitlements": {"sat_pro": grant},
            "subscriptions": {"sat_month": {"is_sandbox": True, "store": "play_store", "store_transaction_id": "order1"}},
        }})

    monkeypatch.setattr(httpx.AsyncClient, "get", subscriber)
    path = "/study-hub/entitlement?exam=sat"
    headers = {"Authorization": f"Bearer {_token(user)}"}
    with TestClient(app, headers=headers) as client:
        assert client.get("/study-hub/entitlement?exam=ged").json()["plan_tier"] == "free"
        assert not calls
        assert client.get(path).status_code == 502
        assert db.row["expires_at"] == old
        assert client.get(path).json()["plan_tier"] == "pro"
        assert db.row["expires_at"] == renewed
        assert db.row["user_id"] == user and db.row["exam"] == "sat"
        assert client.get(path).json()["plan_tier"] == "pro"
        assert len(calls) == 2
        db.row["expires_at"] = grant["expires_date"] = old
        assert client.get(path).json()["plan_tier"] == "free"
        assert db.row["plan_tier"] == "free"
        assert client.get(path).json()["plan_tier"] == "free"
        assert len(calls) == 3


def test_sat_ownership_rpc_uses_store_transaction_for_pro_and_null_for_free():
    import asyncio
    import json

    import httpx

    from app.supabase_client import SupabaseRestClient

    user = uuid4()
    requests = []

    def record(request):
        assert request.url.path == "/rest/v1/rpc/apply_verified_sat_entitlement"
        requests.append(json.loads(request.content))
        return httpx.Response(200, json={})

    async def exercise():
        settings = Settings(supabase_url="https://example.supabase.co")
        async with httpx.AsyncClient(transport=httpx.MockTransport(record)) as client:
            db = SupabaseRestClient(settings, client)
            for tier, transaction in (("pro", "play_store:SANDBOX:order1"), ("free", None)):
                await db.upsert_user_entitlement(
                    user, exam="sat", plan_tier=tier, store_transaction=transaction,
                    last_verified_at=datetime.now(timezone.utc).isoformat(),
                )

    asyncio.run(exercise())
    assert [r["p_store_transaction"] for r in requests] == ["play_store:SANDBOX:order1", None]
    assert all(r["p_user_id"] == str(user) and r["p_exam"] == "sat" for r in requests)


def test_production_sat_credentials_do_not_enable_ged_billing(monkeypatch):
    import httpx

    settings = Settings(
        _env_file=None, app_env="production", SUPABASE_URL="https://example.supabase.co",
        SUPABASE_ANON_KEY="anon", supabase_service_role_key="service",
        supabase_jwt_secret=TEST_SECRET, revenuecat_secret_key="", revenuecat_product_id="legacy",
        revenuecat_sat_product_id="nebula_sat_pro", revenuecat_sat_android_base_plan="monthly",
        revenuecat_sat_android_key="goog_sat", sat_billing_webhook_secret="sat-hook",
        billing_webhook_secret="ged-hook",
    )
    db = FakeEntitlementSupabase()
    app = create_app()
    app.dependency_overrides[get_settings] = lambda: settings
    app.dependency_overrides[get_supabase_client] = lambda: db
    user = str(uuid4())
    auth = {"Authorization": f"Bearer {_token(user)}"}
    path = "/study-hub/entitlement"
    calls = []
    store = {"is_sandbox": False, "store": "play_store", "store_transaction_id": "fixture"}

    async def subscriber(self, url, **kwargs):
        assert kwargs["headers"]["Authorization"] == "Bearer goog_sat"
        calls.append(url)
        return httpx.Response(200, json={"subscriber": {
            "entitlements": {"sat_pro": {
                "product_identifier": "nebula_sat_pro:monthly",
                "expires_date": (datetime.now(timezone.utc) + timedelta(days=1)).isoformat(),
            }},
            "subscriptions": {"nebula_sat_pro:monthly": store},
        }})

    monkeypatch.setattr(httpx.AsyncClient, "get", subscriber)
    monkeypatch.setattr(httpx.AsyncClient, "post", subscriber)
    with TestClient(app) as client:
        def hook(token, product, kind="RENEWAL"):
            event = dict(type=kind, app_user_id=user, environment="PRODUCTION",
                         product_id=product, entitlement_ids=["sat_pro"],
                         event_timestamp_ms=int(datetime.now(timezone.utc).timestamp()*1000))
            return client.post(path + "/webhook", json={"event": event},
                               headers={"Authorization": "Bearer " + token}).json()["status"]

        assert client.post(path + "/restore", headers=auth).json()["plan_tier"] == "free"
        assert hook("sat-hook", "legacy") == "ignored"
        assert hook("ged-hook", "nebula_sat_pro") == "ignored"
        assert hook("ged-hook", "", "TRANSFER") == "ignored"
        assert not calls and not db.row.get("exam")
        assert hook("sat-hook", "nebula_sat_pro") == "ok"
        assert db.row["exam"] == "sat"
        assert db.row["store_transaction"] == "play_store:PRODUCTION:fixture"
        purchase = dict(product_id="nebula_sat_pro", provider="google", receipt_data="fixture")
        assert client.post(path + "/verify?exam=sat", headers=auth, json=purchase).status_code == 200
        assert calls == [f"https://api.revenuecat.com/v1/subscribers/{user}",
                         "https://api.revenuecat.com/v1/receipts"]
        assert hook("sat-hook", "nebula_sat_pro", "CANCELLATION") == "ok"
        assert db.row["plan_tier"] == "pro"
        store["refunded_at"] = datetime.now(timezone.utc).isoformat()
        assert hook("sat-hook", "nebula_sat_pro", "CANCELLATION") == "ok"
        assert db.row["plan_tier"] == "free"
        assert client.post(path + "/verify?exam=sat", headers=auth, json=purchase).status_code == 402
