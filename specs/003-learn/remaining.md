# Learn: topics without notes

28 topics have notes in the app (157 sections, migrations up to `0035`). The 35 below do not. Every one has its questions already, and appears in the app as a topic without notes.

**How:** follow [write-notes](../../skills/write-notes/SKILL.md) from step 1. It covers sources, text, flashcards, the seed file, the independent check and the migration. `0035_seed_more_mathematics_notes.py` is a migration to copy.

**Order:** Programming first, then Computer science.

**Rules from the owner of the project:** every claim has a source that was opened and supports it. The person or assistant who checks a topic is not the one who wrote it. Notes outside Programming hold no code. Questions can be
answered in the head in about 30 seconds.

## Draft written, not checked

| Topic | Slug | Draft |
|---|---|---|
| Python: testing with pytest | `python-pytest` | [notes_python_pytest.sql](drafts/notes_python_pytest.sql) |

Complete: 6 sections, all 25 questions placed. It passes `check_notes.py --links --code` and loads in a trial. Nobody has checked its facts, or confirmed that its code prints what it says.

To finish it: do step 8 of the skill, move the file to `backend/migrations/seed/` with the next free number, then do step 9.

## Not written

Nothing in the repository for these yet.

### Programming (21)

| Topic | Slug | Note |
|---|---|---|
| Python: data modelling and idioms | `python-data-modelling` | |
| Python: settings, typing and tooling | `python-settings-typing` | The question `model-validator-cross-field` is flagged for bad wording |
| Python: async, threads and background jobs | `python-async-concurrency` | |
| Python: logging, HTTP clients and retries | `python-logging-http` | |
| Python: FastAPI design and error handling | `python-fastapi-api` | |
| Python: Postgres access with psycopg | `python-postgres-psycopg` | Run its examples on a scratch database, never on `reviser` |
| Git: commits, branches and history | `git` | Run its examples in a throwaway repository |
| Functional programming: core ideas | `functional-programming` | |
| C#: language and runtime | `dotnet-csharp` | |
| C#: object-oriented types, generics and pattern matching | `csharp-oop-types` | |
| C#: collections and LINQ | `csharp-collections-linq` | |
| C#: async, threading and concurrency | `csharp-async-concurrency` | The question `sync-context-deadlock` is flagged for bad wording |
| EF Core and data access | `dotnet-ef-core` | |
| ASP.NET Core: dependency injection, pipeline and practices | `dotnet-aspnet-practices` | |
| ASP.NET Core: web APIs | `aspnet-web-apis` | |
| ASP.NET Core: authentication, authorisation and security | `aspnet-security` | |
| Caching, resilience and background work | `dotnet-services` | |
| Design and architecture | `dotnet-design` | |
| Testing .NET code | `dotnet-testing` | |
| TypeScript: types and the language | `typescript` | |
| React and the browser | `react-browser` | The question `timer-with-stale-count` is flagged for bad wording |

### Computer science (13)

| Topic | Slug | Note |
|---|---|---|
| Algorithm complexity | `algorithm-complexity` | |
| Sorting and searching | `sorting-searching` | |
| Recursion and dynamic programming | `recursion-dynamic-programming` | |
| Computer architecture: processors, caches and memory | `computer-architecture` | |
| Operating systems: processes and memory | `operating-systems` | |
| Concurrency: threads, locks and memory models | `concurrency` | The question `double-checked-locking` needs code to answer: reword it |
| Networking: TCP, DNS, HTTP and TLS | `networking` | |
| Cryptography: core ideas | `cryptography` | |
| Web security | `web-security` | Look at `secret-in-browser-code`, `injection-data-becomes-code` and `javascript-address-in-link`: they mention code |
| Automata and formal languages | `automata-formal-languages` | |
| Computability and complexity classes | `computability-complexity` | Some questions rest on P, NP, coNP and PSPACE being unsettled. Still so on 1 January 2027 |
| Compilers and interpreters | `compilers-interpreters` | |
| Formal verification: specifications, models and proofs | `formal-verification` | |

## In the app, worth a second look

- **Primes, sumsets and sphere packing; Numerical computing:** independently checked against their sources. Step 8, point 1 (answering the questions from the notes alone) was not done.
- **Real analysis and topology:** the independent check was cut off after its corrections were made. The corrected text was then read through once more and its source links opened by script. Point 1 was not done by a separate reader.
- **Primes, sumsets and sphere packing** says that a proof of the Riemann hypothesis was published in November 2026, was confirmed by the Lean and Mathlib groups, and was not yet fully understood. The Clay Mathematics
  Institute still listed the problem as active. Recheck the wording later.
