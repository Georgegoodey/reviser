from datetime import timedelta

from fastapi.testclient import TestClient


def test_health(client: TestClient):
    assert client.get("/api/health").json() == {"status": "ok"}


def test_seeded_deck_is_listed_with_counts(client: TestClient):
    decks = client.get("/api/decks").json()
    assert [(d["slug"], d["total"], d["due"], d["new"]) for d in decks] == [("demo", 2, 2, 2)]


def test_study_flow(client: TestClient):
    queue = client.get("/api/study/queue", params={"deck": "demo"}).json()
    assert len(queue) == 2
    card = queue[0]

    res = client.post("/api/study/review", json={"flashcard_id": card["id"], "grade": "good"})
    assert res.status_code == 200
    assert res.json()["next_due_in"] == "1 day"
    assert res.json()["flashcard"]["repetitions"] == 1

    assert len(client.get("/api/study/queue").json()) == 1

    stats = client.get("/api/stats").json()
    assert stats["reviewed_today"] == 1
    assert stats["streak_days"] == 1
    assert stats["due_now"] == 1
    assert stats["new_cards"] == 1


def test_card_returns_when_due(client: TestClient):
    card = client.get("/api/study/queue").json()[0]
    client.post("/api/study/review", json={"flashcard_id": card["id"], "grade": "good"})
    client.app.state.now = client.app.state.now + timedelta(days=2)
    assert any(c["id"] == card["id"] for c in client.get("/api/study/queue").json())


def test_streak_counts_consecutive_days_in_the_configured_timezone(client: TestClient):
    card = client.get("/api/study/queue").json()[0]
    for _ in range(3):
        client.post("/api/study/review", json={"flashcard_id": card["id"], "grade": "good"})
        client.app.state.now += timedelta(days=1)
    assert client.get("/api/stats").json()["streak_days"] == 3
    client.app.state.now += timedelta(days=1)       # a day missed: the streak is gone
    assert client.get("/api/stats").json()["streak_days"] == 0


def test_bad_grade_is_rejected(client: TestClient):
    card = client.get("/api/study/queue").json()[0]
    assert client.post("/api/study/review", json={"flashcard_id": card["id"], "grade": "perfect"}).status_code == 422


def test_review_unknown_flashcard(client: TestClient):
    res = client.post("/api/study/review", json={"flashcard_id": 999999, "grade": "good"})
    assert res.status_code == 404


def test_create_deck_and_flashcards(client: TestClient):
    res = client.post("/api/decks", json={"title": "My Deck"})
    assert res.status_code == 201 and res.json()["slug"] == "my-deck"
    assert client.post("/api/decks", json={"title": "My Deck"}).status_code == 409

    card = client.post("/api/decks/my-deck/flashcards",
                       json={"front": "Q", "back": "A", "source": "https://example.com/q"})
    assert card.status_code == 201 and card.json()["managed"] is False
    assert client.post("/api/decks/my-deck/flashcards", json={"front": "Q2", "back": "A2"}).status_code == 201
    assert len(client.get("/api/decks/my-deck/flashcards").json()) == 2

    assert client.delete(f"/api/flashcards/{card.json()['id']}").status_code == 204
    assert len(client.get("/api/decks/my-deck/flashcards").json()) == 1
    assert client.delete("/api/decks/my-deck").status_code == 204
    assert client.get("/api/decks/my-deck/flashcards").status_code == 404


def test_flashcard_source_must_be_https(client: TestClient):
    client.post("/api/decks", json={"title": "X"})
    bad = client.post("/api/decks/x/flashcards", json={"front": "Q", "back": "A", "source": "ftp://example.com"})
    assert bad.status_code == 422


def test_content_flashcards_and_decks_cannot_be_deleted(client: TestClient):
    card = client.get("/api/decks/demo/flashcards").json()[0]
    assert card["managed"] is True
    assert client.delete(f"/api/flashcards/{card['id']}").status_code == 409
    assert client.delete("/api/decks/demo").status_code == 409
