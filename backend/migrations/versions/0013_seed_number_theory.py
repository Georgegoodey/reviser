"""seed a topic on number theory and geometry

Revision ID: 0013
Revises: 0012
"""
from pathlib import Path

from alembic import op

revision = "0013"
down_revision = "0012"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection
    raw.execute((SEED_DIR / "40_number_theory_geometry.sql").read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug = 'number-theory-geometry'")     # refused if a quiz used its questions
