# Nebula backend (FastAPI)

See the [application overview](../docs/architecture/OVERVIEW.md) for the shared GED and JLPT services.

## Setup

```bash
cd backend
uv venv .venv
source .venv/bin/activate
uv pip install -e ".[dev]"
cp .env.example .env
```

## Run

```bash
uvicorn app.main:app --reload --port 8000
```

## Test

```bash
pytest
```
