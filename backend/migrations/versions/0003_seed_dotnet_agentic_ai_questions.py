"""seed the .NET, agentic development and AI question topics

Revision ID: 0003
Revises: 0002

Same pattern as 0002: each file in migrations/seed/ adds one topic and its questions. The MCP topic (14) is added by a
later migration, once its sources have been checked.
"""
from pathlib import Path

from alembic import op

revision = "0003"
down_revision = "0002"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ("11_dotnet_csharp_runtime", "12_dotnet_aspnet_practices", "13_agentic_development", "15_ai_llm_practices")
SLUGS = ("dotnet-csharp", "dotnet-aspnet-practices", "agentic-development", "ai-llm-practices")


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    for name in FILES:
        raw.execute((SEED_DIR / f"{name}.sql").read_text(encoding="utf-8"))


def downgrade() -> None:
    # questions and choices go with their topic; refused if a quiz used them
    op.execute("DELETE FROM topics WHERE slug IN ('" + "', '".join(SLUGS) + "')")
