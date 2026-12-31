"""seed algebra, calculus, probability, statistics and theory of computation questions

Revision ID: 0024
Revises: 0023
"""
from pathlib import Path

from alembic import op

revision = "0024"
down_revision = "0023"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "69_linear_algebra.sql",
    "70_calculus_optimisation.sql",
    "71_probability.sql",
    "72_statistics.sql",
    "73_sets_functions_relations.sql",
    "74_groups_rings_fields.sql",
    "75_category_theory.sql",
    "76_automata_formal_languages.sql",
    "77_computability_complexity_classes.sql",
]


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a test used their questions
    op.execute(
        "DELETE FROM topics WHERE slug IN ('linear-algebra', 'calculus-optimisation', 'probability', 'statistics', "
        "'sets-functions-relations', 'groups-rings-fields', 'category-theory', "
        "'automata-formal-languages', 'computability-complexity')"
    )
