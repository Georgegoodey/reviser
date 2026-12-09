"""Test setup.

Tests run against a real Postgres: the `reviser_test` database on the same server as the development database, so
`docker compose up -d db` is the only setup. The development database itself is never touched: the test database is
created if missing, migrated to head (which also loads the question bank), and its user tables are emptied before each test.
"""
from collections.abc import Iterator
from datetime import UTC, datetime
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine, text
from sqlalchemy.engine import make_url
from sqlalchemy.exc import OperationalError

from app.api.deps import get_now
from app.core.config import Settings, get_settings
from app.db import migrate
from app.db.database import Database
from app.main import create_app

# Later than any real clock during the tests, because new cards are created due at the real current time.
NOW = datetime(2030, 1, 1, 12, 0, tzinfo=UTC)
TEST_DATABASE = "reviser_test"
# Everything the app writes while running. Topics, questions and choices are the shipped question bank and stay.
USER_TABLES = "flashcard_reviews, flashcards, decks, quiz_answers, quiz_questions, quiz_topics, quizzes"


@pytest.fixture(scope="session")
def database_url() -> str:
    dev_url = make_url(get_settings().database_url)
    admin = create_engine(dev_url.set(database="postgres"), isolation_level="AUTOCOMMIT")
    try:
        with admin.connect() as conn:
            exists = conn.scalar(text("SELECT 1 FROM pg_database WHERE datname = :n"), {"n": TEST_DATABASE})
            if not exists:
                conn.execute(text(f'CREATE DATABASE "{TEST_DATABASE}"'))
    except OperationalError as exc:
        pytest.exit(f"Cannot reach Postgres at {dev_url.render_as_string(hide_password=True)}. "
                    f"Start it with `docker compose up -d db`.\n{exc.orig}", returncode=2)
    finally:
        admin.dispose()
    url = dev_url.set(database=TEST_DATABASE).render_as_string(hide_password=False)
    migrate.upgrade(url)
    return url


@pytest.fixture
def db(database_url: str) -> Iterator[Database]:
    database = Database(database_url)
    with database.engine.begin() as conn:
        conn.execute(text(f"TRUNCATE {USER_TABLES} RESTART IDENTITY CASCADE"))
    yield database
    database.close()


@pytest.fixture
def content_dir(tmp_path: Path) -> Path:
    d = tmp_path / "content"
    d.mkdir()
    (d / "demo.json").write_text(
        """{
          "slug": "demo", "title": "Demo", "source_project": "Test",
          "cards": [
            {"key": "a", "front": "Q1", "back": "A1", "source": "https://example.com/a"},
            {"key": "b", "front": "Q2", "back": "A2", "source": "https://example.com/b", "difficulty": "hard"}
          ]
        }""",
        encoding="utf-8",
    )
    return d


@pytest.fixture
def client(db: Database, database_url: str, content_dir: Path) -> Iterator[TestClient]:
    app = create_app(Settings(database_url=database_url, content_dir=content_dir))
    app.dependency_overrides[get_now] = lambda: app.state.now
    app.state.now = NOW
    with TestClient(app) as c:
        yield c
