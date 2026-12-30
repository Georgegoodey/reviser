"""group topics by field, then major topic

Revision ID: 0008
Revises: 0007

A topic now sits in a field (such as Programming) and, inside it, a major topic (`category`, such as Python). New topics
name both in their seed file. "AI and agents" becomes "Agents and LLMs", because the field is already called AI.
"""
import sqlalchemy as sa
from alembic import op

revision = "0008"
down_revision = "0007"
branch_labels = None
depends_on = None

FIELDS = {
    "Programming": ("Python", ".NET"),
    "Infrastructure and data": ("Docker", "Databases"),
    "AI": ("Agents and LLMs",),
}
topics = sa.table("topics", sa.column("field", sa.String), sa.column("category", sa.String))


def _rename(old: str, new: str) -> None:
    op.execute(topics.update().where(topics.c.category == old).values(category=new))


def upgrade() -> None:
    op.add_column("topics", sa.Column("field", sa.String(length=80), server_default="Other", nullable=False))
    _rename("AI and agents", "Agents and LLMs")
    for field, categories in FIELDS.items():
        op.execute(topics.update().where(topics.c.category.in_(categories)).values(field=field))


def downgrade() -> None:
    _rename("Agents and LLMs", "AI and agents")
    op.drop_column("topics", "field")
