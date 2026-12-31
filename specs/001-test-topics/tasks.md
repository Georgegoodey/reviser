# Tasks: Test-first Reviser

From [spec.md](spec.md) and [plan.md](plan.md). `[P]` can run at the same time as the other `[P]` tasks in its phase. Tick as you go.

## Phase 0: setup

- [x] T001 Open and merge the `gg-analytics` PR
- [ ] T002 Create `gg-test-topics` from the updated `main`, and commit these spec files
- [ ] T003 Confirm the remaining open questions (Q2 to Q4); Q1 is answered: Lean 4

## Phase 1: rename to Test (US2)

- [x] T004 Change visible wording from "quiz" to "test" on all pages, nav, empty states and errors the API returns
- [x] T005 Move routes to `/test`, redirect `/quiz` addresses
- [x] T006 Update docs; check no screen says "quiz"

## Phase 2: test-first home (US1)

- [x] T007 Move topic ranking helpers to `lib/`
- [x] T008 [P] Extract the start-a-test panel into its own component
- [x] T009 [P] Weakest topics block with "Test me on this"
- [x] T010 [P] Recent results block, and `/test/history`
- [x] T011 Compose the new `/`, with the small flashcard line; remove the old dashboard
- [x] T012 Check in the browser with and without history, both themes

## Phase 3: one flashcard section (US3)

- [x] T013 Move deck pages under Study, new routes, redirects for `/decks`
- [x] T014 Nav becomes Test, Study, Insights
- [x] T015 Check every flashcard action still works; update docs

## Phase 4: field and major topic (US4)

- [x] T016 Migration `0008_topic_field`, model and tests (round-trip on `reviser_test`)
- [x] T017 Add `field` to the topics and failures responses
- [x] T018 Make `CheckboxTree` nested and collapsible
- [x] T019 Group the picker; add the Insights field filter
- [x] T020 Update component and feature docs

## Phase 5: graph questions (US5)

- [x] T021 [P] Write seed 19, DAGs (first, as it is required)
- [x] T022 [P] Write seeds 17, 18, 20 and 21
- [x] T023 Independent source check of all five; apply fixes
- [x] T024 Migration `0009_seed_graph_questions`, update bank tests and docs

## Phase 6: Lean questions (US6)

- [x] T025 [P] Write seeds 22 to 24 (Lean) and 36 to 40 (logic and maths)
- [x] T026 Independent source check; run Lean snippets if a toolchain is available
- [x] T027 Migrations `0010_seed_lean_questions`, `0013_seed_number_theory` and `0016_seed_logic_questions`, update bank tests and docs

## Phase 6b: .NET questions (US7)

- [x] T030 Choose topics and groups from published roadmaps
- [x] T031 [P] Write seeds 27 to 35
- [x] T032 Independent source check; run the code snippets
- [x] T033 Migrations `0011_dotnet_field` and `0015_seed_csharp_questions`, update bank tests and docs

## Phase 6c: artificial intelligence (US8) and the question skill (US9)

- [x] T034 Write `skills/add-questions` with its check script
- [x] T035 Choose AI topics from published courses, split Agents and LLMs
- [x] T036 [P] Write seeds 41 to 59 with the skill
- [x] T037 Independent source check, compare all AI questions for repeats
- [x] T038 Migrations `0017` to `0022`, update bank tests and docs

## Phase 6d: algorithms, systems and databases (US10)

- [x] T039 [P] Write seeds 60 to 68 with the skill
- [x] T040 Independent source check
- [x] T041 Migration `0023`, update bank tests and docs

## Phase 6e: mathematics and theory of computation (US10)

- [x] T042 [P] Write seeds 69 to 77 with the skill
- [x] T043 Independent source check, and open every cited PDF page
- [x] T044 Migration `0024`, update bank tests and docs

## Phase 6f: system design, security and programming (US10)

- [x] T045 [P] Write seeds 78 to 85 with the skill
- [x] T046 Independent source check
- [x] T047 Migration `0025`, update bank tests and docs

## Phase 6g: economics, artificial intelligence and mathematics (US10)

- [x] T048 [P] Write seeds 86 to 96 with the skill
- [x] T049 Independent source check
- [x] T050 Migration `0026`, update bank tests and docs

## Phase 6h: machines, languages and queries (US10)

- [x] T051 [P] Write seeds 97 to 103 with the skill
- [x] T052 Independent source check
- [x] T053 Migration `0027`, update bank tests and docs

## Phase 7: finish

- [x] T028 All checks in the plan, then walk every acceptance scenario
- [ ] T029 Write the PR message

**Smallest useful release:** phases 0 to 2. Phases 3 and 4 can follow in either order; phases 5 and 6 need phase 4.
