"""Which questions and topics are being answered wrongly, built from the quiz history."""
from collections import defaultdict

from sqlalchemy import func, select
from sqlalchemy.orm import Session

from app.db.models import McChoice, McQuestion, QuizAnswer, Topic
from app.schemas import DifficultyTally, FailuresOut, QuestionFailure, TopicFailures

DIFFICULTIES = ("easy", "medium", "hard")
QUESTION_LIMIT = 500      # more than the whole bank, so the page can filter by topic without missing any


def percent(wrong: int, answered: int) -> int | None:
    return round(100 * wrong / answered) if answered else None


def failures(session: Session, limit: int = QUESTION_LIMIT) -> FailuresOut:
    # An answer is wrong when the choice picked is not the correct one; QuizAnswer carries the picked choice.
    answers = (QuizAnswer.question_id == McChoice.question_id) & (QuizAnswer.choice_id == McChoice.id)
    wrong = func.count(QuizAnswer.quiz_question_id).filter(McChoice.is_correct.is_(False))

    tallies: dict[int, dict[str, DifficultyTally]] = defaultdict(
        lambda: {d: DifficultyTally(answered=0, wrong=0) for d in DIFFICULTIES})
    for topic_id, difficulty, answered, n_wrong in session.execute(
            select(McQuestion.topic_id, McQuestion.difficulty, func.count(QuizAnswer.quiz_question_id), wrong)
            .select_from(QuizAnswer).join(McChoice, answers).join(McQuestion, McQuestion.id == QuizAnswer.question_id)
            .group_by(McQuestion.topic_id, McQuestion.difficulty)):
        tallies[topic_id][difficulty] = DifficultyTally(answered=answered, wrong=n_wrong)

    topics = []
    for topic in session.scalars(select(Topic).order_by(Topic.category, Topic.title)):
        by_difficulty = tallies[topic.id]
        answered = sum(t.answered for t in by_difficulty.values())
        n_wrong = sum(t.wrong for t in by_difficulty.values())
        topics.append(TopicFailures(slug=topic.slug, title=topic.title, category=topic.category, answered=answered,
                                    wrong=n_wrong, failure_percent=percent(n_wrong, answered), by_difficulty=by_difficulty))

    rows = session.execute(
        select(McQuestion, Topic, func.count(QuizAnswer.quiz_question_id), wrong)
        .select_from(QuizAnswer).join(McChoice, answers).join(McQuestion, McQuestion.id == QuizAnswer.question_id)
        .join(Topic, Topic.id == McQuestion.topic_id)
        .group_by(McQuestion.id, Topic.id).having(wrong > 0)
        .order_by(wrong.desc(), (wrong * 1.0 / func.count(QuizAnswer.quiz_question_id)).desc(), McQuestion.id)
        .limit(limit)).all()

    # The wrong choice picked most often for each of those questions, found in one query.
    usual_mistake: dict[int, tuple[str, int]] = {}
    ids = [question.id for question, *_ in rows]
    if ids:
        times = func.count(QuizAnswer.quiz_question_id)
        picks = session.execute(
            select(McChoice.question_id, McChoice.text, times)
            .select_from(QuizAnswer).join(McChoice, answers)
            .where(McChoice.is_correct.is_(False), McChoice.question_id.in_(ids))
            .group_by(McChoice.question_id, McChoice.id)
            .order_by(McChoice.question_id, times.desc(), McChoice.position))
        for question_id, choice_text, n in picks:
            usual_mistake.setdefault(question_id, (choice_text, n))       # the first row per question is its most picked

    questions = [QuestionFailure(
        question_id=q.id, topic_slug=t.slug, topic_title=t.title, difficulty=q.difficulty, front=q.front, source=q.source,
        answered=answered, wrong=n_wrong, failure_percent=percent(n_wrong, answered) or 0,
        most_picked_wrong=usual_mistake.get(q.id, (None, 0))[0], most_picked_wrong_times=usual_mistake.get(q.id, (None, 0))[1])
        for q, t, answered, n_wrong in rows]

    return FailuresOut(answered=sum(t.answered for t in topics), wrong=sum(t.wrong for t in topics),
                       topics=topics, questions=questions)
