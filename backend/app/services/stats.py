"""Numbers for the dashboard. A "day" is a day in the configured timezone, so a streak rolls over at the user's midnight."""
from datetime import date, datetime, timedelta
from zoneinfo import ZoneInfo

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.db.models import Flashcard, FlashcardReview, McChoice, Quiz, QuizAnswer
from app.schemas import DeckStats, StatsOut
from app.services import decks as decks_service

MATURE_DAYS = 21


def streak_days(review_days: set[date], today: date) -> int:
    """Consecutive days with a review, counting back from today. A streak is still alive if you have not studied yet today."""
    day = today if today in review_days else today - timedelta(days=1)
    n = 0
    while day in review_days:
        n += 1
        day -= timedelta(days=1)
    return n


def build(session: Session, now: datetime, timezone: str) -> StatsOut:
    tz = ZoneInfo(timezone)
    today = now.astimezone(tz).date()
    start_of_today = datetime(today.year, today.month, today.day, tzinfo=tz)

    mature = dict(session.execute(
        select(Flashcard.deck_id, func.count(Flashcard.id))
        .where(Flashcard.interval_days >= MATURE_DAYS)
        .group_by(Flashcard.deck_id)
    ).all())
    deck_stats = [DeckStats(slug=d.slug, title=d.title, mature=mature.get(d.id, 0), **c)
                  for d, c in decks_service.list_decks(session, now)]

    # Only the distinct review days are brought back, not every review: the database does the grouping in the user's timezone.
    review_day = func.date(func.timezone(timezone, FlashcardReview.reviewed_at))
    since = start_of_today - timedelta(days=400)
    days = set(session.scalars(select(review_day).where(FlashcardReview.reviewed_at >= since).distinct()))
    reviewed_today = session.scalar(
        select(func.count(FlashcardReview.id)).where(FlashcardReview.reviewed_at >= start_of_today)) or 0

    quizzes_taken = session.scalar(select(func.count(Quiz.id)).where(Quiz.finished_at.is_not(None))) or 0
    answered, correct = session.execute(
        select(func.count(QuizAnswer.quiz_question_id), func.count(QuizAnswer.quiz_question_id).filter(McChoice.is_correct))
        .join(McChoice, (McChoice.id == QuizAnswer.choice_id) & (McChoice.question_id == QuizAnswer.question_id))).one()

    return StatsOut(
        total_cards=sum(d.total for d in deck_stats),
        due_now=sum(d.due for d in deck_stats),
        new_cards=sum(d.new for d in deck_stats),
        reviewed_today=reviewed_today,
        streak_days=streak_days(days, today),
        decks=deck_stats,
        quizzes_taken=quizzes_taken,
        questions_answered=answered,
        quiz_accuracy_percent=round(100 * correct / answered) if answered else None,
    )
