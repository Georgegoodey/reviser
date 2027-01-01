import { useQuery } from "@tanstack/react-query";
import { useNavigate } from "react-router-dom";
import { useStartQuiz } from "@/features/quiz/hooks";
import { keys, request, type Notes } from "@/lib";

export const useNotes = (slug: string) =>
  useQuery({ queryKey: keys.notes(slug), queryFn: () => request<Notes>(`/api/topics/${encodeURIComponent(slug)}/notes`) });

const EVERY_QUESTION = 50;      // the most a test can hold; a topic has fewer

/** Starts a test of a whole topic, or of one section of its notes, and opens it inside Learn. */
export function useStartLearnTest(topic: string) {
  const navigate = useNavigate();
  const quiz = useStartQuiz();
  return {
    pending: quiz.isPending,
    error: quiz.error,
    start: (section?: string) =>
      quiz.mutate({ topics: [topic], section, count: EVERY_QUESTION }, { onSuccess: (q) => navigate(`/learn/${topic}/test/${q.id}`) }),
  };
}
