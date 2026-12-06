# Dashboard ("Today")

Route `/`. Code: `frontend/src/features/dashboard/`, API `GET /api/stats`, service `backend/app/services/stats.py`.

## What it shows

| Item | Meaning |
|---|---|
| Due now | Flashcards whose `due_at` is now or earlier |
| New flashcards | Flashcards never reviewed. They are also counted in Due now, because a new flashcard is due immediately |
| Reviewed today | Reviews since midnight in the configured timezone |
| Day streak | Consecutive days with at least one review, counting back from today. If you have not studied yet today, yesterday's streak still counts |
| Quizzes | Finished quizzes, questions answered, and accuracy (blank until a question is answered) |
| Decks table | Per deck: how many flashcards are mastered (interval of 21 days or more), how many are due, and a Study button |

## Notes

- A "day" is a day in `REVISER_TIMEZONE` (default `Europe/London`). The database groups the reviews by that day (`date(timezone(tz, reviewed_at))`), so only the distinct days come back, not every review.
- Quiz accuracy counts every answer ever given, joined to the choice's `is_correct`; nothing is stored twice.
- The numbers refresh after every answer, because the study and quiz screens invalidate the `stats` and `decks` queries (keys live in `frontend/src/lib/queryKeys.ts`).
