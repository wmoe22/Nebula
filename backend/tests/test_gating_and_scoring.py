"""Regression tests for entitlement gating and pure scoring logic.

Covers bugs found in review:
- expired Pro kept access in /mock-tests/generate (plan_tier check only)
- diagnostic mode was an ungated repeatable free mock
- optional-auth endpoints 401'd on expired tokens
- billing webhook granted lifetime Pro on missing expiry / 500'd on bad JSON
"""

from datetime import datetime, timedelta, timezone
from typing import Any
from uuid import UUID, uuid4

import jwt
from fastapi.security import HTTPAuthorizationCredentials
from fastapi.testclient import TestClient

from app.auth import get_optional_user
from app.config import Settings
from app.main import create_app
from app.mock_test_service import (
    compute_pass_probability,
    sample_mock_questions,
    score_mock_test,
)
from app.readiness import compute_readiness
from app.routers.study_hub import is_pro_entitlement
from app.supabase_client import get_supabase_client
from test_mock_tests import LESSON_ID, TEST_SECRET, FakeMockTestSupabase


def _settings(**overrides: Any) -> Settings:
    kwargs: dict[str, Any] = {
        "supabase_url": "https://example.supabase.co",
        "supabase_jwt_secret": TEST_SECRET,
    }
    kwargs.update(overrides)
    return Settings(**kwargs)


def _token(sub: str, *, expired: bool = False) -> str:
    now = datetime.now(timezone.utc)
    exp = now - timedelta(hours=1) if expired else now + timedelta(hours=1)
    return jwt.encode(
        {"sub": sub, "iss": "https://example.supabase.co/auth/v1", "aud": "authenticated", "exp": int(exp.timestamp())},
        TEST_SECRET,
        algorithm="HS256",
    )


def _client(fake: Any, **settings_overrides: Any) -> TestClient:
    app = create_app()
    app.dependency_overrides[Settings] = lambda: _settings(**settings_overrides)
    from app.config import get_settings

    app.dependency_overrides[get_settings] = lambda: _settings(**settings_overrides)
    app.dependency_overrides[get_supabase_client] = lambda: fake
    return TestClient(app, raise_server_exceptions=False)


def _headers() -> dict[str, str]:
    return {"Authorization": f"Bearer {_token(str(uuid4()))}"}


def _iso(dt: datetime) -> str:
    return dt.isoformat().replace("+00:00", "Z")


# ---------------------------------------------------------------- gating

def test_expired_pro_cannot_generate_adaptive() -> None:
    past = _iso(datetime.now(timezone.utc) - timedelta(days=1))
    fake = FakeMockTestSupabase(
        {"plan_tier": "pro", "diagnostic_completed": False, "expires_at": past}
    )
    res = _client(fake).post(
        "/mock-tests/generate", json={"mode": "adaptive"}, headers=_headers()
    )
    assert res.status_code == 402


def test_expired_pro_cannot_generate_standard_after_diagnostic() -> None:
    past = _iso(datetime.now(timezone.utc) - timedelta(days=1))
    fake = FakeMockTestSupabase(
        {"plan_tier": "pro", "diagnostic_completed": True, "expires_at": past}
    )
    res = _client(fake).post(
        "/mock-tests/generate", json={"mode": "standard"}, headers=_headers()
    )
    assert res.status_code == 402


def test_first_free_exam_uses_the_baseline_diagnostic_even_for_older_clients() -> None:
    fake = FakeMockTestSupabase()
    client = _client(fake)
    headers = _headers()
    for mode in ("standard", "diagnostic"):
        result = client.post(
            "/mock-tests/generate",
            json={"mode": mode, "question_count": 91, "duration_seconds": 5400},
            headers=headers,
        )
        assert result.status_code == 200
        assert result.json()["mode"] == "diagnostic"
        assert result.json()["duration_seconds"] == 900
        assert list(fake.tests.values())[-1]["generated_mode"] == "diagnostic"
    assert fake.requested_exam_sets == [UUID(LESSON_ID), UUID(LESSON_ID)]


def test_free_user_repeat_diagnostic_blocked() -> None:
    fake = FakeMockTestSupabase(
        {"plan_tier": "free", "diagnostic_completed": True, "expires_at": None}
    )
    res = _client(fake).post(
        "/mock-tests/generate", json={"mode": "diagnostic"}, headers=_headers()
    )
    assert res.status_code == 402


class _AdaptiveFake(FakeMockTestSupabase):
    async def list_recent_user_attempts_detailed(self, user_id, limit=200):  # type: ignore[override]
        return [{"question_id": "q-missed", "correct": False}]

    async def list_questionbank_questions_by_ids(self, ids):  # type: ignore[override]
        return [{"id": "q-missed", "skill": "grammar", "concept_id": "wa_particle"}]


def test_active_pro_can_generate_adaptive() -> None:
    future = _iso(datetime.now(timezone.utc) + timedelta(days=30))
    fake = _AdaptiveFake(
        {"plan_tier": "pro", "diagnostic_completed": True, "expires_at": future}
    )
    res = _client(fake).post(
        "/mock-tests/generate", json={"mode": "adaptive"}, headers=_headers()
    )
    assert res.status_code == 200


def test_is_pro_entitlement_expiry_rules() -> None:
    now = datetime.now(timezone.utc)
    assert not is_pro_entitlement({"plan_tier": "pro", "expires_at": _iso(now - timedelta(seconds=1))})
    assert is_pro_entitlement({"plan_tier": "pro", "expires_at": _iso(now + timedelta(days=1))})
    assert not is_pro_entitlement({"plan_tier": "free", "expires_at": None})


def test_optional_user_treats_expired_token_as_guest() -> None:
    creds = HTTPAuthorizationCredentials(
        scheme="Bearer", credentials=_token(str(uuid4()), expired=True)
    )
    settings = _settings()
    assert get_optional_user(credentials=creds, settings=settings) is None
    valid = HTTPAuthorizationCredentials(
        scheme="Bearer", credentials=_token(str(uuid4()))
    )
    assert get_optional_user(credentials=valid, settings=settings) is not None


# ---------------------------------------------------------------- scoring

def _q(qid: str, skill: str = "vocab", correct: str = "a", **extra: Any) -> dict[str, Any]:
    base = {"id": qid, "skill": skill, "correct_answer": correct, "type": "multiple_choice"}
    base.update(extra)
    return base


def test_score_mock_test_causes_and_breakdown() -> None:
    questions = [
        _q("1", correct="a"),
        _q("2", correct="b", error_cause_map={"x": "particle_error"}, concept_id="wa"),
        _q("3", skill="grammar", correct="c"),
    ]
    score, total, breakdown, causes, missed, review = score_mock_test(
        questions, {"1": "a", "2": "x"}  # q3 unanswered
    )
    assert (score, total) == (1, 3)
    assert breakdown["vocab"] == {"correct": 1, "total": 2}
    assert breakdown["grammar"] == {"correct": 0, "total": 1}
    assert causes["particle_error"] == 1
    assert causes["unanswered"] == 1
    assert missed["wa"] == 1
    assert review[1]["is_correct"] is False
    assert review[2]["error_cause"] == "unanswered"


def test_pass_probability_bounds_and_sectional_cap() -> None:
    assert compute_pass_probability(0, 0, {}) == 0
    assert compute_pass_probability(10, 10, {"vocab": {"correct": 10, "total": 10}}) == 99
    # overall 90% but one section below 32% caps at 45
    breakdown = {
        "vocab": {"correct": 9, "total": 10},
        "grammar": {"correct": 0, "total": 10},
    }
    assert compute_pass_probability(9, 20, breakdown) <= 45


def test_readiness_empty_and_single_skill() -> None:
    overall, breakdown = compute_readiness([])
    assert overall == 0
    assert all(b.accuracy == 0 and b.attempts == 0 for b in breakdown)

    overall, breakdown = compute_readiness(
        [{"skill": "vocab", "correct": True}] * 3 + [{"skill": "vocab", "correct": False}]
    )
    assert overall == 75
    vocab = next(b for b in breakdown if b.skill == "vocab")
    assert vocab.accuracy == 75 and vocab.attempts == 4


def test_sample_excludes_kanji_draw_and_respects_limit() -> None:
    questions = [
        _q(f"v{i}", skill="vocab") for i in range(5)
    ] + [_q("k1", skill="vocab", type="kanji_draw")] + [
        _q(f"g{i}", skill="grammar") for i in range(5)
    ]
    sampled = sample_mock_questions(questions, limit=4)
    assert len(sampled) == 4
    assert all(q["id"] != "k1" for q in sampled)


def test_sample_prioritizes_weak_concepts() -> None:
    questions = [
        _q("plain", skill="grammar", concept_id="other"),
        _q("weak", skill="grammar", concept_id="wa_particle"),
    ]
    sampled = sample_mock_questions(
        questions, limit=1, weak_concept_ids={"wa_particle"}
    )
    assert sampled[0]["id"] == "weak"


# ---------------------------------------------------------------- webhook

class _WebhookFake(FakeMockTestSupabase):
    def __init__(self) -> None:
        super().__init__()
        self.upserts: list[dict[str, Any]] = []

    async def upsert_user_entitlement(self, user_id, **kwargs):  # type: ignore[override]
        self.upserts.append({"user_id": str(user_id), **kwargs})
        return {}


def test_webhook_malformed_json_is_400_not_500() -> None:
    fake = _WebhookFake()
    client = _client(fake, billing_webhook_secret="whsec_test")
    res = client.post(
        "/study-hub/entitlement/webhook",
        content="{not json",
        headers={"Authorization": "Bearer whsec_test", "Content-Type": "application/json"},
    )
    assert res.status_code == 400


def test_webhook_grant_without_expiry_rejected() -> None:
    fake = _WebhookFake()
    client = _client(fake, billing_webhook_secret="whsec_test")
    res = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "type": "INITIAL_PURCHASE",
                "app_user_id": str(uuid4()),
                "product_id": "jlpt_n5_pro_monthly",
                "event_timestamp_ms": int(datetime.now(timezone.utc).timestamp() * 1000),
                # no expiration_at_ms
            }
        },
        headers={"Authorization": "Bearer whsec_test"},
    )
    assert res.status_code == 400
    assert fake.upserts == []


def test_webhook_grant_with_expiry_accepted() -> None:
    fake = _WebhookFake()
    client = _client(fake, billing_webhook_secret="whsec_test")
    exp_ms = int((datetime.now(timezone.utc) + timedelta(days=30)).timestamp() * 1000)
    res = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "type": "INITIAL_PURCHASE",
                "app_user_id": str(uuid4()),
                "product_id": "jlpt_n5_pro_monthly",
                "event_timestamp_ms": int(datetime.now(timezone.utc).timestamp() * 1000),
                "expiration_at_ms": exp_ms,
            }
        },
        headers={"Authorization": "Bearer whsec_test"},
    )
    assert res.status_code == 200
    assert len(fake.upserts) == 1
    assert fake.upserts[0]["plan_tier"] == "pro"
    assert fake.upserts[0]["expires_at"] is not None


def test_webhook_does_not_update_entitlement_for_other_products() -> None:
    fake = _WebhookFake()
    client = _client(fake, billing_webhook_secret="whsec_test")
    response = client.post(
        "/study-hub/entitlement/webhook",
        json={
            "event": {
                "type": "INITIAL_PURCHASE",
                "app_user_id": str(uuid4()),
                "product_id": "other_product",
            }
        },
        headers={"Authorization": "Bearer whsec_test"},
    )
    assert response.json() == {"status": "ignored"}
    assert fake.upserts == []
