"""seed system design, security, TypeScript, functional programming and Git questions

Revision ID: 0025
Revises: 0024
"""
from pathlib import Path

from alembic import op

revision = "0025"
down_revision = "0024"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "78_distributed_systems.sql",
    "79_system_design.sql",
    "80_observability.sql",
    "81_cryptography.sql",
    "82_web_security.sql",
    "83_typescript.sql",
    "84_functional_programming.sql",
    "85_git.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute(
        "DELETE FROM topics WHERE slug IN ('distributed-systems', 'system-design', 'observability', "
        "'cryptography', 'web-security', 'typescript', 'functional-programming', 'git')"
    )
