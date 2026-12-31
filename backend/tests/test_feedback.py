"""Flags on a question: set, removed and shown through the API, and kept on the question's row."""
from collections.abc import Iterator

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

from app.db.database import Database


@pytest.fixture(autouse=True)
def clear_flags(db: Database) -> Iterator[None]:
    # questions are the shipped bank and stay between tests, so their flags must not
    yield
    with db.engine.begin() as conn:
        conn.execute(text("UPDATE mc_questions SET feedback = '{}' WHERE feedback <> '{}'"))


def start(client: TestClient, count: int = 1, **body) -> dict:
    return client.post("/api/quizzes", json={"count": count, **body}).json()


def answer(client: TestClient, quiz: dict, question: dict) -> dict:
    return client.post(f"/api/quizzes/{quiz['id']}/answers",
                       json={"question_id": question["question_id"], "choice_id": question["choices"][0]["id"]}).json()


def flag_url(question: dict, kind: str) -> str:
    return f"/api/questions/{question['question_id']}/feedback/{kind}"


def test_a_flag_can_be_set_repeated_and_removed(client: TestClient):
    q = start(client)["questions"][0]
    assert client.put(flag_url(q, "bad_wording")).json() == ["bad_wording"]
    assert client.put(flag_url(q, "bad_wording")).json() == ["bad_wording"]
    assert client.delete(flag_url(q, "bad_wording")).json() == []
    assert client.delete(flag_url(q, "bad_wording")).json() == []


def test_too_hard_and_too_easy_replace_each_other_and_leave_the_rest(client: TestClient):
    q = start(client)["questions"][0]
    client.put(flag_url(q, "irrelevant"))
    client.put(flag_url(q, "bad_wording"))
    assert set(client.put(flag_url(q, "too_hard")).json()) == {"irrelevant", "bad_wording", "too_hard"}
    assert set(client.put(flag_url(q, "too_easy")).json()) == {"irrelevant", "bad_wording", "too_easy"}
    assert set(client.put(flag_url(q, "too_hard")).json()) == {"irrelevant", "bad_wording", "too_hard"}


def test_flags_show_once_answered_and_again_in_a_later_test(client: TestClient):
    topic = client.get("/api/topics").json()[0]
    first = start(client, topics=[topic["slug"]])
    q = first["questions"][0]
    client.put(flag_url(q, "too_easy"))
    assert client.get(f"/api/quizzes/{first['id']}").json()["questions"][0]["answer"] is None
    assert answer(client, first, q)["answer"]["feedback"] == ["too_easy"]
    assert client.get(f"/api/quizzes/{first['id']}").json()["questions"][0]["answer"]["feedback"] == ["too_easy"]

    later = start(client, topics=[topic["slug"]], count=topic["total"])
    again = next(x for x in later["questions"] if x["question_id"] == q["question_id"])
    other = next(x for x in later["questions"] if x["question_id"] != q["question_id"])
    assert answer(client, later, again)["answer"]["feedback"] == ["too_easy"]
    assert answer(client, later, other)["answer"]["feedback"] == []


def test_flags_change_neither_scores_nor_the_question(client: TestClient):
    quiz = start(client)
    q = quiz["questions"][0]
    answer(client, quiz, q)
    before = (client.get("/api/stats").json(), client.get("/api/stats/failures").json(), client.get("/api/topics").json())
    client.put(flag_url(q, "too_hard"))
    client.put(flag_url(q, "irrelevant"))
    after = (client.get("/api/stats").json(), client.get("/api/stats/failures").json(), client.get("/api/topics").json())
    assert after == before
    assert client.get(f"/api/quizzes/{quiz['id']}").json()["questions"][0]["difficulty"] == q["difficulty"]


def test_an_unknown_question_or_flag_is_refused(client: TestClient):
    q = start(client)["questions"][0]
    assert client.put("/api/questions/999999/feedback/too_hard").status_code == 404
    assert client.delete("/api/questions/999999/feedback/too_hard").status_code == 404
    assert client.put(flag_url(q, "boring")).status_code == 422


@pytest.mark.parametrize("flags", ["{too_hard,too_easy}", "{boring}", "{bad_wording,boring}"])
def test_the_database_refuses_bad_flags(db: Database, flags: str):
    with db.engine.connect() as conn, pytest.raises(IntegrityError):
        conn.execute(text("UPDATE mc_questions SET feedback = CAST(:f AS text[]) WHERE id = (SELECT min(id) FROM mc_questions)"),
                     {"f": flags})
