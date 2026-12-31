"""let the user flag a question: too hard, too easy, irrelevant or badly worded

Revision ID: 0028
Revises: 0027
"""
import sqlalchemy as sa
from alembic import op
from sqlalchemy.dialects import postgresql

revision = "0028"
down_revision = "0027"
branch_labels = None
depends_on = None


def finish_pending_checks() -> None:
    # The seeds leave "exactly one correct choice" to be checked at commit, and Postgres will not alter the table before that.
    op.execute("SET CONSTRAINTS ALL IMMEDIATE")
    op.execute("SET CONSTRAINTS ALL DEFERRED")


def upgrade() -> None:
    finish_pending_checks()
    op.add_column("mc_questions", sa.Column("feedback", postgresql.ARRAY(sa.Text()), nullable=False,
                                            server_default=sa.text("'{}'::text[]")))
    op.create_check_constraint(op.f("ck_mc_questions_feedback_known"), "mc_questions",
                               "feedback <@ ARRAY['too_hard', 'too_easy', 'irrelevant', 'bad_wording']")
    op.create_check_constraint(op.f("ck_mc_questions_feedback_hard_or_easy"), "mc_questions",
                               "NOT feedback @> ARRAY['too_hard', 'too_easy']")


def downgrade() -> None:
    finish_pending_checks()
    op.drop_column("mc_questions", "feedback")      # its checks go with it
