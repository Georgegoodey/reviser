from fastapi import APIRouter, Response

from app.api.deps import NowDep, SessionDep
from app.db.models import Flashcard
from app.schemas import DeckCreate, DeckOut, FlashcardCreate, FlashcardOut
from app.services import decks as service
from app.services.notes import section_ref

router = APIRouter(prefix="/api", tags=["decks"])


def flashcard_out(card: Flashcard) -> FlashcardOut:
    return FlashcardOut.model_validate({**{c.name: getattr(card, c.name) for c in Flashcard.__table__.columns},
                                        "deck_slug": card.deck.slug, "section": section_ref(card.section)})


@router.get("/decks")
def list_decks(session: SessionDep, now: NowDep) -> list[DeckOut]:
    return [DeckOut(slug=d.slug, title=d.title, description=d.description, source_project=d.source_project,
                    managed=d.managed, topic=d.topic.slug if d.topic else None, **counts)
            for d, counts in service.list_decks(session, now)]


@router.post("/decks", status_code=201)
def create_deck(body: DeckCreate, session: SessionDep) -> DeckOut:
    d = service.create_deck(session, body)
    return DeckOut(slug=d.slug, title=d.title, description=d.description, source_project=None, managed=False, topic=None,
                   total=0, due=0, new=0)


@router.delete("/decks/{slug}", status_code=204)
def delete_deck(slug: str, session: SessionDep) -> Response:
    service.delete_deck(session, slug)
    return Response(status_code=204)


@router.get("/decks/{slug}/flashcards")
def list_flashcards(slug: str, session: SessionDep) -> list[FlashcardOut]:
    return [flashcard_out(c) for c in service.list_flashcards(session, slug)]


@router.post("/decks/{slug}/flashcards", status_code=201)
def add_flashcard(slug: str, body: FlashcardCreate, session: SessionDep) -> FlashcardOut:
    return flashcard_out(service.add_flashcard(session, slug, body))


@router.delete("/flashcards/{flashcard_id}", status_code=204)
def delete_flashcard(flashcard_id: int, session: SessionDep) -> Response:
    service.delete_flashcard(session, flashcard_id)
    return Response(status_code=204)
