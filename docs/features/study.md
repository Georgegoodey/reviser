# Study (flashcards)

Everything about flashcards is in this one section. Multiple choice questions are not studied here; see [Test](test.md). The flashcards from the notes in [Learn](learn.md) are here too.

| Route | Shows |
|---|---|
| `/study` | What is due, the day streak, the decks with their due counts and progress, **Study all due**, New deck. The decks are in two groups: **My decks** and **From Learn** |
| `/study/decks/:slug` | One deck's flashcards: add, delete, study |
| `/study/session`, `/study/session/:slug` | A sitting: everything due, or one deck |

Old `/decks` and `/study/:slug` links redirect. Code: `frontend/src/features/study/`, API `backend/app/api/study.py` and `decks.py`, behaviour in `backend/app/services/study.py`, `decks.py` and `stats.py`.

## Numbers

- **Due now** includes new flashcards in your own decks, because they are due at once. A flashcard from Learn is not due until you have gone through it once, in Learn or by studying its deck.
- **Day streak** counts back from today. If you have not studied yet today, yesterday's streak still counts. A day is a day in `REVISER_TIMEZONE` (default `Europe/London`).
- **Mastered** (the bar on a deck) means an interval of 21 days or more.

## A session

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

## Decks API

| Endpoint | Does |
|---|---|
| `GET /api/decks` | Every deck with total, due and new counts (one grouped query). `topic` is set on a deck from Learn |
| `POST /api/decks` | Create a deck from a title (the slug is made from it; 409 if taken) |
| `DELETE /api/decks/{slug}` | Delete a deck you made, with its flashcards |
| `GET /api/decks/{slug}/flashcards` | Every flashcard in the deck |
| `POST /api/decks/{slug}/flashcards` | Add a flashcard (`front`, `back`, optional `explanation`, `difficulty`, https `source`) |
| `DELETE /api/flashcards/{id}` | Delete one flashcard you made |

Decks and flashcards that come from a content file are `managed`: the app refuses to delete them (409) because they would come back at the next start. Edit the file instead. The decks from Learn are `managed` too; they come from migrations.

## Not done yet

- A cap on new flashcards per session or day
- Showing the interval each button would give
- Undo for a mis-click
