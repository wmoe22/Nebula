# Nebula admin

## Setup

```bash
cd web
pnpm install
cp .env.example .env.local
```

## Run

```bash
pnpm dev
```

Open `http://localhost:3000`. It redirects to `/admin/login`. Sign in with a Supabase account that has the admin role to open `/admin`.

The workspace has four sections.

- **Overview** shows activity and links to tasks.
- **Curriculum** manages units, lessons, questions, and study cards.
- **Reports** handles learner submissions about questions.
- **Study guides** manages tutor guides and mini-lessons.
