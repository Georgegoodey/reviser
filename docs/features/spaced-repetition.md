# Spaced repetition

Code: `backend/app/services/srs.py` (pure functions, no database), tests in `backend/tests/test_srs.py`. It applies to **flashcards only**; quizzes are not scheduled.

"Scheduling" here means working out when a flashcard should next be shown. Reviewing it just before you would forget it makes the memory last longer than reviewing it often. After each answer the app sets the flashcard's next due time; a good answer pushes it further out.

## The algorithm (SM-2, four buttons)

`review(state, grade, now)` takes the flashcard's state (`ease`, `interval_days`, `repetitions`, `lapses`) and returns the new state and the due time.

| Grade | Quality (0 to 5) |
|---|---|
| Again | 1 |
| Hard | 3 |
| Good | 4 |
| Easy | 5 |

**Again** is a lapse: repetitions go back to 0, the interval to 0, `lapses` goes up by one, and the flashcard is due again in **10 minutes**.

**Any other grade** adds one repetition and sets the interval:

| Repetition | Hard | Good | Easy |
|---|---|---|---|
| 1st | 1 day | 1 day | 3 days |
| 2nd | 3 days | 6 days | 8 days |
| 3rd onwards | previous × 1.2 | previous × ease | previous × ease × 1.3 |

From the third repetition the interval is always at least one day longer than the last, and never more than 365 days.

**Ease** starts at 2.5 and changes with each answer: `ease + 0.1 - (5 - q) × (0.08 + (5 - q) × 0.02)`, never below 1.3 (the database also enforces that floor). Flashcards you find hard therefore return more often.

## Where it is used

`services/study.record_review` locks the flashcard row, calls `srs.review`, writes the new state back and adds a `flashcard_reviews` row. The response includes `next_due_in` ("10 minutes", "6 days", "3 weeks").

## Known simplifications

- A review is scheduled from the moment of answering, not from the original due date.
- There is no "fuzz" (a small random spread so flashcards learned together do not always return together).
