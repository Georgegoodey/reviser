# Implementation plan: Test-first Reviser

Implements [spec.md](spec.md). Work order is in [tasks.md](tasks.md).

## Starting point

- Depends on the Insights work (`gg-analytics`): the home page reuses its failure figures. Merge that first, then branch `gg-test-topics` from `main`.
- Stack: FastAPI, SQLAlchemy, Alembic, Postgres 17; React, TypeScript, Vite, TanStack Query, Recharts.
- Today: routes `/` (flashcard-led dashboard), `/decks`, `/decks/:slug`, `/study`, `/study/:slug`, `/quiz`, `/quiz/:id`, `/insights`. Topics have one grouping column, `category`.

## Project principles (the gate every task passes)

1. Questions are database rows loaded from SQL seed files, teaching general principles, not one code base.
2. Every question is verifiable from its source, checked by someone other than its author.
3. Applied migrations are never edited. A new seed gets a new file and a new migration.
4. Flashcard tables and multiple choice tables stay separate. Test history is kept.
5. Components are generic and use theme tokens only.
6. Docs are updated in the same change as the behaviour.

## Decisions

| Decision | Choice | Why, and what was rejected |
| --- | --- | --- |
| Rename | Change what people see and the page routes. Keep `quiz` in tables, API paths and code | A full rename means migrations and churn across every layer for no visible gain, and "test" would collide with the test suite's own naming |
| Grouping | `topics.path`, an array of headings from the outside in | Nests to any depth without extra tables. It replaced `field` and `category`, which allowed only two levels |
| Home | `/` is the test page | Avoids two start screens (spec Q2) |
| Flashcards | One section at `/study` | The deck list and the session are one activity |
| Picker | Make `CheckboxTree` take nested nodes of any depth | A second tree component would duplicate the tri-state logic |

## Routes after the change

| Route | Page |
| --- | --- |
| `/` | Test: start panel, weakest topics, recent results, small flashcard line |
| `/test/:id` | A test in progress or its results |
| `/test/history` | All past tests |
| `/study` | Deck list, "Study all due" |
| `/study/decks/:slug` | One deck: its cards |
| `/study/session`, `/study/session/:slug` | The flashcard session |
| `/insights` | One level of headings at a time, with totals for each; opens down to single topics |
| `/quiz`, `/quiz/:id`, `/decks`, `/decks/:slug`, `/study/:slug` | Redirect to the matching page above |

Decks and sessions have their own prefix, so a deck called "session" cannot clash, and old `/study/:slug` links still open the session.

## Data and API

- Migration `0008_topic_field`: add `topics.field` (string, not null, default `Other`), fill it for the 16 existing topics, and move the major topic names to the US4 table (`AI and agents` becomes `Agents and LLMs`).
- Migration `0009_seed_graph_questions`: seed files `17` to `21`. Each sets its own field and category.
- Migration `0010_seed_lean_questions`: seed files `22` to `24`.
- Migration `0011_dotnet_field`: moves the two existing .NET topics to the new field, then seed files `30` to `35`.
- Migration `0012_topic_path`: replaces `field` and `category` with `path`; .NET and C# moves under Programming.
- Migration `0013_seed_number_theory`: seed file `40`.
- Migration `0014_question_retired`: `mc_questions.retired`, so a replaced question leaves new tests but stays in past ones.
- Migration `0015_seed_csharp_questions`: seed files `27` to `29`.
- Migration `0016_seed_logic_questions`: seed files `36` to `39`.
- Migration `0017_artificial_intelligence`: renames the AI heading.
- Migration `0018_seed_machine_learning`: seed files `41` and `42`.
- Migration `0019_seed_deep_learning`: seed files `43` and `44`.
- Migration `0020_split_agents_llms_mcp`: twelve topics in place of four, questions moved with their answers.
- Migration `0021_seed_llm_agent_mcp_questions`: seed files `48` to `59`.
- Migration `0022_seed_reasoning_responsible_ai`: seed files `45` to `47`.
- Migration `0023_seed_computer_science_databases`: seed files `60` to `68`.
- Migration `0024_seed_maths_theory_of_computation`: seed files `69` to `77`.
- Migration `0025_seed_system_design_security_programming`: seed files `78` to `85`.
- Migration `0026_seed_economics_ai_mathematics`: seed files `86` to `96`.
- Migration `0027_seed_machines_languages_queries`: seed files `97` to `103`.
- `GET /api/topics` and `GET /api/stats/failures` give each topic's `path`, ordered by path, then title.
- No new endpoints. The home page reads `/api/topics`, `/api/stats`, `/api/stats/failures` and `/api/quizzes`.

## Frontend

- `features/quiz/` holds the Test pages (folder name kept). The start panel becomes its own component used at `/`.
- `features/dashboard/` is replaced by the home composition: start panel, weakest topics, recent results, flashcard line.
- `features/decks/` moves under `features/study/`.
- The topic picker gets collapsible fields, since 26 topics no longer fit on one screen.
- Weakest topics reuse `weakestFirst` and `MIN_ANSWERS` from Insights, moved to `lib/` so features do not import from each other.

## Question sources

| Subject | Sources to use |
| --- | --- |
| Graphs | Sedgewick and Wayne, Algorithms 4th edition (algs4.cs.princeton.edu), MIT OpenCourseWare 6.006, cp-algorithms.com, Python `graphlib` and NetworkX documentation |
| Lean 4 | Functional Programming in Lean, Theorem Proving in Lean 4, Mathematics in Lean, the Lean language reference, Mathlib documentation |
| Logic and maths | Free textbooks and university material (Open Logic Project, forall x, Logic and Proof, MIT OpenCourseWare, Stanford Encyclopedia of Philosophy). No news or announcements |

Per topic: one agent writes 25 questions from pages it has opened; a second re-fetches every source and marks each question pass, fix or drop; fixes are applied before the migration is written. Lean code in questions should be run through a Lean toolchain if one is installed, and that is recorded either way.

## Checks

- Backend: pytest (grouping present on every topic, bank rules, migrations up and down on `reviser_test`), ruff, `alembic check`.
- Frontend: type-check, production build.
- In the browser, both themes: each acceptance scenario in the spec.

## Risks

| Risk | Handling |
| --- | --- |
| 550 questions is the largest part of the work | Ship US1 to US4 first; each topic can then land on its own |
| Graph sources are textbooks and courses, not official docs | Prefer pages with stable addresses; the checker rejects any claim the page does not state |
| Lean changes quickly | Say "Lean 4" in questions and test stable language features |
