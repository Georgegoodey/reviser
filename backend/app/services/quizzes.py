"""Multiple choice: topics, starting a quiz, answering its questions, and the history of past quizzes."""
from datetime import datetime

from sqlalchemy import Select, func, select
from sqlalchemy.orm import Session

from app.core.errors import Conflict, InvalidInput, NotFound
from app.db.models import McChoice, McQuestion, Quiz, QuizAnswer, QuizQuestion, Topic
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
)


def list_topics(session: Session) -> list[TopicOut]:
    rows = session.execute(
        select(
            Topic,
            func.count(McQuestion.id),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "easy"),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "medium"),
            func.count(McQuestion.id).filter(McQuestion.difficulty == "hard"),
        ).outerjoin(McQuestion).group_by(Topic.id).order_by(Topic.title)
    ).all()
    return [TopicOut(slug=t.slug, title=t.title, description=t.description, source_project=t.source_project,
                     total=total, easy=easy, medium=medium, hard=hard) for t, total, easy, medium, hard in rows]


def start_quiz(session: Session, body: QuizCreate, now: datetime) -> QuizOut:
    """Draw `count` random questions (fewer if there are not enough) and fix them, in order, as the quiz's questions."""
    topic = None
    if body.topic:
        topic = session.scalar(select(Topic).where(Topic.slug == body.topic))
        if topic is None:
            raise NotFound(f"No topic called '{body.topic}'")
    pick = select(McQuestion.id)
    if topic:
        pick = pick.where(McQuestion.topic_id == topic.id)
    if body.difficulty:
        pick = pick.where(McQuestion.difficulty == body.difficulty)
    ids = list(session.scalars(pick.order_by(func.random()).limit(body.count)).all())
    if not ids:
        raise InvalidInput("No questions match that topic and difficulty")

    quiz = Quiz(topic_id=topic.id if topic else None, difficulty=body.difficulty, started_at=now)
    quiz.questions = [QuizQuestion(question_id=qid, position=i) for i, qid in enumerate(ids)]
    session.add(quiz)
    session.flush()
    return get_quiz(session, quiz.id)


def _summary_query() -> Select:
    """One row per quiz with its totals. `answered` and `correct` count rows that exist, so they are exact."""
    return (
        select(
            Quiz,
            Topic.slug,
            Topic.title,
            func.count(func.distinct(QuizQuestion.id)).label("total"),
            func.count(QuizAnswer.quiz_question_id).label("answered"),
            func.count(QuizAnswer.quiz_question_id).filter(McChoice.is_correct).label("correct"),
        )
        .outerjoin(Topic, Topic.id == Quiz.topic_id)
        .join(QuizQuestion, QuizQuestion.quiz_id == Quiz.id)
        .outerjoin(QuizAnswer, QuizAnswer.quiz_question_id == QuizQuestion.id)
        .outerjoin(McChoice, (McChoice.id == QuizAnswer.choice_id) & (McChoice.question_id == QuizAnswer.question_id))
        .group_by(Quiz.id, Topic.slug, Topic.title)
    )


def _to_summary(row) -> QuizSummary:
    quiz, slug, title, total, answered, correct = row
    return QuizSummary(id=quiz.id, topic_slug=slug, topic_title=title, difficulty=quiz.difficulty,
                       started_at=quiz.started_at, finished_at=quiz.finished_at, total=total, answered=answered,
                       correct=correct)


def list_quizzes(session: Session, limit: int = 50) -> list[QuizSummary]:
    """Past quizzes, newest first."""
    rows = session.execute(_summary_query().order_by(Quiz.started_at.desc(), Quiz.id.desc()).limit(limit)).all()
    return [_to_summary(r) for r in rows]


def get_summary(session: Session, quiz_id: int) -> QuizSummary:
    row = session.execute(_summary_query().where(Quiz.id == quiz_id)).one_or_none()
    if row is None:
        raise NotFound("No such quiz")
    return _to_summary(row)


def _detail(question: McQuestion, picked_choice_id: int) -> AnswerDetail:
    correct = next(c for c in question.choices if c.is_correct)
    return AnswerDetail(choice_id=picked_choice_id, is_correct=picked_choice_id == correct.id,
                        correct_choice_id=correct.id, explanation=question.explanation, source=question.source)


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
        raise NotFound("No such quiz")
    qq = session.scalar(select(QuizQuestion).where(QuizQuestion.quiz_id == quiz_id, QuizQuestion.question_id == body.question_id))
    if qq is None:
        raise NotFound("That question is not in this quiz")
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
