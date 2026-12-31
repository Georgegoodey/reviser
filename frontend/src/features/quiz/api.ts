import { jsonInit, request } from "@/lib";
import type { AnswerResult, FeedbackKind, Quiz, QuizRequest, QuizSummary, Topic } from "@/lib";

export const quizApi = {
  topics: () => request<Topic[]>("/api/topics"),
  start: (body: QuizRequest) => request<Quiz>("/api/quizzes", jsonInit("POST", body)),
  list: () => request<QuizSummary[]>("/api/quizzes"),
  get: (id: number) => request<Quiz>(`/api/quizzes/${id}`),
  answer: (id: number, questionId: number, choiceId: number) =>
    request<AnswerResult>(`/api/quizzes/${id}/answers`, jsonInit("POST", { question_id: questionId, choice_id: choiceId })),
  /** Set or remove one flag; returns the flags the question now has. */
  flag: (questionId: number, kind: FeedbackKind, on: boolean) =>
    request<FeedbackKind[]>(`/api/questions/${questionId}/feedback/${kind}`, { method: on ? "PUT" : "DELETE" }),
};
