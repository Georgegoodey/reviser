from typing import Annotated

from fastapi import APIRouter, Query

from app.api.decks import flashcard_out
from app.api.deps import NowDep, SessionDep
from app.schemas import FlashcardOut, ReviewIn, ReviewOut
from app.services import study as service

router = APIRouter(prefix="/api/study", tags=["study"])


@router.get("/queue")
def queue(session: SessionDep, now: NowDep, deck: str | None = None,
          limit: Annotated[int, Query(ge=1, le=200)] = 20) -> list[FlashcardOut]:
    """Flashcards due now, most overdue first. Pass `deck` (a slug) to study one deck."""
    return [flashcard_out(c) for c in service.due_flashcards(session, now, deck, limit)]


@router.post("/review")
def review(body: ReviewIn, session: SessionDep, now: NowDep) -> ReviewOut:
    card, next_due_in = service.record_review(session, body.flashcard_id, body.grade, now)
    return ReviewOut(flashcard=flashcard_out(card), next_due_in=next_due_in)
