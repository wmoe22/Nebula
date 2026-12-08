from typing import Any
from uuid import UUID

from fastapi.testclient import TestClient

from app.auth import CurrentUser, get_current_user
from app.main import create_app
from app.mock_test_service import sample_mock_questions
from app.supabase_client import get_supabase_client

REPORT_ID = UUID("50000000-0000-0000-0000-000000000001")
QUESTION_ID = UUID("30000000-0000-0000-0000-000000000001")


class FakeReportSupabase:
    def __init__(self) -> None:
        self.calls: list[dict[str, Any]] = []

    async def create_question_report(
        self,
        question_id: UUID,
        user_id: UUID | None,
        reason: str,
        note: str,
    ) -> dict[str, Any]:
        self.calls.append(
            {
                "question_id": question_id,
                "user_id": user_id,
                "reason": reason,
                "note": note,
            }
        )
        return {
            "id": str(REPORT_ID),
            "question_id": str(question_id),
            "reason": reason,
            "status": "open",
        }


def test_report_question_requires_authentication() -> None:
    fake_db = FakeReportSupabase()
    app = create_app()
    app.dependency_overrides[get_supabase_client] = lambda: fake_db
    client = TestClient(app)

    path = f"/questions/{QUESTION_ID}/report"
    data = {"reason": "wrong_answer", "note": "Option B is also valid"}
    assert client.post(path, json=data).status_code == 401
    assert fake_db.calls == []

    user_id = UUID("50000000-0000-0000-0000-000000000002")
    app.dependency_overrides[get_current_user] = lambda: CurrentUser(user_id, None, "user")
    res = client.post(
        path,
        json=data,
    )
    assert res.status_code == 201
    body = res.json()
    assert body["id"] == str(REPORT_ID)
    assert body["question_id"] == str(QUESTION_ID)
    assert body["reason"] == "wrong_answer"
    assert body["status"] == "open"
    assert len(fake_db.calls) == 1
    assert fake_db.calls[0]["user_id"] == user_id


def test_sample_mock_questions_excludes_kanji_draw_and_prefers_harder() -> None:
    pool = [
        {"id": "k1", "type": "kanji_draw", "skill": "vocab", "grammar_tag": "kanji_yama", "difficulty": 3},
        {"id": "v1", "type": "multiple_choice", "skill": "vocab", "grammar_tag": "vocab_a", "difficulty": 1},
        {"id": "v2", "type": "multiple_choice", "skill": "vocab", "grammar_tag": "vocab_a", "difficulty": 3},
    ]
    sampled = sample_mock_questions(pool, limit=2)
    ids = [q["id"] for q in sampled]
    assert "k1" not in ids
    assert ids[0] == "v2"
