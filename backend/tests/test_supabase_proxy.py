import gzip

import httpx
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app


def test_supabase_proxy_forwards_method_path_query_headers_and_body(
    monkeypatch,
) -> None:
    captured: dict[str, object] = {}

    async def fake_request(
        self: httpx.AsyncClient,
        method: str,
        url: str,
        *,
        headers: dict[str, str] | None = None,
        content: bytes | None = None,
        timeout=None,
    ) -> httpx.Response:
        captured["method"] = method
        captured["url"] = url
        captured["headers"] = headers or {}
        captured["content"] = content
        return httpx.Response(
            status_code=200,
            content=gzip.compress(b'{"user": {"id": "123"}}'),
            headers={
                "content-type": "application/json",
                "content-encoding": "gzip",
                "access-control-allow-origin": "*",
            },
        )

    monkeypatch.setattr(httpx.AsyncClient, "request", fake_request)

    app = create_app()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
    )
    client = TestClient(app)

    with client:
        res = client.post(
            "/supabase/auth/v1/signup?redirect_to=app",
            json={"email": "a@b.com", "password": "secret"},
            headers={
                "apikey": "pub_key",
                "authorization": "Bearer pub_key",
                "origin": "http://localhost:3000",
                "accept-encoding": "br, zstd, gzip",
            },
        )

    assert res.status_code == 200
    assert res.json() == {"user": {"id": "123"}}
    assert captured["method"] == "POST"
    assert (
        captured["url"] == "https://example.supabase.co/auth/v1/signup?redirect_to=app"
    )
    forwarded_headers = {k.lower(): v for k, v in captured["headers"].items()}  # type: ignore[union-attr]
    assert forwarded_headers["apikey"] == "pub_key"
    assert forwarded_headers["accept-encoding"] == "gzip"
    assert forwarded_headers["authorization"] == "Bearer pub_key"
    assert "host" not in forwarded_headers
    assert "content-encoding" not in res.headers
    assert res.headers.get_list("access-control-allow-origin") == [
        "http://localhost:3000"
    ]


def test_supabase_proxy_returns_503_when_unconfigured() -> None:
    app = create_app()
    app.dependency_overrides[get_settings] = lambda: Settings(supabase_url="")
    client = TestClient(app)

    res = client.get("/supabase/auth/v1/health")
    assert res.status_code == 503


def _client(monkeypatch, captured):
    async def fake_request(
        self, method, url, *, headers=None, content=None, timeout=None
    ):
        captured["method"] = method
        captured["url"] = url
        captured["headers"] = headers or {}
        captured["content"] = content
        return httpx.Response(200, json={"ok": True})

    monkeypatch.setattr(httpx.AsyncClient, "request", fake_request)
    app = create_app()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co"
    )
    return TestClient(app)


def test_proxy_blocks_admin_rpc_storage_and_writes(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        blocked = [
            ("POST", "/supabase/auth/v1/admin/users", {"email": "x@y.z"}),
            ("DELETE", "/supabase/rest/v1/profiles?id=eq.1", None),
            ("POST", "/supabase/rest/v1/profiles", {"role": "admin"}),
            ("PATCH", "/supabase/rest/v1/user_entitlements", {"plan_tier": "pro"}),
            ("PATCH", "/supabase/rest/v1/exam_entitlements", {"plan_tier": "pro"}),
            ("POST", "/supabase/rest/v1/rpc/apply_exam_entitlement", {}),
            ("POST", "/supabase/rest/v1/rpc/apply_verified_sat_entitlement", {}),
            ("POST", "/supabase/rest/v1/rpc/grant_me_pro", {}),
            ("GET", "/supabase/storage/v1/object/public/private/x.mp3", None),
            ("GET", "/supabase/rest/v1/rpc/get_details", None),
            ("GET", "/supabase/rest/v1/profiles", None),
            ("POST", "/supabase/storage/v1/object/audio/x.mp3", b"data"),
            ("GET", "/supabase/realtime/v1/websocket", None),
            ("GET", "/supabase/auth/v1/signup", None),
            ("PUT", "/supabase/auth/v1/token", {}),
        ]
        for method, url, body in blocked:
            res = client.request(
                method,
                url,
                json=body if isinstance(body, dict) else None,
                content=body if isinstance(body, bytes) else None,
            )
            assert res.status_code == 403, f"{method} {url} -> {res.status_code}"
        assert captured == {}


def test_proxy_allows_rest_reads_and_blocks_traversal(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        res = client.get(
            "/supabase/rest/v1/study_guides?select=*",
            headers={"apikey": "pub", "cookie": "secret-cookie"},
        )
        assert res.status_code == 200
        forwarded = {k.lower(): v for k, v in captured["headers"].items()}  # type: ignore[union-attr]
        assert "cookie" not in forwarded

        res = client.get("/supabase/rest/v1/../auth/v1/admin/users")
        assert res.status_code in (403, 404)


def test_proxy_rejects_oversized_body(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        with client:
            res = client.post(
                "/supabase/auth/v1/signup",
                content=b"x" * 1_000_001,
                headers={"content-type": "application/json"},
            )
        assert res.status_code == 413
        assert captured == {}


def test_proxy_allows_public_audio_with_range_request(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        res = client.get(
            "/supabase/storage/v1/object/public/audio/unit1/question.mp3",
            headers={"range": "bytes=0-99"},
        )
        assert res.status_code == 200
        assert captured["url"] == (
            "https://example.supabase.co/storage/v1/object/public/audio/unit1/question.mp3"
        )
        assert captured["headers"]["range"] == "bytes=0-99"


def test_proxy_requires_questionbank_schema_for_questions(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        assert client.get("/supabase/rest/v1/questions").status_code == 403
        assert (
            client.get(
                "/supabase/rest/v1/questions",
                headers={"accept-profile": "questionbank"},
            ).status_code
            == 200
        )
        assert captured["headers"]["accept-profile"] == "questionbank"


def test_proxy_forwards_only_public_ged_exposure_reads_and_inserts(monkeypatch) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        resource = "/supabase/rest/v1/ged_exposure"
        url = f"{resource}?on_conflict=user_id%2Cexposure_key"
        headers = {
            "Authorization": "Bearer learner-token",
            "Prefer": "resolution=ignore-duplicates",
        }
        assert (
            client.post(
                url, json=[{"exposure_key": "math.8"}], headers=headers
            ).status_code
            == 200
        )
        assert captured["method"] == "POST"
        assert captured["headers"]["prefer"] == "resolution=ignore-duplicates"
        assert captured["headers"]["authorization"] == "Bearer learner-token"
        assert client.get(resource).status_code == 200
        for method in ("DELETE", "PATCH", "PUT"):
            assert client.request(method, resource).status_code == 403
        assert (
            client.post(
                resource, headers={"Content-Profile": "questionbank"}
            ).status_code
            == 403
        )
        assert (
            client.get(resource, headers={"Accept-Profile": "questionbank"}).status_code
            == 403
        )


def test_online_practice_forwards_learner_credentials_without_caching(
    monkeypatch,
) -> None:
    captured: dict[str, object] = {}
    with _client(monkeypatch, captured) as client:
        auth = {"Authorization": "Bearer learner-token"}
        for name in (
            "ged_practice_sets",
            "ged_practice_available",
            "sat_practice_items",
            "sat_practice_refresh",
        ):
            path = f"/supabase/rest/v1/rpc/{name}"
            body = {}
            response = client.post(path, json=body, headers=auth)
            assert response.status_code == 200
            assert response.headers["cache-control"] == "private, no-store"
            assert captured["headers"]["authorization"] == auth["Authorization"]
            assert client.get(path).status_code == 403
            assert (
                client.post(
                    path, headers={"Content-Profile": "questionbank"}
                ).status_code
                == 403
            )
        figure = "/supabase/storage/v1/object/ged-admin-figures/chart.png"
        response = client.get(figure, headers=auth)
        assert response.status_code == 200
        assert response.headers["cache-control"] == "private, no-store"
        assert captured["headers"]["authorization"] == auth["Authorization"]
        assert client.post(figure).status_code == 403
        assert client.get(figure + "/other.png").status_code == 403
        assert client.get("/supabase/rest/v1/ged_admin_items").status_code == 403


def test_forward_only_resolved_peer_ip_on_auth(monkeypatch):
    captured = {}
    app = _client(monkeypatch, captured).app
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_service_role_key="sb_secret_test",
        supabase_auth_forward_ip=True,
        supabase_anon_key="public",
    )
    with TestClient(app, client=("192.0.2.1", 5555)) as client:
        assert client.post("/supabase/auth/v1/token").status_code == 401
        headers = {"sb-forwarded-for": "192.0.2.7", "apikey": "public"}
        client.post("/supabase/auth/v1/token", headers=headers)
        assert captured["headers"]["sb-forwarded-for"] == "192.0.2.1"
        assert captured["headers"]["apikey"] == "sb_secret_test"
        client.get("/supabase/rest/v1/user_entitlements", headers=headers)
        assert "sb-forwarded-for" not in captured["headers"]
        assert captured["headers"]["apikey"] == "public"


def test_login_recovery_and_logout_keep_separate_sessions(monkeypatch):
    captured = {}
    with _client(monkeypatch, captured) as client:
        for method, endpoint, token in [
            ("POST", "token?grant_type=password", "public"),
            ("POST", "recover", "public"),
            ("POST", "verify", "public"),
            ("PUT", "user", "recovery"),
            ("POST", "logout", "recovery"),
            ("GET", "user", "learner"),
        ]:
            res = client.request(method, "/supabase/auth/v1/" + endpoint,
                                 headers={"Authorization": "Bearer " + token, "apikey": "public"})
            assert res.status_code == 200
            assert captured["url"].endswith("/auth/v1/" + endpoint)
            assert captured["headers"]["authorization"] == "Bearer " + token
            assert res.headers["cache-control"] == "private, no-store"


def test_catalog_outage_is_not_cached_and_retry_reaches_upstream(monkeypatch):
    with _client(monkeypatch, {}) as client:
        path = "/supabase/rest/v1/rpc/sat_practice_refresh"
        body = {"known_ids": []}

        async def offline(*args, **kwargs):
            raise httpx.ConnectError("offline")

        with monkeypatch.context() as outage:
            outage.setattr(httpx.AsyncClient, "request", offline)
            failed = client.post(path, json=body)
            assert failed.status_code == 502
            assert failed.headers["cache-control"] == "private, no-store"
        assert client.post(path, json=body).status_code == 200
