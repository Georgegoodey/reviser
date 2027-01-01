# Tasks: Learn

From [spec.md](spec.md) and [plan.md](plan.md). `[P]` can run at the same time as the other `[P]` tasks in its phase. Tick as you go.

## Phase 0: agree

- [x] T001 Agree the pilot topics, where flashcards go, and that coding is not assumed
- [x] T002 Show a mockup of one section with a formula, a table, its cards and its test, and of Study with topic decks; agree it

## Phase 1: store and serve (US1, US2, US3, US4)

- [x] T003 Models and migration `0029_learn`, rehearsed on a copy
- [x] T004 `GET /api/topics/{slug}/notes`, and `sections` in `GET /api/topics`
- [x] T005 Section tests: `section` in `POST /api/quizzes`, and in history
- [x] T006 Topic decks and section cards: queue, deck list, card replies, and the file sync skipping topic decks
- [x] T007 Backend tests

## Phase 2: the skill and the pilot (US5, US7, US8)

- [x] T008 `write-notes` skill and `check_notes.py`
- [x] T009 Programming basics: the new topic and its 25 questions, with `add-questions`
- [x] T010 [P] Linear algebra: sources, outline, notes, cards
- [x] T011 [P] Hash tables, trees and heaps: sources, outline, notes, cards
- [x] T012 [P] Programming basics: sources, outline, notes, cards
- [x] T013 Independent check of all three; fix and check again
- [x] T014 Load the pilot with a new migration; add the content tests

## Phase 3: pages (US1, US2, US3, US4, US6)

- [x] T015 `Markdown` component with formulas, tables and code
- [x] T016 "Learn" in the menu, Learn page and notes page
- [x] T017 Section cards, section tests, progress, and the links back
- [x] T018 Topic decks in Study, with a link from each card to its section
- [x] T019 Tests started from Learn run inside Learn
- [x] T020 Check in the browser on a copy

## Phase 4: finish the first release

- [x] T021 Correct the skill from what the pilot showed
- [x] T022 Add the section step to `add-questions` and `question-feedback`
- [x] T023 `docs/features/learn.md`, updates to `study.md`, the component docs, architecture, question bank and README
- [x] T024 All checks in the plan

The first release ends here. Read the pilot in the app and decide on the format before continuing.

## Phase 5: the other topics

What is left, topic by topic: [remaining.md](remaining.md).

One round at a time, each loaded before the next starts: sources, outline, notes, cards, questions that need code, independent check, load.

- [x] T025 Round 2: Mathematics (8): sets, propositional and predicate logic, proof and induction, combinatorics, probability, statistics, calculus, groups
- [x] T026 Round 3: the rest of Formal logic (2), Rust (1)
- [x] T026a Lean (3)
- [x] T027 Round 4: Graphs (5)
- [x] T028 Round 5: the rest of Mathematics (6)
- [ ] T030 Rounds 8 to 10: the rest of Programming (22)
- [ ] T029 Rounds 6 and 7: the rest of Computer science (13)
