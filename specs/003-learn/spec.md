# Feature specification: Learn

**Branch:** `gg-learn` · **Status:** Planned · **Created:** 2026-12-31

This file says what and why. [plan.md](plan.md) says how, and [tasks.md](tasks.md) orders the work.

## Why

The app tests what you know but does not teach it. A wrong answer gives two sentences and a link. Learn adds notes to read first, then flashcards to remember them and a test after each section.

Reading followed by quizzing is a recommended way to study: see [Organizing Instruction and Study to Improve Student Learning](https://ies.ed.gov/ncee/wwc/PracticeGuide/1), a practice guide from the US Institute of Education Sciences.

## What it is

- **Notes** cover one existing topic, such as "Linear algebra". They are 4 to 6 **sections**, read in order.
- Each section has three steps:
  1. **Read** one idea in about five minutes, in plain words, with a worked example and numbered sources.
  2. **Flashcards**: 3 to 5 cards on what to remember from it.
  3. **Test**: the section's own questions, from the existing question bank.
- At the end there is a test on the whole topic.
- **Test stays as it is**: any mix of topics from the whole bank, any difficulty and length. Tests started from Learn are part of Learn.
- **Test is the home page**: the app opens on it, and the Reviser button goes to it.
- **Flashcards are in both places.** A section's cards are woven into Learn, and Study stays as the separate place for all flashcards.
- **Knowing how to code is not needed.** Maths and computer science are taught without code. Programming topics explain the code they use.

## User stories

In priority order. Each one can be built, checked and shipped by itself.

### US1 (P1): read notes on a topic

- **Given** the Learn page, **then** topics with notes are listed under the same headings as in Test. Topics without notes are not listed.
- **Given** a topic, **then** I see its sections in order, with a list of contents that jumps to each one.
- **Given** a section, **then** formulas, tables and code are readable in both themes and on a phone, and a wide formula or code block scrolls by itself without moving the page.
- **Given** a numbered source in the text, **when** I click it, **then** the page it came from opens in a new tab. Each section also lists its sources by title.

### US2 (P1): test myself on what I just read

- **Given** the end of a section, **when** I click "Test this section", **then** a test starts with that section's questions only.
- **Given** the end of the notes, **then** I can start a test on the whole topic.
- **Given** the results of a section test, **then** there is a link back to the section I came from.
- **Given** a section I have tested, **then** the contents show my latest score, in the app's score colours. An untested section shows none.
- **Given** a section test, **then** it counts in history and Insights like any other test, and history names the section.

### US3 (P1): remember it with flashcards, inside the section

- **Given** the end of a section's text, **when** I click "Go through them", **then** that section's cards open there in the page, graded as in Study.
- **Given** a section where every card is scheduled for later, **then** it says when the next one is due.
- **Given** maths on a card, **then** formulas show as they do in the notes.

### US4 (P1): study the same flashcards separately

- **Given** the navigation, **then** it reads Test, Learn, Study, Insights. Study keeps its pages and addresses.
- **Given** a topic with notes, **then** its cards are also a deck in Study, named after the topic. My own decks are listed apart from these.
- **Given** a topic's deck in Study, **then** I can go through its cards without opening the notes, including ones I have not started.
- **Given** a card I graded in Learn, **then** Study shows the same card with the same next date, and the reverse. There is one card, not two copies.
- **Given** a card I have never gone through, in Learn or in Study, **then** it counts as new, not as due, and "Study all due" leaves it out.
- **Given** a card from a section, **when** I see its answer in Study, **then** there is a link to that section.
- **Given** my existing decks, cards and review dates, **then** they are unchanged.

### US5 (P1): learn without knowing how to code

- **Given** notes or cards in Mathematics or Computer science, **then** they contain no code. A method is written as numbered steps in plain English.
- **Given** a Programming topic, **then** every piece of code is explained where it first appears, and the topic says which topic to read first.
- **Given** I have never programmed, **then** "Programming basics" starts from nothing: values, variables, decisions, loops and functions.
- **Given** a Mathematics or Computer science question that can only be answered by reading code, **then** it is reworded or replaced when its topic gets notes.

### US6: Test and Learn stay apart

- **Given** the Test page, a test started there, or its results, **then** they look and work exactly as before.
- **Given** a test started from Learn, **then** its questions and results are pages inside Learn, with Learn highlighted in the menu.
- **Given** a wrong answer in a section test, **then** its results link to the section that explains it.

### US7 (P1): trust the notes

- **Given** any fact, definition or claim in a section, **then** a numbered source beside it supports it.
- **Given** a section, **then** someone other than its author has opened every source and checked it against the text.
- **Given** a flashcard, **then** it has a source, and its section teaches the answer.
- **Given** a section, **then** the notes alone are enough to answer all of its questions.

### US8 (P1): write more notes the same way

- **Given** the `write-notes` skill, **then** a person or any coding assistant can produce notes and flashcards to the same standard, from choosing sources to loading them.
- **Given** a new or replaced question on a topic with notes, **then** the `add-questions` and `question-feedback` skills say to give it a section.

## Rules for the notes

**Sources first**

1. Choose and read the sources before writing anything. Each topic needs a backbone: a textbook, official documentation or a university course.
2. Section order follows that backbone, so that nothing is used before it is explained.
3. Wikipedia can support a detail. It cannot be the backbone.
4. If no source supports a claim, the claim is left out.
5. Everything is written in our own words. No copied passages, exercises or figures.

**Teaching**

6. Teach the subject. No history of who published what, no project's own code.
7. Start with why the idea is needed, then the idea, then a worked example, then the usual mistake.
8. Explain each term where it first appears, or link to the section that does.
9. Short sentences, British spelling, no filler. A section is 300 to 700 words.
10. Worked examples have small numbers and show every step. Unlike the questions, notes may use steps that need paper.
11. Do not reuse a question's example or wording, in the notes or on a card. The test must check understanding, not memory of the page.
12. No code in Mathematics or Computer science. In Programming, code appears only because it is the subject.

**Flashcards**

13. One fact or idea per card, with an answer short enough to say aloud.
14. Cards hold what is worth remembering for good: definitions, conditions, and why something works. Not details of the worked example.

**Correctness**

15. All code is run. All arithmetic is recomputed by script.
16. Where a fact depends on a version, the text names the version.

## Topics

All 62 topics under Mathematics, Computer science and Programming, and one new topic, Programming basics, in rounds. Each round is checked and loaded before the next starts, and each one waits for a go-ahead.

| Round | Topics |
| --- | --- |
| 1: pilot (3) | Linear algebra; Hash tables, trees and heaps; Programming basics (new, with 25 questions of its own) |
| 2: Mathematics (8) | Sets, functions and relations; Propositional and predicate logic; Proof systems and induction; Calculus and optimisation; Probability; Statistics; Combinatorics; Groups, rings and fields |
| 3: Mathematics (8) | Real analysis and topology; Numerical computing; Bayesian and causal reasoning; Information theory; Type theory; Completeness, decidability and incompleteness; Category theory; Primes, sumsets and sphere packing |
| 4: Computer science (9) | Algorithm complexity; Sorting and searching; Recursion and dynamic programming; the five graph topics; Automata and formal languages |
| 5: Computer science (9) | Computability and complexity classes; Computer architecture; Concurrency; Operating systems; Networking; Cryptography; Web security; Compilers and interpreters; Formal verification |
| 6: Programming (9) | The seven Python topics; Git; Functional programming |
| 7: Programming (11) | The eleven .NET and C# topics |
| 8: Programming (6) | TypeScript; Rust; React and the browser; the three Lean topics |

The pilot has one topic from each subject, so it tries out formulas, tables and code. Programming basics uses Python, because its syntax is the plainest and the bank already has Python topics to go on to. The skill is corrected from what the pilot shows before round 2.

## Requirements

- **FR-001** Notes MUST be database rows, loaded by migrations like the questions.
- **FR-002** A question MUST belong to at most one section, and that section MUST be in the question's own topic. The database enforces this.
- **FR-003** In a topic with notes, every live question MUST have a section, and every section MUST have at least 4 live questions. A test checks this.
- **FR-004** Every section MUST have at least one `https` source, and every source number in its text MUST match one.
- **FR-005** The Test page MUST keep its free choice of topics, difficulty and length over the whole bank. Existing tests, answers, scores, flags, decks, cards and review dates MUST be unchanged.
- **FR-006** Every section MUST have 3 to 5 flashcards, each with an `https` source.
- **FR-007** A section card MUST have no due date until its first review. The database enforces this.
- **FR-008** Notes MUST NOT run HTML or scripts.
- **FR-009** The formula and Markdown packages MUST load only when notes are opened.

## Out of scope

- Artificial Intelligence, infrastructure, software engineering and economics. They can follow with the same skill
- Pictures and diagrams. If the pilot shows that a topic needs them, they get their own decision
- Coloured code
- Changing the existing decks
- Making a flashcard from a wrong answer
- Links from the Test pages to the notes
- Editing notes in the app, highlights and personal notes
- "Mark as read". The latest test score and the cards gone through show progress instead
- Formulas in the questions themselves

## Decisions made

| | Question | Answer |
| --- | --- | --- |
| Q1 | Which topics are in the pilot? | Linear algebra; Hash tables, trees and heaps; Programming basics |
| Q2 | Where do flashcards go? | In each Learn section, and separately in Study as well |
| Q3 | Is coding assumed? | No. Programming basics is added, as no programming topic starts from nothing today |

## Success criteria

- **SC-001** A checker who has read only the notes answers every one of the section's questions correctly.
- **SC-002** A checker finds no claim that its source does not support.
- **SC-003** From the Learn page, a section test starts in three clicks or fewer.
- **SC-004** Loading notes for a topic adds nothing to the number of cards due.
- **SC-005** Someone who does not program can follow every Mathematics and Computer science section.
- **SC-006** Pages without notes download no more than they do today.
