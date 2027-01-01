# Implementation plan: Learn

Implements [spec.md](spec.md). Work order is in [tasks.md](tasks.md). The project principles in [001's plan](../001-test-topics/plan.md) still apply.

## Starting point

- Each of the 62 existing topics has 25 or 26 live questions, so 4 to 6 sections give each section about 4 to 6 questions.
- Topics already have headings, titles and descriptions. Notes add to a topic, so nothing is duplicated.
- `RichText` shows only `inline code`. There is no Markdown or formula support yet.
- `start_quiz` already draws questions from chosen topics. A section test is a narrower draw.
- Flashcards belong to a deck and are due from the moment they exist. About 310 sections with 4 cards each would make over 1,200 cards due at once.
- 8 decks with 57 cards come from JSON files. When the API starts, the file sync deletes any app-owned deck that has no file, so it must be told to skip topic decks.
- About 8 of the 900 Mathematics and Computer science questions seem to need code reading. That is a rough search, so each topic is read through when it gets notes.
- Newest migration: `0028`. Newest seed file: `103`.

## Decisions

| Decision | Choice | Why, and what was rejected |
| --- | --- | --- |
| What notes belong to | An existing topic | Test, Insights and Learn share one tree. A separate course structure would have to be kept in step with it |
| Tests | The existing questions, sorted into sections | They are already written and checked. Separate questions for Learn would split the history |
| Question to section | A `section_id` column on the question | A question is taught in one place. A linking table would allow several, which nobody needs |
| Section cards | Ordinary flashcards. Each topic with notes gets one deck, and each of its cards also names its section | Learn finds a card by its section and Study by its deck, so both show the same card and schedule. Copies would drift apart |
| When a section card becomes due | After its first review. Until then its due date is empty | Nothing floods the queue, and no separate "add to my cards" step is needed |
| Going through a section or a topic deck | Shows cards that are not started or due. "Study all due" shows only due ones | Grading a card early would stretch its schedule |
| Study | Stays as it is, with topic decks added | Flashcards can be studied with or without the notes |
| Format | Markdown in a text column | Readable in a seed file and in a diff. HTML would need cleaning before it is safe to show |
| Loading | SQL seed files and migrations | Same as the questions. The text goes between `$note$` marks, because `$$` marks a formula |
| Display | `react-markdown`, `remark-gfm` for tables, `remark-math` with `rehype-katex` for formulas | All MIT. Tried together on React 18.3: formulas, tables and source numbers work, and a script tag is not run. The stylesheet must come from the KaTeX version that `rehype-katex` installs |
| Source numbers | Markdown reference links: `[1]` in the text | The page adds each source's address, so `[1]` becomes a link with no code of our own |
| Progress | The latest finished test on each section | Already recorded. A "read" flag would be a second thing to keep |

## Data

Migration `0029_learn`:

```sql
note_sections (
  id        serial        primary key,
  topic_id  integer       not null references topics on delete cascade,
  key       varchar(80)   not null,          -- stable name, used in links
  position  integer       not null check (position >= 0),
  title     varchar(200)  not null,
  body      text          not null,          -- Markdown
  unique (topic_id, key), unique (topic_id, position), unique (topic_id, id)
)

note_sources (
  section_id  integer       references note_sections on delete cascade,
  number      integer       check (number > 0),
  title       varchar(200)  not null,
  url         varchar(300)  not null check (url ~ '^https://'),
  primary key (section_id, number)
)

mc_questions.section_id  integer null
  foreign key (topic_id, section_id) references note_sections (topic_id, id)   -- same topic

quizzes.section_id       integer null references note_sections on delete set null

decks.topic_id           integer null unique references topics on delete cascade      -- set on a topic's deck
flashcards.section_id    integer null references note_sections on delete cascade     -- the card keeps its deck too
flashcards.due_at        now nullable
  check (case when section_id is null then due_at is not null
              else (due_at is null) = (last_reviewed_at is null) end)   -- not due until first reviewed
```

- A topic has notes when it has sections, so there is no table for the notes as a whole.
- The new columns are empty for everything that exists today. Downgrade drops them and the new tables, and with them the section cards and their reviews.
- `due_at` still defaults to now, so a seed file must set it to `NULL`. The check refuses a card that forgets.
- A later migration that moves a question to another topic must change its section too. The database refuses it otherwise.

## API

| Endpoint | Change |
| --- | --- |
| `GET /api/topics` | Each topic gains `sections`, the number of its sections, and `sections_tested`. Learn lists those above 0 |
| `GET /api/topics/{slug}/notes` | New. Sections in order, each with key, title, body, sources, question count, latest result, and its cards counted as total, started and due, with the next due time. 404 if the topic is unknown or has no notes |
| `POST /api/quizzes` | Optional `section`, a section key. It needs exactly one topic, and draws from that section. 400 without one topic, 404 for an unknown section |
| `GET /api/study/queue` | With no filter: due cards only, as now. For a topic's deck, or with `section` added: also the cards not started |
| Flashcards in replies | Gain `section` (topic slug, key and title), or null |
| `GET /api/decks` | Each deck gains `topic`, or null, so Study can group them. Cards not started count as new, not due |
| `GET /api/quizzes`, `GET /api/quizzes/{id}` | Gain `section` (key and title), or null |

New files: `backend/app/api/notes.py`, `backend/app/services/notes.py`. `services/seed.py` skips decks that have a topic.

## Frontend

| Route | Page |
| --- | --- |
| `/learn` | Topics with notes, under their headings |
| `/learn/:slug` | The notes. `#section-key` opens at that section |
| `/learn/:slug/test/:id` | A test started from Learn, and its results |
| `/`, `/test/...` | Test, as now. `/` stays the home page, and the Reviser button goes there |
| `/study`, `/study/...` | As now. The deck list has two groups: my decks, and topics from Learn |

- **`features/learn/`**: `LearnPage`, `NotesPage`, `SectionMenu`, `NoteSection`, `api.ts`, `hooks.ts`. Loaded on demand, like Insights.
- **`features/study/`**: stays. Learn uses its `StudySession` for a section's cards, so grading works the same in both. A card with a formula loads the `Markdown` component; other cards keep `RichText`.
- **`components/Markdown/`** (generic): text, tables, code, formulas and links, using theme tokens. Kept out of the main `components` index, so that other pages do not download it.
- **Sections menu**: down the left edge on a wide screen, above the text on a phone. A button hides or shows it, and the choice is kept in localStorage.
- **End of a section**: two buttons, "Flashcards" and "Test this section", with cards gone through and the latest score.
- **Section tests**: "Test this section" asks for all of the section's questions, in random order.
- **Tests in Learn** reuse the question and results parts of the Test page inside a Learn page. Section tests link back to their section. The Test pages do not change.
- **Section cards** open in place, between the text and the test.
- Text lines are kept to a comfortable reading width.
- **Header**: a fourth menu item is about 20 pixels too wide on a 375 pixel phone, so the menu spacing gets tighter there.

A mockup of a section and of Study with topic decks is agreed before it is built.

## Sources

The question bank's sources are the starting list: they were opened and checked when the questions were written. These are candidates for a backbone. All but the Programming basics row already support questions in the bank. Each one is read again for the notes.

| Subject | Candidates |
| --- | --- |
| Mathematics | [Interactive Linear Algebra](https://textbooks.math.gatech.edu/ila/), [OpenStax](https://openstax.org/subjects/math), [forall x](https://forallx.openlogicproject.org/), [Open Logic Project](https://openlogicproject.org/), [Book of Proof](https://richardhammack.github.io/BookOfProof/), [Basic Analysis](https://www.jirka.org/ra/) |
| Computer science | [Algorithms, 4th edition](https://algs4.cs.princeton.edu/home/), [cp-algorithms](https://cp-algorithms.com/), [Operating Systems: Three Easy Pieces](https://pages.cs.wisc.edu/~remzi/OSTEP/), [Dive into Systems](https://diveintosystems.org/), [Crafting Interpreters](https://craftinginterpreters.com/), [MIT OpenCourseWare](https://ocw.mit.edu/) |
| Programming basics | [Python tutorial](https://docs.python.org/3/tutorial/introduction.html), [Think Python](https://allendowney.github.io/ThinkPython/), [MIT Introduction to CS and Programming](https://ocw.mit.edu/courses/6-100l-introduction-to-cs-and-programming-using-python-fall-2022/) |
| Programming | [.NET documentation](https://learn.microsoft.com/en-us/dotnet/), [Python documentation](https://docs.python.org/3/), [The Rust Book](https://doc.rust-lang.org/book/), [TypeScript handbook](https://www.typescriptlang.org/docs/), [React](https://react.dev/learn), [Git](https://git-scm.com/book/en/v2), [Lean](https://lean-lang.org/learn/) |

Wikipedia is the most used source in the bank for mathematics and computer science, so many topics there still need a backbone chosen.

## The `write-notes` skill

`skills/write-notes/SKILL.md`, in plain Markdown for a person or any coding assistant, with `scripts/check_notes.py`.

1. **Read the topic**: its questions, their sources and the notes of nearby topics.
2. **Choose the sources**: pick the backbone, open each page, and note which page supports what. Stop here if there is no backbone.
3. **Outline**: 4 to 6 sections in the backbone's order, and every question placed in one. A question that fits nowhere means a missing section or a misplaced question. Outside Programming, reword or replace questions that need code.
4. **Write**, following the rules in the spec. Number the sources while writing, not afterwards.
5. **Write the cards** from the finished text, 3 to 5 for each section.
6. **Check the format**: the script checks source numbers, links, word counts, question and card counts, that every live question has a section, and that Mathematics and Computer science hold no code blocks.
7. **Run it**: all code and all arithmetic.
8. **Independent check** by someone who has not seen the author's reasoning:
   - first answer the section's questions from the notes alone, before seeing which answers are marked;
   - then open every source and check each claim and card against it;
   - then look for undefined terms, copied wording, reused question examples and anything that assumes the reader can code.
9. **Load** with a new seed file and migration, then read the page in the app.
10. **Correct** loaded notes only through a new migration.

## Checks

- **Backend**: notes in order, unknown topic, section test draws only its own questions, section without a topic refused, section from another topic refused, latest result, history unchanged, a section card not due before its first review and scheduled after it, a card graded in Learn showing the same date in Study and the reverse, the file sync leaving topic decks alone, the database refusing a section from another topic.
- **Content**: a test for FR-003, FR-004 and FR-006 over every topic with notes, and that every section card is in its own topic's deck.
- **Migration**: up, down and up on a copy of the database, `alembic check`, and existing tables identical before and after.
- **Frontend**: type-check, production build, and the size of the main download before and after.
- **In the browser**, on a copy of the database: every acceptance scenario, both themes, 375 pixels wide, keyboard only.

## Risks

| Risk | Handling |
| --- | --- |
| Notes are longer than questions, so more can be wrong | A source beside each claim, an independent check, and small rounds |
| The amount of work: 63 topics, about 310 sections | The pilot decides whether the format is worth it before the rest is written |
| Restarting the API deletes topic decks, because they have no file | The sync skips decks with a topic, with a test for it |
| Over 60 topic decks crowd out my own in Study | Two groups, mine first, topics under their headings |
| Too many cards to review once many topics are started | Cards start only when a section's cards are gone through. A daily limit can follow if needed |
| Notes that only prepare for the test | Rule 11, and the checker looks for reused examples |
| Existing questions do not divide evenly into sections | Move the section boundary first. Add questions with `add-questions` only if that fails |
| Text too close to its source | Rule 5, and the checker compares the two |
| Notes on fast-moving tools go stale | Name the version, and prefer ideas that last |
