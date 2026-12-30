from itertools import groupby

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

from app.db.database import Database


def correct_choice_id(db: Database, question_id: int) -> int:
    with db.engine.connect() as conn:
        return conn.scalar(text("SELECT id FROM mc_choices WHERE question_id = :q AND is_correct"), {"q": question_id})


def wrong_choice_id(db: Database, question_id: int) -> int:
    with db.engine.connect() as conn:
        return conn.scalar(text("SELECT id FROM mc_choices WHERE question_id = :q AND NOT is_correct ORDER BY id LIMIT 1"),
                           {"q": question_id})


def test_topics_are_listed_with_counts(client: TestClient):
    topics = client.get("/api/topics").json()
    assert len(topics) >= 10
    assert all(t["total"] == t["easy"] + t["medium"] + t["hard"] > 0 for t in topics)
    for depth in range(1, max(len(t["path"]) for t in topics) + 1):      # what is under one heading is listed together
        headings = [heading for heading, _ in groupby(tuple(t["path"][:depth]) for t in topics)]
        assert len(headings) == len(set(headings)), depth


def test_start_quiz_hides_the_answers(client: TestClient):
    topic = client.get("/api/topics").json()[0]["slug"]
    quiz = client.post("/api/quizzes", json={"topics": [topic], "count": 5}).json()
    assert quiz["total"] == 5 and quiz["answered"] == 0 and quiz["finished_at"] is None
    assert [q["position"] for q in quiz["questions"]] == [0, 1, 2, 3, 4]
    for q in quiz["questions"]:
        assert q["answer"] is None
        assert len(q["choices"]) == 4
        assert set(q["choices"][0]) == {"id", "text"}      # no is_correct sent


def test_a_retired_question_stays_in_old_tests_but_not_in_new_ones(client: TestClient, db: Database):
    topic = client.get("/api/topics").json()[0]
    old = client.post("/api/quizzes", json={"topics": [topic["slug"]], "count": 1}).json()
    question_id = old["questions"][0]["question_id"]
    retire = text("UPDATE mc_questions SET retired = :r WHERE id = :q")
    try:
        with db.engine.begin() as conn:
            conn.execute(retire, {"r": True, "q": question_id})
        assert client.get("/api/topics").json()[0]["total"] == topic["total"] - 1
        new = client.post("/api/quizzes", json={"topics": [topic["slug"]], "count": topic["total"]}).json()
        assert question_id not in [q["question_id"] for q in new["questions"]]
        assert client.get(f"/api/quizzes/{old['id']}").json()["questions"][0]["question_id"] == question_id
    finally:
        with db.engine.begin() as conn:
            conn.execute(retire, {"r": False, "q": question_id})


def test_answering_reveals_explanation_and_source_and_finishes_the_quiz(client: TestClient, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 2, "difficulty": "easy"}).json()
    first, second = quiz["questions"]

    res = client.post(f"/api/quizzes/{quiz['id']}/answers",
                      json={"question_id": first["question_id"], "choice_id": correct_choice_id(db, first["question_id"])})
    body = res.json()
    assert res.status_code == 200
    assert body["answer"]["is_correct"] is True
    assert body["answer"]["source"].startswith("https://") and body["answer"]["explanation"]
    assert (body["quiz"]["answered"], body["quiz"]["correct"], body["quiz"]["finished_at"]) == (1, 1, None)

    res = client.post(f"/api/quizzes/{quiz['id']}/answers",
                      json={"question_id": second["question_id"], "choice_id": wrong_choice_id(db, second["question_id"])})
    assert res.json()["answer"]["is_correct"] is False
    assert res.json()["quiz"]["finished_at"] is not None
    assert res.json()["quiz"]["correct"] == 1

    reread = client.get(f"/api/quizzes/{quiz['id']}").json()
    assert all(q["answer"] is not None for q in reread["questions"])


def test_a_question_can_only_be_answered_once(client: TestClient, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 2}).json()
    q = quiz["questions"][0]
    payload = {"question_id": q["question_id"], "choice_id": correct_choice_id(db, q["question_id"])}
    assert client.post(f"/api/quizzes/{quiz['id']}/answers", json=payload).status_code == 200
    assert client.post(f"/api/quizzes/{quiz['id']}/answers", json=payload).status_code == 409


def test_a_choice_from_another_question_is_refused(client: TestClient, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 2}).json()
    a, b = quiz["questions"]
    res = client.post(f"/api/quizzes/{quiz['id']}/answers",
                      json={"question_id": a["question_id"], "choice_id": b["choices"][0]["id"]})
    assert res.status_code == 400


def test_a_question_outside_the_quiz_is_404(client: TestClient):
    quiz = client.post("/api/quizzes", json={"count": 1}).json()
    other = client.post("/api/quizzes", json={"count": 50}).json()
    outside = next(q for q in other["questions"] if q["question_id"] != quiz["questions"][0]["question_id"])
    res = client.post(f"/api/quizzes/{quiz['id']}/answers",
                      json={"question_id": outside["question_id"], "choice_id": outside["choices"][0]["id"]})
    assert res.status_code == 404


def question_topic_slugs(db: Database, quiz: dict) -> set[str]:
    with db.engine.connect() as conn:
        rows = conn.execute(text("""SELECT DISTINCT t.slug FROM mc_questions q JOIN topics t ON t.id = q.topic_id
                                    WHERE q.id = ANY(:ids)"""), {"ids": [q["question_id"] for q in quiz["questions"]]})
        return {slug for (slug,) in rows}


def test_a_quiz_can_draw_from_several_topics(client: TestClient, db: Database):
    topics = client.get("/api/topics").json()
    chosen = [topics[0], topics[1]]
    quiz = client.post("/api/quizzes", json={"topics": [t["slug"] for t in chosen], "count": 50}).json()

    assert question_topic_slugs(db, quiz) == {t["slug"] for t in chosen}
    assert {t["slug"] for t in quiz["topics"]} == {t["slug"] for t in chosen}
    assert [t["slug"] for t in quiz["topics"]] == [t["slug"] for t in chosen]      # in title order, as /api/topics lists them
    assert quiz["total"] == min(50, sum(t["total"] for t in chosen))

    history = client.get("/api/quizzes").json()
    assert [t["slug"] for t in history[0]["topics"]] == [t["slug"] for t in quiz["topics"]]


def test_no_topics_means_every_topic(client: TestClient, db: Database):
    quiz = client.post("/api/quizzes", json={"count": 50}).json()
    assert quiz["topics"] == []
    assert len(question_topic_slugs(db, quiz)) > 1


def test_a_repeated_topic_is_counted_once(client: TestClient):
    slug = client.get("/api/topics").json()[0]["slug"]
    quiz = client.post("/api/quizzes", json={"topics": [slug, slug], "count": 3}).json()
    assert [t["slug"] for t in quiz["topics"]] == [slug]


def test_an_unknown_topic_among_known_ones_is_refused(client: TestClient):
    slug = client.get("/api/topics").json()[0]["slug"]
    res = client.post("/api/quizzes", json={"topics": [slug, "no-such-topic"]})
    assert res.status_code == 404 and "no-such-topic" in res.json()["detail"]
    assert client.get("/api/quizzes").json() == []      # nothing was started


def test_a_topic_used_by_a_quiz_cannot_be_deleted(client: TestClient, db: Database):
    slug = client.get("/api/topics").json()[0]["slug"]
    client.post("/api/quizzes", json={"topics": [slug], "count": 1})
    with db.engine.connect() as conn, pytest.raises(IntegrityError):
        conn.execute(text("DELETE FROM topics WHERE slug = :s"), {"s": slug})


def test_unknown_topic_and_unknown_quiz(client: TestClient):
    assert client.post("/api/quizzes", json={"topics": ["no-such-topic"]}).status_code == 404
    assert client.get("/api/quizzes/999999").status_code == 404


def test_history_lists_quizzes_newest_first_and_feeds_the_stats(client: TestClient, db: Database):
    for _ in range(2):
        quiz = client.post("/api/quizzes", json={"count": 1}).json()
        q = quiz["questions"][0]
        client.post(f"/api/quizzes/{quiz['id']}/answers",
                    json={"question_id": q["question_id"], "choice_id": correct_choice_id(db, q["question_id"])})
        client.app.state.now = client.app.state.now.replace(hour=13)
    unfinished = client.post("/api/quizzes", json={"count": 3}).json()

    history = client.get("/api/quizzes").json()
    assert history[0]["id"] == unfinished["id"] and history[0]["answered"] == 0
    assert [h["finished_at"] is not None for h in history] == [False, True, True]

    stats = client.get("/api/stats").json()
    assert (stats["quizzes_taken"], stats["questions_answered"], stats["quiz_accuracy_percent"]) == (2, 2, 100)


def test_accuracy_is_none_before_any_answer(client: TestClient):
    assert client.get("/api/stats").json()["quiz_accuracy_percent"] is None
