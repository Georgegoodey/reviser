"""rename the AI heading to Artificial Intelligence

Revision ID: 0017
Revises: 0016
"""
from alembic import op

revision = "0017"
down_revision = "0016"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("UPDATE topics SET path[1] = 'Artificial Intelligence' WHERE path[1] = 'AI'")


def downgrade() -> None:
    op.execute("UPDATE topics SET path[1] = 'AI' WHERE path[1] = 'Artificial Intelligence'")
