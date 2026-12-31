"""seed deep learning questions

Revision ID: 0019
Revises: 0018
"""
from pathlib import Path

from alembic import op

revision = "0019"
down_revision = "0018"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ["43_neural_networks.sql", "44_transformers_generative_models.sql"]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug IN ('neural-networks', 'transformers-generative-models')")     # refused if a test used their questions
