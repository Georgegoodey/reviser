from fastapi import APIRouter

from app.api.deps import NowDep, SessionDep
from app.schemas import NotesOut
from app.services import notes as service

router = APIRouter(prefix="/api/topics", tags=["notes"])


@router.get("/{slug}/notes")
def get_notes(slug: str, session: SessionDep, now: NowDep) -> NotesOut:
    """A topic's notes: its sections in reading order, with the progress made in each."""
    return service.get_notes(session, slug, now)
