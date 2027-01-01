# Test (multiple choice)

Routes `/` (the home page: start a test), `/test/:id` (take or review one) and `/test/history` (all past tests). Code: `frontend/src/features/quiz/`, API `backend/app/api/quizzes.py`, service `backend/app/services/quizzes.py`. The screen says "test"; the code, API addresses and tables keep the older name `quiz`. Old `/quiz` links redirect.

## Home page

| Part | Shows |
|---|---|
| Start a test | Difficulty, length, and topics under nested headings (Programming, then .NET and C#, then ASP.NET Core). Headings start closed. A heading's box ticks everything under it; nothing ticked means every topic |
| Your weakest topics | Up to three topics with at least 5 answers and something wrong, lowest accuracy first. **Test me** starts a 10 question test on that topic. Hidden until there is one |
| Recent tests | Tests finished, questions answered, accuracy, and the last five tests. Hidden until there is one |
| Flashcard line | How many flashcards are due, with a link to Study. Hidden when none are |

The weakest topics come from `weakest` in `frontend/src/lib/topics.ts`, which [Insights](insights.md) uses too, so both always agree. Accuracy counts every answer ever given.

## Taking a test

1. The server draws random questions from the chosen topics and fixes them, in order, as `quiz_questions` rows.
2. Each question shows four choices. Click one or press 1 to 4. The server records the answer and replies with whether it was right, the explanation and the **source link**. The correct choice is never sent before the question is answered.
3. **Next question** (or <kbd>Enter</kbd>) moves on. When the last question is answered the test is finished (`finished_at`) and the results page lists every question with what you picked, why, and where to check it.
4. Once a question is answered, four icon buttons can flag it: **Too hard**, **Too easy**, **Seems irrelevant** and **Bad wording**. Pointing at one shows its name, and clicking it again removes the flag. They also show on the results page.
5. An unfinished test shows how many questions are left; open it to carry on.

Tests started from the notes in [Learn](learn.md) run on Learn's own route, with the same questions, answers and history. In the test history, a section's test is listed as "Topic: Section" and opens in Learn. A test of a whole topic is listed and opens like any other.

## API

| Endpoint | Does |
|---|---|
| `GET /api/topics` | Topics with their `path` (the headings they sit under, outside in) and question counts per difficulty, ordered by those then title |
| `POST /api/quizzes` | Start a quiz (`topics`: a list of slugs, empty for every topic; `difficulty`; `count`; `section`, only with one topic, for a test started from [Learn](learn.md)); 404 if any slug is unknown, 400 if nothing matches |
| `GET /api/quizzes` | History, newest first; each quiz lists its `topics` (empty means every topic) |
| `GET /api/quizzes/{id}` | One quiz; answers appear only for answered questions |
| `POST /api/quizzes/{id}/answers` | Answer a question; 409 if already answered, 400 if the choice is not that question's |
| `PUT /api/questions/{id}/feedback/{flag}` | Flag a question: `too_hard`, `too_easy`, `irrelevant` or `bad_wording`. Returns the question's flags; 404 for an unknown question, 422 for an unknown flag |
| `DELETE /api/questions/{id}/feedback/{flag}` | Remove a flag, if set. Returns the question's flags |

## Data model

`topics` → `mc_questions` → `mc_choices` hold the bank. `quizzes` → `quiz_questions` → `quiz_answers` hold history, and `quiz_topics` links a quiz to the topics it drew from (one row per topic; no rows means every topic). An answer row exists only once a question is answered, so there are no half-empty rows. Whether an answer was correct is not stored; it is read from the choice. The database enforces:

- a question has **exactly one** correct choice (a partial unique index for "at most one" and a deferred constraint trigger for "at least one");
- an answer's choice belongs to its question (composite foreign key `(question_id, choice_id)`);
- a question or topic used by a quiz cannot be deleted (`RESTRICT`), so history is never orphaned;
- every question has an `https` source (`CHECK`).

Flags are stored in `mc_questions.feedback`, a list on the question's row, so they belong to the question and show again in later tests. The database allows only the four known flags, and never both `too_hard` and `too_easy`. Flags change no score, difficulty or draw. To list the flagged questions and change them, follow [`skills/question-feedback/SKILL.md`](../../skills/question-feedback/SKILL.md).

Answering locks the quiz row, so finishing is exact even if two requests arrive together.
