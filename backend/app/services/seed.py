"""Load the flashcards from `app/content/<project>/<deck>.json` into the database.

Content files own the wording of their flashcards. Syncing again updates the wording but never touches a card's schedule, so
progress survives edits. A card or deck removed from a file is removed from the database; cards you add in the app are left alone.

Multiple choice questions are not loaded from files: they are rows inserted by an Alembic data migration (migrations/seed/*.sql).
"""
import json
import logging
from pathlib import Path

from pydantic import BaseModel, ConfigDict, Field
from sqlalchemy import select
from sqlalchemy.orm import Session

from app.db.models import Deck, Flashcard
from app.schemas import HTTPS_URL, SLUG, FlashcardContent

log = logging.getLogger("seed")


class ContentCard(FlashcardContent):
    model_config = ConfigDict(extra="forbid")      # a misspelt or retired field fails loudly instead of being ignored
    key: str = Field(min_length=1, max_length=80)
    source: str = Field(pattern=HTTPS_URL, max_length=300)     # a content card must say where its answer can be checked


class ContentDeck(BaseModel):
    model_config = ConfigDict(extra="forbid")
    slug: str = Field(pattern=SLUG)
    title: str
    description: str = ""
    source_project: str | None = None
    cards: list[ContentCard]


def load_files(content_dir: Path) -> list[ContentDeck]:
    decks = [ContentDeck.model_validate(json.loads(p.read_text(encoding="utf-8"))) for p in sorted(content_dir.rglob("*.json"))]
    slugs = [d.slug for d in decks]
    if len(slugs) != len(set(slugs)):
        raise ValueError("two content files use the same deck slug")
    for d in decks:
        keys = [c.key for c in d.cards]
        if len(keys) != len(set(keys)):
            raise ValueError(f"deck '{d.slug}' repeats a card key")
    return decks


def sync_content(session: Session, content_dir: Path) -> dict[str, int]:
    """Make the database match the content files. Returns how many decks and cards were added, updated and removed."""
    counts = {"decks": 0, "added": 0, "updated": 0, "removed": 0}
    specs = load_files(content_dir)
    # decks of a topic's notes have no file: a migration loads them, and they are not touched here
    gone_decks = select(Deck).where(Deck.managed.is_(True), Deck.topic_id.is_(None), Deck.slug.not_in([d.slug for d in specs]))
    for gone_deck in session.scalars(gone_decks):
        session.delete(gone_deck)      # its file was removed
    for spec in specs:
        deck = session.scalar(select(Deck).where(Deck.slug == spec.slug))
        if deck is None:
            deck = Deck(slug=spec.slug, managed=True)
            session.add(deck)
            counts["decks"] += 1
        deck.title, deck.description, deck.source_project = spec.title, spec.description, spec.source_project
        session.flush()

        managed_cards = select(Flashcard).where(Flashcard.deck_id == deck.id, Flashcard.managed.is_(True))
        existing = {c.key: c for c in session.scalars(managed_cards)}
        for c in spec.cards:
            fields = c.model_dump(exclude={"key"})
            card = existing.pop(c.key, None)
            if card is None:
                session.add(Flashcard(deck_id=deck.id, key=c.key, managed=True, **fields))
                counts["added"] += 1
            else:
                changed = False
                for name, value in fields.items():
                    if getattr(card, name) != value:
                        setattr(card, name, value)
                        changed = True
                counts["updated"] += changed
        for gone in existing.values():
            session.delete(gone)
            counts["removed"] += 1
    log.info("content synced: %s", counts)
    return counts
