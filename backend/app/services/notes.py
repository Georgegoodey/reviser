"""Notes: what a topic teaches, section by section, with how far the user has got in each."""
from datetime import datetime

from sqlalchemy import func, select
from sqlalchemy.orm import Session, selectinload

from app.core.errors import NotFound
from app.db.models import Deck, Flashcard, McQuestion, NoteSection, Topic
from app.schemas import NotesOut, SectionCards, SectionOut, SectionRef, SourceOut
from app.services import quizzes


def section_ref(section: NoteSection | None) -> SectionRef | None:
    return SectionRef(topic=section.topic.slug, key=section.key, title=section.title) if section else None


def _cards_by_section(session: Session, section_ids: list[int], now: datetime) -> dict[int, SectionCards]:
    rows = session.execute(
        select(
            Flashcard.section_id,
            func.count(Flashcard.id),
            func.count(Flashcard.id).filter(Flashcard.last_reviewed_at.is_(None)),
            func.count(Flashcard.id).filter(Flashcard.due_at <= now),
            func.min(Flashcard.due_at),
        ).where(Flashcard.section_id.in_(section_ids)).group_by(Flashcard.section_id)
    ).all()
    return {r[0]: SectionCards(total=r[1], new=r[2], due=r[3], next_due_at=r[4]) for r in rows}


def get_notes(session: Session, topic_slug: str, now: datetime) -> NotesOut:
    topic = session.scalar(select(Topic).where(Topic.slug == topic_slug))
    if topic is None:
        raise NotFound(f"No topic called '{topic_slug}'")
    sections = session.scalars(select(NoteSection).options(selectinload(NoteSection.sources))
                               .where(NoteSection.topic_id == topic.id).order_by(NoteSection.position)).all()
    if not sections:
        raise NotFound(f"'{topic.title}' has no notes yet")

    ids = [s.id for s in sections]
    questions = dict(session.execute(
        select(McQuestion.section_id, func.count(McQuestion.id))
        .where(McQuestion.topic_id == topic.id, McQuestion.retired.is_(False)).group_by(McQuestion.section_id)).all())
    scores = quizzes.latest_section_scores(session, ids)
    cards = _cards_by_section(session, ids, now)
    return NotesOut(
        slug=topic.slug, title=topic.title, path=topic.path, description=topic.description, questions=sum(questions.values()),
        deck=session.scalar(select(Deck.slug).where(Deck.topic_id == topic.id)),
        sections=[SectionOut(
            key=s.key, title=s.title, body=s.body,
            sources=[SourceOut(number=src.number, title=src.title, url=src.url) for src in s.sources],
            questions=questions.get(s.id, 0), last_test=scores.get(s.id),
            cards=cards.get(s.id, SectionCards(total=0, new=0, due=0, next_due_at=None)),
        ) for s in sections],
    )
