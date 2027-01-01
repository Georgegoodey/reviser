import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { keys, type FeedbackKind, type Quiz, type QuizRequest, type QuizSummary } from "@/lib";
import { quizApi } from "./api";

export const useTopics = () => useQuery({ queryKey: keys.topics, queryFn: quizApi.topics });
export const useQuizHistory = () => useQuery({ queryKey: keys.quizzes, queryFn: quizApi.list });
export const useQuiz = (id: number) => useQuery({ queryKey: keys.quiz(id), queryFn: () => quizApi.get(id), staleTime: Infinity });

export function useStartQuiz() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (body: QuizRequest) => quizApi.start(body),
    onSuccess: (quiz) => {
      qc.setQueryData(keys.quiz(quiz.id), quiz);
      return qc.invalidateQueries({ queryKey: keys.quizzes, exact: true });
    },
  });
}

export function useAnswer(quizId: number) {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (v: { questionId: number; choiceId: number }) => quizApi.answer(quizId, v.questionId, v.choiceId),
    // the answer carries the revealed detail, so the cached quiz is patched rather than refetched
    onSuccess: (res, v) => {
      qc.setQueryData(keys.quiz(quizId), (old: Quiz | undefined) =>
        old && {
          ...old,
          ...res.quiz,
          questions: old.questions.map((q) => (q.question_id === v.questionId ? { ...q, answer: res.answer } : q)),
        });
      return Promise.all([
        qc.invalidateQueries({ queryKey: keys.quizzes, exact: true }),
        qc.invalidateQueries({ queryKey: keys.stats }),
        // a finished test may be a section's new score, in its notes and in the list of topics
        ...(res.quiz.finished_at ? [qc.invalidateQueries({ queryKey: keys.allNotes }), qc.invalidateQueries({ queryKey: keys.topics })] : []),
      ]);
    },
  });
}

export function useFeedback(questionId: number) {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (v: { kind: FeedbackKind; on: boolean }) => quizApi.flag(questionId, v.kind, v.on),
    // the question may be in several tests that are cached (they never expire), so every copy is patched
    onSuccess: (feedback) =>
      qc.setQueriesData({ queryKey: keys.quizzes }, (old: Quiz | QuizSummary[] | undefined) =>
        old && "questions" in old
          ? { ...old, questions: old.questions.map((q) => (q.question_id === questionId && q.answer ? { ...q, answer: { ...q.answer, feedback } } : q)) }
          : old),
  });
}
