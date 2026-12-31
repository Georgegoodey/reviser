"""seed economics, more artificial intelligence and more mathematics questions

Revision ID: 0026
Revises: 0025
"""
from pathlib import Path

from alembic import op

revision = "0026"
down_revision = "0025"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "86_game_theory.sql",
    "87_decision_theory.sql",
    "88_markets_incentives.sql",
    "89_training_language_models.sql",
    "90_interpretability.sql",
    "91_computer_vision.sql",
    "92_information_theory.sql",
    "93_bayesian_causal_reasoning.sql",
    "94_combinatorics.sql",
    "95_analysis_topology.sql",
    "96_numerical_computing.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute(
        "DELETE FROM topics WHERE slug IN ('game-theory', 'decision-theory', 'markets-incentives', "
        "'training-language-models', 'interpretability', 'computer-vision', 'information-theory', "
        "'bayesian-causal-reasoning', 'combinatorics', 'analysis-topology', 'numerical-computing')"
    )
