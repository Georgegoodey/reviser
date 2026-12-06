import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { keys, type Grade } from "@/lib";
import { studyApi } from "./api";

/** The flashcards to study. Fetched once per visit: the session keeps its own copy so answering does not reshuffle it. */
export const useStudyQueue = (deck?: string) =>
  useQuery({ queryKey: keys.queue(deck), queryFn: () => studyApi.queue(deck), staleTime: Infinity, gcTime: 0, refetchOnWindowFocus: false });

export function useReviewFlashcard() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (v: { id: number; grade: Grade }) => studyApi.review(v.id, v.grade),
    onSuccess: () => Promise.all([qc.invalidateQueries({ queryKey: keys.decks }), qc.invalidateQueries({ queryKey: keys.stats })]),
  });
}
