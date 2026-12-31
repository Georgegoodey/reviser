"""Flags the user puts on a question: too hard, too easy, irrelevant or badly worded. They are stored on the question's row."""
from sqlalchemy import func, update
from sqlalchemy.orm import Session

from app.core.errors import NotFound
from app.db.models import McQuestion
from app.schemas import FeedbackKind

OPPOSITE: dict[FeedbackKind, FeedbackKind] = {"too_hard": "too_easy", "too_easy": "too_hard"}


def set_flag(session: Session, question_id: int, kind: FeedbackKind, on: bool) -> list[FeedbackKind]:
    """Set or remove one flag and return the question's flags. Repeating a call changes nothing.

    One UPDATE changes the stored list, so two quick clicks cannot overwrite each other."""
    flags = func.array_remove(McQuestion.feedback, kind)
    if on:
        if kind in OPPOSITE:
            flags = func.array_remove(flags, OPPOSITE[kind])
        flags = func.array_append(flags, kind)
    saved = session.scalar(update(McQuestion).where(McQuestion.id == question_id).values(feedback=flags)
                           .returning(McQuestion.feedback).execution_options(synchronize_session=False))
    if saved is None:
        raise NotFound("No such question")
    return saved
