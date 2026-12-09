"""group topics by category

Revision ID: 0006
Revises: 0005

The quiz page lists topics under a heading, for example Python or Docker. Topics added from now on say their category in
their seed file; the ones seeded so far are filled in here. Anything without a category is listed under "Other".
"""
import sqlalchemy as sa
from alembic import op

revision = "0006"
down_revision = "0005"
branch_labels = None
depends_on = None

CATEGORIES = {
    "Python": ("python-settings-typing", "python-async-concurrency", "python-postgres-psycopg", "python-fastapi-api",
               "python-pytest", "python-data-modelling", "python-logging-http"),
    "Docker": ("docker-compose", "docker-testing-ci"),
    "Databases": ("alembic-sql-safety",),
    ".NET": ("dotnet-csharp", "dotnet-aspnet-practices"),
    "AI and agents": ("agentic-development", "mcp", "ai-llm-practices"),
}


def upgrade() -> None:
    op.add_column("topics", sa.Column("category", sa.String(length=80), server_default="Other", nullable=False))
    topics = sa.table("topics", sa.column("slug", sa.String), sa.column("category", sa.String))
    for category, slugs in CATEGORIES.items():
        op.execute(topics.update().where(topics.c.slug.in_(slugs)).values(category=category))


def downgrade() -> None:
    op.drop_column("topics", "category")
