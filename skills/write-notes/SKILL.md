---
name: write-notes
description: How to write, check, load and correct the notes in Reviser's Learn section, with their sources, flashcards and section tests. Use it whenever a topic gets notes, or notes or their flashcards are changed.
---

# Writing notes for Reviser

These steps work for a person or for any coding assistant. They need only a text editor, a web browser or HTTP client, Python 3 and the project's own commands.

A topic's notes are 4 to 6 sections. Each section has a text of 300 to 700 words, numbered sources, 3 to 5 flashcards, and at least 4 of the topic's existing questions as its test. They are rows in Postgres: one SQL file
for each topic in `backend/migrations/seed/`, loaded by an Alembic migration.

## 1. Read the topic

Read every live question of the topic with its answer, explanation and source:

```sql
SELECT q.key, q.difficulty, q.front, c.text AS answer, q.explanation, q.source
FROM mc_questions q JOIN topics t ON t.id = q.topic_id JOIN mc_choices c ON c.question_id = q.id AND c.is_correct
WHERE t.slug = 'linear-algebra' AND NOT q.retired ORDER BY q.id;
```

Read the notes of nearby topics too, so that a term is explained in one place. A topic without questions gets them first: see [add-questions](../add-questions/SKILL.md).

## 2. Choose the sources before writing anything

- Pick a **backbone**: a textbook, official documentation or a university course that covers most of the topic. Without one, stop and say so. Wikipedia can support a detail, but cannot be the backbone.
- Open each page and read it. Note which page supports which point. The questions' own sources are a good start.
- Link to the exact section where the page has one, and confirm that its `id` is in the HTML.

## 3. Outline

- Follow the backbone's order, so that nothing is used before it is explained.
- Give every live question to the one section that teaches it. A question that fits nowhere means that a section is missing, or that the question belongs to another topic.
- Outside Programming, reword or replace a question that can only be answered by reading code.

## 4. Write the text

**Teach the subject.** No history of who found what, and no single project's code. Order each section like this: why the idea is needed, the idea, a worked example, the usual mistake.

**For a reader who is new to it.** Explain each term where it first appears. Short sentences, British spelling, no filler. Write what is true and useful; leave out praise and announcements ("it is important to note").

**Sources beside the claims.** Every fact, definition and claim has a source number next to it, such as `[1]`, usually at the end of its paragraph. Number them while writing, not afterwards. If no page supports a claim, leave the claim
out. State the condition under which a claim holds: "in the worst case", "for a square matrix", "in Python". Everything is in your own words: no copied sentences, exercises or figures.

**Worked examples** have small numbers and show every step. If an example uses an operation, a symbol or a word, the text has explained it before. Notes may use steps that need paper, although questions may not.

**Enough for the test, but not the test.** Someone who has read only this section can answer all of its questions, because it teaches the idea behind them. Do not reuse a question's example, numbers or wording.

**No code in Mathematics or Computer science.** Write a method as numbered steps in plain English. In Programming, code appears because it is the subject: explain each new piece where it first appears, name the
language version where it matters, and say what the code prints.

**Format:** Markdown.

- Headings inside a section start with `###`. The app shows the section's title itself.
- Formulas go between `$` marks, or between `$$` marks, each on a line of its own. Write money as "5 dollars".
- Code goes in fenced blocks: `python` for a program, `text` for what it shows.
- Leave a blank line before a list or a table. Put a space between two source numbers: `[1] [2]`.
- No HTML: the app shows it as plain text.

## 5. Write the flashcards

- Write them from the finished text, 3 to 5 for each section. The section must teach the answer.
- One fact or idea on each card, with an answer short enough to say aloud.
- Keep what is worth remembering for good: definitions, conditions and why something works. Leave out details of the worked example.
- Study shows a card on its own, without the text, so it must make sense there. Name the language or the kind of thing it is about.
- Do not repeat one of the section's questions, or give its answer away. Formulas work as in the text.

## 6. Create the seed file

Name it `backend/migrations/seed/NN_notes_topic_name.sql`, numbered one above the highest there. It starts with the topic's deck, which Study shows under "From Learn":

```sql
INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'linear-algebra';
```

Then one statement for each section, with positions counting up from 0:

```sql
WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'eigenvectors', 4, $$Eigenvectors$$, $note$A matrix usually turns a vector to point in a new direction. [1]

### The idea

...$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Eigenvalues and Eigenvectors$$, 'https://textbooks.math.gatech.edu/ila/eigenvectors.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('eigenvalue-meaning', $card$What does an eigenvalue tell you?$card$, $card$How much its eigenvector is scaled.$card$, 'https://textbooks.math.gatech.edu/ila/eigenvectors.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('eigenvector-meaning', 'zero-eigenvalue');
```

- The text goes between `$note$` marks and card text between `$card$` marks, because `$$` marks a formula.
- `due_at` is `NULL`: a card from the notes is not due until someone starts it. The database refuses anything else.
- `key` is lower case words joined by hyphens. A section's key appears in links, so do not change it later. A card's key is unique inside the topic.

Check the format from the repository root. `--links` also opens every source, and `--code` allows code, for Programming topics only:

```
python skills/write-notes/scripts/check_notes.py backend/migrations/seed/NN_notes_topic_name.sql --links
```

## 7. Run it

Run every piece of code and compare what it prints with the text. Recompute every number in the worked examples with a script.

## 8. Have someone else check it

The author cannot be the only checker. Give the work to other people, or to separate assistants that have not seen the author's reasoning. The first point needs someone who sees only a copy of the texts and questions **with no trace of
which choices are correct**, so do not give them the seed files. Someone else can do the rest. The checkers:

1. read each section and answer its questions **from the notes alone**, and report any that the notes do not settle;
2. open every source and check each claim and each card against it;
3. recompute the examples and run the code;
4. look for undefined terms, copied wording, a question's example reused, code outside Programming, and anything that needs knowledge the notes have not given.

Fix or remove whatever fails, run the format check again, and have the changed sentences checked too.

## 9. Load it with a migration

Add a migration that runs the file, in the way that `0030_seed_first_notes.py` does. The API applies new migrations when it starts.

Then, in `backend`, run `pytest`, `ruff check .` and `alembic check`. The tests check that every live question of a topic with notes has a section. Open the topic in Learn, in both themes and at phone width, and go through one section's cards and test. Use a
separate database if you do not want that in your own history.

Update the list of topics in `docs/features/learn.md`.

## Correcting notes that are already loaded

Never edit a seed file or migration that others may already have applied. Add a new migration:

- **Text, title or sources:** `UPDATE note_sections` or `note_sources`, found by topic slug and section key.
- **A card's wording, same meaning:** `UPDATE flashcards`, found by deck slug and card key. Its schedule stays.
- **A card about something else:** delete the old one and insert the new one under a new key, so that it starts afresh.
- **A new or replaced question:** set its `section_id` in the same migration. A question moved to another topic needs a section of that topic, or none; the database refuses anything else.
