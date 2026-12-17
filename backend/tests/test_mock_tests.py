from datetime import datetime, timedelta, timezone
from typing import Any
from uuid import UUID, uuid4

import jwt
from fastapi.testclient import TestClient

from app.config import Settings, get_settings
from app.main import create_app
from app.supabase_client import get_supabase_client

TEST_SECRET = "test-jwt-secret-with-sufficient-length-32b"
MOCK_ID = UUID("40000000-0000-0000-0000-000000000001")
Q1 = "30000000-0000-0000-0000-000000000001"
Q2 = "30000000-0000-0000-0000-000000000002"
LESSON_ID = "20000000-0000-0000-0000-000000000001"


class FakeMockTestSupabase:
    def __init__(self, entitlement: dict[str, Any] | None = None) -> None:
        self.saved_results: list[dict[str, Any]] = []
        self.tests: dict[tuple[UUID, UUID], dict[str, Any]] = {}
        self.requested_exam_sets: list[UUID | None] = []
        self.entitlement = entitlement or {
            "plan_tier": "free",
            "diagnostic_completed": False,
            "expires_at": None,
        }

    async def get_user_entitlement(self, user_id: UUID) -> dict[str, Any]:
        return dict(self.entitlement)

    async def get_free_diagnostic_exam_set(self) -> dict[str, Any]:
        return {"id": LESSON_ID}

    async def list_published_questionbank_questions(
        self, exam_set_id: UUID | None = None,
    ) -> list[dict[str, Any]]:
        self.requested_exam_sets.append(exam_set_id)
        return self.questions()

    async def list_mini_lessons_by_ids(self, ids: list[str]) -> list[dict[str, Any]]:
        return []

    def public_audio_url(self, audio_path: str | None) -> str | None:
        return None

    def questions(self) -> list[dict[str, Any]]:
        return [
            {
                "id": Q1,
                "exam_set_id": LESSON_ID,
                "skill": "vocab",
                "category": "greeting",
                "prompt_ja": "おはよう",
                "prompt_my": "အဓိပ္ပာယ်",
                "choices": [
                    {"order": 1, "text": "မင်္ဂလာနံနက်ခင်းပါ"},
                    {"order": 2, "text": "ကျေးဇူးတင်ပါတယ်"},
                ],
                "correct_answer": "မင်္ဂလာနံနက်ခင်းပါ",
                "audio_url": None,
            },
            {
                "id": Q2,
                "exam_set_id": LESSON_ID,
                "skill": "grammar",
                "category": "desu",
                "prompt_ja": "がくせい ___。",
                "prompt_my": "ဖြည့်ပါ",
                "choices": [
                    {"order": 1, "text": "です"},
                    {"order": 2, "text": "か"},
                ],
                "correct_answer": "です",
                "audio_url": None,
            },
        ]

    async def create_mock_test(
        self,
        user_id: UUID,
        title: str,
        duration_seconds: int,
        question_ids: list[str],
        mode: str,
    ) -> dict[str, Any]:
        test_id = MOCK_ID if not self.tests else uuid4()
        row = {
            "id": str(test_id),
            "title": title,
            "duration_seconds": duration_seconds,
            "question_ids": question_ids,
            "generated_mode": mode,
        }
        self.tests[(test_id, user_id)] = row
        return row

    async def get_mock_test(self, mock_test_id: UUID, user_id: UUID) -> dict[str, Any] | None:
        return self.tests.get((mock_test_id, user_id))

    async def list_questionbank_questions_by_ids(self, question_ids: list[str]) -> list[dict[str, Any]]:
        return [question for question in self.questions() if question["id"] in question_ids]

    async def record_mock_test_submission(
        self,
        mock_test_id: UUID,
        user_id: UUID,
        answers: dict[str, str],
        response: dict[str, Any],
    ) -> dict[str, Any]:
        if self.entitlement["diagnostic_completed"]:
            return {"status": "payment_required"}
        row = self.tests[(mock_test_id, user_id)]
        response = {**response, "paywall_required": True}
        row["completed_response"] = response
        self.entitlement["diagnostic_completed"] = True
        self.saved_results.append(response)
        return {"status": "ok", "response": response}


def _token(sub: str) -> str:
    now = datetime.now(timezone.utc)
    return jwt.encode(
        {
            "sub": sub,
            "iss": "https://example.supabase.co/auth/v1",
            "aud": "authenticated",
            "iat": int(now.timestamp()),
            "exp": int((now + timedelta(hours=1)).timestamp()),
        },
        TEST_SECRET,
        algorithm="HS256",
    )


def test_generate_and_submit_mock_test() -> None:
    app = create_app()
    fake_db = FakeMockTestSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)
    headers = {"Authorization": f"Bearer {_token(str(uuid4()))}"}

    gen_res = client.post("/mock-tests/generate", json={"question_count": 2}, headers=headers)
    assert gen_res.status_code == 200
    gen_body = gen_res.json()
    assert gen_body["id"] == str(MOCK_ID)
    assert len(gen_body["questions"]) == 2

    sub_res = client.post(
        f"/mock-tests/{MOCK_ID}/submit",
        json={"answers": {Q1: "မင်္ဂလာနံနက်ခင်းပါ", Q2: "か"}},
        headers=headers,
    )
    assert sub_res.status_code == 200
    sub_body = sub_res.json()
    assert sub_body["score"] == 1
    assert sub_body["total"] == 2
    assert sub_body["skill_breakdown"]["vocab"] == {"correct": 1, "total": 1}
    assert sub_body["skill_breakdown"]["grammar"] == {"correct": 0, "total": 1}
    assert len(fake_db.saved_results) == 1
    assert client.post(
        f"/mock-tests/{MOCK_ID}/submit",
        json={"answers": {Q1: "ကျေးဇူးတင်ပါတယ်", Q2: "です"}},
        headers=headers,
    ).json() == sub_body
    assert len(fake_db.saved_results) == 1


class FakeQuestionbankSupabase(FakeMockTestSupabase):
    def questions(self) -> list[dict[str, Any]]:
        return [
            {
                "id": Q1,
                "exam_set_id": LESSON_ID,
                "order_index": 1,
                "skill": "reading",
                "category": "Comprehension (Short passages)",
                "instruction_ja": "つぎの ぶんを よんで こたえて ください。",
                "passage_ja": "きのう 友だちと 映画を 見ました。",
                "prompt_ja": "だれと 映画を 見ましたか。",
                "prompt_my": None,
                "choices": [
                    {"order": "1", "text": "友だち"},
                    {"order": "2", "text": "先生"},
                ],
                "correct_answer": "友だち",
                "audio_url": None,
            }
        ]

def test_generate_and_submit_from_questionbank() -> None:
    app = create_app()
    fake_db = FakeQuestionbankSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)
    headers = {"Authorization": f"Bearer {_token(str(uuid4()))}"}

    gen_res = client.post("/mock-tests/generate", json={"question_count": 10}, headers=headers)
    assert gen_res.status_code == 200
    q = gen_res.json()["questions"][0]
    assert q["skill"] == "reading"
    assert q["grammar_tag"] == "Comprehension (Short passages)"
    assert "きのう 友だちと 映画を 見ました。" in q["prompt_ja"]
    assert q["options"] == ["友だち", "先生"]

    sub_res = client.post(
        f"/mock-tests/{MOCK_ID}/submit",
        json={"answers": {Q1: "友だち"}},
        headers=headers,
    )
    assert sub_res.status_code == 200
    assert sub_res.json()["score"] == 1
    assert sub_res.json()["skill_breakdown"]["reading"] == {"correct": 1, "total": 1}


def test_submission_with_missing_questions_preserves_full_denominator() -> None:
    class MissingQuestionSupabase(FakeMockTestSupabase):
        async def list_questionbank_questions_by_ids(self, question_ids: list[str]) -> list[dict[str, Any]]:
            questions = await super().list_questionbank_questions_by_ids(question_ids)
            return questions[:1]

    app = create_app()
    fake_db = MissingQuestionSupabase()
    app.dependency_overrides[get_settings] = lambda: Settings(
        supabase_url="https://example.supabase.co",
        supabase_jwt_secret=TEST_SECRET,
    )
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)
    headers = {"Authorization": f"Bearer {_token(str(uuid4()))}"}

    assert client.post(
        "/mock-tests/generate", json={"question_count": 2}, headers=headers,
    ).status_code == 200
    response = client.post(
        f"/mock-tests/{MOCK_ID}/submit", json={"answers": {}}, headers=headers,
    )
    assert response.status_code == 409
    assert fake_db.saved_results == []
