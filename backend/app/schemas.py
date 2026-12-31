"""Request and response bodies."""
from datetime import datetime
from typing import Annotated, Literal

from pydantic import BaseModel, ConfigDict, Field

from app.services.srs import Grade

Difficulty = Literal["easy", "medium", "hard"]
FeedbackKind = Literal["too_hard", "too_easy", "irrelevant", "bad_wording"]
SLUG = r"^[a-z0-9]+(-[a-z0-9]+)*$"
HTTPS_URL = r"^https://\S+$"


# ── flashcards ───────────────────────────────────────────────────────────────────────────────────────────────

class FlashcardContent(BaseModel):
    """The fields that make up a flashcard's wording. Shared by the API and the content files."""

    front: str = Field(min_length=1)
    back: str = Field(min_length=1)
    explanation: str = ""
    difficulty: Difficulty = "medium"
    source: str | None = Field(default=None, pattern=HTTPS_URL, max_length=300)     # where the answer can be checked
    tags: list[str] = Field(default_factory=list)


class FlashcardCreate(FlashcardContent):
    pass


class FlashcardOut(FlashcardContent):
    model_config = ConfigDict(from_attributes=True)

    id: int
    deck_slug: str
    managed: bool          # True when the card comes from a content file (edit the file, not the app)
    due_at: datetime
    interval_days: int
    repetitions: int
    lapses: int
    ease: float
    last_reviewed_at: datetime | None


class DeckCreate(BaseModel):
    title: str = Field(min_length=1, max_length=200)
    description: str = ""
    slug: str | None = Field(default=None, pattern=SLUG, max_length=80)


class DeckOut(BaseModel):
    slug: str
    title: str
    description: str
    source_project: str | None
    managed: bool
    total: int
    due: int
    new: int


class ReviewIn(BaseModel):
    flashcard_id: int
    grade: Grade


class ReviewOut(BaseModel):
    flashcard: FlashcardOut
    next_due_in: str       # human wording, for example "6 days"


# ── multiple choice and quizzes ──────────────────────────────────────────────────────────────────────────────

class TopicOut(BaseModel):
    slug: str
    title: str
    path: list[str]     # the headings it is listed under, outside in: ["Programming", "Python"]
    description: str
    source_project: str | None
    total: int
    easy: int
    medium: int
    hard: int


class ChoiceOut(BaseModel):
    id: int
    text: str


class AnswerDetail(BaseModel):
    """What happened when a question was answered. Only present once it has been."""

    choice_id: int
    is_correct: bool
    correct_choice_id: int
    explanation: str
    source: str
    feedback: list[FeedbackKind]        # the question's flags, whichever test they were set in


class QuizQuestionOut(BaseModel):
    question_id: int
    position: int
    front: str
    difficulty: Difficulty
    tags: list[str]
    choices: list[ChoiceOut]
    answer: AnswerDetail | None     # the correct choice is not sent until the question has been answered


class QuizCreate(BaseModel):
    # topic slugs; an empty list draws from every topic
    topics: list[Annotated[str, Field(pattern=SLUG)]] = Field(default_factory=list, max_length=100)
    difficulty: Difficulty | None = None
    count: int = Field(default=10, ge=1, le=50)


class TopicRef(BaseModel):
    slug: str
    title: str


class QuizSummary(BaseModel):
    id: int
    topics: list[TopicRef]      # empty means the quiz drew from every topic
    difficulty: Difficulty | None
    started_at: datetime
    finished_at: datetime | None
    total: int
    answered: int
    correct: int


class QuizOut(QuizSummary):
    questions: list[QuizQuestionOut]


class AnswerIn(BaseModel):
    question_id: int
    choice_id: int


class AnswerOut(BaseModel):
    answer: AnswerDetail
    quiz: QuizSummary


# ── stats ────────────────────────────────────────────────────────────────────────────────────────────────────

class DeckStats(BaseModel):
    slug: str
    title: str
    total: int
    due: int
    new: int
    mature: int            # interval of 21 days or more


class StatsOut(BaseModel):
    total_cards: int
    due_now: int
    new_cards: int
    reviewed_today: int
    streak_days: int
    decks: list[DeckStats]
    quizzes_taken: int
    questions_answered: int
    quiz_accuracy_percent: int | None    # None until a question has been answered


class DifficultyTally(BaseModel):
    answered: int
    wrong: int


class TopicFailures(BaseModel):
    slug: str
    title: str
    path: list[str]
    answered: int
    wrong: int
    failure_percent: int | None                          # None until a question of the topic has been answered
    by_difficulty: dict[Difficulty, DifficultyTally]     # always has all three keys


class QuestionFailure(BaseModel):
    question_id: int
    topic_slug: str
    topic_title: str
    difficulty: Difficulty
    front: str
    source: str
    answered: int
    wrong: int
    failure_percent: int
    most_picked_wrong: str | None        # the wrong choice chosen most often, so the usual mistake is visible
    most_picked_wrong_times: int


class FailuresOut(BaseModel):
    answered: int
    wrong: int
    topics: list[TopicFailures]          # every topic, so untried ones can be shown too
    questions: list[QuestionFailure]     # the most missed first; only questions missed at least once
