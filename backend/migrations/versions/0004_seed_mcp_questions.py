"""seed the Model Context Protocol question topic

Revision ID: 0004
Revises: 0003

The questions are written against MCP spec revision 2026-07-28, and each says so where the answer depends on the version.
"""
from pathlib import Path

from alembic import op

revision = "0004"
down_revision = "0003"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    raw.execute((SEED_DIR / "14_mcp.sql").read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE slug = 'mcp'")     # refused if a quiz used its questions
