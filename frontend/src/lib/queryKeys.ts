/** Every React Query key in one place, so invalidation cannot drift from the queries it is meant to refresh. */
export const keys = {
  decks: ["decks"] as const,
  flashcards: (slug: string) => ["flashcards", slug] as const,
  allFlashcards: ["flashcards"] as const,
  queue: (deck?: string, section?: string) => ["queue", deck ?? "all", section ?? "all"] as const,
  stats: ["stats"] as const,
  failures: ["stats", "failures"] as const,      // under `stats`, so an answered question refreshes it too
  topics: ["topics"] as const,
  notes: (slug: string) => ["notes", slug] as const,
  allNotes: ["notes"] as const,
  quizzes: ["quizzes"] as const,
  quiz: (id: number) => ["quizzes", id] as const,
};
