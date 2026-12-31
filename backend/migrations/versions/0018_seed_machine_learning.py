"""seed machine learning questions

Revision ID: 0018
Revises: 0017
"""
from pathlib import Path

from alembic import op

revision = "0018"
down_revision = "0017"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ["41_ml_core_ideas.sql", "42_ml_data_evaluation.sql"]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug IN ('ml-core-ideas', 'ml-data-evaluation')")     # refused if a test used their questions
