"""Decks and flashcards: listing, creating and deleting."""
import re
from datetime import datetime

from sqlalchemy import func, select
from sqlalchemy.exc import IntegrityError
from sqlalchemy.orm import Session, joinedload

from app.core.errors import Conflict, NotFound
from app.db.models import Deck, Flashcard, NoteSection
from app.schemas import DeckCreate, FlashcardCreate

# the section a card belongs to is shown with the card, so it is read in the same query
WITH_SECTION = joinedload(Flashcard.section).joinedload(NoteSection.topic)


def get_deck(session: Session, slug: str) -> Deck:
    deck = session.scalar(select(Deck).where(Deck.slug == slug))
    if deck is None:
        raise NotFound(f"No deck called '{slug}'")
    return deck


def deck_counts(session: Session, now: datetime) -> dict[int, dict[str, int]]:
    """total, due and new cards per deck id, in one query."""
    rows = session.execute(
        select(
            Flashcard.deck_id,
            func.count(Flashcard.id),
            func.count(Flashcard.id).filter(Flashcard.due_at <= now),
            func.count(Flashcard.id).filter(Flashcard.last_reviewed_at.is_(None)),
        ).group_by(Flashcard.deck_id)
    ).all()
    return {r[0]: {"total": r[1], "due": r[2], "new": r[3]} for r in rows}


def list_decks(session: Session, now: datetime) -> list[tuple[Deck, dict[str, int]]]:
    counts = deck_counts(session, now)
    decks = session.scalars(select(Deck).options(joinedload(Deck.topic)).order_by(Deck.title)).all()
    return [(d, counts.get(d.id, {"total": 0, "due": 0, "new": 0})) for d in decks]


def _slugify(title: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", title.lower()).strip("-")[:70] or "deck"


def create_deck(session: Session, body: DeckCreate) -> Deck:
    slug = body.slug or _slugify(body.title)
    deck = Deck(slug=slug, title=body.title, description=body.description)
    session.add(deck)
    try:
        session.flush()
    except IntegrityError:      # someone else took the slug between the check above and now: the unique constraint decides
        raise Conflict(f"A deck called '{slug}' already exists") from None
    return deck


def delete_deck(session: Session, slug: str) -> None:
    deck = get_deck(session, slug)
    if deck.managed:
        raise Conflict("This deck comes with the app and cannot be deleted here")
    session.delete(deck)


def list_flashcards(session: Session, slug: str) -> list[Flashcard]:
    deck = get_deck(session, slug)
    return list(session.scalars(select(Flashcard).options(WITH_SECTION)
                                .where(Flashcard.deck_id == deck.id).order_by(Flashcard.id)))


def add_flashcard(session: Session, slug: str, body: FlashcardCreate) -> Flashcard:
    deck = get_deck(session, slug)
    card = Flashcard(deck_id=deck.id, managed=False, **body.model_dump())
    session.add(card)
    session.flush()
    return card


def delete_flashcard(session: Session, flashcard_id: int) -> None:
    card = session.get(Flashcard, flashcard_id)
    if card is None:
        raise NotFound("No such flashcard")
    if card.managed:
        raise Conflict("This flashcard comes with the app and cannot be deleted here")
    session.delete(card)
