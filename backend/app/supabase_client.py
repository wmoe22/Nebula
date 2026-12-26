from typing import Any
from uuid import UUID

import httpx
from fastapi import Depends, Request

from app.config import Settings, get_settings


def _quoted_filter_value(value: str) -> str:
    escaped = value.replace("\\", "\\\\").replace('"', '\\"')
    return f'"{escaped}"'


class SupabaseRestClient:
    """Thin async client for Supabase PostgREST and public Storage URLs."""

    def __init__(self, settings: Settings, client: httpx.AsyncClient) -> None:
        self._client = client
        self._base_url = settings.supabase_url.rstrip("/")
        api_key = settings.supabase_service_role_key
        self._headers = {
            "apikey": api_key,
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json",
        }
        self._public_headers = {
            "apikey": settings.supabase_anon_key,
            "Authorization": f"Bearer {settings.supabase_anon_key}",
        }

    def public_audio_url(self, audio_path: str | None) -> str | None:
        if not audio_path:
            return None
        if audio_path.startswith("http://") or audio_path.startswith("https://"):
            return audio_path
        clean_path = audio_path.lstrip("/")
        return f"{self._base_url}/storage/v1/object/public/audio/{clean_path}"

    async def _get(
        self,
        table: str,
        params: dict[str, str],
        *,
        schema: str | None = None,
        public: bool = False,
    ) -> list[dict[str, Any]]:
        url = f"{self._base_url}/rest/v1/{table}"
        headers = self._public_headers if public else self._headers
        if schema:
            headers = {**headers, "Accept-Profile": schema}
        response = await self._client.get(url, headers=headers, params=params)
        response.raise_for_status()
        return response.json()

    async def list_published_units(self) -> list[dict[str, Any]]:
        return await self._get(
            "units",
            {
                "select": "id,level,sort_order,title_ja,title_my,version",
                "published": "eq.true",
                "order": "sort_order.asc",
            },
            public=True,
        )

    async def get_published_unit(self, unit_id: UUID) -> dict[str, Any] | None:
        rows = await self._get(
            "units",
            {
                "select": "id,level,sort_order,title_ja,title_my,version",
                "id": f"eq.{unit_id}",
                "published": "eq.true",
                "limit": "1",
            },
            public=True,
        )
        return rows[0] if rows else None

    async def list_lessons_for_unit(self, unit_id: UUID) -> list[dict[str, Any]]:
        return await self._get(
            "lessons",
            {
                "select": "id,unit_id,sort_order,title_ja,title_my,study_cards",
                "unit_id": f"eq.{unit_id}",
                "order": "sort_order.asc",
            },
            public=True,
        )

    async def list_published_questions_for_lessons(self, lesson_ids: list[str]) -> list[dict[str, Any]]:
        if not lesson_ids:
            return []
        joined = ",".join(lesson_ids)
        return await self._get(
            "questions",
            {
                "select": (
                    "id,lesson_id,sort_order,type,skill,grammar_tag,"
                    "prompt_ja,prompt_my,options,correct_answer,explanation_my,audio_path"
                ),
                "lesson_id": f"in.({joined})",
                "status": "eq.published",
                "order": "sort_order.asc",
            },
            public=True,
        )

    async def _post(
        self,
        table: str,
        payload: dict[str, Any] | list[dict[str, Any]],
        *,
        upsert: bool = False,
        on_conflict: str | None = None,
    ) -> list[dict[str, Any]]:
        url = f"{self._base_url}/rest/v1/{table}"
        prefer = (
            "resolution=merge-duplicates,return=representation"
            if upsert
            else "return=representation"
        )
        headers = {**self._headers, "Prefer": prefer}
        params = {"on_conflict": on_conflict} if on_conflict else None
        response = await self._client.post(url, headers=headers, params=params, json=payload)
        response.raise_for_status()
        return response.json()

    async def _rpc(self, name: str, payload: dict[str, Any]) -> dict[str, Any]:
        url = f"{self._base_url}/rest/v1/rpc/{name}"
        response = await self._client.post(url, headers=self._headers, json=payload)
        response.raise_for_status()
        return response.json()

    async def list_published_questionbank_questions(
        self,
        *,
        exam_set_id: UUID | None = None,
    ) -> list[dict[str, Any]]:
        params: dict[str, str] = {
            "select": (
                "id,exam_set_id,order_index,skill,category,difficulty,"
                "instruction_ja,passage_ja,prompt_ja,prompt_my,"
                "choices,audio_url,concept_id,vocab_ids,exam_sets!inner(is_practice)"
            ),
            "is_published": "eq.true",
            "exam_sets.is_published": "eq.true",
            "exam_sets.is_practice": "eq.false",
            "order": "order_index.asc",
            "limit": "300",
        }
        if exam_set_id is not None:
            params["exam_set_id"] = f"eq.{exam_set_id}"
        try:
            return await self._get(
                "questions",
                params,
                schema="questionbank",
            )
        except httpx.HTTPStatusError as exc:
            if exc.response.status_code == 406:
                return []
            raise

    async def list_questionbank_questions_by_ids(self, question_ids: list[str]) -> list[dict[str, Any]]:
        if not question_ids:
            return []
        joined = ",".join(question_ids)
        try:
            return await self._get(
                "questions",
                {
                    "select": (
                        "id,exam_set_id,skill,category,prompt_ja,prompt_my,"
                        "choices,correct_answer,explanation,explanation_my,"
                        "distractor_explanations,error_cause_map,concept_id,vocab_ids"
                    ),
                    "id": f"in.({joined})",
                },
                schema="questionbank",
            )
        except httpx.HTTPStatusError as exc:
            if exc.response.status_code == 406:
                return []
            raise

    async def get_free_diagnostic_exam_set(self) -> dict[str, Any] | None:
        try:
            rows = await self._get(
                "exam_sets",
                {
                    "select": "id,slug,title,jlpt_level,total_questions,time_limit_minutes",
                    "is_published": "eq.true",
                    "is_free_diagnostic": "eq.true",
                    "is_practice": "eq.false",
                    "limit": "1",
                },
                schema="questionbank",
            )
            return rows[0] if rows else None
        except httpx.HTTPStatusError as exc:
            if exc.response.status_code == 406:
                return None
            raise

    async def get_user_entitlement(self, user_id: UUID, exam: str = "ged") -> dict[str, Any]:
        if exam != "ged":
            rows = await self._get("exam_entitlements", {
                "user_id": f"eq.{user_id}", "exam": f"eq.{exam}", "limit": "1",
            })
            return rows[0] if rows else {"plan_tier": "free"}
        rows = await self._get(
            "user_entitlements",
            {
                "select": "user_id,plan_tier,diagnostic_completed,expires_at,billing_provider,product_id,last_verified_at,updated_at",
                "user_id": f"eq.{user_id}",
                "limit": "1",
            },
        )
        if rows:
            return rows[0]
        return {
            "user_id": str(user_id),
            "plan_tier": "free",
            "diagnostic_completed": False,
            "expires_at": None,
        }

    async def upsert_user_entitlement(
        self,
        user_id: UUID,
        *,
        exam: str = "ged",
        plan_tier: str,
        last_verified_at: str,
        expires_at: str | None = None,
        billing_provider: str | None = None,
        product_id: str | None = None,
        external_customer_id: str | None = None,
        store_transaction: str | None = None,
    ) -> dict[str, Any]:
        if exam != "ged":
            return await self._rpc("apply_verified_sat_entitlement", {
                "p_store_transaction": store_transaction,
                "p_user_id": str(user_id), "p_exam": exam, "p_plan_tier": plan_tier,
                "p_expires_at": expires_at, "p_product_id": product_id,
                "p_verified_at": last_verified_at,
            })
        return await self._rpc(
            "apply_billing_entitlement",
            {
                "p_user_id": str(user_id),
                "p_plan_tier": plan_tier,
                "p_expires_at": expires_at,
                "p_billing_provider": billing_provider,
                "p_product_id": product_id,
                "p_external_customer_id": external_customer_id,
                "p_verified_at": last_verified_at,
            },
        )

    async def list_published_study_guides(self) -> list[dict[str, Any]]:
        return await self._get(
            "study_guides",
            {
                "select": "id,slug,category,title_en,title_my,summary_en,summary_my,body_md_en,body_md_my,sort_order",
                "is_published": "eq.true",
                "order": "sort_order.asc",
            },
        )

    async def get_mini_lesson(self, concept_id: str) -> dict[str, Any] | None:
        rows = await self._get(
            "mini_lessons",
            {
                "select": "concept_id,prerequisite_concepts,title_en,title_my,body_md_en,body_md_my,examples_json",
                "concept_id": f"eq.{concept_id}",
                "is_published": "eq.true",
                "limit": "1",
            },
        )
        return rows[0] if rows else None

    async def list_mini_lessons_by_ids(self, concept_ids: list[str]) -> list[dict[str, Any]]:
        clean = [c.strip() for c in concept_ids if c and c.strip()]
        if not clean:
            return []
        joined = ",".join(_quoted_filter_value(value) for value in clean)
        return await self._get(
            "mini_lessons",
            {
                "select": "concept_id,prerequisite_concepts,title_en,title_my,body_md_en,body_md_my,examples_json",
                "concept_id": f"in.({joined})",
                "is_published": "eq.true",
            },
        )

    async def list_vocab_entries(
        self,
        *,
        query: str | None = None,
        confusable_group_id: str | None = None,
        limit: int = 120,
    ) -> list[dict[str, Any]]:
        params: dict[str, str] = {
            "select": (
                "id,word_ja,reading_kana,meaning_en,meaning_my,exam_weight,"
                "example_sentence_ja,example_sentence_en,example_sentence_my,"
                "confusable_group_id,audio_url,memory_tip_en,memory_tip_my"
            ),
            "is_published": "eq.true",
            "order": "exam_weight.desc,word_ja.asc",
            "limit": str(max(1, min(limit, 500))),
        }
        if confusable_group_id:
            params["confusable_group_id"] = f"eq.{confusable_group_id}"
        if query and query.strip():
            pattern = _quoted_filter_value(f"*{query.strip()}*")
            fields = ("word_ja", "reading_kana", "meaning_my", "meaning_en")
            terms = ",".join(f"{field}.ilike.{pattern}" for field in fields)
            params["or"] = f"({terms})"
        try:
            return await self._get("vocab_entries", params, schema="questionbank")
        except httpx.HTTPStatusError as exc:
            if exc.response.status_code == 406:
                return []
            raise

    async def list_vocab_by_words(self, words: list[str]) -> list[dict[str, Any]]:
        clean = [w.strip() for w in words if w and w.strip()]
        if not clean:
            return []
        joined = ",".join(_quoted_filter_value(value) for value in clean)
        try:
            return await self._get(
                "vocab_entries",
                {
                    "select": (
                        "id,word_ja,reading_kana,meaning_en,meaning_my,exam_weight,"
                        "confusable_group_id,memory_tip_en,memory_tip_my"
                    ),
                    "word_ja": f"in.({joined})",
                    "is_published": "eq.true",
                },
                schema="questionbank",
            )
        except httpx.HTTPStatusError as exc:
            if exc.response.status_code == 406:
                return []
            raise

    async def list_recent_user_attempts_detailed(
        self,
        user_id: UUID,
        limit: int = 300,
    ) -> list[dict[str, Any]]:
        rows = await self._get(
            "question_attempts",
            {
                "select": "question_id,practice_question_id,correct,selected_choice,error_cause,elapsed_seconds,attempted_at",
                "user_id": f"eq.{user_id}",
                "order": "attempted_at.desc",
                "limit": str(limit),
            },
        )

        return [
            {**row, "question_id": row["question_id"] or row["practice_question_id"]}
            for row in rows
        ]

    async def create_mock_test(
        self,
        user_id: UUID,
        title: str,
        duration_seconds: int,
        question_ids: list[str],
        mode: str,
    ) -> dict[str, Any]:
        rows = await self._post(
            "mock_tests",
            {
                "user_id": str(user_id),
                "title": title,
                "duration_seconds": duration_seconds,
                "question_ids": question_ids,
                "generated_mode": mode,
            },
        )
        return rows[0]

    async def get_mock_test(self, mock_test_id: UUID, user_id: UUID) -> dict[str, Any] | None:
        rows = await self._get(
            "mock_tests",
            {
                "select": "id,user_id,title,duration_seconds,question_ids,generated_mode,completed_response",
                "id": f"eq.{mock_test_id}",
                "user_id": f"eq.{user_id}",
                "limit": "1",
            },
        )
        return rows[0] if rows else None

    async def record_mock_test_submission(
        self,
        mock_test_id: UUID,
        user_id: UUID,
        answers: dict[str, str],
        response: dict[str, Any],
    ) -> dict[str, Any]:
        return await self._rpc(
            "record_mock_test_submission",
            {
                "p_test_id": str(mock_test_id),
                "p_user_id": str(user_id),
                "p_answers": answers,
                "p_response": response,
            },
        )

    async def create_question_report(
        self,
        question_id: UUID,
        user_id: UUID,
        reason: str,
        note: str,
    ) -> dict[str, Any]:
        return await self._rpc(
            "create_question_report",
            {
                "p_question_id": str(question_id),
                "p_user_id": str(user_id),
                "p_reason": reason,
                "p_note": note.strip(),
            },
        )

    async def list_recent_attempts_for_user(self, user_id: UUID) -> list[dict[str, Any]]:
        rows = await self._get(
            "question_attempts",
            {
                "select": "correct,attempted_at,lesson:questions!question_id(skill),practice:questions!practice_question_id(skill)",
                "user_id": f"eq.{user_id}",
                "order": "attempted_at.desc",
                "limit": "200",
            },
        )
        normalized: list[dict[str, Any]] = []
        for row in rows:
            q_rel = row.get("lesson") or row.get("practice") or {}
            skill = q_rel.get("skill") if isinstance(q_rel, dict) else None
            if skill:
                normalized.append({"skill": skill, "correct": bool(row.get("correct"))})
        return normalized

    async def delete_auth_user(self, user_id: UUID) -> None:
        response = await self._client.request(
            "DELETE",
            f"{self._base_url}/auth/v1/admin/users/{user_id}",
            headers=self._headers,
            json={"should_soft_delete": False},
        )
        if response.status_code == 404:
            try:
                error = response.json()
            except ValueError:
                error = None
            if isinstance(error, dict) and (
                error.get("error_code") == "user_not_found"
                or error.get("code") == "user_not_found"
            ):
                return
        response.raise_for_status()

    async def sync_progress(self, user_id: UUID, payload: dict[str, Any]) -> dict[str, Any]:
        return await self._rpc(
            "sync_progress", {"p_user_id": str(user_id), "p_payload": payload}
        )


def get_supabase_client(
    request: Request, settings: Settings = Depends(get_settings)
) -> SupabaseRestClient:
    return SupabaseRestClient(settings, request.app.state.http)
