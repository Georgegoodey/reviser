"""Spaced repetition: when a flashcard should come back. Pure functions, no database.

This is the SM-2 algorithm with four answer buttons. Only flashcards use it; multiple choice questions are asked in quizzes.
"""
from dataclasses import dataclass
from datetime import datetime, timedelta
from enum import StrEnum


class Grade(StrEnum):
    AGAIN = "again"
    HARD = "hard"
    GOOD = "good"
    EASY = "easy"


MIN_EASE = 1.3
MAX_INTERVAL_DAYS = 365
RELEARN_DELAY = timedelta(minutes=10)

# SM-2 quality scores (0 to 5) for each button
_QUALITY = {Grade.AGAIN: 1, Grade.HARD: 3, Grade.GOOD: 4, Grade.EASY: 5}
# The first two successful reviews use fixed steps; after that the interval grows by the card's ease.
_FIRST_STEP = {Grade.HARD: 1, Grade.GOOD: 1, Grade.EASY: 3}
_SECOND_STEP = {Grade.HARD: 3, Grade.GOOD: 6, Grade.EASY: 8}


@dataclass(frozen=True)
class CardState:
    ease: float = 2.5
    interval_days: int = 0
    repetitions: int = 0
    lapses: int = 0


@dataclass(frozen=True)
class Schedule:
    state: CardState
    due_at: datetime


def _next_ease(ease: float, quality: int) -> float:
    miss = 5 - quality
    return max(MIN_EASE, ease + 0.1 - miss * (0.08 + miss * 0.02))


def review(state: CardState, grade: Grade, now: datetime) -> Schedule:
    """The card's new state and due time after answering with `grade` at `now`."""
    quality = _QUALITY[grade]
    ease = _next_ease(state.ease, quality)

    if grade is Grade.AGAIN:
        # a lapse: start again from the first step, but see it again within the session
        new = CardState(ease=ease, interval_days=0, repetitions=0, lapses=state.lapses + 1)
        return Schedule(new, now + RELEARN_DELAY)

    repetitions = state.repetitions + 1
    if repetitions == 1:
        interval = _FIRST_STEP[grade]
    elif repetitions == 2:
        interval = _SECOND_STEP[grade]
    else:
        factor = {Grade.HARD: 1.2, Grade.GOOD: ease, Grade.EASY: ease * 1.3}[grade]
        interval = max(state.interval_days + 1, round(state.interval_days * factor))
    interval = min(interval, MAX_INTERVAL_DAYS)
    new = CardState(ease=ease, interval_days=interval, repetitions=repetitions, lapses=state.lapses)
    return Schedule(new, now + timedelta(days=interval))


def describe_delay(delay: timedelta) -> str:
    """'10 minutes', '1 day', '3 weeks' for the answer buttons and the review response."""
    minutes = round(delay.total_seconds() / 60)
    if minutes < 60:
        return f"{max(minutes, 1)} minute{'s' if minutes != 1 else ''}"
    days = round(delay.total_seconds() / 86400)
    if days < 1:
        hours = round(minutes / 60)
        return f"{hours} hour{'s' if hours != 1 else ''}"
    if days < 14:
        return f"{days} day{'s' if days != 1 else ''}"
    if days < 60:
        weeks = round(days / 7)
        return f"{weeks} week{'s' if weeks != 1 else ''}"
    months = round(days / 30)
    return f"{months} month{'s' if months != 1 else ''}"
