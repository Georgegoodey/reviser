# Quiz (multiple choice)

Routes `/quiz` (start a quiz, history) and `/quiz/:id` (take or review one). Code: `frontend/src/features/quiz/`, API `backend/app/api/quizzes.py`, service `backend/app/services/quizzes.py`.

## Flow

1. **Take a quiz** tab: tick any number of topics, listed under their category (Python, Docker, .NET and so on; a category's box ticks all its topics, and none ticked means every topic; *Select all* and *Clear* help), pick a difficulty (or any) and a length, then Start. The server draws that many random questions from the chosen topics and creates the quiz with its questions fixed in order (`quiz_questions` rows).
2. Each question shows four choices. Click one or press 1 to 4. The server records the answer and replies with whether it was right, the explanation and the **source link**. The correct choice is never sent before the question is answered.
3. **Next question** (or <kbd>Enter</kbd>) moves on. When the last question is answered the quiz is finished (`finished_at`) and the results page lists every question with what you picked, why, and where to check it.
4. **History** tab: every quiz, newest first, with its score or how many questions are left. Click one to resume or review it.

## API

| Endpoint | Does |
|---|---|
| `GET /api/topics` | Topics with their `category` and question counts per difficulty, ordered by category then title |
| `POST /api/quizzes` | Start a quiz (`topics`: a list of slugs, empty for every topic; `difficulty`; `count`); 404 if any slug is unknown, 400 if nothing matches |
| `GET /api/quizzes` | History, newest first; each quiz lists its `topics` (empty means every topic) |
| `GET /api/quizzes/{id}` | One quiz; answers appear only for answered questions |
| `POST /api/quizzes/{id}/answers` | Answer a question; 409 if already answered, 400 if the choice is not that question's |

## Data model

`topics` → `mc_questions` → `mc_choices` hold the bank. `quizzes` → `quiz_questions` → `quiz_answers` hold history, and `quiz_topics` links a quiz to the topics it drew from (one row per topic; no rows means every topic). An answer row exists only once a question is answered, so there are no half-empty rows. Whether an answer was correct is not stored; it is read from the choice. The database enforces:

- a question has **exactly one** correct choice (a partial unique index for "at most one" and a deferred constraint trigger for "at least one");
- an answer's choice belongs to its question (composite foreign key `(question_id, choice_id)`);
- a question or topic used by a quiz cannot be deleted (`RESTRICT`), so history is never orphaned;
- every question has an `https` source (`CHECK`).

Answering locks the quiz row, so finishing is exact even if two requests arrive together.
