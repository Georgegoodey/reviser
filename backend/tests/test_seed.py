import json
from pathlib import Path

from sqlalchemy import select

from app.core.config import CONTENT_DIR
from app.db.database import Database
from app.db.models import Deck, Flashcard
from app.services import seed


def test_sync_is_idempotent(db: Database, content_dir: Path):
    with db.session() as s:
        first = seed.sync_content(s, content_dir)
    with db.session() as s:
        second = seed.sync_content(s, content_dir)
    assert first == {"decks": 1, "added": 2, "updated": 0, "removed": 0}
    assert second == {"decks": 0, "added": 0, "updated": 0, "removed": 0}


def test_resync_keeps_progress_and_updates_wording(db: Database, content_dir: Path):
    with db.session() as s:
        seed.sync_content(s, content_dir)
    with db.session() as s:
        card = s.scalar(select(Flashcard).where(Flashcard.key == "a"))
        card.interval_days = 9
    path = content_dir / "demo.json"
    data = json.loads(path.read_text(encoding="utf-8"))
    data["cards"][0]["front"] = "Q1 reworded"
    path.write_text(json.dumps(data), encoding="utf-8")
    with db.session() as s:
        counts = seed.sync_content(s, content_dir)
        card = s.scalar(select(Flashcard).where(Flashcard.key == "a"))
        assert counts["updated"] == 1
        assert (card.front, card.interval_days) == ("Q1 reworded", 9)


def test_card_removed_from_file_is_removed_but_user_cards_stay(db: Database, content_dir: Path):
    with db.session() as s:
        seed.sync_content(s, content_dir)
        deck = s.scalar(select(Deck))
        s.add(Flashcard(deck_id=deck.id, managed=False, front="mine", back="mine"))
    path = content_dir / "demo.json"
    data = json.loads(path.read_text(encoding="utf-8"))
    data["cards"] = data["cards"][:1]
    path.write_text(json.dumps(data), encoding="utf-8")
    with db.session() as s:
        assert seed.sync_content(s, content_dir)["removed"] == 1
        assert {c.key for c in s.scalars(select(Flashcard))} == {"a", None}


def test_deck_whose_file_is_removed_is_removed(db: Database, content_dir: Path):
    with db.session() as s:
        seed.sync_content(s, content_dir)
    (content_dir / "demo.json").unlink()
    with db.session() as s:
        seed.sync_content(s, content_dir)
        assert s.scalars(select(Deck)).all() == []
        assert s.scalars(select(Flashcard)).all() == []


def test_card_without_a_source_is_refused(content_dir: Path):
    path = content_dir / "demo.json"
    data = json.loads(path.read_text(encoding="utf-8"))
    del data["cards"][0]["source"]
    path.write_text(json.dumps(data), encoding="utf-8")
    try:
        seed.load_files(content_dir)
    except ValueError as exc:       # pydantic's ValidationError is a ValueError
        assert "source" in str(exc)
    else:
        raise AssertionError("a flashcard with no source should be refused")


def test_shipped_flashcards_are_valid():
    decks = seed.load_files(CONTENT_DIR)
    assert len(decks) >= 8
    assert sum(len(d.cards) for d in decks) >= 50
    assert all(d.source_project is None for d in decks)      # general principles, not one project's trivia
