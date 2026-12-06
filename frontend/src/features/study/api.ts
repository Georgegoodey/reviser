import { jsonInit, request } from "@/lib";
import type { Flashcard, Grade, ReviewResult } from "@/lib";

export const studyApi = {
  queue: (deck: string | undefined, limit = 50) =>
    request<Flashcard[]>(`/api/study/queue?limit=${limit}${deck ? `&deck=${encodeURIComponent(deck)}` : ""}`),
  review: (flashcardId: number, grade: Grade) =>
    request<ReviewResult>("/api/study/review", jsonInit("POST", { flashcard_id: flashcardId, grade })),
};
