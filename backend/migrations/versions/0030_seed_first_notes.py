"""seed the programming basics questions, and the first three topics with notes

Revision ID: 0030
Revises: 0029
"""
from pathlib import Path

from alembic import op

revision = "0030"
down_revision = "0029"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = [
    "104_programming_basics.sql",
    "105_notes_linear_algebra.sql",
    "106_notes_hash_tables_trees_heaps.sql",
    "107_notes_programming_basics.sql",
]
WITH_NOTES = "SELECT id FROM topics WHERE slug IN ('linear-algebra', 'hash-tables-trees-heaps', 'programming-basics')"


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute(f"DELETE FROM decks WHERE topic_id IN ({WITH_NOTES})")      # their cards and reviews go with them
    op.execute(f"UPDATE mc_questions SET section_id = NULL WHERE topic_id IN ({WITH_NOTES})")
    op.execute(f"DELETE FROM note_sections WHERE topic_id IN ({WITH_NOTES})")
    op.execute("DELETE FROM topics WHERE slug = 'programming-basics'")     # refused if a test used its questions
