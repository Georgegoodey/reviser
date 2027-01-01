# Development

## Run

See the [README](../README.md#run-it). Use `127.0.0.1`, not `localhost`, for the API: on some Windows setups `localhost` tries IPv6 first and every connection stalls for seconds.

## Configuration

Environment variables (or `backend/.env`), all prefixed `REVISER_`:

| Variable | Default | Meaning |
|---|---|---|
| `REVISER_DATABASE_URL` | the Docker container from `docker-compose.yml` (port 5433) | The one connection string, `postgresql+psycopg://...` |
| `REVISER_CONTENT_DIR` | `backend/app/content` | Where the flashcard files are read from |
| `REVISER_TIMEZONE` | `Europe/London` | The timezone that decides what "today" and a streak are |
| `REVISER_CORS_ORIGINS` | `http://localhost:5173` | Comma separated list; only needed when the frontend is served from another origin |
| `REVISER_ENVIRONMENT` | `development` | `production` hides `/docs` and the OpenAPI schema |

## Test and check

```powershell
cd backend
.\.venv\Scripts\python -m pytest
.\.venv\Scripts\python -m ruff check .
cd ..\frontend
npm run typecheck
npm run build
```

Start the database first (`docker compose up -d db`). Backend tests run against a real Postgres: a `reviser_test` database on the same container, created if missing and migrated at the start of the run; its user tables are emptied before each test, and the clock is frozen (`app.state.now`). If Postgres is unreachable the run stops with a message. Test files: `test_srs.py` (scheduling maths), `test_seed.py` (flashcard sync), `test_api.py` (flashcard endpoints), `test_quizzes.py`, `test_constraints.py` (the database refuses bad data), `test_question_bank.py` (the shipped questions), `test_notes.py` (Learn), `test_note_content.py` (the shipped notes, in a database of its own that is built from nothing).

**Migrations:** `alembic upgrade head`, `alembic revision --autogenerate -m "what changed"` (read the result before keeping it), `alembic check` (models and migrations agree). Run them from `backend/`.

## Adding things

**A flashcard deck:** edit or add a JSON file under `backend/app/content/`. **Multiple choice questions:** add a SQL seed file and a migration that runs it. See [question bank](features/question-bank.md). **Notes:** see [Learn](features/learn.md).

**An endpoint:** put the behaviour in a function in `services/`, add a thin route in `api/`, add the request or response type to `schemas.py` and `frontend/src/lib/types.ts`, then a test in `tests/test_api.py`.

**A feature page:** make `frontend/src/features/<name>/` with `api.ts`, `hooks.ts`, the page, and an `index.ts`; add the route in `app/App.tsx`; write `docs/features/<name>.md` and link it from `docs/README.md`.

**A component:** make `frontend/src/components/<Name>/` with the component, a `.css` file, and an `index.ts`; export it from `components/index.ts`; document it in the matching file under `docs/components/`. See [components](components/README.md#conventions).

## Not done yet

- A daily limit on new flashcards
- Editing a flashcard in the app (user flashcards can be added and deleted)
- Frontend tests
- Sign-in: the app assumes one user on your own machine
- A production deployment (Dockerfile for the API, CI)
