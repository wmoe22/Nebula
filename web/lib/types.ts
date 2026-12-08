export type QuestionType =
  | "multiple_choice"
  | "fill_in_blank"
  | "sentence_reorder"
  | "listening"
  | "kanji_draw";

export type SkillType = "vocab" | "grammar" | "reading" | "listening";

export type QuestionStatus = "draft" | "reviewed" | "published";

export interface Unit {
  id: string;
  level: string;
  sort_order: number;
  title_ja: string;
  title_my: string;
  version: number;
  published: boolean;
}

export interface StudyCardExample {
  ja: string;
  my: string;
}

export interface StudyCardVocabItem {
  ja: string;
  reading: string;
  my: string;
}

export interface StudyCard {
  id: string;
  card_type: string;
  title_ja: string;
  title_my: string;
  grammar_pattern?: string | null;
  grammar_tag?: string | null;
  body_my: string;
  examples?: StudyCardExample[];
  items?: StudyCardVocabItem[];
}

export interface Lesson {
  id: string;
  unit_id: string;
  sort_order: number;
  title_ja: string;
  title_my: string;
  study_cards?: StudyCard[];
}

export interface Question {
  id: string;
  lesson_id: string;
  sort_order: number;
  type: QuestionType;
  skill: SkillType;
  grammar_tag: string;
  prompt_ja: string;
  prompt_my: string;
  options: string[];
  correct_answer: string;
  explanation_my: string;
  audio_path: string | null;
  status: QuestionStatus;
}

export interface MissedQuestionStat {
  question_id: string;
  prompt_ja: string;
  miss_count: number;
}

export interface AdminDashboardStats {
  totalUsers: number;
  lessonsCompleted: number;
  mostMissed: MissedQuestionStat[];
}

export interface QuestionReport {
  id: string;
  question_id: string;
  question_prompt_ja?: string | null;
  reason: string;
  note: string;
  status: "open" | "resolved" | "dismissed";
  created_at: string;
  questions: Question | null;
}
