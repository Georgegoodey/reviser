---
name: question-feedback
description: How to review the questions flagged in Reviser (too hard, too easy, seems irrelevant, bad wording) and change them. Use it whenever someone asks to see question feedback, go through flagged questions or fix them.
---

# Working through question feedback

After answering a question in the app, the user can flag it. The flags are stored on the question's row, in `mc_questions.feedback`. This skill turns them into changes to the question bank.

It works for a person or for any coding assistant. The rules for writing a question are in [add-questions](../add-questions/SKILL.md); read that first.

## 1. See the feedback

From the repository root, with the database running:

```
backend/.venv/Scripts/python skills/question-feedback/scripts/list_flagged.py
```

On Linux and macOS the path is `backend/.venv/bin/python`. Add `--flag bad_wording` or `--topic graph-dags` to narrow the list. For each question it shows the flags, topic, key, wording, choices (`*` marks the correct one), how often each was picked, the explanation and the source. It changes nothing. Retired questions are left out.

If the user only asked to see the feedback, show it and stop here.

## 2. Work out what is wrong

A flag says what the user felt, not what to change. Read the whole question, its source and the other questions in its topic.

| Flag | Look for | Usual change |
| --- | --- | --- |
| `too_hard` | Needs paper, several steps, a term nobody explained, or a detail not worth knowing | Ask for the idea instead, or explain the term. If the question is good but labelled too low, raise its `difficulty` |
| `too_easy` | Wrong choices nobody would pick, or wording that gives the answer away | Replace it with one that has believable wrong choices, or ask something deeper. If it is a fair starter question, lower its `difficulty` |
| `irrelevant` | In the wrong topic, about one tool or article, or not useful to know | Move it to the right topic, or replace it |
| `bad_wording` | Two readings, a missing condition, a second choice that could be defended, clumsy phrasing | Reword it with the same meaning |

- Several flags on one question usually mean replacing it.
- The pick counts help. A wrong choice picked more often than the right one suggests an unclear question or a wrong answer key, so check the source again. A few answers prove nothing.
- If you find nothing wrong, say so. Do not change a question only because it is flagged.

## 3. Agree the changes

Show the user each question with its flags, what is wrong, and the new wording in full. Change nothing until they agree. They may accept some and not others, or want a flag cleared with no change.

## 4. Make the changes

Changes go in a new migration, so that every copy of the database gets them. Never edit a seed file or an old migration, and do not change rows by hand. Find questions by topic slug and key, not by id: ids differ between databases.

| Change | How |
| --- | --- |
| Same meaning, better words | Update the question or its choices in place |
| Different difficulty or topic | Update `difficulty` or `topic_id` in place |
| A different question, or choices that now mean something else | Retire the old one and insert the new one under a new key, from a new seed file. Old tests then still show what was really asked |

**Remove the flags you dealt with** in the same migration, and only those. A retired question keeps its flags, as the record of why it went; it no longer appears in the list.

```python
"""reword one question after feedback

Revision ID: 0099
Revises: 0098
"""
import sqlalchemy as sa
from alembic import op

revision = "0099"
down_revision = "0098"
branch_labels = None
depends_on = None

TOPIC, KEY = "graph-dags", "dag-definition"
OLD = "What makes a directed graph a directed acyclic graph (DAG)?"
NEW = "Which property makes a directed graph a directed acyclic graph (DAG)?"


def set_front(front: str) -> None:
    result = op.get_bind().execute(
        sa.text("UPDATE mc_questions SET front = :front, feedback = array_remove(feedback, 'bad_wording') "
                "WHERE key = :key AND topic_id = (SELECT id FROM topics WHERE slug = :topic)"),
        {"front": front, "key": KEY, "topic": TOPIC})
    if result.rowcount != 1:      # a mistyped key would otherwise change nothing, silently
        raise RuntimeError(f"expected one question {TOPIC}/{KEY}, found {result.rowcount}")


def upgrade() -> None:
    set_front(NEW)


def downgrade() -> None:
    set_front(OLD)      # the wording comes back, the flag does not
```

Seed files and retiring are covered in [add-questions](../add-questions/SKILL.md), steps 3 and 5 and "Changing questions that are already loaded".

If the question's topic has notes, a replacement needs the section that teaches it (`section_id`): see step 5 of [add-questions](../add-questions/SKILL.md). If a question is flagged as too hard, also check that its section teaches the idea.

## 5. Check and load

1. Have someone who has not seen your reasoning check every new or reworded question, as in step 4 of [add-questions](../add-questions/SKILL.md).
2. In `backend`, run `pytest`, `ruff check .` and `alembic check`. If the number of live questions changed, update the numbers in `backend/tests/test_question_bank.py`.
3. Back up the database, then restart the API. It applies the migration when it starts.
4. Run the list again. The questions you dealt with should be gone.

## 6. Learn from it

This is what keeps the same faults from coming back.

- Look for a pattern: one flag repeated in a topic, or one kind of fault across topics.
- Check that topic's other questions for the same fault, flagged or not, and suggest changes for those too.
- If a rule in [add-questions](../add-questions/SKILL.md) was missing or unclear, suggest a change to it, with the flagged question as the example.
