# Question bank

Two kinds of material, stored differently because they behave differently.

## Multiple choice: SQL rows

About 410 questions in 16 topics, as plain SQL in `backend/migrations/seed/NN_topic.sql`. Alembic data migrations run the files, each in one transaction:

| Migration | Files | Topics |
| --- | --- | --- |
| `0002_seed_questions` | 01 to 10 | Docker Compose, Docker testing and CI, Python (settings and typing, async, psycopg, FastAPI, pytest, data modelling, logging and HTTP), Alembic and SQL safety |
| `0003_seed_dotnet_agentic_ai_questions` | 11, 12, 13, 15 | .NET C# and runtime, ASP.NET Core and EF Core practices, agentic development, AI and LLM application practices |
| `0004_seed_mcp_questions` | 14 | Model Context Protocol, written against spec revision 2026-07-28 |
| `0007_seed_agentic_tooling_questions` | 16 | Agentic tooling: designing tools, building and testing MCP servers, Agent SDK and Claude Code extension points, tool evals, OpenTelemetry tracing, safe tool implementation |

Each file inserts one topic and then, per question, one `WITH q AS (INSERT INTO mc_questions ... RETURNING id) INSERT INTO mc_choices ...` statement with four choices and exactly one correct. Text is dollar-quoted (`$$ ... $$`) so apostrophes and backticks need no escaping.

Rules every question follows:

- It teaches a **general principle or practice** of its subject (Python, Docker, .NET, agents, MCP, LLM applications), not one project's code or constants.
- Fast-moving subjects test durable principles the source states explicitly, not model names, prices or limits. Where an answer depends on a version, the question names it (for MCP, "spec version 2026-07-28"), and the source URL points at that dated version.
- It has one **source** URL (official documentation where one exists) that was opened and read to confirm the answer and that the other three choices are wrong.
- Four choices, one correct, the correct position spread evenly over 0 to 3.
- A mix of easy, medium and hard, with an explanation of why.

`backend/tests/test_question_bank.py` checks the loaded bank: at least 200 questions, four choices and one correct each, an https source and an explanation, all three difficulties in every topic, correct answers spread over all positions, and no repeated question.

To add questions later, add a new seed file and a new migration that runs it (do not edit an applied migration's files), then run `alembic upgrade head`. A new topic's `INSERT INTO topics` names its `category` (the heading the quiz page lists it under, for example `Python` or `AI and agents`); topics left without one show under "Other", and a test fails until each has a real category. Migration `0006_topic_category` set the category of the first fifteen; `16_agentic_tooling.sql` names its own (`AI and agents`).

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

The .NET, agentic, MCP and AI files were each checked this way by a second agent that fetched every page itself. Their verdicts: 25 of 25 passed for .NET C#; 23 of 25 for ASP.NET (two sources replaced), 23 of 25 for agentic development and 22 of 25 for AI/LLM (the failures were wording or source fixes, applied); 24 of 25 for MCP (one distractor rewritten). Questions that describe current product or spec behaviour will go stale: the MCP topic is the most exposed, and the `new-in-2026-07-28` tag marks its questions about what changed in that revision.
