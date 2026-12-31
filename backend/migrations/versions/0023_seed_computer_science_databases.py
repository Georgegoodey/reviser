"""seed algorithms, operating systems, networking and database questions

Revision ID: 0023
Revises: 0022
"""
from pathlib import Path

from alembic import op

revision = "0023"
down_revision = "0022"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "60_algorithm_complexity.sql",
    "61_hash_tables_trees_heaps.sql",
    "62_sorting_searching.sql",
    "63_recursion_dynamic_programming.sql",
    "64_operating_systems.sql",
    "65_networking.sql",
    "66_database_indexes.sql",
    "67_database_transactions.sql",
    "68_database_modelling.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute(
        "DELETE FROM topics WHERE slug IN ('algorithm-complexity', 'hash-tables-trees-heaps', 'sorting-searching', "
        "'recursion-dynamic-programming', 'operating-systems', 'networking', "
        "'database-indexes', 'database-transactions', 'database-modelling')"
    )
