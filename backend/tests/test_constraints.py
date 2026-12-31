"""The database refuses bad data, whatever the application does."""
import pytest
from sqlalchemy import text
from sqlalchemy.exc import DBAPIError, IntegrityError

from app.db.database import Database


def _topic(conn) -> int:
    return conn.scalar(text("INSERT INTO topics (slug, title, path) "
                            "VALUES ('t-' || gen_random_uuid(), 'T', '{Test}') RETURNING id"))


def _question(conn, topic_id: int, key: str = "q", source: str = "https://example.com") -> int:
    return conn.scalar(
        text("INSERT INTO mc_questions (topic_id, key, front, source) VALUES (:t, :k, 'Q?', :s) RETURNING id"),
        {"t": topic_id, "k": key, "s": source})


def _choice(conn, question_id: int, position: int, correct: bool) -> int:
    return conn.scalar(
        text("INSERT INTO mc_choices (question_id, position, text, is_correct) VALUES (:q, :p, 'x', :c) RETURNING id"),
        {"q": question_id, "p": position, "c": correct})


def test_a_question_needs_exactly_one_correct_choice(db: Database):
    with db.engine.connect() as conn, pytest.raises(DBAPIError, match="exactly one correct"):
        q = _question(conn, _topic(conn))
        _choice(conn, q, 0, False)
        _choice(conn, q, 1, False)
        conn.commit()      # the check runs at commit
    with db.engine.connect() as conn:
        conn.rollback()


def test_a_question_cannot_have_two_correct_choices(db: Database):
    with db.engine.connect() as conn:
        q = _question(conn, _topic(conn))
        _choice(conn, q, 0, True)
        with pytest.raises(IntegrityError):
            _choice(conn, q, 1, True)
        conn.rollback()


def test_a_question_without_choices_is_refused(db: Database):
    with db.engine.connect() as conn, pytest.raises(DBAPIError, match="exactly one correct"):
        _question(conn, _topic(conn))
        conn.commit()
    with db.engine.connect() as conn:
        conn.rollback()


def test_a_complete_question_is_accepted(db: Database):
    with db.engine.begin() as conn:
        q = _question(conn, _topic(conn))
        _choice(conn, q, 0, False)
        _choice(conn, q, 1, True)
        conn.execute(text("DELETE FROM topics WHERE id = (SELECT topic_id FROM mc_questions WHERE id = :q)"), {"q": q})


def test_a_question_source_must_be_an_https_url(db: Database):
    with db.engine.connect() as conn:
        with pytest.raises(IntegrityError):
            _question(conn, _topic(conn), source="http://example.com")
        conn.rollback()


def test_an_answer_must_use_a_choice_of_its_own_question(client, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 2}).json()
    first, second = quiz["questions"][0], quiz["questions"][1]
    foreign_choice = second["choices"][0]["id"]
    with db.engine.connect() as conn:
        quiz_question_id = conn.scalar(
            text("SELECT id FROM quiz_questions WHERE quiz_id = :z AND question_id = :q"),
            {"z": quiz["id"], "q": first["question_id"]})
        with pytest.raises(IntegrityError):
            conn.execute(
                text("INSERT INTO quiz_answers (quiz_question_id, question_id, choice_id) VALUES (:a, :q, :c)"),
                {"a": quiz_question_id, "q": first["question_id"], "c": foreign_choice})
        conn.rollback()


def test_a_question_used_in_a_quiz_cannot_be_deleted(client, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 1}).json()
    qid = quiz["questions"][0]["question_id"]
    with db.engine.connect() as conn:
        with pytest.raises(IntegrityError):
            conn.execute(text("DELETE FROM mc_questions WHERE id = :q"), {"q": qid})
        conn.rollback()
