"""Tables.

Flashcards and multiple choice questions are separate tables because they are studied differently: flashcards are scheduled
(spaced repetition, see app/services/srs.py) while multiple choice questions are asked in quizzes, and every quiz and answer
is kept as history. Topics group the questions; decks group the flashcards. Notes teach a topic in sections, and each section
names the questions and flashcards that go with it.

Integrity lives in the database, not only in the services:
  * a choice can only be answered if it belongs to the question it was answered for (composite foreign keys);
  * every question has exactly one correct choice (partial unique index for "at most one", deferred constraint trigger
    for "at least one", created in the first migration);
  * history rows cannot be orphaned: deleting a question or topic that a quiz used is refused (RESTRICT).
"""
from datetime import UTC, datetime

from sqlalchemy import (
    Boolean,
    CheckConstraint,
    Column,
    DateTime,
    Float,
    ForeignKey,
    ForeignKeyConstraint,
    Index,
    Integer,
    MetaData,
    String,
    Table,
    Text,
    UniqueConstraint,
    false,
    text,
)
from sqlalchemy.dialects.postgresql import ARRAY
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column, relationship

TZ = DateTime(timezone=True)     # Postgres timestamptz: stored as UTC, returned timezone-aware
NOW = text("now()")
EMPTY_TAGS = text("'{}'::text[]")
DIFFICULTY_SQL = "difficulty IN ('easy', 'medium', 'hard')"

# Constraint and index names are generated from these patterns, so migrations and `alembic revision --autogenerate` agree.
NAMING_CONVENTION = {
    "ix": "ix_%(column_0_label)s",
    "uq": "uq_%(table_name)s_%(column_0_N_name)s",
    "ck": "ck_%(table_name)s_%(constraint_name)s",
    "fk": "fk_%(table_name)s_%(column_0_N_name)s_%(referred_table_name)s",
    "pk": "pk_%(table_name)s",
}


def utcnow() -> datetime:
    return datetime.now(UTC)


class Base(DeclarativeBase):
    metadata = MetaData(naming_convention=NAMING_CONVENTION)


# ── flashcards ───────────────────────────────────────────────────────────────────────────────────────────────

class Deck(Base):
    __tablename__ = "decks"

    id: Mapped[int] = mapped_column(primary_key=True)
    slug: Mapped[str] = mapped_column(String(80), unique=True)
    title: Mapped[str] = mapped_column(String(200))
    description: Mapped[str] = mapped_column(Text, default="", server_default="")
    source_project: Mapped[str | None] = mapped_column(String(200), default=None)
    managed: Mapped[bool] = mapped_column(Boolean, default=False, server_default="false")   # comes from a content file
    # set on the deck that holds the flashcards of a topic's notes; it is loaded by a migration, not from a content file
    topic_id: Mapped[int | None] = mapped_column(ForeignKey("topics.id", ondelete="CASCADE"), unique=True, default=None)
    created_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW)

    topic: Mapped["Topic | None"] = relationship()
    flashcards: Mapped[list["Flashcard"]] = relationship(back_populates="deck", cascade="all, delete-orphan",
                                                         passive_deletes=True)


class Flashcard(Base):
    __tablename__ = "flashcards"
    __table_args__ = (
        # `key` is the stable id a content file uses to find its card again. Cards made in the app have no key.
        UniqueConstraint("deck_id", "key"),
        CheckConstraint("managed = (key IS NOT NULL)", name="managed_has_key"),
        CheckConstraint(DIFFICULTY_SQL, name="difficulty"),
        CheckConstraint("ease >= 1.3", name="ease_floor"),
        CheckConstraint("interval_days >= 0 AND repetitions >= 0 AND lapses >= 0", name="counters_not_negative"),
        CheckConstraint("source IS NULL OR source ~ '^https://'", name="source_is_https"),
        # a section's card has no due date until its first review, so loading notes makes nothing due
        CheckConstraint("CASE WHEN section_id IS NULL THEN due_at IS NOT NULL "
                        "ELSE (due_at IS NULL) = (last_reviewed_at IS NULL) END", name="due_once_started"),
        Index("ix_flashcards_due_at", "due_at"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    deck_id: Mapped[int] = mapped_column(ForeignKey("decks.id", ondelete="CASCADE"), index=True)
    section_id: Mapped[int | None] = mapped_column(ForeignKey("note_sections.id", ondelete="CASCADE"), index=True, default=None)
    key: Mapped[str | None] = mapped_column(String(80), default=None)
    managed: Mapped[bool] = mapped_column(Boolean, default=False, server_default="false")
    front: Mapped[str] = mapped_column(Text)
    back: Mapped[str] = mapped_column(Text)
    explanation: Mapped[str] = mapped_column(Text, default="", server_default="")
    difficulty: Mapped[str] = mapped_column(String(10), default="medium", server_default="medium")
    source: Mapped[str | None] = mapped_column(String(300), default=None)   # where the answer can be checked
    tags: Mapped[list[str]] = mapped_column(ARRAY(Text), default=list, server_default=EMPTY_TAGS)
    created_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW)

    # spaced-repetition state (see app/services/srs.py)
    ease: Mapped[float] = mapped_column(Float, default=2.5, server_default="2.5")
    interval_days: Mapped[int] = mapped_column(Integer, default=0, server_default="0")
    repetitions: Mapped[int] = mapped_column(Integer, default=0, server_default="0")
    lapses: Mapped[int] = mapped_column(Integer, default=0, server_default="0")
    # a deck's new card is due immediately; None is a section's card that has not been started
    due_at: Mapped[datetime | None] = mapped_column(TZ, default=utcnow, server_default=NOW)
    last_reviewed_at: Mapped[datetime | None] = mapped_column(TZ, default=None)

    deck: Mapped[Deck] = relationship(back_populates="flashcards")
    section: Mapped["NoteSection | None"] = relationship()
    reviews: Mapped[list["FlashcardReview"]] = relationship(back_populates="flashcard", cascade="all, delete-orphan",
                                                            passive_deletes=True)


class FlashcardReview(Base):
    __tablename__ = "flashcard_reviews"
    __table_args__ = (CheckConstraint("grade IN ('again', 'hard', 'good', 'easy')", name="grade"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    flashcard_id: Mapped[int] = mapped_column(ForeignKey("flashcards.id", ondelete="CASCADE"), index=True)
    grade: Mapped[str] = mapped_column(String(10))
    reviewed_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW, index=True)
    interval_days_after: Mapped[int] = mapped_column(Integer)
    ease_after: Mapped[float] = mapped_column(Float)

    flashcard: Mapped[Flashcard] = relationship(back_populates="reviews")


# ── multiple choice ──────────────────────────────────────────────────────────────────────────────────────────

class Topic(Base):
    """A subject the multiple choice questions are about, for example "Docker Compose"."""

    __tablename__ = "topics"
    __table_args__ = (CheckConstraint("cardinality(path) > 0", name="path_not_empty"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    slug: Mapped[str] = mapped_column(String(80), unique=True)
    title: Mapped[str] = mapped_column(String(200))
    path: Mapped[list[str]] = mapped_column(ARRAY(Text))      # the headings it sits under, outside in: ["Programming", "Python"]
    description: Mapped[str] = mapped_column(Text, default="", server_default="")
    source_project: Mapped[str | None] = mapped_column(String(200), default=None)
    created_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW)

    questions: Mapped[list["McQuestion"]] = relationship(back_populates="topic", cascade="all, delete-orphan",
                                                         passive_deletes=True)


class McQuestion(Base):
    __tablename__ = "mc_questions"
    __table_args__ = (
        UniqueConstraint("topic_id", "key"),
        CheckConstraint(DIFFICULTY_SQL, name="difficulty"),
        CheckConstraint("source ~ '^https://'", name="source_is_https"),     # every question can be checked
        CheckConstraint("feedback <@ ARRAY['too_hard', 'too_easy', 'irrelevant', 'bad_wording']", name="feedback_known"),
        CheckConstraint("NOT feedback @> ARRAY['too_hard', 'too_easy']", name="feedback_hard_or_easy"),
        # a question's section must be one of its own topic's sections
        ForeignKeyConstraint(["topic_id", "section_id"], ["note_sections.topic_id", "note_sections.id"]),
        Index("ix_mc_questions_topic_difficulty", "topic_id", "difficulty"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    topic_id: Mapped[int] = mapped_column(ForeignKey("topics.id", ondelete="CASCADE"))
    section_id: Mapped[int | None] = mapped_column(index=True, default=None)     # the part of the topic's notes that teaches it
    key: Mapped[str] = mapped_column(String(80))                    # stable id inside the topic
    difficulty: Mapped[str] = mapped_column(String(10), default="medium", server_default="medium")
    front: Mapped[str] = mapped_column(Text)
    explanation: Mapped[str] = mapped_column(Text, default="", server_default="")
    source: Mapped[str] = mapped_column(String(300))                # a page where the answer can be checked
    tags: Mapped[list[str]] = mapped_column(ARRAY(Text), default=list, server_default=EMPTY_TAGS)
    retired: Mapped[bool] = mapped_column(default=False, server_default=false())    # left out of new tests, kept in old ones
    feedback: Mapped[list[str]] = mapped_column(ARRAY(Text), default=list, server_default=EMPTY_TAGS)     # the user's flags
    created_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW)

    topic: Mapped[Topic] = relationship(back_populates="questions")
    choices: Mapped[list["McChoice"]] = relationship(back_populates="question", cascade="all, delete-orphan",
                                                     passive_deletes=True, order_by="McChoice.position")


class McChoice(Base):
    __tablename__ = "mc_choices"
    __table_args__ = (
        UniqueConstraint("question_id", "position"),
        UniqueConstraint("question_id", "id"),      # lets a quiz answer reference "this choice of this question"
        CheckConstraint("position >= 0", name="position_not_negative"),
        # at most one correct choice per question; "at least one" is the deferred trigger in the first migration
        Index("uq_mc_choices_one_correct", "question_id", unique=True, postgresql_where=text("is_correct")),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    question_id: Mapped[int] = mapped_column(ForeignKey("mc_questions.id", ondelete="CASCADE"))
    position: Mapped[int] = mapped_column(Integer)                  # 0-based order shown to the user
    text: Mapped[str] = mapped_column(Text)
    is_correct: Mapped[bool] = mapped_column(Boolean, default=False, server_default="false")

    question: Mapped[McQuestion] = relationship(back_populates="choices")


# ── notes ────────────────────────────────────────────────────────────────────────────────────────────────────

class NoteSection(Base):
    """One part of a topic's notes. A topic has notes when it has sections."""

    __tablename__ = "note_sections"
    __table_args__ = (
        UniqueConstraint("topic_id", "key"),
        UniqueConstraint("topic_id", "position"),
        UniqueConstraint("topic_id", "id"),      # lets a question reference "this section of this topic"
        CheckConstraint("position >= 0", name="position_not_negative"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    topic_id: Mapped[int] = mapped_column(ForeignKey("topics.id", ondelete="CASCADE"))
    key: Mapped[str] = mapped_column(String(80))                    # stable id inside the topic, used in links
    position: Mapped[int] = mapped_column(Integer)                  # 0-based reading order
    title: Mapped[str] = mapped_column(String(200))
    body: Mapped[str] = mapped_column(Text)                         # Markdown; `[1]` refers to source number 1

    topic: Mapped[Topic] = relationship()
    sources: Mapped[list["NoteSource"]] = relationship(cascade="all, delete-orphan", passive_deletes=True,
                                                       order_by="NoteSource.number")


class NoteSource(Base):
    """A page that supports what a section says."""

    __tablename__ = "note_sources"
    __table_args__ = (
        CheckConstraint("number > 0", name="number_positive"),
        CheckConstraint("url ~ '^https://'", name="url_is_https"),
    )

    section_id: Mapped[int] = mapped_column(ForeignKey("note_sections.id", ondelete="CASCADE"), primary_key=True)
    number: Mapped[int] = mapped_column(primary_key=True, autoincrement=False)
    title: Mapped[str] = mapped_column(String(200))
    url: Mapped[str] = mapped_column(String(300))


# ── quiz history ─────────────────────────────────────────────────────────────────────────────────────────────

quiz_topics = Table(
    "quiz_topics",
    Base.metadata,
    Column("quiz_id", ForeignKey("quizzes.id", ondelete="CASCADE"), primary_key=True),
    Column("topic_id", ForeignKey("topics.id", ondelete="RESTRICT"), primary_key=True, index=True),
)


class Quiz(Base):
    """One sitting: a set of questions drawn from one or more topics. No `quiz_topics` rows means every topic."""

    __tablename__ = "quizzes"
    __table_args__ = (CheckConstraint(f"difficulty IS NULL OR {DIFFICULTY_SQL}", name="difficulty"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    difficulty: Mapped[str | None] = mapped_column(String(10), default=None)   # None means any difficulty
    # set when the quiz tested one section of a topic's notes
    section_id: Mapped[int | None] = mapped_column(ForeignKey("note_sections.id", ondelete="SET NULL"), index=True, default=None)
    started_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW, index=True)
    finished_at: Mapped[datetime | None] = mapped_column(TZ, default=None)

    section: Mapped[NoteSection | None] = relationship()
    topics: Mapped[list[Topic]] = relationship(secondary=quiz_topics, order_by=(Topic.path, Topic.title))
    questions: Mapped[list["QuizQuestion"]] = relationship(back_populates="quiz", cascade="all, delete-orphan",
                                                           passive_deletes=True, order_by="QuizQuestion.position")


class QuizQuestion(Base):
    """A question put to the user in a quiz. The rows are created when the quiz starts, which fixes the set and the order."""

    __tablename__ = "quiz_questions"
    __table_args__ = (
        UniqueConstraint("quiz_id", "position"),
        UniqueConstraint("quiz_id", "question_id"),
        UniqueConstraint("id", "question_id"),      # lets an answer reference "this quiz question, which is this question"
        CheckConstraint("position >= 0", name="position_not_negative"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    quiz_id: Mapped[int] = mapped_column(ForeignKey("quizzes.id", ondelete="CASCADE"))
    question_id: Mapped[int] = mapped_column(ForeignKey("mc_questions.id", ondelete="RESTRICT"), index=True)
    position: Mapped[int] = mapped_column(Integer)

    quiz: Mapped[Quiz] = relationship(back_populates="questions")
    question: Mapped[McQuestion] = relationship()
    answer: Mapped["QuizAnswer | None"] = relationship(back_populates="quiz_question", cascade="all, delete-orphan",
                                                       passive_deletes=True, uselist=False)


class QuizAnswer(Base):
    """The choice picked for a quiz question. A row exists only once the question has been answered, and only once."""

    __tablename__ = "quiz_answers"
    __table_args__ = (
        ForeignKeyConstraint(["quiz_question_id", "question_id"], ["quiz_questions.id", "quiz_questions.question_id"],
                             ondelete="CASCADE"),
        # the choice must belong to the question that was asked
        ForeignKeyConstraint(["question_id", "choice_id"], ["mc_choices.question_id", "mc_choices.id"],
                             ondelete="RESTRICT"),
    )

    quiz_question_id: Mapped[int] = mapped_column(primary_key=True)     # one answer per quiz question
    question_id: Mapped[int] = mapped_column(Integer)
    choice_id: Mapped[int] = mapped_column(Integer)
    answered_at: Mapped[datetime] = mapped_column(TZ, default=utcnow, server_default=NOW, index=True)

    quiz_question: Mapped[QuizQuestion] = relationship(back_populates="answer")
    choice: Mapped[McChoice] = relationship(viewonly=True, foreign_keys=[question_id, choice_id],
                                            primaryjoin="and_(QuizAnswer.question_id == McChoice.question_id, "
                                                        "QuizAnswer.choice_id == McChoice.id)")
