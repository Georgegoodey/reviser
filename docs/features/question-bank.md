# Question bank

Two kinds of material, stored differently because they behave differently.

## Multiple choice: SQL rows

About 260 questions in 10 topics, as plain SQL in `backend/migrations/seed/NN_topic.sql`. Alembic migration `0002_seed_questions` runs the files, in order, in one transaction. Each file inserts one topic and then, per question, one `WITH q AS (INSERT INTO mc_questions ... RETURNING id) INSERT INTO mc_choices ...` statement with four choices and exactly one correct. Text is dollar-quoted (`$$ ... $$`) so apostrophes and backticks need no escaping.

Rules every question follows:

- It teaches a **general Python or Docker principle**, not one project's code or constants.
- It has one **source** URL (official documentation where one exists) that was opened and read to confirm the answer and that the other three choices are wrong.
- Four choices, one correct, the correct position spread evenly over 0 to 3.
- A mix of easy, medium and hard, with an explanation of why.

`backend/tests/test_question_bank.py` checks the loaded bank: at least 200 questions, four choices and one correct each, an https source and an explanation, all three difficulties in every topic, correct answers spread over all positions, and no repeated question.

To add questions later, add a new seed file and a new migration that runs it (do not edit an applied migration's files), then run `alembic upgrade head`.

## Flashcards: content files

JSON in `backend/app/content/<project>/<deck>.json`, one file per deck:

```json
{
  "slug": "fc-example", "title": "Example deck", "description": "...",
  "cards": [
    { "key": "short-id", "front": "Question?", "back": "Answer.", "explanation": "Why.",
      "difficulty": "medium", "source": "https://docs.python.org/3/...", "tags": ["asyncio"] }
  ]
}
```

- `key` is a stable id inside the deck; it is how a re-sync finds the flashcard again. `source` is required and must be https. Unknown fields are rejected.
- `sync_content` runs when the API starts. It adds new flashcards, updates changed wording, removes flashcards and decks whose file entry is gone, and **never touches a flashcard's schedule**, so progress survives edits. Flashcards you add in the app are left alone.

## Checking sources

Authors are asked to open every source; independent checkers then re-open each source and judge the answer. A source that only implies an answer, or is not an official page, should be replaced or the question dropped.
