# Learn (notes)

Notes that teach a topic in short sections. Each section has a text with sources, its own flashcards, and a test of its own questions.

| Route | Shows |
|---|---|
| `/learn` | The topics that have notes, by subject, with how many sections have been tested |
| `/learn?in=Mathematics` | The same, for one heading. The breadcrumbs of a topic lead here |
| `/learn/:slug` | One topic's notes, one section at a time. The part after `#` names the section, so a link can point at it |
| `/learn/:slug/test/:id` | A test started from the notes, and its results |

Code: `frontend/src/features/learn/`, API `backend/app/api/notes.py`, service `backend/app/services/notes.py`.

## Topics with notes

| Topic | Sections | Main sources |
|---|---|---|
| Linear algebra | 5 | Interactive Linear Algebra (Georgia Tech) |
| Calculus and optimisation | 6 | OpenStax Calculus; Boyd and Vandenberghe, Convex Optimization |
| Real analysis and topology | 6 | Basic Analysis (Lebl); Notes on Introductory Point-Set Topology (Hatcher) |
| Numerical computing | 6 | Fundamentals of Numerical Computation; What Every Computer Scientist Should Know About Floating-Point Arithmetic (Goldberg) |
| Probability | 6 | Probability for Computer Scientists (Stanford); Random (Siegrist) |
| Statistics | 6 | OpenStax Introductory Statistics; Introduction to Modern Statistics |
| Bayesian and causal reasoning | 6 | Causal Inference: What If (Hernán and Robins); Bayes Rules! |
| Information theory | 6 | Information Theory, Inference, and Learning Algorithms (MacKay) |
| Combinatorics | 6 | Combinatorics and Graph Theory (Guichard) |
| Sets, functions and relations | 5 | Book of Proof (Hammack) |
| Groups, rings and fields | 6 | Abstract Algebra: Theory and Applications (Judson) |
| Category theory: the basics | 5 | Basic Category Theory (Leinster); Category Theory in Context (Riehl) |
| Primes, sumsets and sphere packing | 6 | Mathematics for Computer Science (MIT); Graph Theory and Additive Combinatorics (Zhao) |
| Propositional and predicate logic | 5 | forall x: Calgary |
| Proof systems and induction | 5 | Logic and Proof; Mathematics for Computer Science (MIT) |
| Completeness, decidability and incompleteness | 6 | Open Logic Project |
| Type theory | 5 | Homotopy Type Theory; Theorem Proving in Lean 4 |
| Graph fundamentals | 6 | Combinatorics and Graph Theory (Guichard); Algorithms (Erickson) |
| Breadth-first and depth-first search | 5 | Algorithms (Erickson) |
| Directed acyclic graphs | 5 | Mathematics for Computer Science (MIT); Algorithms (Erickson) |
| Shortest paths | 6 | Introduction to Algorithms (MIT 6.006); Algorithms (Erickson) |
| Connectivity and spanning trees | 5 | Algorithms, 4th edition (Sedgewick and Wayne) |
| Lean: definitions, types and programs | 6 | Functional Programming in Lean; Theorem Proving in Lean 4 |
| Lean: proofs and tactics | 6 | Theorem Proving in Lean 4; the Lean Language Reference |
| Lean: Mathlib and formalising | 6 | Mathematics in Lean |
| Rust ownership and borrowing | 6 | The Rust Programming Language |
| Hash tables, trees and heaps | 5 | Algorithms, 4th edition (Princeton); Open Data Structures |
| Programming basics | 5 | Think Python, 3rd edition; the Python tutorial |

The rest of Mathematics, Computer science and Programming follow in rounds: see `specs/003-learn/tasks.md`.

Notes in Mathematics and Computer science hold no code: a method is written as steps in plain English. Programming notes explain code from nothing.

A menu down the left edge lists the sections, with the latest score of each. A button hides or shows it, and the browser remembers the choice.

## A section

1. **Text.** A number such as [1] links to the page that supports the sentence. The sources are listed below the text.
2. **Flashcards.** **Go through them** opens the section's cards in the page: the new ones and those that are due.
3. **Test this section.** Asks every question of the section. The results link back to the notes. The section shows the result of its latest finished test.

**Test all of** a topic asks up to 50 of its questions. Tests started here are kept in the test history with all others and count in Insights. The [Test](test.md) page is separate and still draws on the whole bank.

## Flashcards

The cards live in one deck for each topic, which [Study](study.md) shows under **From Learn**. They are the same cards with the same schedule in both places. A card is not due, and is not counted as due, until it has been gone through once, so new
notes never add to what is due today.

## Data model

| Table or column | Holds |
|---|---|
| `note_sections` | A topic's sections: `key` (used in links), `position`, `title`, `body` (Markdown) |
| `note_sources` | A section's numbered sources |
| `mc_questions.section_id` | The section that teaches the question. It must belong to the question's own topic |
| `quizzes.section_id` | The section a test was about, or null |
| `decks.topic_id` | Marks a topic's deck, whose slug is `learn-` and the topic's slug, so that it cannot clash with a deck made in the app. The content file sync leaves these decks alone |
| `flashcards.section_id` | The card's section. Such a card has a `due_at` only once it has been reviewed |

The database enforces all of this. `backend/tests/test_note_content.py` checks that every live question of a topic with notes has a section, that each section has at least 4 questions and 3 to 5 cards, and that source numbers match.

## API

| Endpoint | Does |
|---|---|
| `GET /api/topics/{slug}/notes` | The sections in order, with sources, question counts, latest results and card counts. 404 if there are none |
| `GET /api/topics` | Includes `sections` and `sections_tested` for each topic |
| `POST /api/quizzes` | `section` (a key) limits the test to one section; it needs exactly one topic |
| `GET /api/study/queue?deck=learn-<topic>&section=<key>` | A section's cards that are new or due |

## Writing notes

Follow [`skills/write-notes/SKILL.md`](../../skills/write-notes/SKILL.md). Notes are SQL files in `backend/migrations/seed/`, loaded by a migration.
