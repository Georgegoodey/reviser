"""seed three Lean topics: the language, proofs and tactics, Mathlib

Revision ID: 0010
Revises: 0009

Each seed file names its topic's field and category.
"""
from pathlib import Path

from alembic import op

revision = "0010"
down_revision = "0009"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = (
    "22_lean_language.sql",
    "23_lean_proofs_tactics.sql",
    "24_lean_mathlib.sql",
)


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE category = 'Lean'")     # refused if a quiz used its questions
