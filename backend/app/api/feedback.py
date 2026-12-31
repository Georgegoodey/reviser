from fastapi import APIRouter

from app.api.deps import SessionDep
from app.schemas import FeedbackKind
from app.services import feedback as service

router = APIRouter(prefix="/api/questions/{question_id}/feedback", tags=["feedback"])


@router.put("/{kind}")
def add_flag(question_id: int, kind: FeedbackKind, session: SessionDep) -> list[FeedbackKind]:
    """Flag a question. Too hard and too easy replace each other. Returns the question's flags."""
    return service.set_flag(session, question_id, kind, on=True)


@router.delete("/{kind}")
def remove_flag(question_id: int, kind: FeedbackKind, session: SessionDep) -> list[FeedbackKind]:
    """Remove a flag, if it is set. Returns the question's flags."""
    return service.set_flag(session, question_id, kind, on=False)
