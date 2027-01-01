from collections.abc import Iterator
from datetime import timedelta
from pathlib import Path

import pytest
from fastapi.testclient import TestClient
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

from app.db.database import Database
from app.services import seed

TOPIC = "test-notes"


@pytest.fixture
def notes(client: TestClient, db: Database) -> Iterator[int]:
    """A topic with two sections. The first has two questions and two flashcards; the second has one question."""
    with db.engine.begin() as conn:
        topic = conn.scalar(text("INSERT INTO topics (slug, title, path) VALUES (:s, 'Notes', '{Test}') RETURNING id"),
                            {"s": TOPIC})
        first, second = [conn.scalar(
            text("INSERT INTO note_sections (topic_id, key, position, title, body) "
                 "VALUES (:t, :k, :p, :k, 'Text [1]') RETURNING id"),
            {"t": topic, "k": key, "p": position}) for position, key in enumerate(("one", "two"))]
        conn.execute(text("INSERT INTO note_sources (section_id, number, title, url) "
                          "SELECT id, 1, 'A page', 'https://example.com/page' FROM note_sections WHERE topic_id = :t"),
                     {"t": topic})
        for key, section in (("a", first), ("b", first), ("c", second)):
            question = conn.scalar(
                text("INSERT INTO mc_questions (topic_id, section_id, key, front, source) "
                     "VALUES (:t, :s, :k, 'Q?', 'https://example.com') RETURNING id"), {"t": topic, "s": section, "k": key})
            conn.execute(text("INSERT INTO mc_choices (question_id, position, text, is_correct) "
                              "VALUES (:q, 0, 'right', true), (:q, 1, 'wrong', false)"), {"q": question})
        deck = conn.scalar(text("INSERT INTO decks (slug, title, managed, topic_id) VALUES (:s, 'Notes', true, :t) RETURNING id"),
                           {"s": TOPIC, "t": topic})
        conn.execute(text("INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at) "
                          "VALUES (:d, :s, 'x', true, 'Q1', 'A1', 'https://example.com', NULL), "
                          "(:d, :s, 'y', true, 'Q2', 'A2', 'https://example.com', NULL)"), {"d": deck, "s": first})
    yield topic
    with db.engine.begin() as conn:
        conn.execute(text("TRUNCATE quizzes, decks CASCADE"))
        conn.execute(text("DELETE FROM mc_questions WHERE topic_id = :t"), {"t": topic})
        conn.execute(text("DELETE FROM topics WHERE id = :t"), {"t": topic})


def sections(client: TestClient) -> list[dict]:
    return client.get(f"/api/topics/{TOPIC}/notes").json()["sections"]


def topic(client: TestClient) -> dict:
    return next(t for t in client.get("/api/topics").json() if t["slug"] == TOPIC)


def finish_section_test(client: TestClient, db: Database, section: str, right: bool) -> dict:
    quiz = client.post("/api/quizzes", json={"topics": [TOPIC], "section": section, "count": 50}).json()
    for q in quiz["questions"]:
        with db.engine.connect() as conn:
            choice = conn.scalar(text("SELECT id FROM mc_choices WHERE question_id = :q AND is_correct = :r"),
                                 {"q": q["question_id"], "r": right})
        client.post(f"/api/quizzes/{quiz['id']}/answers", json={"question_id": q["question_id"], "choice_id": choice})
    return quiz


def test_notes_are_read_in_order_with_their_sources(client: TestClient, notes: int):
    body = client.get(f"/api/topics/{TOPIC}/notes").json()
    assert (body["title"], body["path"], body["questions"], body["deck"]) == ("Notes", ["Test"], 3, TOPIC)
    assert [(s["key"], s["questions"], s["cards"]["total"], s["last_test"]) for s in body["sections"]] == [
        ("one", 2, 2, None), ("two", 1, 0, None)]
    assert body["sections"][0]["sources"] == [{"number": 1, "title": "A page", "url": "https://example.com/page"}]


def test_a_topic_without_notes_or_that_does_not_exist_is_not_found(client: TestClient, db: Database):
    with db.engine.connect() as conn:
        slug = conn.scalar(text("SELECT slug FROM topics WHERE id NOT IN (SELECT topic_id FROM note_sections) LIMIT 1"))
    assert "no notes" in client.get(f"/api/topics/{slug}/notes").json()["detail"]
    assert client.get("/api/topics/nothing-here/notes").status_code == 404


def test_a_section_test_asks_only_that_sections_questions(client: TestClient, db: Database, notes: int):
    quiz = finish_section_test(client, db, "one", right=True)
    assert quiz["total"] == 2
    assert quiz["section"] == {"topic": TOPIC, "key": "one", "title": "one"}
    assert client.get("/api/quizzes").json()[0]["section"]["key"] == "one"


def test_the_latest_finished_test_is_the_sections_score(client: TestClient, db: Database, notes: int):
    assert (topic(client)["sections"], topic(client)["sections_tested"]) == (2, 0)
    finish_section_test(client, db, "one", right=False)
    client.app.state.now += timedelta(minutes=5)
    latest = finish_section_test(client, db, "one", right=True)
    client.app.state.now += timedelta(minutes=5)
    client.post("/api/quizzes", json={"topics": [TOPIC], "section": "one"})      # not finished, so it does not count
    assert [s["last_test"] for s in sections(client)] == [{"quiz_id": latest["id"], "correct": 2, "total": 2}, None]
    assert (topic(client)["sections"], topic(client)["sections_tested"]) == (2, 1)


def test_a_test_of_the_whole_topic_belongs_to_no_section(client: TestClient, notes: int):
    quiz = client.post("/api/quizzes", json={"topics": [TOPIC]}).json()
    assert (quiz["total"], quiz["section"]) == (3, None)


def test_a_section_needs_its_own_topic(client: TestClient, notes: int):
    other = next(t["slug"] for t in client.get("/api/topics").json() if t["slug"] != TOPIC)
    start = "/api/quizzes"
    assert client.post(start, json={"section": "one"}).status_code == 400
    assert client.post(start, json={"topics": [TOPIC, other], "section": "one"}).status_code == 400
    assert client.post(start, json={"topics": [other], "section": "one"}).status_code == 404


def test_section_cards_are_not_due_until_they_are_started(client: TestClient, notes: int):
    queue = "/api/study/queue"
    assert {c["deck_slug"] for c in client.get(queue).json()} == {"demo"}
    assert client.get("/api/stats").json()["due_now"] == 2
    deck = next(d for d in client.get("/api/decks").json() if d["slug"] == TOPIC)
    assert (deck["topic"], deck["total"], deck["due"], deck["new"]) == (TOPIC, 2, 0, 2)

    cards = client.get(queue, params={"deck": TOPIC, "section": "one"}).json()
    assert [c["due_at"] for c in cards] == [None, None]
    assert cards[0]["section"] == {"topic": TOPIC, "key": "one", "title": "one"}
    assert client.get(queue, params={"deck": TOPIC, "section": "two"}).json() == []
    assert client.get(queue, params={"section": "one"}).status_code == 400      # sections of two topics may share a key


def test_a_card_has_one_schedule_in_learn_and_in_study(client: TestClient, notes: int):
    card = client.get("/api/study/queue", params={"deck": TOPIC, "section": "one"}).json()[0]
    assert client.post("/api/study/review", json={"flashcard_id": card["id"], "grade": "good"}).status_code == 200
    assert [c["id"] == card["id"] for c in client.get("/api/study/queue", params={"deck": TOPIC}).json()] == [False]
    cards = sections(client)[0]["cards"]
    assert (cards["total"], cards["new"], cards["due"]) == (2, 1, 0) and cards["next_due_at"]

    client.app.state.now += timedelta(days=2)
    assert card["id"] in [c["id"] for c in client.get("/api/study/queue").json()]      # started, so now it comes up everywhere
    assert sections(client)[0]["cards"]["due"] == 1


def test_loading_the_content_files_leaves_the_topic_decks_alone(client: TestClient, db: Database, notes: int, content_dir: Path):
    with db.session() as s:
        assert seed.sync_content(s, content_dir) == {"decks": 0, "added": 0, "updated": 0, "removed": 0}
    assert sections(client)[0]["cards"]["total"] == 2
    assert client.delete(f"/api/decks/{TOPIC}").status_code == 409


def test_a_question_cannot_name_another_topics_section(db: Database, notes: int):
    with db.engine.connect() as conn, pytest.raises(IntegrityError):
        conn.execute(text("UPDATE mc_questions SET section_id = (SELECT min(id) FROM note_sections WHERE topic_id = :t) "
                          "WHERE id = (SELECT min(id) FROM mc_questions WHERE topic_id <> :t)"), {"t": notes})


@pytest.mark.parametrize("change", [
    "UPDATE flashcards SET due_at = now() WHERE section_id IS NOT NULL",                    # due, but never reviewed
    "UPDATE flashcards SET last_reviewed_at = now() WHERE section_id IS NOT NULL",          # reviewed, but never due
    "UPDATE flashcards SET due_at = NULL WHERE section_id IS NULL",                         # a deck's own card is always due
])
def test_a_cards_due_date_matches_its_reviews(db: Database, notes: int, change: str):
    with db.engine.connect() as conn, pytest.raises(IntegrityError, match="due_once_started"):
        conn.execute(text(change))
