"""seed the notes of 3 Lean topics

Revision ID: 0034
Revises: 0033
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0034"
down_revision = "0033"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
TOPICS = {      # topic slug -> its seed file
    "lean-language": "118_notes_lean_language.sql",
    "lean-proofs-tactics": "119_notes_lean_proofs_tactics.sql",
    "lean-mathlib": "120_notes_lean_mathlib.sql",
}
WITH_NOTES = f"SELECT id FROM topics WHERE slug IN ({', '.join(repr(slug) for slug in TOPICS)})"

QUESTIONS = [      # corrected questions: topic, key, column, old text, new text
    ("lean-language", "instance-argument-synthesis", "front",
     "Given `def twice {α : Type} [Add α] (x : α) : α := x + x`, where does Lean 4 get the `[Add α]` argument when it elaborates `twice 5`?",
     "Given `def twice {α : Type} [Add α] (x : α) : α := x + x`, where does Lean 4 get the `[Add α]` argument when it checks `twice 5`?"),
]
SET_QUESTION = {column: sa.text(f"UPDATE mc_questions q SET {column} = :new FROM topics t "
                                "WHERE t.id = q.topic_id AND t.slug = :topic AND q.key = :key")
                for column in ("front", "explanation", "source")}


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in TOPICS.values():
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))
    for topic, key, column, _old, new in QUESTIONS:
        op.execute(SET_QUESTION[column].bindparams(topic=topic, key=key, new=new))


def downgrade() -> None:
    for topic, key, column, old, _new in QUESTIONS:
        op.execute(SET_QUESTION[column].bindparams(topic=topic, key=key, new=old))
    op.execute(f"DELETE FROM decks WHERE topic_id IN ({WITH_NOTES})")      # their cards and reviews go with them
    op.execute(f"UPDATE mc_questions SET section_id = NULL WHERE topic_id IN ({WITH_NOTES})")
    op.execute(f"DELETE FROM note_sections WHERE topic_id IN ({WITH_NOTES})")
