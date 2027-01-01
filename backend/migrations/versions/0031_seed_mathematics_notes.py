"""seed the notes of 8 Mathematics topics

Revision ID: 0031
Revises: 0030
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0031"
down_revision = "0030"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
TOPICS = {      # topic slug -> its seed file
    "sets-functions-relations": "108_notes_sets_functions_relations.sql",
    "logic-propositional-predicate": "109_notes_logic_propositional_predicate.sql",
    "logic-proof-induction": "110_notes_logic_proof_induction.sql",
    "combinatorics": "111_notes_combinatorics.sql",
    "probability": "112_notes_probability.sql",
    "statistics": "113_notes_statistics.sql",
    "calculus-optimisation": "114_notes_calculus_optimisation.sql",
    "groups-rings-fields": "115_notes_groups_rings_fields.sql",
}
WITH_NOTES = f"SELECT id FROM topics WHERE slug IN ({', '.join(repr(slug) for slug in TOPICS)})"

SOURCES = [      # questions whose link did not support the answer: topic, key, old link, new link
    ("logic-propositional-predicate", "even-rows-invariant", "https://forallx.openlogicproject.org/html/Ch46.html#S2", "https://users.cecs.anu.edu.au/~jks/LogicNotes/functional-completeness.html"),
]
SET_SOURCE = sa.text("UPDATE mc_questions q SET source = :new FROM topics t WHERE t.id = q.topic_id AND t.slug = :topic AND q.key = :key")


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in TOPICS.values():
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))
    for topic, key, _old, new in SOURCES:
        op.execute(SET_SOURCE.bindparams(topic=topic, key=key, new=new))


def downgrade() -> None:
    for topic, key, old, _new in SOURCES:
        op.execute(SET_SOURCE.bindparams(topic=topic, key=key, new=old))
    op.execute(f"DELETE FROM decks WHERE topic_id IN ({WITH_NOTES})")      # their cards and reviews go with them
    op.execute(f"UPDATE mc_questions SET section_id = NULL WHERE topic_id IN ({WITH_NOTES})")
    op.execute(f"DELETE FROM note_sections WHERE topic_id IN ({WITH_NOTES})")
