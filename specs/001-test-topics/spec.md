# Feature specification: Test-first Reviser

**Branch:** `gg-test-topics` · **Status:** In progress, on the defaults for the open questions · **Created:** 2026-12-29

This file says what and why. [plan.md](plan.md) says how, and [tasks.md](tasks.md) orders the work.

## Why

Multiple choice testing is the main way the app is used, but the home page is about flashcards. Flashcards are also split over two places (Decks and Study) that are one activity. Topics sit in one flat level of headings, which will not hold up as subjects are added.

## User stories

In priority order. Each one can be built, checked and shipped by itself.

### US1 (P1): the home page is for taking a test

As a learner, I open the app and can start a test straight away, and see where I am weak.

- **Given** the home page, **when** it loads, **then** starting a test is the first and largest thing on it.
- **Given** past answers, **when** I open the home page, **then** I see my weakest topics and can start a test on one in one click.
- **Given** past tests, **then** I see my recent results and overall accuracy, with a way to the full history.
- **Given** flashcards are due, **then** they appear as a small secondary line with a link, below the test content.
- **Given** no answers yet, **then** the page still offers a test and shows no empty charts.

### US2 (P1): "Quiz" is called "Test"

- **Given** any screen, **then** every visible label says "test", never "quiz".
- **Given** an old `/quiz` link, **when** I open it, **then** I land on the matching test page.
- **Given** my existing history, **then** it is all still there.

### US3 (P2): flashcards live in one place

- **Given** the navigation, **then** there is one flashcard item ("Study"), not two.
- **Given** that section, **then** I can see decks, add and remove cards, study one deck and study everything due.
- **Given** an old `/decks` link, **then** I land in Study.

### US4 (P2): topics are grouped under nested headings

- **Given** the topic picker, **then** topics are nested under headings of any depth.
- **Given** a heading's box, **when** I tick it, **then** everything under it is ticked, and a partly ticked box shows a dash.
- **Given** Insights, **then** I see totals for each subject and can open one, level by level, down to a topic.

| Top heading | Headings below it | Topics |
| --- | --- | --- |
| Programming | Python | the 7 existing Python topics |
| Programming | .NET and C#, split into C#, ASP.NET Core, Data and services, Design and testing | two existing topics and nine new, see US7 |
| Programming | Lean | new, see US6 |
| Infrastructure and data | Docker | Compose and images, Docker in tests and CI |
| Infrastructure and data | Databases | Migrations and SQL safety, and four new, see US10 |
| Artificial Intelligence | Machine learning; Deep learning; Reasoning and decisions; Language models; AI agents; MCP; Evaluation, safety and security | see US8, and three new, see US10 |
| Computer science | Graphs | new, see US5 |
| Computer science | Algorithms and data structures; Computer architecture and concurrency; Operating systems and networking; Compilers and verification; Theory of computation; Security | new, see US10 |
| Software engineering | System design | new, see US10 |
| Programming | TypeScript; Rust; Web front end; Functional programming; Git | new, see US10 |
| Mathematics | Formal logic; Number theory and geometry | new, see US6 |
| Mathematics | Linear algebra and calculus; Probability and statistics; Sets, algebra and categories; Combinatorics; Analysis | new, see US10 |
| Economics | Microeconomics | new, see US10 |

### US5 (P3): test myself on graphs

Five new topics under Computer science, Graphs:

1. Fundamentals and representations
2. Traversal: breadth-first and depth-first search
3. **Directed acyclic graphs (DAGs)**: required. Topological order, Kahn's algorithm, cycle detection, longest path, where DAGs appear (builds, Git history, task scheduling)
4. Shortest paths
5. Connectivity and spanning trees

### US6 (P3): test myself on Lean, and on the logic and mathematics behind machine-checked proofs

Three topics under Programming, Lean:

1. Definitions, types and programs
2. Propositions, proofs and tactics, including what the kernel checks and what `sorry` and axioms mean
3. Mathlib and how mathematics is formalised

Four topics under Mathematics, Formal logic:

4. Propositional and predicate logic
5. Proof systems and induction
6. Type theory
7. Completeness, decidability and incompleteness

One topic under Mathematics, Number theory and geometry:

8. Primes, sumsets and sphere packing

Questions teach the mathematics itself. None asks what a paper, person, project or announcement said or did.

### US7 (P3): test myself on the .NET a professional developer needs

.NET and C# sits under Programming with its own headings. Its topics and groups follow what published developer roadmaps agree on:
[roadmap.sh ASP.NET Core](https://roadmap.sh/aspnet-core), [AspNetCore-Developer-Roadmap](https://github.com/MoienTajik/AspNetCore-Developer-Roadmap) (same author, so not independent of the first), [DotNet-Developer-Roadmap](https://github.com/milanm/DotNet-Developer-Roadmap) and [Coursera's C# roadmap](https://www.coursera.org/resources/c-sharp-learning-roadmap).

| Major topic | Topics |
|---|---|
| C# | Language and runtime (exists); object-oriented types, generics and pattern matching; collections and LINQ; async, threading and concurrency |
| ASP.NET Core | Dependency injection, pipeline and practices (exists); web APIs; authentication, authorisation and security |
| Data and services | EF Core and data access; caching, resilience and background work |
| Design and testing | Design and architecture; testing .NET code |

Left out because the roadmaps mark them optional or they are separate skills: client-side UI (Blazor, MAUI), cloud providers, object mapping libraries, CI/CD tools.

### US8 (P3): test myself on artificial intelligence, with language models, agents and MCP kept apart

| Heading | Topics |
|---|---|
| Machine learning | Core ideas; data and evaluation |
| Deep learning | Neural networks and training; transformers and generative models |
| Reasoning and decisions | Search, planning and games; uncertainty and reinforcement learning |
| Language models | Prompting and model behaviour; retrieval-augmented generation; working with model APIs |
| AI agents | Agent design and workflows; designing tools; context, memory and multi-agent systems; coding agents |
| MCP | Protocol and transports; building servers and clients; authorisation and security |
| Evaluation, safety and security | Evaluating and monitoring AI applications; security of LLM applications; fairness, safety and privacy |

The last four headings replace "Agents and LLMs". Its four topics mixed these subjects, so each question moved to the topic it belongs to, together with its answers.

The first three headings follow what these courses share: [Berkeley CS 188](https://inst.eecs.berkeley.edu/~cs188/textbook/), [AI: A Modern Approach](https://aima.cs.berkeley.edu/contents.html), Google's [Machine Learning Crash Course](https://developers.google.com/machine-learning/crash-course) and [Dive into Deep Learning](https://d2l.ai/).

### US9 (P3): add questions later without knowing how these were made

- **Given** `skills/add-questions/SKILL.md`, **when** a person or any coding assistant follows it, **then** they can place, write, check and load a topic without other instructions.

### US10 (P3): test myself on the fields next to what I already study

| Heading | New topics |
|---|---|
| Computer science, Algorithms and data structures | Algorithm complexity; hash tables, trees and heaps; sorting and searching; recursion and dynamic programming |
| Computer science, Operating systems and networking | Processes and memory; TCP, DNS, HTTP and TLS |
| Computer science, Computer architecture and concurrency | Processors, caches and memory; threads, locks and memory models |
| Computer science, Compilers and verification | Compilers and interpreters; formal verification |
| Infrastructure and data, Databases | Indexes and query plans; transactions and isolation; data modelling; SQL queries |
| Computer science, Theory of computation | Automata and formal languages; computability and complexity classes |
| Mathematics, Linear algebra and calculus | Linear algebra; calculus and optimisation |
| Mathematics, Probability and statistics | Probability; statistics; information theory; Bayesian and causal reasoning |
| Mathematics, Combinatorics | Counting and existence |
| Mathematics, Analysis | Real analysis and topology; numerical computing |
| Economics, Microeconomics | Game theory; decision theory; markets and incentives |
| Artificial Intelligence, Language models | Training language models |
| Artificial Intelligence, Deep learning | Interpretability; computer vision |
| Mathematics, Sets, algebra and categories | Sets, functions and relations; groups, rings and fields; category theory |
| Software engineering, System design | Distributed systems; scaling, caching and load balancing; observability |
| Computer science, Security | Cryptography; web security |
| Programming | TypeScript; Rust ownership and borrowing; React and the browser; functional programming; Git |

The topics follow MIT 6.006 and Sedgewick and Wayne's [Algorithms](https://algs4.cs.princeton.edu/), [Operating Systems: Three Easy Pieces](https://pages.cs.wisc.edu/~remzi/OSTEP/), [High Performance Browser Networking](https://hpbn.co/), Berkeley CS 186, Stanford CS 145 and [Use The Index, Luke](https://use-the-index-luke.com/). The mathematics draws on [Interactive Linear Algebra](https://textbooks.math.gatech.edu/ila/), OpenStax Calculus and Introductory Statistics, [Book of Proof](https://richardhammack.github.io/BookOfProof/), Keith Conrad's algebra notes and Leinster's [Basic Category Theory](https://arxiv.org/abs/1612.09375). System design draws on Google's [SRE books](https://sre.google/books/) and Kleppmann's Cambridge notes, security on [Boneh and Shoup](https://toc.cryptobook.us/), OWASP and MDN, and the programming topics on the TypeScript handbook, Cornell CS 3110 and [Pro Git](https://git-scm.com/book). Economics follows open textbooks ([CORE Econ](https://www.core-econ.org/), OpenStax, [Networks, Crowds, and Markets](https://www.cs.cornell.edu/home/kleinber/networks-book/)) and keeps to results that follow from stated assumptions. The newer AI and mathematics topics draw on [Dive into Deep Learning](https://d2l.ai/), Molnar's [Interpretable Machine Learning](https://christophm.github.io/interpretable-ml-book/), [Foundations of Computer Vision](https://visionbook.mit.edu/), MacKay's [information theory book](https://www.inference.org.uk/itprnn/book.html), Hernán and Robins's [What If](https://miguelhernan.org/whatifbook), Lebl's [Basic Analysis](https://www.jirka.org/ra/) and MIT 6.042. The machine and language topics draw on [Dive into Systems](https://diveintosystems.org/), [Crafting Interpreters](https://craftinginterpreters.com/), Stanford CS 143, Cornell CS 6120, [Software Foundations](https://softwarefoundations.cis.upenn.edu/), [The Rust Programming Language](https://doc.rust-lang.org/book/), [react.dev](https://react.dev/learn), MDN and the PostgreSQL manual.

## Functional requirements

- **FR-001** The home page MUST lead with starting a test (topics, difficulty, length).
- **FR-002** The home page MUST list up to three weakest topics, counting only topics with at least 5 answers.
- **FR-003** All user-visible wording MUST say "test". Stored history MUST NOT be lost or rewritten.
- **FR-004** Old `/quiz` and `/decks` addresses MUST still work.
- **FR-005** Flashcard features MUST all remain after the merge (create and delete decks and cards, study one or all).
- **FR-006** Every topic MUST sit under at least two headings. None may show under "Other".
- **FR-007** Every new question MUST have four choices, exactly one correct, an explanation and an https source that a second reviewer has opened and checked.
- **FR-008** Each new topic MUST have 25 questions across easy, medium and hard, with the correct answer spread over all four positions.
- **FR-009** Both themes MUST work on every changed screen.
- **FR-010** Every question MUST be answerable in the head in about 30 seconds, without paper. Hard means a deeper idea, not more working.

## Success criteria

- **SC-001** From opening the app, a test on any one topic starts in three clicks or fewer.
- **SC-002** The word "quiz" appears on no screen.
- **SC-003** The navigation has three items: Test, Study, Insights.
- **SC-004** Eighty-one new topics and about 2,030 new questions, all independently source-checked.
- **SC-005** Past tests, answers and card review history are unchanged.

## Out of scope

Accounts, timed tests, writing your own multiple choice questions in the app, renaming database tables.

## Open questions

Work proceeds on the default unless you say otherwise. Answered: Q1, "Lean" is the Lean 4 programming language.

| # | Question | Default |
| --- | --- | --- |
| Q2 | Is the home page itself the test page, or a separate dashboard above a Test page? | Home is the test page: one start screen, not two |
| Q3 | What is the merged flashcard section called? | "Study" |
| Q4 | Is the field and major topic table in US4 right? | As shown |
