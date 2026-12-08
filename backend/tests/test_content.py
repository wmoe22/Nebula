from typing import Any
from uuid import UUID

from fastapi.testclient import TestClient

from app.main import create_app
from app.supabase_client import get_supabase_client

UNIT_ID = UUID("10000000-0000-0000-0000-000000000001")
LESSON_ID = UUID("20000000-0000-0000-0000-000000000101")
QUESTION_ID = UUID("30000000-0000-0000-0000-000000000109")


class FakeSupabaseClient:
    def public_audio_url(self, audio_path: str | None) -> str | None:
        if not audio_path:
            return None
        return f"https://example.supabase.co/storage/v1/object/public/audio/{audio_path}"

    async def list_published_units(self) -> list[dict[str, Any]]:
        return [
            {
                "id": str(UNIT_ID),
                "level": "N5",
                "sort_order": 1,
                "title_ja": "ユニット1",
                "title_my": "ယူနစ် ၁",
                "version": 2,
            }
        ]

    async def get_published_unit(self, unit_id: UUID) -> dict[str, Any] | None:
        if unit_id != UNIT_ID:
            return None
        return {
            "id": str(UNIT_ID),
            "level": "N5",
            "sort_order": 1,
            "title_ja": "ユニット1",
            "title_my": "ယူနစ် ၁",
            "version": 2,
        }

    async def list_lessons_for_unit(self, unit_id: UUID) -> list[dict[str, Any]]:
        return [
            {
                "id": str(LESSON_ID),
                "unit_id": str(UNIT_ID),
                "sort_order": 1,
                "title_ja": "あいさつ",
                "title_my": "နှုတ်ဆက်စကားများ",
                "study_cards": [
                    {
                        "id": "u01_c01",
                        "card_type": "grammar",
                        "title_ja": "Noun1 は Noun2 です",
                        "title_my": "နာမ် ၁ သည် နာမ် ၂ ဖြစ်သည်",
                        "grammar_pattern": "Noun1 は Noun2 です",
                        "grammar_tag": "noun_copula_affirmative",
                        "body_my": "は သည် Topic ကို ပြသည်။",
                        "examples": [{"ja": "私は学生です。", "my": "ကျွန်တော်သည် ကျောင်းသားဖြစ်သည်။"}],
                        "items": [],
                    }
                ],
            }
        ]

    async def list_published_questions_for_lessons(self, lesson_ids: list[str]) -> list[dict[str, Any]]:
        return [
            {
                "id": str(QUESTION_ID),
                "lesson_id": str(LESSON_ID),
                "sort_order": 1,
                "type": "listening",
                "skill": "listening",
                "grammar_tag": "greeting",
                "prompt_ja": "音声を聞いてください。",
                "prompt_my": "အသံဖိုင်ကို နားထောင်ပါ။",
                "options": ["こんばんは", "おはよう"],
                "correct_answer": "こんばんは",
                "explanation_my": "こんばんは သည် ညနေခင်း နှုတ်ဆက်စကား ဖြစ်သည်။",
                "audio_path": "placeholder/u1_l1_q9.mp3",
            }
        ]


def _client() -> TestClient:
    app = create_app()
    app.dependency_overrides[get_supabase_client] = lambda: FakeSupabaseClient()
    return TestClient(app)


def test_health_endpoint() -> None:
    client = _client()
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_list_units_returns_versions() -> None:
    client = _client()
    response = client.get("/content/units")
    assert response.status_code == 200
    data = response.json()
    assert len(data) == 1
    assert data[0]["id"] == str(UNIT_ID)
    assert data[0]["version"] == 2


def test_get_unit_pack_returns_lessons_and_audio_url() -> None:
    client = _client()
    response = client.get(f"/content/units/{UNIT_ID}/pack")
    assert response.status_code == 200
    pack = response.json()
    assert pack["unit"]["id"] == str(UNIT_ID)
    assert len(pack["lessons"]) == 1
    assert pack["lessons"][0]["study_cards"][0]["id"] == "u01_c01"
    question = pack["lessons"][0]["questions"][0]
    assert question["audio_url"] == "https://example.supabase.co/storage/v1/object/public/audio/placeholder/u1_l1_q9.mp3"


def test_get_missing_unit_pack_returns_404() -> None:
    client = _client()
    response = client.get("/content/units/99999999-0000-0000-0000-000000000099/pack")
    assert response.status_code == 404
