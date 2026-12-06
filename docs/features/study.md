# Study (flashcards)

Routes `/study` (everything due) and `/study/:slug` (one deck). Code: `frontend/src/features/study/`, API in `backend/app/api/study.py`, behaviour in `backend/app/services/study.py`. Multiple choice questions are not studied here; see [Quiz](quiz.md).

## Flow

1. The page fetches up to 50 due flashcards, most overdue first (`GET /api/study/queue?deck=<slug>&limit=50`). It fetches once per visit; the session then works from its own copy so answering does not reshuffle it.
2. You see the question. Reveal the answer (button, <kbd>Space</kbd> or <kbd>Enter</kbd>). The answer, explanation and a link to the source appear.
3. Grade how well you knew it: **Again**, **Hard**, **Good** or **Easy** (keys 1 to 4).
4. The grade is sent (`POST /api/study/review`), the server works out the next due time, and the next flashcard appears. Grading is guarded so a double key press cannot grade twice.
5. A flashcard graded **Again** goes to the back of this session's list so it comes round again. Any other grade finishes it for this session.
6. When the list is empty you get a summary.

## Keyboard

| Key | Before revealing | After revealing |
|---|---|---|
| <kbd>Space</kbd> or <kbd>Enter</kbd> | Reveal | |
| <kbd>1</kbd> to <kbd>4</kbd> | | Again, Hard, Good, Easy |

Shortcuts are ignored while typing in a field, when a modal is open, when Ctrl, Alt or Cmd is held, and for Space or Enter when a button or link has focus (`useHotkeys`).

## Why the order within a session is the client's job

The server only knows each flashcard's due time. "Show an Again flashcard again soon, in this sitting" is about one session, so the client handles it; the server still schedules it ten minutes ahead.

The server locks the flashcard row while it records a review (`SELECT ... FOR UPDATE`), so two requests for the same flashcard cannot overwrite each other.

## Not done yet

- A cap on new flashcards per session or day
- Showing the interval each button would give
- Undo for a mis-click
