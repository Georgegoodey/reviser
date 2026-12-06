import { jsonInit, request } from "@/lib";
import type { Deck, Flashcard, NewFlashcard } from "@/lib";

export const decksApi = {
  list: () => request<Deck[]>("/api/decks"),
  create: (title: string, description: string) => request<Deck>("/api/decks", jsonInit("POST", { title, description })),
  remove: (slug: string) => request<void>(`/api/decks/${encodeURIComponent(slug)}`, jsonInit("DELETE")),
  flashcards: (slug: string) => request<Flashcard[]>(`/api/decks/${encodeURIComponent(slug)}/flashcards`),
  addFlashcard: (slug: string, card: NewFlashcard) =>
    request<Flashcard>(`/api/decks/${encodeURIComponent(slug)}/flashcards`, jsonInit("POST", card)),
  removeFlashcard: (id: number) => request<void>(`/api/flashcards/${id}`, jsonInit("DELETE")),
};
