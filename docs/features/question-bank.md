# Question bank

Two kinds of material, stored differently because they behave differently. The notes in [Learn](learn.md) and their flashcards are SQL rows too.

## Multiple choice: SQL rows

About 2,460 questions in 98 topics, as plain SQL in `backend/migrations/seed/NN_topic.sql`. Alembic data migrations run the files, each in one transaction:

| Migration | Files | Topics |
| --- | --- | --- |
| `0002_seed_questions` | 01 to 10 | Docker Compose, Docker testing and CI, Python (settings and typing, async, psycopg, FastAPI, pytest, data modelling, logging and HTTP), Alembic and SQL safety |
| `0003_seed_dotnet_agentic_ai_questions` | 11, 12, 13, 15 | .NET C# and runtime, ASP.NET Core and EF Core practices, agentic development, AI and LLM application practices |
| `0004_seed_mcp_questions` | 14 | Model Context Protocol, written against spec revision 2026-07-28 |
| `0007_seed_agentic_tooling_questions` | 16 | Agentic tooling: designing tools, building and testing MCP servers, Agent SDK and Claude Code extension points, tool evals, OpenTelemetry tracing, safe tool implementation |
| `0009_seed_graph_questions` | 17 to 21 | Graphs: fundamentals, traversal, directed acyclic graphs, shortest paths, connectivity |
| `0010_seed_lean_questions` | 22 to 24 | Lean 4: language, proofs and tactics, Mathlib |
| `0011_dotnet_field` | 30 to 35 | ASP.NET Core web APIs and security, EF Core, caching and background work, design, testing. Also moves the two older .NET topics into the .NET and C# field |
| `0012_topic_path` | none | Replaces `field` and `category` with `path`, so headings nest to any depth, and puts .NET and C# under Programming |
| `0013_seed_number_theory` | 40 | Number theory and geometry: primes, sumsets and sphere packing |
| `0014_question_retired` | none | Adds `retired`: a retired question is left out of new tests but stays in the tests that used it |
| `0015_seed_csharp_questions` | 27 to 29 | C#: types and generics, collections and LINQ, async and concurrency |
| `0016_seed_logic_questions` | 36 to 39 | Formal logic: propositional and predicate logic, proof systems and induction, type theory, completeness and decidability |
| `0017_artificial_intelligence` | none | Renames the AI heading to Artificial Intelligence |
| `0018_seed_machine_learning` | 41, 42 | Machine learning: core ideas, data and evaluation |
| `0019_seed_deep_learning` | 43, 44 | Deep learning: neural networks and training, transformers and generative models |
| `0020_split_agents_llms_mcp` | none | Splits Agents and LLMs into Language models, AI agents, MCP, and Evaluation, safety and security. Questions move with their answers; three repeats are retired |
| `0021_seed_llm_agent_mcp_questions` | 48 to 59 | More questions for the twelve topics made by 0020: language models, AI agents, MCP, evaluation and security |
| `0022_seed_reasoning_responsible_ai` | 45 to 47 | Search, planning and games; uncertainty and reinforcement learning; fairness, safety and privacy |
| `0023_seed_computer_science_databases` | 60 to 68 | Algorithms and data structures: complexity, hash tables, trees and heaps, sorting and searching, recursion and dynamic programming. Operating systems and networking. Databases: indexes and query plans, transactions and isolation, data modelling |
| `0024_seed_maths_theory_of_computation` | 69 to 77 | Linear algebra, calculus and optimisation, probability, statistics, sets and relations, groups, rings and fields, category theory. Automata and formal languages, computability and complexity classes |
| `0025_seed_system_design_security_programming` | 78 to 85 | System design: distributed systems, scaling and caching, observability. Security: cryptography, web security. TypeScript, functional programming, Git |
| `0026_seed_economics_ai_mathematics` | 86 to 96 | Economics: game theory, decision theory, markets and incentives. Training language models, interpretability, computer vision. Information theory, Bayesian and causal reasoning, combinatorics, real analysis and topology, numerical computing |
| `0027_seed_machines_languages_queries` | 97 to 103 | Computer architecture, concurrency, compilers and interpreters, formal verification. Rust ownership, React and the browser. SQL queries |
| `0030_seed_first_notes` | 104 | Programming basics. Files 105 to 107 are the first notes: see [Learn](learn.md) |

Each file inserts one topic and then, per question, one `WITH q AS (INSERT INTO mc_questions ... RETURNING id) INSERT INTO mc_choices ...` statement with four choices and exactly one correct. Text is dollar-quoted (`$$ ... $$`) so apostrophes and backticks need no escaping.

Rules every question follows:

- It teaches a **general principle or practice** of its subject (Python, Docker, .NET, agents, graphs, Lean and so on), not one project's code or constants.
- Fast-moving subjects test durable principles the source states explicitly, not model names, prices or limits. Where an answer depends on a version, the question names it (for MCP, "spec version 2026-07-28"), and the source URL points at that dated version.
- It has one **source** URL (official documentation where one exists) that was opened and read to confirm the answer and that the other three choices are wrong.
- Four choices, one correct, the correct position spread evenly over 0 to 3.
- A mix of easy, medium and hard, with an explanation of why.

`backend/tests/test_question_bank.py` checks the loaded bank: at least 2,455 questions in 98 topics, four choices and one correct each, an https source and an explanation, all three difficulties in every topic, correct answers spread over all positions, named headings above every topic, and no repeated question.

To add, replace or retire questions, follow [`skills/add-questions/SKILL.md`](../../skills/add-questions/SKILL.md). It is plain Markdown with one format check script, so a person or any coding assistant can use it. In short: a new seed file, an independent check, and a new migration. Seed files and migrations that others may have applied are never edited. A topic names its `path`, the headings it sits under from the outside in, and a heading always sits in the same place; a test checks this.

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

The .NET, agentic, MCP and AI files were each checked this way by a second agent that fetched every page itself. Their verdicts: 25 of 25 passed for .NET C#; 23 of 25 for ASP.NET (two sources replaced), 23 of 25 for agentic development and 22 of 25 for AI/LLM (the failures were wording or source fixes, applied); 24 of 25 for MCP (one distractor rewritten). The graph, Lean, formal logic and later .NET files were checked the same way, by an agent that answered each question before seeing the marked answer. On top of that, graph traces, truth tables and numeric answers were recomputed by script, the Lean snippets behind the answers were compiled (Lean 4.38 with Mathlib, December 2026), and C# claims were run on .NET 10 where the packages were at hand.

The .NET topics and their grouping follow what published developer roadmaps agree on, and the machine learning, deep learning and reasoning topics follow university AI courses and textbooks. The lists are in `specs/001-test-topics/spec.md` (US7, US8 and US10).

Every question can be answered in the head in about 30 seconds. None needs paper: no tracing an algorithm over a list of edges, no sums with several steps. A hard question asks about a deeper idea or a common misconception, not for more working. Logic and maths questions teach the mathematics itself: none asks what a paper, person or project said or did.

Questions that describe current product or spec behaviour will go stale: the MCP topic is the most exposed, and the `new-in-2026-07-28` tag marks its questions about what changed in that revision.
