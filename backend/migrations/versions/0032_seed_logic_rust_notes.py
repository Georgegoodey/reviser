"""seed the notes of 3 Formal logic and Rust topics

Revision ID: 0032
Revises: 0031
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0032"
down_revision = "0031"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
TOPICS = {      # topic slug -> its seed file
    "logic-completeness-decidability": "116_notes_logic_completeness_decidability.sql",
    "logic-type-theory": "117_notes_logic_type_theory.sql",
    "rust-ownership": "121_notes_rust_ownership.sql",
}
WITH_NOTES = f"SELECT id FROM topics WHERE slug IN ({', '.join(repr(slug) for slug in TOPICS)})"

CHOICES = [      # corrected choices: topic, key, position, old text, new text
    ("logic-completeness-decidability", "sat-certificates-asymmetry", 3,
     "A satisfying assignment is quick to check, but no evidence for unsatisfiability is known to be always short",
     "A satisfying assignment is quick to check, but no evidence for unsatisfiability is known to be always short and quick to check"),
]
SET_CHOICE = sa.text("UPDATE mc_choices c SET text = :new FROM mc_questions q JOIN topics t ON t.id = q.topic_id "
                     "WHERE q.id = c.question_id AND t.slug = :topic AND q.key = :key AND c.position = :position")


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in TOPICS.values():
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))
    for topic, key, position, _old, new in CHOICES:
        op.execute(SET_CHOICE.bindparams(topic=topic, key=key, position=position, new=new))


def downgrade() -> None:
    for topic, key, position, old, _new in CHOICES:
        op.execute(SET_CHOICE.bindparams(topic=topic, key=key, position=position, new=old))
    op.execute(f"DELETE FROM decks WHERE topic_id IN ({WITH_NOTES})")      # their cards and reviews go with them
    op.execute(f"UPDATE mc_questions SET section_id = NULL WHERE topic_id IN ({WITH_NOTES})")
    op.execute(f"DELETE FROM note_sections WHERE topic_id IN ({WITH_NOTES})")
