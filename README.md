# Reviser

A personal revision app with **notes** that teach a topic in short sections, **flashcards**, scheduled with spaced repetition so each one comes back just before you would forget it, and **multiple choice tests**, with the history of every test you have taken.

Topics cover programming, computer science, artificial intelligence, mathematics, infrastructure, software engineering and economics. Every question links to a page where the answer can be checked.

- **Backend:** Python, FastAPI, SQLAlchemy 2, Alembic, Postgres 17 in Docker (psycopg 3)
- **Frontend:** TypeScript, React, Vite, TanStack Query, React Router, Recharts

## Run it

You need Docker, Python 3.11+ and Node 20+.

```powershell
docker compose up -d db
```

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\python -m pip install -e ".[dev]"
.\.venv\Scripts\python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

```powershell
cd frontend
npm install
npm run dev
```

Open http://localhost:5173. On start the API runs the Alembic migrations (which create the tables and load the question bank) and syncs the flashcards from `backend/app/content`. API docs are at http://127.0.0.1:8000/docs.

The database is one connection string, `REVISER_DATABASE_URL`. Its default matches `docker-compose.yml`.

## Check it

```powershell
cd backend; .\.venv\Scripts\python -m pytest; .\.venv\Scripts\python -m ruff check .
cd ..\frontend; npm run build
```

The tests use a separate `reviser_test` database on the same Postgres container, created on first run. They never touch the development database.

## Layout

```
backend/app/         api (routes), services (srs, study, quizzes, stats, seed), db (models, migrate), content (flashcard files), core
backend/migrations/  Alembic: versions/ (schema, question bank load) and seed/ (the question bank and notes as SQL rows)
skills/              how to do recurring jobs, as plain Markdown: add-questions, question-feedback, write-notes
backend/tests/
frontend/src/        app (shell), components (generic UI), features (quiz: the Test pages, learn, study, insights), hooks, lib, styles
docs/                features/ and components/ explain the major pieces; best-practices.md audits the code
```

## Docs

Start at [docs/README.md](docs/README.md).
