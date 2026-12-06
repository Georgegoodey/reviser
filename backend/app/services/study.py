"""Studying flashcards: which are due, and recording an answer."""
from datetime import datetime

from sqlalchemy import select
from sqlalchemy.orm import Session

from app.core.errors import NotFound
from app.db.models import Deck, Flashcard, FlashcardReview
from app.services import srs


def due_flashcards(session: Session, now: datetime, deck_slug: str | None = None, limit: int = 20) -> list[Flashcard]:
    """Flashcards due at `now`, the most overdue first. New cards are due from the moment they exist."""
    q = select(Flashcard).join(Deck).where(Flashcard.due_at <= now).order_by(Flashcard.due_at, Flashcard.id).limit(limit)
    if deck_slug:
        q = q.where(Deck.slug == deck_slug)
    return list(session.scalars(q).all())


def record_review(session: Session, flashcard_id: int, grade: srs.Grade, now: datetime) -> tuple[Flashcard, str]:
    """Apply an answer: update the card's schedule, keep a FlashcardReview row, and say when it returns."""
    card = session.get(Flashcard, flashcard_id, with_for_update=True)    # two quick grades of one card must not race
    if card is None:
        raise NotFound("No such flashcard")
    state = srs.CardState(card.ease, card.interval_days, card.repetitions, card.lapses)
    result = srs.review(state, grade, now)
    card.ease = result.state.ease
    card.interval_days = result.state.interval_days
    card.repetitions = result.state.repetitions
    card.lapses = result.state.lapses
    card.due_at = result.due_at
    card.last_reviewed_at = now
    session.add(FlashcardReview(flashcard_id=card.id, grade=grade.value, reviewed_at=now,
                                interval_days_after=card.interval_days, ease_after=card.ease))
    session.flush()
    return card, srs.describe_delay(result.due_at - now)
