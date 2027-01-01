# Architecture

```
Browser (React)  --/api-->  FastAPI  -->  services  -->  SQLAlchemy  -->  Postgres 17 (Docker)
                                              ^                              ^
              app/content/*.json (flashcards) +   Alembic migrations + migrations/seed/*.sql (schema, question bank)
```

## Backend (`backend/app`)

| Folder | Role |
|---|---|
| `api/` | Thin FastAPI routers. They validate input, call a service and shape the response. No logic. |
| `services/` | All the behaviour: `srs.py` (scheduling), `study.py` (flashcard queue and answers), `quizzes.py` (topics, quizzes, answers, history), `notes.py` (a topic's notes), `decks.py`, `stats.py`, `seed.py` (flashcard sync). |
| `db/` | `models.py` (tables), `database.py` (engine and the unit-of-work `session()`), `migrate.py` (runs Alembic from code). |
| `content/` | The flashcards as JSON, one file per deck. |
| `core/` | `config.py` (settings from `REVISER_*` environment variables) and `errors.py`. |
| `schemas.py` | Request and response bodies (Pydantic). `FlashcardContent` is shared by the API and the content files, so both are validated the same way. |

Outside `app/`: `migrations/` (Alembic: `versions/`, and `seed/` with the question bank and the notes as SQL).

`create_app(settings)` builds the app. At start it runs `alembic upgrade head`, then syncs the flashcard files. Tests pass their own settings and a test database.

### Data model

Flashcards: `decks` → `flashcards` → `flashcard_reviews`. A flashcard holds its wording, `difficulty`, `source` and its schedule (`ease`, `interval_days`, `repetitions`, `lapses`, `due_at`, `last_reviewed_at`). `key` is a stable id inside a deck that content files match on; flashcards made in the app have none.

Multiple choice: `topics` → `mc_questions` → `mc_choices`. Quizzes: `quizzes` → `quiz_questions` (the fixed set and order) → `quiz_answers` (exists only once answered), with `quiz_topics` linking a quiz to the topics it drew from. See [Test](features/test.md) for the constraints the database enforces.

Notes: `topics` → `note_sections` → `note_sources`. A section also has questions (`mc_questions.section_id`) and flashcards (`flashcards.section_id`), and a topic with notes has one deck (`decks.topic_id`). See [Learn](features/learn.md).

The schedule is on the flashcard because there is one user. If this becomes multi-user, move it to a `flashcard_state(user_id, flashcard_id)` table.

### Decisions worth knowing

- **One database, one connection string.** `REVISER_DATABASE_URL`, default pointing at the Docker container. There is no database switching. In production the setting must be set (the app refuses to start on the development default).
- **The database enforces the rules** (constraints, composite foreign keys, a trigger), not just the services. See [best practices](best-practices.md).
- **Time is timezone-aware** (`timestamptz`). "Today" and the streak use `REVISER_TIMEZONE`.
- **Time is injected** (`get_now` dependency), so tests move the clock instead of sleeping.
- **Content files own their flashcards' wording, not their progress.** See [question bank](features/question-bank.md).
- **Schema changes go through Alembic.** `alembic revision --autogenerate`, then read and edit the file; `alembic check` reports drift between models and migrations.
- **A request is one transaction.** The session dependency uses `scope="function"`, so it commits before the response is sent.
- **Errors**: services raise `NotFound`, `Conflict` or `InvalidInput`; `api/errors.py` turns them into `{"detail": ...}`. A database `IntegrityError` that slips through becomes a 409.

## Frontend (`frontend/src`)

| Folder | Role |
|---|---|
| `app/` | The shell: `App` (routes) and `Header`. |
| `components/` | Generic UI with no knowledge of decks or flashcards. See [components](components/README.md). |
| `features/<name>/` | One folder per feature: pages, feature-specific components, `api.ts` (calls) and `hooks.ts` (TanStack Query). A feature imports from `components`, `hooks` and `lib`, never from another feature's internals. |
| `hooks/` | Reusable hooks. |
| `lib/` | `http.ts` (the one fetch wrapper), `types.ts` (API shapes), formatting and storage helpers. |
| `styles/` | `tokens.css` (colours, spacing, light and dark) and `base.css` (reset). |

Server state lives in TanStack Query; the query keys are ``keys` in `lib/queryKeys.ts` (decks, flashcards, queue, stats, topics, notes, quizzes). Anything that changes flashcards, reviews or quizzes invalidates the keys that show counts.

The dev server proxies `/api` to `127.0.0.1:8000`, so the browser makes same-origin requests and no CORS setup is needed in development.
