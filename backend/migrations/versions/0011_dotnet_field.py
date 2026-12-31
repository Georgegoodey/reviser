"""make .NET and C# a field of its own, and seed six more topics in it

Revision ID: 0011
Revises: 0010

The topics and their grouping follow what published .NET developer roadmaps agree on (see specs/001-test-topics/spec.md). The two
existing .NET topics move into the new field; their questions and any answers given to them are untouched.
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0011"
down_revision = "0010"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FIELD = ".NET and C#"
FILES = (
    "30_aspnet_web_apis.sql",
    "31_aspnet_security.sql",
    "32_dotnet_ef_core.sql",
    "33_dotnet_caching_background.sql",
    "34_dotnet_design.sql",
    "35_dotnet_testing.sql",
)
# slug: (new category, new title, old title)
MOVED = {
    "dotnet-csharp": ("C#", "C#: language and runtime", ".NET: C# language and runtime"),
    "dotnet-aspnet-practices": (
        "ASP.NET Core",
        "ASP.NET Core: dependency injection, pipeline and practices",
        ".NET: ASP.NET Core, EF Core and practices",
    ),
}
topics = sa.table("topics", *(sa.column(c, sa.String) for c in ("slug", "title", "field", "category")))


def _move(slug: str, **values: str) -> None:
    op.execute(topics.update().where(topics.c.slug == slug).values(**values))


def upgrade() -> None:
    for slug, (category, title, _) in MOVED.items():
        _move(slug, field=FIELD, category=category, title=title)
    raw = op.get_bind().connection.driver_connection      # psycopg's own connection: `%` in text is sent as written
    for name in FILES:
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))


def downgrade() -> None:
    # refused if a quiz used the new questions
    op.execute(topics.delete().where(topics.c.field == FIELD, topics.c.slug.not_in(list(MOVED))))
    for slug, (_, _, title) in MOVED.items():
        _move(slug, field="Programming", category=".NET", title=title)
