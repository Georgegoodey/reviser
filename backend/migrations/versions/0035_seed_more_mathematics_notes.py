"""seed the notes of 6 Mathematics topics

Revision ID: 0035
Revises: 0034
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0035"
down_revision = "0034"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
TOPICS = {      # topic slug -> its seed file
    "number-theory-geometry": "127_notes_number_theory_geometry.sql",
    "information-theory": "128_notes_information_theory.sql",
    "bayesian-causal-reasoning": "129_notes_bayesian_causal_reasoning.sql",
    "analysis-topology": "130_notes_analysis_topology.sql",
    "numerical-computing": "131_notes_numerical_computing.sql",
    "category-theory": "132_notes_category_theory.sql",
}
WITH_NOTES = f"SELECT id FROM topics WHERE slug IN ({', '.join(repr(slug) for slug in TOPICS)})"

QUESTIONS = [      # corrected questions: topic, key, column, old text, new text
    ("numerical-computing", "equal-in-maths-not-in-code", "front",
     "Two correct formulas give the same real number. A program computes both in floating point and gets `a` and `b`. Why is `a == b` a poor test of whether the results agree?",
     "Two correct formulas give the same real number. A program computes both in floating point and gets `a` and `b`. Why is checking whether `a` and `b` are exactly equal a poor way to see whether the results agree?"),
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
