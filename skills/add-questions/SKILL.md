---
name: add-questions
description: How to add, replace or retire multiple choice questions and topics in the Reviser question bank. Use it whenever questions are written, checked, moved to another heading or loaded into the database.
---

# Adding questions to Reviser

These steps work for a person or for any coding assistant. They need only a text editor, a web browser or HTTP client, Python 3 and the project's own commands.

Questions are rows in Postgres. Each topic is one SQL file in `backend/migrations/seed/`, loaded by an Alembic migration in `backend/migrations/versions/`.

## 1. Decide where the topic belongs

A topic sits under a `path`: its headings from the outside in, such as `ARRAY['Programming', '.NET and C#', 'C#']`.

- List the current headings first: `SELECT path, title FROM topics ORDER BY path, title;`. Without the database, open the topic list on the app's home page. Older seed files do not show the current headings, because later migrations moved them.
- Reuse a heading that fits. Add a new one only when at least two topics need it, or when the subject is clearly separate from its neighbours.
- Name headings and titles after their **subject** ("Formal logic", "Machine learning"), never after why they were added ("Breakthroughs", "New", "Misc").
- A title must make sense on its own, because charts and results show it without its headings: "Machine learning: core ideas", not "Core ideas".
- Use at least two headings, and any number below that. A heading may appear in only one place in the tree. A test checks both.
- When a new topic makes an old grouping wrong, move the old topics in the same migration. When one topic has grown to cover several subjects, split it: see "Changing questions that are already loaded".
- For a broad subject, let published syllabuses, textbooks or roadmaps decide the topics and grouping, and note which ones you used.
- Read the questions of nearby topics, so you do not ask the same thing twice.

## 2. Write the questions

Each new topic has 25 questions: 8 easy, 9 medium and 8 hard.

**Answerable in the head.** Someone who knows the subject can answer in about 30 seconds without paper. That rules out tracing an algorithm over a list of edges, sums with several
steps, long formula work and counting cases. Ask for the idea behind a calculation, not for its result.

| Instead of | Ask |
| --- | --- |
| "Here are five edges. What are these two entries of the squared adjacency matrix?" | "What does an entry of the squared adjacency matrix count?" |

**Hard means deeper, not longer.** A hard question tests a subtle distinction, a common misconception or why something works.

**About the subject itself.**

- Teach general principles, not one project's code.
- Do not ask what an article, person, company or announcement said or did. The ideas inside a well-known framework or standard are fine.
- Do not lean on tools. A topic about a concept should not test one library's functions; that belongs in a topic about the library.
- In fast-moving subjects, ask about principles that will last, not model names, prices or limits. If the answer depends on a version, name the version in the question.

**Four choices, exactly one correct.**

- Wrong choices are believable mistakes, but definitely wrong. State any condition the answer depends on.
- Spread the correct choice over positions 0 to 3, six or seven times each.
- Keep the four choices similar in length and form, so that the correct one does not stand out as the longest or the shortest. The check allows the correct choice to be the longest, or level with it, in at most 9 of 25, and
  prints how often it is the shortest.

**Plain wording.** Short sentences, British spelling. Explain any term the reader may not know. The explanation is one to three sentences that say why the answer is right. Put code and symbols in
single backticks. No headings, lists or code blocks inside a question.

**A source you have read.** Every question has one `https` link, at most 300 characters, to a page you opened and that supports the answer. Prefer official documentation, textbooks and
lecture notes. One product's or library's documentation is fine as a source for a concept, as long as the claim holds beyond it. Link to the exact section: confirm that its
`id` is in the page's HTML, use `#page=N` for a PDF (count the file's pages, not the printed numbers, and open that page to confirm it), or link to the whole page if it has no anchors. If a page has moved,
link to its new address. For a paper, link to a version with sections if there is one. Wikipedia is acceptable for settled facts in
mathematics and computer science, and a university's copy is acceptable when the original does not open over https. Several questions may share a page. If no page supports the answer, drop the question.

## 3. Create the seed file

Name it `backend/migrations/seed/NN_short_name.sql`, numbered one above the highest there. Do not fill gaps. If several people write at once, share out the numbers and subjects first.

```sql
INSERT INTO topics (slug, title, path, description) VALUES ('graph-dags', $$Graphs: directed acyclic graphs (DAGs)$$, ARRAY['Computer science', 'Graphs'], $$What the topic covers.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dag-definition', 'easy',
         $$What makes a directed graph a directed acyclic graph (DAG)?$$,
         $$Acyclic means that no path follows the arrows back to where it started.$$,
         'https://example.org/page#section',
         ARRAY['dag', 'definitions']
  FROM topics WHERE slug = 'graph-dags'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has no edges$$, false),
  (1, $$It contains no directed cycle$$, true),
  (2, $$Every vertex has one parent$$, false),
  (3, $$Every vertex can reach every other$$, false)
) AS v(position, text, is_correct);
```

- `slug` and `key` are lower case words joined by hyphens. A key is unique inside its topic and names the idea, not the example.
- Text goes between `$$` marks, so it needs no escaping, unless it contains `$$` or ends in `$`. In a link, write an apostrophe as `%27`.
- If a title starts with its innermost heading ("C#: collections and LINQ" under "C#"), the app leaves that prefix out in lists.

**Adding to a topic that exists:** leave out the `INSERT INTO topics` line and use the topic's slug in every question. Read its questions first. Together, the old and new questions should come to about 25, with a similar mix of difficulties. The file's own
correct positions must still be evenly spread, and the correct choice may be the longest in about a third of its questions.

Check the format from the repository root:

```
python skills/add-questions/scripts/check_seed.py backend/migrations/seed/NN_short_name.sql
```

Add `--links` to open every source as well. It finds dead links, redirects and missing sections. A site may refuse scripts, or build its sections in the browser, so open those pages
yourself. It cannot tell whether a page supports the answer.

Files 01 to 15 are older than these rules and do not pass. They are already loaded, so leave them as they are.

## 4. Have someone else check them

The author cannot be the only checker. Give the file to another person, or to a separate assistant that has not seen the author's reasoning. For each question, the checker:

1. answers it before seeing which choice is marked correct;
2. looks for a second choice that could be defended, a missing condition and an undefined term;
3. opens the source and confirms that it loads, that the anchor exists and that it supports the answer;
4. applies the rules in step 2, above all "answerable in the head";
5. runs any code and recomputes any number that the answer depends on.

Fix or drop whatever fails, then run the format check again.

## 5. Load them with a migration

Add `backend/migrations/versions/NNNN_what_it_does.py`, following on from the newest migration:

```python
"""seed two graph topics

Revision ID: 0099
Revises: 0098
"""
from pathlib import Path

from alembic import op

revision = "0099"
down_revision = "0098"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ["90_first.sql", "91_second.sql"]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug IN ('first-topic', 'second-topic')")     # refused if a test used their questions
```

**If the topic has notes** (rows in `note_sections`), give each new question the section that teaches it, in the same migration. A test fails otherwise. If no section teaches it, extend the notes first: see [write-notes](../write-notes/SKILL.md).

```sql
UPDATE mc_questions q SET section_id = s.id FROM note_sections s JOIN topics t ON t.id = s.topic_id
WHERE q.topic_id = t.id AND t.slug = 'linear-algebra' AND s.key = 'eigenvectors' AND q.key IN ('new-question');
```

The API applies new migrations when it starts. To apply them by hand, run `alembic upgrade head` in `backend` with the project's virtual environment.

## Changing questions that are already loaded

Never edit a seed file or migration that others may already have applied. Add a new migration. People's test history must survive, so choose by what changes:

- **Wording, source or tags, same meaning:** `UPDATE mc_questions` and `UPDATE mc_choices`, found by topic slug and question key.
- **A different question:** retire the old one and insert the new one under a new key. A retired question leaves new tests but stays in the tests that used it.

  ```sql
  UPDATE mc_questions SET retired = true
  WHERE key = 'old-key' AND topic_id = (SELECT id FROM topics WHERE slug = 'graph-dags');
  ```

- **Splitting a topic:** create the new topics and point each question at the right one with `UPDATE mc_questions SET topic_id = ...`. Its answers move with it. If the topic has notes, set `section_id` to a section of the new topic, or to `NULL`, in the same statement. Migration `0020` is a worked example that also reverses itself.
- **Moving or renaming a heading:** update `path` on every topic below it.

  ```sql
  UPDATE topics SET path[1] = 'New name' WHERE path[1] = 'Old name';
  ```

If the change answers feedback from the app, remove the flags it deals with in the same migration: see [question-feedback](../question-feedback/SKILL.md).

Do not delete a question that a test has used. The database refuses it.

## 6. Finish

1. Raise the expected numbers of questions and topics in `backend/tests/test_question_bank.py` and `backend/tests/test_failures.py`.
2. In `backend`, run `pytest`, `ruff check .` and `alembic check`. The tests build their own database from every migration.
3. Update `docs/features/question-bank.md`: the counts, the migration table and any syllabus you followed.
4. Start the app, open the topic list and take a short test on the new topics. Use a separate database if you do not want the answers in your own history.
