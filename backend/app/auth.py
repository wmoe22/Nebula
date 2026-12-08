from dataclasses import dataclass
from functools import lru_cache
from uuid import UUID

import jwt
from fastapi import Depends, HTTPException, status
from fastapi.security import HTTPAuthorizationCredentials, HTTPBearer
from jwt import PyJWKClient

from app.config import Settings, get_settings

_bearer = HTTPBearer(auto_error=False)
_JWKS_ALGORITHMS = frozenset({"ES256", "RS256"})


@dataclass(frozen=True)
class CurrentUser:
    id: UUID
    email: str | None
    role: str


@lru_cache(maxsize=4)
def _get_jwks_client(jwks_url: str) -> PyJWKClient:
    return PyJWKClient(jwks_url, timeout=5)


def decode_supabase_jwt(token: str, settings: Settings) -> CurrentUser:
    if not settings.supabase_url:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail="SUPABASE_URL is not configured",
        )
    issuer = f"{settings.supabase_url.rstrip('/')}/auth/v1"
    try:
        header = jwt.get_unverified_header(token)
        alg = header.get("alg")
        if alg == "HS256":
            if not settings.supabase_jwt_secret:
                raise HTTPException(
                    status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
                    detail="SUPABASE_JWT_SECRET is not configured",
                )
            key = settings.supabase_jwt_secret
        elif isinstance(alg, str) and alg in _JWKS_ALGORITHMS:
            signing_key = _get_jwks_client(settings.jwks_url).get_signing_key_from_jwt(token)
            if signing_key.algorithm_name != alg:
                raise jwt.InvalidAlgorithmError("Signing key algorithm does not match")
            key = signing_key.key
        else:
            raise jwt.InvalidAlgorithmError("Unsupported signing algorithm")
        payload = jwt.decode(
            token,
            key,
            algorithms=[alg],
            audience="authenticated",
            issuer=issuer,
            options={"require": ["exp", "aud", "sub", "iss"]},
        )
    except HTTPException:
        raise
    except jwt.PyJWTError as exc:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid or expired token",
        ) from exc

    try:
        user_id = UUID(str(payload["sub"]))
    except ValueError as exc:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid subject UUID",
        ) from exc

    app_metadata = payload.get("app_metadata")
    metadata_role = app_metadata.get("role") if isinstance(app_metadata, dict) else None
    role = str(metadata_role or payload.get("role") or "user")
    email = payload.get("email")
    return CurrentUser(id=user_id, email=email, role=role)


def get_current_user(
    credentials: HTTPAuthorizationCredentials | None = Depends(_bearer),
    settings: Settings = Depends(get_settings),
) -> CurrentUser:
    if credentials is None or not credentials.credentials:
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Missing bearer token",
        )
    return decode_supabase_jwt(credentials.credentials, settings)


def get_optional_user(
    credentials: HTTPAuthorizationCredentials | None = Depends(_bearer),
    settings: Settings = Depends(get_settings),
) -> CurrentUser | None:
    if credentials is None or not credentials.credentials:
        return None
    try:
        return decode_supabase_jwt(credentials.credentials, settings)
    except HTTPException:
        # Optional-auth endpoints must treat an expired/invalid token as
        # "guest", not hard-fail users carrying a stale client token.
        return None
