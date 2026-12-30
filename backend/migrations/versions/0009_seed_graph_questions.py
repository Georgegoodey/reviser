"""seed five graph topics: fundamentals, traversal, DAGs, shortest paths, connectivity

Revision ID: 0009
Revises: 0008

Each seed file names its topic's field and category.
"""
from pathlib import Path

from alembic import op

revision = "0009"
down_revision = "0008"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = (
    "17_graph_fundamentals.sql",
    "18_graph_traversal.sql",
    "19_graph_dags.sql",
    "20_graph_shortest_paths.sql",
    "21_graph_connectivity.sql",
)


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics WHERE category = 'Graphs'")     # refused if a quiz used its questions
