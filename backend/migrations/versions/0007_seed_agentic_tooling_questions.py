"""seed the agentic tooling question topic

Revision ID: 0007
Revises: 0006

The topic is about building the tools and extensions agents use. It names its category in its own seed file.
"""
from pathlib import Path

from alembic import op

revision = "0007"
down_revision = "0006"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    raw.execute((SEED_DIR / "16_agentic_tooling.sql").read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug = 'agentic-tooling'")     # refused if a quiz used its questions
