import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { keys, type Grade, type NewFlashcard } from "@/lib";
import { decksApi, studyApi } from "./api";

export const useDecks = () => useQuery({ queryKey: keys.decks, queryFn: decksApi.list });

export const useFlashcards = (slug: string) => useQuery({ queryKey: keys.flashcards(slug), queryFn: () => decksApi.flashcards(slug) });

/** Everything that shows counts or lists must refresh after a change to decks or flashcards. */
function useInvalidate() {
  const qc = useQueryClient();
  return () =>
    Promise.all([
      qc.invalidateQueries({ queryKey: keys.decks }),
      qc.invalidateQueries({ queryKey: keys.allFlashcards }),
      qc.invalidateQueries({ queryKey: keys.stats }),
    ]);
}

export function useCreateDeck() {
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: (v: { title: string; description: string }) => decksApi.create(v.title, v.description), onSuccess: invalidate });
}

export function useDeleteDeck() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: decksApi.remove,
    // not the deck's flashcards: they are gone, and fetching them again would fail and hold up leaving the page
    onSuccess: () => Promise.all([qc.invalidateQueries({ queryKey: keys.decks }), qc.invalidateQueries({ queryKey: keys.stats })]),
  });
}

export function useAddFlashcard(slug: string) {
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: (card: NewFlashcard) => decksApi.addFlashcard(slug, card), onSuccess: invalidate });
}

export function useDeleteFlashcard() {
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: decksApi.removeFlashcard, onSuccess: invalidate });
}

/** The flashcards to study. Fetched once per visit: the session keeps its own copy so answering does not reshuffle it. */
export const useStudyQueue = (deck?: string, section?: string) =>
  useQuery({ queryKey: keys.queue(deck, section), queryFn: () => studyApi.queue(deck, section), staleTime: Infinity, gcTime: 0, refetchOnWindowFocus: false });

export function useReviewFlashcard() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (v: { id: number; grade: Grade }) => studyApi.review(v.id, v.grade),
    onSuccess: () =>
      Promise.all([
        qc.invalidateQueries({ queryKey: keys.decks }),
        qc.invalidateQueries({ queryKey: keys.stats }),
        qc.invalidateQueries({ queryKey: keys.allNotes }),
      ]),
  });
}
