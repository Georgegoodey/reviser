import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { keys, type NewFlashcard } from "@/lib";
import { decksApi } from "./api";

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
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: decksApi.remove, onSuccess: invalidate });
}

export function useAddFlashcard(slug: string) {
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: (card: NewFlashcard) => decksApi.addFlashcard(slug, card), onSuccess: invalidate });
}

export function useDeleteFlashcard() {
  const invalidate = useInvalidate();
  return useMutation({ mutationFn: decksApi.removeFlashcard, onSuccess: invalidate });
}
