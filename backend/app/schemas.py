from datetime import date, datetime
from typing import Annotated, Literal
from uuid import UUID

from pydantic import BaseModel, Field

QuestionType = Literal["multiple_choice", "fill_in_blank", "sentence_reorder", "listening", "kanji_draw"]
SkillType = Literal["vocab", "grammar", "reading", "listening"]
MAX_MOCK_QUESTIONS = 100
MAX_EXAM_SECONDS = 2 * 60 * 60
QuestionIdText = Annotated[str, Field(min_length=1, max_length=36)]
AnswerText = Annotated[str, Field(max_length=2000)]


class HealthResponse(BaseModel):
    status: Literal["ok"] = "ok"


class UnitSummary(BaseModel):
    id: UUID
    level: str
    sort_order: int
    title_ja: str
    title_my: str
    version: int


class QuestionItem(BaseModel):
    id: UUID
    lesson_id: UUID
    sort_order: int
    type: QuestionType
    skill: SkillType
    grammar_tag: str
    prompt_ja: str
    prompt_my: str
    options: list[str]
    correct_answer: str
    explanation_my: str
    audio_url: str | None = None


class StudyCardExample(BaseModel):
    ja: str
    my: str


class StudyCardVocabItem(BaseModel):
    ja: str
    reading: str
    my: str


class StudyCard(BaseModel):
    id: str
    card_type: str = "grammar"
    title_ja: str
    title_my: str
    grammar_pattern: str | None = None
    grammar_tag: str | None = None
    body_my: str
    examples: list[StudyCardExample] = []
    items: list[StudyCardVocabItem] = []


class LessonPack(BaseModel):
    id: UUID
    unit_id: UUID
    sort_order: int
    title_ja: str
    title_my: str
    study_cards: list[StudyCard] = []
    questions: list[QuestionItem]


class UnitPackResponse(BaseModel):
    unit: UnitSummary
    lessons: list[LessonPack]


class SkillReadiness(BaseModel):
    skill: SkillType
    accuracy: int
    attempts: int


class ReadinessResponse(BaseModel):
    overall: int
    skills: list[SkillReadiness]


class MockTestGenerateRequest(BaseModel):
    question_count: int = Field(default=20, ge=1, le=MAX_MOCK_QUESTIONS)
    duration_seconds: int = Field(default=900, ge=1, le=MAX_EXAM_SECONDS)
    mode: Literal["standard", "diagnostic", "adaptive"] = "standard"


class MockTestQuestion(BaseModel):
    id: UUID
    lesson_id: UUID
    type: QuestionType
    skill: SkillType
    grammar_tag: str
    prompt_ja: str
    prompt_my: str
    options: list[str]
    difficulty: str = "medium"
    audio_url: str | None = None
    concept_id: str | None = None
    vocab_ids: list[str] = []


class MockTestGenerateResponse(BaseModel):
    id: UUID
    title: str
    duration_seconds: int
    mode: str = "standard"
    questions: list[MockTestQuestion]


class MockTestSubmitRequest(BaseModel):
    answers: dict[QuestionIdText, AnswerText] = Field(max_length=MAX_MOCK_QUESTIONS)
    timings_seconds: dict[QuestionIdText, Annotated[int, Field(ge=0, le=MAX_EXAM_SECONDS)]] = (
        Field(default_factory=dict, max_length=MAX_MOCK_QUESTIONS)
    )


class SkillScoreBreakdown(BaseModel):
    correct: int
    total: int


class QuestionReviewItem(BaseModel):
    question_id: str
    skill: SkillType
    category: str = ""
    prompt_ja: str = ""
    submitted_choice: str = ""
    correct_answer: str = ""
    is_correct: bool
    error_cause: str | None = None
    distractor_rationale: str | None = None
    explanation: str = ""
    concept_id: str | None = None
    vocab_ids: list[str] = []
    elapsed_seconds: int | None = None


class WeakConceptSummary(BaseModel):
    concept_id: str
    title_en: str
    title_my: str
    missed_count: int
    prerequisite_concepts: list[str] = []


class MockTestSubmitResponse(BaseModel):
    mock_test_id: UUID
    score: int
    total: int
    pass_probability: int = 0
    skill_breakdown: dict[str, SkillScoreBreakdown]
    cause_breakdown: dict[str, int] = {}
    weak_concepts: list[WeakConceptSummary] = []
    review_items: list[QuestionReviewItem] = []
    paywall_required: bool = False


class EntitlementResponse(BaseModel):
    user_id: UUID
    plan_tier: Literal["free", "pro"] = "free"
    diagnostic_completed: bool = False
    can_access_adaptive_drills: bool = False
    can_access_extra_mocks: bool = False
    expires_at: datetime | None = None


class VerifyPurchaseRequest(BaseModel):
    provider: Literal["apple", "google", "revenuecat"] = "revenuecat"
    product_id: str = Field(..., min_length=1, max_length=128)
    transaction_id: str | None = Field(default=None, max_length=256)
    receipt_data: str | None = Field(default=None, max_length=16384)


class StudyGuideItem(BaseModel):
    id: UUID
    slug: str
    category: str
    title_en: str
    title_my: str
    summary_en: str
    summary_my: str
    body_md_en: str
    body_md_my: str
    sort_order: int


class MiniLessonResponse(BaseModel):
    concept_id: str
    prerequisite_concepts: list[str] = []
    title_en: str
    title_my: str
    body_md_en: str
    body_md_my: str
    examples_json: list[dict[str, str]] = []


class VocabEntryItem(BaseModel):
    id: UUID
    word_ja: str
    reading_kana: str
    meaning_en: str
    meaning_my: str
    exam_weight: int
    example_sentence_ja: str | None = None
    example_sentence_en: str | None = None
    example_sentence_my: str | None = None
    confusable_group_id: str | None = None
    audio_url: str | None = None
    memory_tip_en: str | None = None
    memory_tip_my: str | None = None


class TutorCoachInsight(BaseModel):
    top_error_causes: list[dict[str, int | str]] = []
    weak_concepts: list[WeakConceptSummary] = []
    study_habits: list[str] = []
    recommended_drill_count: int = 10


SyncClientId = Annotated[str, Field(min_length=1, max_length=180)]


class LessonResultSyncItem(BaseModel):
    id: SyncClientId
    lesson_id: UUID
    xp: int = Field(ge=0, le=100_000)
    accuracy: float = Field(ge=0, le=100)
    completed_at: datetime


class QuestionAttemptSyncItem(BaseModel):
    id: SyncClientId
    question_id: UUID
    correct: bool
    attempted_at: datetime
    next_review_at: datetime | None = None
    review_stage: int = Field(default=0, ge=0, le=3)
    selected_choice: str | None = Field(default=None, max_length=2000)
    error_cause: str | None = Field(default=None, max_length=100)
    elapsed_seconds: int | None = Field(default=None, ge=0, le=86_400)


class DailyActivitySyncItem(BaseModel):
    activity_date: date
    xp: int = Field(ge=0, le=100_000)
    minutes: int = Field(ge=0, le=1440)


class ProgressSyncRequest(BaseModel):
    exam_date: date | None = None
    daily_goal: Literal[5, 10, 15, 20, 30] | None = None
    lesson_results: list[LessonResultSyncItem] = Field(default_factory=list, max_length=500)
    question_attempts: list[QuestionAttemptSyncItem] = Field(default_factory=list, max_length=500)
    daily_activity: list[DailyActivitySyncItem] = Field(default_factory=list, max_length=500)


class ProgressSyncResponse(BaseModel):
    synced_lessons: int
    synced_attempts: int
    synced_days: int


class RestoredLessonResult(LessonResultSyncItem):
    xp: int


class RestoredQuestionAttempt(BaseModel):
    id: SyncClientId
    question_id: UUID
    skill: SkillType
    correct: bool
    attempted_at: datetime
    next_review_at: datetime | None
    review_stage: int


class RestoredDailyActivity(BaseModel):
    activity_date: date
    xp: int
    minutes: int


class ProgressRestoreResponse(BaseModel):
    exam_date: date | None
    daily_goal: Literal[5, 10, 15, 20, 30] | None
    lesson_results: list[RestoredLessonResult]
    question_attempts: list[RestoredQuestionAttempt]
    daily_activity: list[RestoredDailyActivity]


ReportReason = Literal["wrong_answer", "unclear_burmese", "audio_issue", "typo", "other"]


class QuestionReportRequest(BaseModel):
    reason: ReportReason
    note: str = Field(default="", max_length=500)


class QuestionReportResponse(BaseModel):
    id: UUID
    question_id: UUID
    reason: ReportReason
    status: str
