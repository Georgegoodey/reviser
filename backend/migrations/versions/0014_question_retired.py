"""let a question be retired: left out of new tests, kept in the tests that used it

Revision ID: 0014
Revises: 0013
"""
import sqlalchemy as sa
from alembic import op

revision = "0014"
down_revision = "0013"
branch_labels = None
depends_on = None


def finish_pending_checks() -> None:
    # The seeds leave "exactly one correct choice" to be checked at commit, and Postgres will not alter the table before that.
    op.execute("SET CONSTRAINTS ALL IMMEDIATE")
    op.execute("SET CONSTRAINTS ALL DEFERRED")


def upgrade() -> None:
    finish_pending_checks()
    op.add_column("mc_questions", sa.Column("retired", sa.Boolean(), nullable=False, server_default=sa.false()))


def downgrade() -> None:
    finish_pending_checks()
    op.drop_column("mc_questions", "retired")
