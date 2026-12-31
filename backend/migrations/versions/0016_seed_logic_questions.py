"""seed four formal logic topics

Revision ID: 0016
Revises: 0015
"""
from pathlib import Path

from alembic import op

revision = "0016"
down_revision = "0015"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "36_logic_propositional_predicate.sql",
    "37_logic_proof_induction.sql",
    "38_logic_type_theory.sql",
    "39_logic_completeness_decidability.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE path = ARRAY['Mathematics', 'Formal logic']")     # refused if a quiz used its questions
