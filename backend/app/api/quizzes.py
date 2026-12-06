from typing import Annotated

from fastapi import APIRouter, Query

from app.api.deps import NowDep, SessionDep
from app.schemas import AnswerIn, AnswerOut, QuizCreate, QuizOut, QuizSummary, TopicOut
from app.services import quizzes as service

router = APIRouter(prefix="/api", tags=["quizzes"])


@router.get("/topics")
def list_topics(session: SessionDep) -> list[TopicOut]:
    return service.list_topics(session)


@router.post("/quizzes", status_code=201)
def start_quiz(body: QuizCreate, session: SessionDep, now: NowDep) -> QuizOut:
    return service.start_quiz(session, body, now)


@router.get("/quizzes")
def list_quizzes(session: SessionDep, limit: Annotated[int, Query(ge=1, le=200)] = 50) -> list[QuizSummary]:
    """Past quizzes, newest first."""
    return service.list_quizzes(session, limit)


@router.get("/quizzes/{quiz_id}")
def get_quiz(quiz_id: int, session: SessionDep) -> QuizOut:
    return service.get_quiz(session, quiz_id)


@router.post("/quizzes/{quiz_id}/answers")
def answer(quiz_id: int, body: AnswerIn, session: SessionDep, now: NowDep) -> AnswerOut:
    return service.answer_question(session, quiz_id, body, now)
