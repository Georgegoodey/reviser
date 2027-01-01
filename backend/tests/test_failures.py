"""The failure analysis: which topics, difficulties and questions are answered wrongly."""
from fastapi.testclient import TestClient
from sqlalchemy import text

from app.db.database import Database


def choice_id(db: Database, question_id: int, correct: bool, nth: int = 0) -> int:
    with db.engine.connect() as conn:
        return conn.scalars(text("SELECT id FROM mc_choices WHERE question_id = :q AND is_correct = :c ORDER BY position"),
                            {"q": question_id, "c": correct}).all()[nth]


def sit_every_easy_question(client: TestClient, db: Database, topic: str, wrong: dict[int, int]) -> list[int]:
    """Take a quiz of all of a topic's easy questions. `wrong` maps a question id to which wrong choice (0, 1, 2) to pick;
    every other question is answered correctly. Returns the question ids in the order asked."""
    easy = next(t["easy"] for t in client.get("/api/topics").json() if t["slug"] == topic)
    quiz = client.post("/api/quizzes", json={"topics": [topic], "difficulty": "easy", "count": easy}).json()
    ids = [q["question_id"] for q in quiz["questions"]]
    for question_id in ids:
        mistake = wrong.get(question_id)
        picked = choice_id(db, question_id, mistake is None) if mistake is None else choice_id(db, question_id, False, mistake)
        client.post(f"/api/quizzes/{quiz['id']}/answers", json={"question_id": question_id, "choice_id": picked})
    return ids


def test_nothing_is_reported_before_any_answer(client: TestClient):
    body = client.get("/api/stats/failures").json()
    assert (body["answered"], body["wrong"], body["questions"]) == (0, 0, [])
    assert len(body["topics"]) >= 98
    assert all(t["failure_percent"] is None and t["answered"] == 0 for t in body["topics"])
    assert all(t["path"] for t in body["topics"])
    assert all(set(t["by_difficulty"]) == {"easy", "medium", "hard"} for t in body["topics"])


def test_wrong_answers_are_counted_by_topic_difficulty_and_question(client: TestClient, db: Database):
    topic = "docker-compose"
    first_ids = sit_every_easy_question(client, db, topic, {})      # everything right: no failures yet
    assert client.get("/api/stats/failures").json()["questions"] == []

    always_missed, missed_once = first_ids[0], first_ids[1]
    sit_every_easy_question(client, db, topic, {always_missed: 1, missed_once: 0})
    sit_every_easy_question(client, db, topic, {always_missed: 1})

    body = client.get("/api/stats/failures").json()
    n = len(first_ids)
    row = next(t for t in body["topics"] if t["slug"] == topic)
    assert (row["answered"], row["wrong"]) == (3 * n, 3)
    assert row["failure_percent"] == round(100 * 3 / (3 * n))
    assert row["by_difficulty"]["easy"] == {"answered": 3 * n, "wrong": 3}
    assert row["by_difficulty"]["hard"] == {"answered": 0, "wrong": 0}
    assert (body["answered"], body["wrong"]) == (3 * n, 3)
    assert sum(t["answered"] for t in body["topics"]) == body["answered"]

    worst, other = body["questions"]                    # right answers never appear; the most missed comes first
    assert (worst["question_id"], worst["wrong"], worst["answered"], worst["failure_percent"]) == (always_missed, 2, 3, 67)
    assert (other["question_id"], other["wrong"]) == (missed_once, 1)
    with db.engine.connect() as conn:
        usual = conn.scalar(text("SELECT text FROM mc_choices WHERE id = :c"), {"c": choice_id(db, always_missed, False, 1)})
    assert (worst["most_picked_wrong"], worst["most_picked_wrong_times"]) == (usual, 2)
    assert worst["source"].startswith("https://") and worst["topic_slug"] == topic and worst["difficulty"] == "easy"


def test_the_usual_mistake_is_the_wrong_choice_picked_most_often(client: TestClient, db: Database):
    topic = "docker-compose"
    ids = sit_every_easy_question(client, db, topic, {})
    target = ids[0]
    sit_every_easy_question(client, db, topic, {target: 0})
    sit_every_easy_question(client, db, topic, {target: 2})
    sit_every_easy_question(client, db, topic, {target: 2})

    worst = client.get("/api/stats/failures").json()["questions"][0]
    with db.engine.connect() as conn:
        picked_twice = conn.scalar(text("SELECT text FROM mc_choices WHERE id = :c"), {"c": choice_id(db, target, False, 2)})
    assert (worst["most_picked_wrong"], worst["most_picked_wrong_times"]) == (picked_twice, 2)
    assert worst["wrong"] == 3 and worst["answered"] == 4
