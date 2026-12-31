# Reviser

A personal revision app with two ways to learn: **flashcards**, scheduled with spaced repetition so each one comes back just before you would forget it, and **multiple choice tests**, with the history of every test you have taken.

The question bank is about general Python and Docker practice (settings, async, psycopg, Alembic, FastAPI, pytest, Compose, testing in CI and more), plus .NET and C#, TypeScript, Rust, React and the browser, functional programming, Git, artificial intelligence (machine learning, deep learning, computer vision, interpretability, search and planning, language models, agents, the Model Context Protocol, evaluation and safety), algorithms and data structures, graphs, computer architecture, concurrency, operating systems, networking, security, compilers, formal verification, system design, databases, SQL queries, theory of computation, Lean 4, formal logic, number theory, algebra, calculus, real analysis, numerical computing, combinatorics, probability, statistics, information theory, category theory and microeconomics. The Python and Docker practices were picked by reading a real project that uses them, the Lettings Finder in `../dashboard`, but the questions teach the principle, not that code, and **every question links to documentation or an article where the answer can be checked**. This repo only reads from the Lettings Finder; nothing here changes it.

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
backend/migrations/  Alembic: versions/ (schema, question bank load) and seed/ (the question bank as SQL rows)
skills/              how to do recurring jobs, as plain Markdown: add-questions, question-feedback
backend/tests/
frontend/src/        app (shell), components (generic UI), features (quiz: the Test pages, study, insights), hooks, lib, styles
docs/                features/ and components/ explain the major pieces; best-practices.md audits the code
```

## Docs

Start at [docs/README.md](docs/README.md).
