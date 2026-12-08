from datetime import datetime, timedelta, timezone
from types import SimpleNamespace
from uuid import uuid4

import jwt
import pytest
from fastapi import Depends, FastAPI
from fastapi.testclient import TestClient
from cryptography.hazmat.primitives.asymmetric import ec
from jwt.algorithms import ECAlgorithm

from app.auth import CurrentUser, get_current_user
from app.config import Settings, get_settings

TEST_SECRET = "test-jwt-secret-with-sufficient-length-32b"


def _make_settings() -> Settings:
    return Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )


def _claims(sub: str, exp_delta_seconds: int = 3600, role: str = "user") -> dict:
    now = datetime.now(timezone.utc)
    payload = {
        "sub": sub,
        "iss": "https://example.supabase.co/auth/v1",
        "aud": "authenticated",
        "email": "learner@example.com",
        "app_metadata": {"role": role},
        "iat": int(now.timestamp()),
        "exp": int((now + timedelta(seconds=exp_delta_seconds)).timestamp()),
    }
    return payload


def _make_token(sub: str, exp_delta_seconds: int = 3600, secret: str = TEST_SECRET, role: str = "user") -> str:
    return jwt.encode(_claims(sub, exp_delta_seconds, role), secret, algorithm="HS256")


@pytest.fixture
def auth_client() -> TestClient:
    app = FastAPI()
    app.dependency_overrides[get_settings] = _make_settings

    @app.get("/protected")
    def protected(user: CurrentUser = Depends(get_current_user)) -> dict[str, str]:
        return {"id": str(user.id), "role": user.role}

    return TestClient(app)


def test_missing_bearer_token_returns_401(auth_client: TestClient) -> None:
    response = auth_client.get("/protected")
    assert response.status_code == 401


def test_valid_jwt_returns_user_identity(auth_client: TestClient) -> None:
    user_id = str(uuid4())
    token = _make_token(user_id, role="admin")
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 200
    assert response.json() == {"id": user_id, "role": "admin"}


def test_expired_jwt_returns_401(auth_client: TestClient) -> None:
    token = _make_token(str(uuid4()), exp_delta_seconds=-60)
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 401


def test_tampered_jwt_returns_401(auth_client: TestClient) -> None:
    token = _make_token(str(uuid4()), secret="wrong-secret-key-for-verification-123")
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 401


@pytest.mark.parametrize("claim", ["aud", "exp", "iss", "sub"])
def test_required_claims(auth_client: TestClient, claim: str) -> None:
    claims = _claims(str(uuid4()))
    del claims[claim]
    token = jwt.encode(claims, TEST_SECRET, algorithm="HS256")
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 401


def test_wrong_issuer_is_rejected(auth_client: TestClient) -> None:
    claims = {**_claims(str(uuid4())), "iss": "https://other.supabase.co/auth/v1"}
    token = jwt.encode(claims, TEST_SECRET, algorithm="HS256")
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 401


def test_es256_jwks_key_authenticates_user(auth_client: TestClient, monkeypatch) -> None:
    private = ec.generate_private_key(ec.SECP256R1())
    public_key = ECAlgorithm.to_jwk(private.public_key(), as_dict=True)
    signing_key = jwt.PyJWK.from_dict({**public_key, "kid": "example-key", "alg": "ES256"})
    fake_client = SimpleNamespace(get_signing_key_from_jwt=lambda _: signing_key)
    monkeypatch.setattr("app.auth._get_jwks_client", lambda _: fake_client)

    user_id = str(uuid4())
    token = jwt.encode(_claims(user_id), private, algorithm="ES256", headers={"kid": "example-key"})
    response = auth_client.get("/protected", headers={"Authorization": f"Bearer {token}"})
    assert response.status_code == 200
    assert response.json()["id"] == user_id
