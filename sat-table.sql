-- 1. Taxonomy lookup
CREATE TABLE skills (
    skill_id    SERIAL PRIMARY KEY,
    assessment  VARCHAR(50)  NOT NULL,          -- e.g., 'SAT'
    test        VARCHAR(100) NOT NULL,          -- e.g., 'Reading and Writing'
    domain      VARCHAR(150) NOT NULL,          -- e.g., 'Standard English Conventions'
    skill_name  VARCHAR(150) NOT NULL,          -- e.g., 'Boundaries'
    UNIQUE (assessment, test, domain, skill_name)
);

-- 2. Questions
CREATE TABLE questions (
    question_id     VARCHAR(16) PRIMARY KEY,    -- PDF ID, e.g., 'de55ec71'
    skill_id        INT         NOT NULL REFERENCES skills(skill_id),
    difficulty      VARCHAR(10) NOT NULL CHECK (difficulty IN ('Easy', 'Medium', 'Hard')),
    difficulty_rank SMALLINT    NOT NULL CHECK (difficulty_rank BETWEEN 1 AND 3),
    passage         TEXT        NOT NULL,       -- Text containing '______'
    prompt          TEXT        NOT NULL,       -- 'Which choice completes...'
    correct_label   CHAR(1)     NOT NULL CHECK (correct_label IN ('A', 'B', 'C', 'D')),
    full_rationale  TEXT        NOT NULL,       -- Unsplit rationale text
    created_at      TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Answer choices (with optional per-choice parsed rationale)
CREATE TABLE choices (
    choice_id   SERIAL  PRIMARY KEY,
    question_id VARCHAR(16) NOT NULL REFERENCES questions(question_id) ON DELETE CASCADE,
    label       CHAR(1)     NOT NULL CHECK (label IN ('A', 'B', 'C', 'D')),
    choice_text TEXT        NOT NULL,
    is_correct  BOOLEAN     NOT NULL DEFAULT FALSE,
    rationale   TEXT,                           -- Parsed feedback for this option
    UNIQUE (question_id, label)
);

CREATE INDEX idx_questions_skill_diff ON questions (skill_id, difficulty_rank);
CREATE INDEX idx_choices_question     ON choices (question_id);
