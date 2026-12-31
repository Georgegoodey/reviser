"""Multiple choice: topics, starting a quiz, answering its questions, and the history of past quizzes."""
from datetime import datetime

from sqlalchemy import Select, func, select
from sqlalchemy.orm import Session

from app.core.errors import Conflict, InvalidInput, NotFound
from app.db.models import McChoice, McQuestion, Quiz, QuizAnswer, QuizQuestion, Topic, quiz_topics
from app.schemas import (
    AnswerDetail,
    AnswerIn,
    AnswerOut,
    ChoiceOut,
    QuizCreate,
    QuizOut,
    QuizQuestionOut,
    QuizSummary,
    TopicOut,
    TopicRef,
)


def list_topics(session: Session) -> list[TopicOut]:
    rows = session.execute(
        select(
            Topic,
            func.count(McQuestion.id),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "easy"),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "medium"),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "hard"),
        ).outerjoin(McQuestion, (McQuestion.topic_id == Topic.id) & McQuestion.retired.is_(False))
        .group_by(Topic.id).order_by(Topic.path, Topic.title)
    ).all()
    return [TopicOut(slug=t.slug, title=t.title, path=t.path, description=t.description, source_project=t.source_project,
                     total=total, easy=easy, medium=medium, hard=hard)
            for t, total, easy, medium, hard in rows]


def start_quiz(session: Session, body: QuizCreate, now: datetime) -> QuizOut:
    """Draw `count` random questions (fewer if there are not enough) and fix them, in order, as the quiz's questions.

    The questions come from the chosen topics, or from every topic when none are chosen."""
    slugs = set(body.topics)
    topics = list(session.scalars(select(Topic).where(Topic.slug.in_(slugs)))) if slugs else []
    missing = slugs - {t.slug for t in topics}
    if missing:
        raise NotFound(f"No topic called '{sorted(missing)[0]}'")
    pick = select(McQuestion.id).where(McQuestion.retired.is_(False))
    if topics:
        pick = pick.where(McQuestion.topic_id.in_([t.id for t in topics]))
    if body.difficulty:
        pick = pick.where(McQuestion.difficulty == body.difficulty)
    ids = list(session.scalars(pick.order_by(func.random()).limit(body.count)).all())
    if not ids:
        raise InvalidInput("No questions match those topics and that difficulty")

    quiz = Quiz(topics=topics, difficulty=body.difficulty, started_at=now)
    quiz.questions = [QuizQuestion(question_id=qid, position=i) for i, qid in enumerate(ids)]
    session.add(quiz)
    session.flush()
    return get_quiz(session, quiz.id)


def _summary_query() -> Select:
    """One row per quiz with its totals. `answered` and `correct` count rows that exist, so they are exact."""
    return (
        select(
            Quiz,
            func.count(func.distinct(QuizQuestion.id)).label("total"),
            func.count(QuizAnswer.quiz_question_id).label("answered"),
            func.count(QuizAnswer.quiz_question_id).filter(McChoice.is_correct).label("correct"),
        )
        .join(QuizQuestion, QuizQuestion.quiz_id == Quiz.id)
        .outerjoin(QuizAnswer, QuizAnswer.quiz_question_id == QuizQuestion.id)
        .outerjoin(McChoice, (McChoice.id == QuizAnswer.choice_id) & (McChoice.question_id == QuizAnswer.question_id))
        .group_by(Quiz.id)
    )


def _topics_by_quiz(session: Session, quiz_ids: list[int]) -> dict[int, list[TopicRef]]:
    """The topics each quiz drew from, in the order the topic list shows them (headings, then title).

    A quiz that drew from every topic has none."""
    rows = session.execute(
        select(quiz_topics.c.quiz_id, Topic.slug, Topic.title)
        .join(Topic, Topic.id == quiz_topics.c.topic_id)
        .where(quiz_topics.c.quiz_id.in_(quiz_ids))
        .order_by(Topic.path, Topic.title)
    ).all()
    by_quiz: dict[int, list[TopicRef]] = {qid: [] for qid in quiz_ids}
    for quiz_id, slug, title in rows:
        by_quiz[quiz_id].append(TopicRef(slug=slug, title=title))
    return by_quiz


def _to_summaries(session: Session, rows) -> list[QuizSummary]:
    topics = _topics_by_quiz(session, [quiz.id for quiz, *_ in rows])
    return [QuizSummary(id=quiz.id, topics=topics[quiz.id], difficulty=quiz.difficulty, started_at=quiz.started_at,
                        finished_at=quiz.finished_at, total=total, answered=answered, correct=correct)
            for quiz, total, answered, correct in rows]


def list_quizzes(session: Session, limit: int = 50) -> list[QuizSummary]:
    """Past quizzes, newest first."""
    rows = session.execute(_summary_query().order_by(Quiz.started_at.desc(), Quiz.id.desc()).limit(limit)).all()
    return _to_summaries(session, rows)


def get_summary(session: Session, quiz_id: int) -> QuizSummary:
    rows = session.execute(_summary_query().where(Quiz.id == quiz_id)).all()
    if not rows:
        raise NotFound("No such test")
    return _to_summaries(session, rows)[0]


def _detail(question: McQuestion, picked_choice_id: int) -> AnswerDetail:
    correct = next(c for c in question.choices if c.is_correct)
    return AnswerDetail(choice_id=picked_choice_id, is_correct=picked_choice_id == correct.id,
                        correct_choice_id=correct.id, explanation=question.explanation, source=question.source,
                        feedback=question.feedback)


def get_quiz(session: Session, quiz_id: int) -> QuizOut:
    summary = get_summary(session, quiz_id)
    rows = session.execute(
        select(QuizQuestion, QuizAnswer).outerjoin(QuizAnswer, QuizAnswer.quiz_question_id == QuizQuestion.id)
        .where(QuizQuestion.quiz_id == quiz_id).order_by(QuizQuestion.position)
    ).all()
    questions = []
    for qq, answer in rows:
        q = qq.question
        questions.append(QuizQuestionOut(
            question_id=q.id, position=qq.position, front=q.front, difficulty=q.difficulty, tags=q.tags,
            choices=[ChoiceOut(id=c.id, text=c.text) for c in q.choices],
            answer=_detail(q, answer.choice_id) if answer else None,      # the right answer stays hidden until answered
        ))
    return QuizOut(**summary.model_dump(), questions=questions)


def answer_question(session: Session, quiz_id: int, body: AnswerIn, now: datetime) -> AnswerOut:
    quiz = session.get(Quiz, quiz_id, with_for_update=True)      # serialises answers to one quiz, so finishing it is exact
    if quiz is None:
        raise NotFound("No such test")
    qq = session.scalar(select(QuizQuestion).where(QuizQuestion.quiz_id == quiz_id, QuizQuestion.question_id == body.question_id))
    if qq is None:
        raise NotFound("That question is not in this test")
    if qq.answer is not None:
        raise Conflict("That question has already been answered")
    question = qq.question
    if body.choice_id not in {c.id for c in question.choices}:
        raise InvalidInput("That choice does not belong to the question")

    session.add(QuizAnswer(quiz_question_id=qq.id, question_id=question.id, choice_id=body.choice_id, answered_at=now))
    session.flush()
    if get_summary(session, quiz_id).answered == len(quiz.questions):
        quiz.finished_at = now
        session.flush()
    return AnswerOut(answer=_detail(question, body.choice_id), quiz=get_summary(session, quiz_id))
