"""seed reasoning and responsible AI questions

Revision ID: 0022
Revises: 0021
"""
from pathlib import Path

from alembic import op

revision = "0022"
down_revision = "0021"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ["45_search_planning_games.sql", "46_uncertainty_reinforcement_learning.sql", "47_responsible_ai.sql"]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute("DELETE FROM topics WHERE slug IN ('search-planning-games', 'uncertainty-reinforcement-learning', 'responsible-ai')")
