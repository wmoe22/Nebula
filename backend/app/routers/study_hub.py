from collections import Counter
from datetime import datetime, timedelta, timezone
import hmac
from typing import Any, Literal
from uuid import UUID

import httpx
from fastapi import APIRouter, Depends, Header, HTTPException, Query, Request, status

from app.auth import CurrentUser, get_current_user
from app.config import Settings, get_settings
from app.schemas import (
    EntitlementResponse,
    MiniLessonResponse,
    StudyGuideItem,
    TutorCoachInsight,
    VerifyPurchaseRequest,
    VocabEntryItem,
    WeakConceptSummary,
)
from app.supabase_client import SupabaseRestClient, get_supabase_client

Exam = Literal["ged", "sat"]

router = APIRouter(prefix="/study-hub", tags=["study-hub"])


def _parse_iso_dt(value: Any) -> datetime | None:
    if not isinstance(value, str) or not value.strip():
        return None
    normalized = value.strip().replace("Z", "+00:00")
    try:
        dt = datetime.fromisoformat(normalized)
    except ValueError:
        return None
    return dt if dt.tzinfo is not None else dt.replace(tzinfo=timezone.utc)


def _parse_timestamp_ms(value: Any) -> datetime | None:
    if not isinstance(value, (int, float)) or isinstance(value, bool):
        return None
    try:
        return datetime.fromtimestamp(value / 1000, tz=timezone.utc)
    except (OverflowError, OSError, ValueError):
        return None


def is_pro_entitlement(ent: dict[str, Any]) -> bool:
    if ent.get("plan_tier") != "pro":
        return False
    expires_at = _parse_iso_dt(ent.get("expires_at"))
    return expires_at is not None and expires_at > datetime.now(timezone.utc)


def _build_entitlement_response(user_id: UUID, ent: dict[str, Any], exam: Exam) -> EntitlementResponse:
    is_pro = is_pro_entitlement(ent)
    diag_done = bool(ent.get("diagnostic_completed"))
    return EntitlementResponse(
        exam=exam,
        user_id=user_id,
        plan_tier="pro" if is_pro else "free",
        diagnostic_completed=diag_done,
        can_access_adaptive_drills=is_pro,
        can_access_extra_mocks=is_pro or not diag_done,
        expires_at=_parse_iso_dt(ent.get("expires_at")),
    )


async def _sync_from_revenuecat(
    user_id: UUID,
    settings: Settings,
    db: SupabaseRestClient,
    exam: Exam,
    purchase: VerifyPurchaseRequest | None = None,
) -> dict[str, Any]:
    if not settings.products_for(exam):
        raise HTTPException(503, "Billing products are not configured for this exam")
    url = f"https://api.revenuecat.com/v1/subscribers/{user_id}"
    headers = {
        "Authorization": f"Bearer {settings.subscriber_key(exam)}",
        "Accept": "application/json",
    }
    requested_at = datetime.now(timezone.utc).isoformat()
    try:
        async with httpx.AsyncClient(timeout=10.0) as client:
            if purchase is None:
                res = await client.get(url, headers=headers)
            else:
                ios = purchase.provider == "apple"
                key = settings.revenuecat_ios_key if ios else settings.revenuecat_android_key
                if exam == "sat" and settings.app_env == "production":
                    key = "" if ios else settings.subscriber_key(exam)
                if not key.strip():
                    raise HTTPException(503, "Store verification is not configured")
                res = await client.post(
                    "https://api.revenuecat.com/v1/receipts",
                    headers={
                        "Authorization": f"Bearer {key}",
                        "X-Platform": "ios" if ios else "android",
                    },
                    json={
                        "app_user_id": str(user_id),
                        "product_id": purchase.product_id,
                        "fetch_token": purchase.receipt_data,
                    },
                )
    except httpx.RequestError as exc:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Billing verification service could not be reached",
        ) from exc
    if purchase is None and res.status_code == status.HTTP_404_NOT_FOUND:
        return await db.upsert_user_entitlement(
            user_id,
            exam=exam,
            plan_tier="free",
            billing_provider="revenuecat",
            last_verified_at=requested_at,
        )
    if not res.is_success:
        raise HTTPException(
            status_code=status.HTTP_502_BAD_GATEWAY,
            detail="Billing verification service returned an error",
        )
    try:
        subscriber = res.json()["subscriber"]
        entitlements = subscriber["entitlements"]
        entitlement_id = (settings.revenuecat_sat_entitlement_id if exam == "sat"
                          else settings.revenuecat_entitlement_id)
        pro_ent = entitlements.get(entitlement_id, {})
        if not isinstance(pro_ent, dict):
            raise ValueError
    except (AttributeError, KeyError, TypeError, ValueError) as exc:
        raise HTTPException(502, "Invalid billing verification response") from exc
    expires_at = _parse_iso_dt(pro_ent.get("expires_date"))
    product_id = pro_ent.get("product_identifier")
    if product_id is not None and not isinstance(product_id, str):
        raise HTTPException(502, "Invalid billing product")
    store_transaction = None
    if exam == "sat" and product_id in settings.sat_products:
        subscriptions = subscriber.get("subscriptions")
        entry = subscriptions.get(product_id) if isinstance(subscriptions, dict) else None
        if not isinstance(entry, dict) or type(entry.get("is_sandbox")) is not bool:
            raise HTTPException(502, "Missing store environment for SAT subscription")
        if entry["is_sandbox"] != (settings.billing_environment == "SANDBOX"):
            raise HTTPException(409, "Subscription belongs to a different store environment")
        if entry.get("refunded_at"):
            expires_at = None
        if expires_at and expires_at > datetime.now(timezone.utc):
            store = entry.get("store")
            transaction = entry.get("store_transaction_id")
            if (
                store not in ("play_store", "app_store")
                or not isinstance(transaction, str)
                or not transaction.strip()
            ):
                raise HTTPException(502, "Missing verified SAT store transaction")
            store_transaction = f"{store}:{settings.billing_environment}:{transaction.strip()}"
    active = (
        product_id in settings.products_for(exam)
        and (purchase is None or product_id == purchase.product_id or (
            exam == "sat" and purchase.provider == "google"
            and purchase.product_id == settings.revenuecat_sat_product_id.strip()
        ))
        and expires_at is not None
        and expires_at > datetime.now(timezone.utc)
    )
    if purchase is not None and not active:
        raise HTTPException(402, "No active Pro subscription for this purchase")
    return await db.upsert_user_entitlement(
        user_id,
        exam=exam,
        plan_tier="pro" if active else "free",
        expires_at=expires_at.isoformat() if expires_at else None,
        billing_provider="revenuecat",
        product_id=product_id,
        external_customer_id=str(user_id),
        store_transaction=store_transaction if active else None,
        last_verified_at=requested_at,
    )


@router.get("/entitlement", response_model=EntitlementResponse)
async def get_entitlement(
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
    exam: Exam = "ged",
    settings: Settings = Depends(get_settings),
) -> EntitlementResponse:
    ent = await db.get_user_entitlement(user.id, exam)
    # A delayed renewal webhook can leave the previous paid period on file.
    # Reconcile once on refresh. A confirmed lapse writes Free and stops polling.
    if (
        exam == "sat"
        and ent.get("plan_tier") == "pro"
        and not is_pro_entitlement(ent)
        and ent.get("product_id") in settings.products_for(exam)
        and settings.subscriber_key(exam)
    ):
        ent = await _sync_from_revenuecat(user.id, settings, db, exam)
    return _build_entitlement_response(user.id, ent, exam)


@router.post("/entitlement/verify", response_model=EntitlementResponse)
async def verify_purchase_entitlement(
    body: VerifyPurchaseRequest,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
    settings: Settings = Depends(get_settings),
    exam: Exam = "ged",
) -> EntitlementResponse:
    if not settings.subscriber_key(exam):
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail="Billing verification is not configured on the server",
        )
    if body.product_id not in settings.products_for(exam):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Product is not eligible for Pro",
        )
    if body.provider not in ("apple", "google") or not (body.receipt_data or "").strip():
        raise HTTPException(400, "A store receipt is required")
    ent = await _sync_from_revenuecat(user.id, settings, db, exam, body)
    if not is_pro_entitlement(ent):
        raise HTTPException(
            status_code=status.HTTP_402_PAYMENT_REQUIRED,
            detail="No active Pro subscription was found for this purchase",
        )
    return _build_entitlement_response(user.id, ent, exam)


@router.post("/entitlement/restore", response_model=EntitlementResponse)
async def restore_entitlement(
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
    settings: Settings = Depends(get_settings),
    exam: Exam = "ged",
) -> EntitlementResponse:
    if settings.subscriber_key(exam):
        ent = await _sync_from_revenuecat(user.id, settings, db, exam)
    else:
        ent = await db.get_user_entitlement(user.id, exam)
    return _build_entitlement_response(user.id, ent, exam)


@router.post("/entitlement/webhook")
async def handle_billing_webhook(
    request: Request,
    authorization: str | None = Header(default=None),
    db: SupabaseRestClient = Depends(get_supabase_client),
    settings: Settings = Depends(get_settings),
) -> dict[str, str]:
    secret = settings.billing_webhook_secret.strip()
    production = settings.app_env == "production"
    sat_secret = settings.sat_billing_webhook_secret.strip() if settings.sat_android_production_ready() else ""
    if not secret and not sat_secret:
        raise HTTPException(
            status_code=status.HTTP_503_SERVICE_UNAVAILABLE,
            detail="Billing webhook secret is not configured",
        )
    token = (authorization or "").removeprefix("Bearer ").strip()
    sat_authorized = bool(sat_secret and token.isascii() and hmac.compare_digest(token, sat_secret))
    legacy_authorized = bool(secret and token.isascii() and hmac.compare_digest(token, secret))
    if not (sat_authorized or legacy_authorized):
        raise HTTPException(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail="Invalid webhook authorization",
        )
    try:
        payload = await request.json()
    except ValueError as exc:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Invalid JSON payload",
        ) from exc
    event = payload.get("event") if isinstance(payload, dict) else None
    if not isinstance(event, dict):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Missing webhook event payload",
        )

    event_type = str(event.get("type") or "").upper()
    if event_type == "TRANSFER":
        # RevenueCat transfers have no product ID. Reconcile both accounts
        # from the subscriber API without inferring a grant from an alias.
        if production and not sat_authorized:
            return {"status": "ignored"}
        if not settings.products_for("sat"):
            return {"status": "ignored"}
        if event.get("environment") not in (None, settings.billing_environment):
            return {"status": "ignored"}
        if not settings.subscriber_key("sat"):
            raise HTTPException(503, "Subscriber verification is unavailable")
        accounts: dict[UUID, None] = {}
        for field in ("transferred_from", "transferred_to"):
            aliases = event.get(field)
            if not isinstance(aliases, list):
                raise HTTPException(400, "Invalid transfer aliases")
            for alias in aliases:
                try:
                    account = UUID(str(alias))
                except ValueError:
                    continue
                accounts[account] = None
        for account in accounts:
            await _sync_from_revenuecat(account, settings, db, "sat")
        return {"status": "ok" if accounts else "ignored"}

    grant_events = {
        "INITIAL_PURCHASE",
        "RENEWAL",
        "UNCANCELLATION",
        "NON_RENEWING_PURCHASE",
        "SUBSCRIPTION_EXTENDED",
    }
    revoke_events = {"EXPIRATION", "REVOCATION"}
    reconcile_events = {"CANCELLATION", "REFUND_REVERSED"}
    if event_type not in grant_events | revoke_events | reconcile_events:
        return {"status": "ignored"}

    product_id = event.get("product_id")
    if not isinstance(product_id, str):
        return {"status": "ignored"}
    exam: Exam = "sat" if product_id in settings.products_for("sat") else "ged"
    if production and (exam == "sat") != sat_authorized:
        return {"status": "ignored"}
    if product_id not in settings.products_for(exam):
        return {"status": "ignored"}
    if exam == "sat" and event.get("environment") != settings.billing_environment:
        return {"status": "ignored"}
    if exam == "sat" and (
        not isinstance(event.get("entitlement_ids"), list)
        or settings.revenuecat_sat_entitlement_id not in event["entitlement_ids"]
    ) and event_type in grant_events:
        return {"status": "ignored"}

    raw_user_id = event.get("app_user_id")
    try:
        user_id = UUID(str(raw_user_id))
    except (ValueError, TypeError) as exc:
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Invalid app_user_id",
        ) from exc

    event_at = _parse_timestamp_ms(event.get("event_timestamp_ms"))
    if event_at is None or event_at > datetime.now(timezone.utc) + timedelta(minutes=5):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Invalid event_timestamp_ms",
        )

    # A delayed Play event may refer to a previous owner. Check current
    # ownership before applying any SAT event, including renewal and expiry.
    if exam == "sat":
        if not settings.subscriber_key("sat"):
            raise HTTPException(503, "Subscriber verification is unavailable")
        await _sync_from_revenuecat(user_id, settings, db, exam)
        return {"status": "ok"}

    if event_type in reconcile_events:
        return {"status": "ignored"}
    expires_at = _parse_timestamp_ms(event.get("expiration_at_ms"))
    grants_access = event_type in grant_events
    if not grants_access:
        # Expiration of the old plan can arrive after a switch to another plan.
        current = await db.get_user_entitlement(user_id, exam)
        if is_pro_entitlement(current) and current.get("product_id") not in (None, product_id):
            return {"status": "ignored"}
    if grants_access and (expires_at is None or expires_at <= event_at):
        raise HTTPException(
            status_code=status.HTTP_400_BAD_REQUEST,
            detail="Grant event missing valid expiration_at_ms",
        )
    await db.upsert_user_entitlement(
        user_id,
        exam=exam,
        plan_tier="pro" if grants_access else "free",
        expires_at=expires_at.isoformat() if expires_at else None,
        billing_provider="revenuecat",
        product_id=product_id,
        external_customer_id=str(user_id),
        last_verified_at=event_at.isoformat(),
    )
    return {"status": "ok"}


@router.get("/guides", response_model=list[StudyGuideItem])
async def list_study_guides(
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> list[StudyGuideItem]:
    rows = await db.list_published_study_guides()
    return [StudyGuideItem(**row) for row in rows]


@router.get("/mini-lessons/{concept_id}", response_model=MiniLessonResponse)
async def get_mini_lesson(
    concept_id: str,
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> MiniLessonResponse:
    row = await db.get_mini_lesson(concept_id)
    if row is None:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Mini lesson '{concept_id}' not found",
        )
    return MiniLessonResponse(
        concept_id=row["concept_id"],
        prerequisite_concepts=list(row.get("prerequisite_concepts") or []),
        title_en=row["title_en"],
        title_my=row.get("title_my", ""),
        body_md_en=row["body_md_en"],
        body_md_my=row.get("body_md_my", ""),
        examples_json=list(row.get("examples_json") or []),
    )


@router.get("/vocab", response_model=list[VocabEntryItem])
async def search_vocab_bank(
    q: str | None = Query(default=None, max_length=60),
    confusable_group_id: str | None = Query(default=None, max_length=60),
    words: str | None = Query(default=None, max_length=400),
    limit: int = Query(default=120, ge=1, le=500),
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> list[VocabEntryItem]:
    if words:
        word_list = [w.strip() for w in words.split(",") if w.strip()]
        rows = await db.list_vocab_by_words(word_list)
    else:
        rows = await db.list_vocab_entries(
            query=q,
            confusable_group_id=confusable_group_id,
            limit=limit,
        )
    return [
        VocabEntryItem(
            **{
                **row,
                "audio_url": db.public_audio_url(row.get("audio_url")),
            }
        )
        for row in rows
    ]


@router.get("/coach-insights", response_model=TutorCoachInsight)
async def get_coach_insights(
    user: CurrentUser = Depends(get_current_user),
    db: SupabaseRestClient = Depends(get_supabase_client),
) -> TutorCoachInsight:
    attempts = await db.list_recent_user_attempts_detailed(user.id, limit=250)
    missed = [a for a in attempts if not a.get("correct")]
    cause_counter: Counter[str] = Counter()
    missed_qids: list[str] = []
    fast_misses = 0
    slow_misses = 0

    for a in missed:
        cause = a.get("error_cause")
        if cause:
            cause_counter[str(cause)] += 1
        missed_qids.append(str(a["question_id"]))
        elapsed = a.get("elapsed_seconds")
        if isinstance(elapsed, int):
            if elapsed <= 6:
                fast_misses += 1
            elif elapsed >= 50:
                slow_misses += 1

    concept_counter: Counter[str] = Counter()
    if missed_qids:
        qs = await db.list_questionbank_questions_by_ids(missed_qids[:100])
        for q in qs:
            cid = q.get("concept_id")
            if cid:
                concept_counter[str(cid)] += 1

    lesson_rows = await db.list_mini_lessons_by_ids(list(concept_counter.keys()))
    lesson_map = {str(r["concept_id"]): r for r in lesson_rows}
    weak_concepts: list[WeakConceptSummary] = []
    for cid, cnt in concept_counter.most_common(5):
        ml = lesson_map.get(cid)
        weak_concepts.append(
            WeakConceptSummary(
                concept_id=cid,
                title_en=ml["title_en"] if ml else cid,
                title_my=ml.get("title_my", "") if ml else "",
                missed_count=cnt,
                prerequisite_concepts=list(ml.get("prerequisite_concepts") or []) if ml else [],
            )
        )

    habits: list[str] = []
    if fast_misses >= 3:
        habits.append(
            f"Rushed answers detected: {fast_misses} missed questions were answered in under 6 seconds."
        )
    if slow_misses >= 3:
        habits.append(
            f"Time stalls detected: {slow_misses} missed questions took over 50 seconds—flag and skip after 40s."
        )
    if not habits and missed:
        habits.append(
            "Review distractor rationales on your top error causes before starting your next adaptive drill."
        )
    if not attempts:
        habits.append(
            "Take the free diagnostic to see which skills need practice."
        )

    top_causes = [
        {"cause": cause, "count": count}
        for cause, count in cause_counter.most_common(5)
    ]
    return TutorCoachInsight(
        top_error_causes=top_causes,
        weak_concepts=weak_concepts,
        study_habits=habits,
        recommended_drill_count=10,
    )
