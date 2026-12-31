"""seed three C# topics: types and generics, collections and LINQ, async and concurrency

Revision ID: 0015
Revises: 0014
"""
from pathlib import Path

from alembic import op

revision = "0015"
down_revision = "0014"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "27_csharp_oop_types.sql",
    "28_csharp_collections_linq.sql",
    "29_csharp_async_concurrency.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a quiz used their questions
    op.execute("DELETE FROM topics WHERE slug IN ('csharp-oop-types', 'csharp-collections-linq', 'csharp-async-concurrency')")
