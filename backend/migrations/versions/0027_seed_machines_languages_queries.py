"""seed computer architecture, concurrency, compilers, verification, Rust, React and SQL query questions

Revision ID: 0027
Revises: 0026
"""
from pathlib import Path

from alembic import op

revision = "0027"
down_revision = "0026"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "97_computer_architecture.sql",
    "98_concurrency.sql",
    "99_compilers_interpreters.sql",
    "100_formal_verification.sql",
    "101_rust_ownership.sql",
    "102_react_browser.sql",
    "103_sql_queries.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute(
        "DELETE FROM topics WHERE slug IN ('computer-architecture', 'concurrency', 'compilers-interpreters', "
        "'formal-verification', 'rust-ownership', 'react-browser', 'sql-queries')"
    )
