from ipaddress import ip_address
from urllib.parse import quote

from fastapi import APIRouter, Depends, HTTPException, Request, Response, status
import httpx

from app.config import Settings, get_settings

router = APIRouter(prefix="/supabase", tags=["supabase-proxy"])

_HOP_BY_HOP_REQUEST_HEADERS = frozenset(
    {
        "host",
        "connection",
        "content-length",
        "transfer-encoding",
        "keep-alive",
        "proxy-authenticate",
        "proxy-authorization",
        "te",
        "trailers",
        "upgrade",
        "cookie",
        "x-forwarded-for",
        "sb-forwarded-for",
        "x-real-ip",
        "x-forwarded-host",
        "x-forwarded-proto",
        "forwarded",
    }
)

_STRIPPED_RESPONSE_HEADERS = frozenset(
    {
        "connection",
        "content-encoding",
        "content-length",
        "transfer-encoding",
        "keep-alive",
        "proxy-authenticate",
        "proxy-authorization",
        "te",
        "trailers",
        "upgrade",
        "access-control-allow-origin",
        "access-control-allow-credentials",
        "access-control-allow-headers",
        "access-control-allow-methods",
        "access-control-expose-headers",
        "access-control-max-age",
        "set-cookie",
    }
)

_PROXY_METHODS = ["GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS", "HEAD"]

_MAX_BODY_BYTES = 1_000_000

# Auth endpoints the mobile client legitimately needs through the proxy.
_AUTH_POST_ENDPOINTS = frozenset(
    {"signup", "token", "verify", "otp", "resend", "recover", "logout"}
)
_AUTH_READ_ENDPOINTS = {
    "health": {"GET", "HEAD"},
    "authorize": {"GET"},
    "user": {"GET", "PUT"},
}
_READABLE_RESOURCES = {
    "public": {"user_entitlements", "exam_entitlements", "study_guides", "mini_lessons", "vocab_bank"},
    "questionbank": {"questions"},
}


def _is_path_allowed(path: str, method: str, schema: str) -> bool:
    segments = path.split("/")
    if any(segment in ("", ".", "..") for segment in segments) or any(
        character in path for character in ("\\", "%", "\x00")
    ):
        return False

    match segments:
        case ["auth", "v1", endpoint]:
            if endpoint in _AUTH_POST_ENDPOINTS:
                return method == "POST"
            return method in _AUTH_READ_ENDPOINTS.get(endpoint, ())
        case ["rest", "v1", "ged_exposure"]:
            return schema == "public" and method in ("GET", "HEAD", "POST")
        case [
            "rest",
            "v1",
            "rpc",
            "ged_practice_sets" | "ged_practice_available" | "sat_practice_items" | "sat_practice_refresh",
        ]:
            return schema == "public" and method == "POST"
        case ["storage", "v1", "object", "ged-admin-figures", name]:
            return method == "GET" and name.endswith(".png")
        case ["rest", "v1", table]:
            return method in ("GET", "HEAD") and table in _READABLE_RESOURCES.get(schema, ())
        case ["storage", "v1", "object", "public", "audio", _, *_]:
            return method in ("GET", "HEAD")
        case _:
            return False


@router.api_route("/{path:path}", methods=_PROXY_METHODS)
async def proxy_supabase(
    path: str,
    request: Request,
    settings: Settings = Depends(get_settings),
) -> Response:
    base_url = settings.supabase_url.rstrip("/")
    if not base_url:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail="SUPABASE_URL is not configured on backend.",
        )

    profile_header = "accept-profile" if request.method in ("GET", "HEAD") else "content-profile"
    schema = request.headers.get(profile_header, "public")
    if not _is_path_allowed(path, request.method, schema):
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Path is not allowed through the Supabase proxy.",
        )

    target_url = f"{base_url}/{quote(path, safe='/')}"
    try:
        query_string = request.scope["query_string"].decode("ascii")
    except UnicodeDecodeError as exc:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Query string must be URL encoded.",
        ) from exc
    if query_string:
        target_url = f"{target_url}?{query_string}"

    forward_headers = {
        key: value
        for key, value in request.headers.items()
        if key.lower() not in _HOP_BY_HOP_REQUEST_HEADERS
    }
    if (
        settings.supabase_auth_forward_ip
        and request.method == "POST"
        and path.startswith("auth/v1/")
        and path != "auth/v1/logout"
    ):
        if not settings.supabase_anon_key or request.headers.get("apikey") != settings.supabase_anon_key:
            raise HTTPException(401, "Invalid project key")
        key = settings.supabase_service_role_key
        if not key.startswith("sb_secret_") or request.client is None:
            raise HTTPException(503, "Auth IP forwarding is not configured")
        # Only the peer resolved by the ASGI server's trusted proxies is valid.
        forward_headers["sb-forwarded-for"] = str(ip_address(request.client.host))
        forward_headers["apikey"] = key
    # HTTPX decodes the response before we strip Content-Encoding. Browsers
    # may advertise codecs (Brotli, Zstandard) absent from the API runtime.
    forward_headers["accept-encoding"] = "identity" if path.startswith("storage/") else "gzip"
    body = bytearray()
    async for chunk in request.stream():
        if len(body) + len(chunk) > _MAX_BODY_BYTES:
            raise HTTPException(
                status_code=status.HTTP_413_CONTENT_TOO_LARGE,
                detail="Request body too large.",
            )
        body.extend(chunk)

    try:
        upstream = await request.app.state.http.request(
            method=request.method,
            url=target_url,
            headers=forward_headers,
            content=bytes(body) if body else None,
            timeout=30.0,
        )
    except httpx.HTTPError as exc:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Upstream Supabase request failed.",
            headers={"Cache-Control": "private, no-store"},
        ) from exc

    response_headers = {
        key: value
        for key, value in upstream.headers.items()
        if key.lower() not in _STRIPPED_RESPONSE_HEADERS
    }
    if path.startswith(("auth/v1/", "rest/v1/rpc/sat_practice_", "rest/v1/exam_entitlements", "rest/v1/rpc/ged_practice_", "storage/v1/object/ged-admin-figures/")):
        response_headers["cache-control"] = "private, no-store"
    if request.method == "HEAD" and "content-encoding" not in upstream.headers:
        content_length = upstream.headers.get("content-length")
        if content_length is not None:
            response_headers["content-length"] = content_length
    return Response(
        content=upstream.content,
        status_code=upstream.status_code,
        headers=response_headers,
        media_type=upstream.headers.get("content-type"),
    )
