# Feature specification: Question feedback

**Branch:** `gg-feedback` · **Status:** Built · **Created:** 2026-12-31

This file says what and why. [plan.md](plan.md) says how, and [tasks.md](tasks.md) orders the work.

## Why

The bank has 2,433 questions. The best moment to notice a poor one is right after answering it, and today there is nowhere to say so.

## The four buttons

| Label | Means |
| --- | --- |
| Too hard | Too difficult for a quick test question |
| Too easy | Too obvious to be worth asking |
| Seems irrelevant | Does not belong to its topic, or is not useful to know |
| Bad wording | Unclear, ambiguous or badly written |

## User stories

In priority order. Each one can be built, checked and shipped by itself.

### US1 (P1): flag a question after answering it

As a learner, once I have seen the answer, I can flag what is wrong with the question in one click.

- **Given** a question I have not answered, **then** no feedback buttons show.
- **Given** the answer is shown, **then** four icon buttons show below the explanation and source link, in the order of the table above.
- **Given** a button, **when** I click it, **then** it looks selected and the flag is saved. **When** I click it again, **then** the flag is removed.
- **Given** "Too hard" is selected, **when** I click "Too easy", **then** it replaces "Too hard". The other two can be combined with anything.
- **Given** I ignore the buttons, **then** the test works exactly as it does now. Feedback is never required.
- **Given** I click a button with the mouse and then press Enter, **then** the next question opens, and the flag stays as I set it.
- **Given** saving fails, **then** the button goes back to its saved state and an error shows.
- **Given** the results page of a test, **then** every answered question has the same four buttons, showing what I selected.
- **Given** a question I flagged in an earlier test, **when** I answer it again, **then** its flags are still selected and I can change them.

### US2 (P1): know what each icon means

- **Given** a mouse, **when** I point at an icon, **then** the browser's own tooltip shows its label.
- **Given** the row of icons, **then** no space is kept free for tooltips.
- **Given** a keyboard, **then** I can Tab to each icon, and Enter or Space selects it.
- **Given** a screen reader, **then** each button is read out with its label and whether it is selected.
- **Given** a selected button, **then** it is filled in, not only outlined.

### US3 (P1): work through the feedback

As the owner of the bank, I can ask to see the flagged questions and have them changed.

- **Given** flagged questions, **when** I ask for the feedback, **then** I see each one with its flags, topic, wording, choices, explanation and source.
- **Given** the list, **then** nothing is changed until I have agreed the new wording.
- **Given** a flagged question is changed, **then** the flags that were dealt with are removed and it leaves the list.
- **Given** a question is retired, **then** it leaves the list, and old tests still show it.

## Functional requirements

- **FR-001** Feedback MUST belong to the question, not to one test. A question has each flag at most once.
- **FR-002** "Too hard" and "Too easy" MUST NOT both be set on one question. The database enforces this.
- **FR-003** Feedback MUST NOT change scores, accuracy, a question's difficulty or which questions a test draws.
- **FR-004** Existing tests, answers and questions MUST be unchanged by the migration.
- **FR-005** Buttons MUST be 44 by 44 pixels with a 24 pixel icon in the full text colour and a visible outline, and MUST work in both themes.
- **FR-006** A migration that fixes a flagged question MUST remove the flags it deals with. The `question-feedback` skill says so.

## Out of scope

- Free-text comments, and the date a flag was set
- A list of flagged questions in the app
- A custom tooltip. The browser's own does not show on touch or keyboard focus
- Automatic changes to difficulty, or hiding flagged questions from tests
- Feedback on flashcards

## Decisions made

| | Question | Answer |
| --- | --- | --- |
| Q1 | Which icons? | Double arrow down for too hard, double arrow up for too easy, crossed circle for seems irrelevant, pencil for bad wording |
| Q2 | How are flagged questions seen? | On request, through the `question-feedback` skill |
| Q3 | Where are flags stored? | On the question's row. Measured against a separate table: loading was faster, writing the same |

## Success criteria

- **SC-001** Flagging a question takes one click and does not move the page or the test on.
- **SC-002** Pointing at any of the four icons shows what it means.
- **SC-003** A flag is still there after a reload and when the question comes up in another test.
