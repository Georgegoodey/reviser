# Best practices audit

Where the code follows good practice, where it does not yet, and why. Written after a review of the backend, frontend and docs; each item points at the code. The Python and Docker practices here are the same ones the [quiz topics](features/quiz.md) teach, each with a source in the question bank.

## Followed

| Practice | Where |
|---|---|
| One setting for the database, read from the environment with a typed settings class; production refuses the development default | `backend/app/core/config.py` |
| Schema changes through migrations, with explicit constraint names (naming convention) so autogenerate and the database agree; `alembic check` is clean | `backend/migrations/`, `db/models.py` |
| Integrity in the database: `CHECK`s, composite foreign keys, a partial unique index, a deferred constraint trigger, `RESTRICT` on history | [quiz](features/quiz.md#data-model), `migrations/versions/0001_create_schema.py` |
| `timestamptz` everywhere, timezone-aware datetimes, time injected for tests | `db/models.py`, `api/deps.py` |
| Thin routers, behaviour in services, one place that turns domain errors into HTTP | `api/`, `services/`, `api/errors.py` |
| Request is one transaction; the yield dependency uses `scope="function"` so the commit happens before the response is sent | `api/deps.py` |
| Row locks where two requests could race (`SELECT ... FOR UPDATE` when grading and answering) | `services/study.py`, `services/quizzes.py` |
| Database does the aggregation (grouped counts, distinct review days in the user's timezone) instead of loading rows into Python | `services/stats.py`, `services/decks.py` |
| Constraint-backed uniqueness with the `IntegrityError` mapped to 409, not check-then-insert only | `services/decks.py`, `api/errors.py` |
| Tests against real Postgres in a separate database, never the development one; constraints have their own tests | `backend/tests/` |
| Dev database in Docker Compose: pinned major version, loopback-only port, named volume, healthcheck, `restart: unless-stopped` | `docker-compose.yml` |
| Content validated strictly on load (`extra="forbid"`, https sources required) | `services/seed.py` |
| Typed API contract mirrored in `frontend/src/lib/types.ts`; one fetch wrapper that turns FastAPI error details (including 422 lists) into readable messages | `frontend/src/lib/` |
| Query keys defined once; mutations invalidate through them | `frontend/src/lib/queryKeys.ts` |
| Accessible building blocks: native `<dialog>`, labelled fields, tab and radio roles, keyboard-operable cards and rows | `frontend/src/components/` |
| Dependencies have lower and upper bounds | `backend/pyproject.toml` |

## Not done yet

| Gap | Why it matters | Next step |
|---|---|---|
| No continuous integration | Tests, ruff and the frontend build only run when someone remembers | A workflow that starts the Postgres service, runs `pytest`, `ruff check`, `alembic check` and `npm run build` |
| No Dockerfile for the API | Only the database is containerised | A multi-stage image, non-root user, and the API added to Compose |
| No static type checking for Python (mypy or pyright) | Type hints are written but not enforced | Add mypy in strict mode for `app/` |
| No lock file for Python dependencies | Installs can differ between machines | Use `uv` and commit `uv.lock` |
| Migrations run at API start without a lock | Two API workers starting together would race | Take a Postgres advisory lock around `upgrade`, or run migrations as a separate step |
| No structured logging configuration | Only default logging | Configure logging once at start, with request ids |
| No pagination on flashcard lists | Fine at this size, not at thousands | Add `limit` and `offset` |
| No frontend tests | Regressions in the study and quiz flows are caught by hand | Vitest and Testing Library for the hooks and the quiz runner |
| Unused generic components (`Disclosure`, `Spacer`, `Checkbox`, `useMediaQuery`) | Kept as a starter set; dead code until used | Use or delete them when the set is reviewed |
| One user, no authentication | Fine on a personal machine | Add sign-in before exposing it |
