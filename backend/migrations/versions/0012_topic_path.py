"""let topics sit under headings nested as deep as needed

Revision ID: 0012
Revises: 0011

`path` replaces `field` and `category`: it lists the headings from the outside in, for example
{Programming, ".NET and C#", "ASP.NET Core"}. .NET and C# moves under Programming. New topics name their path in their seed file.
"""
from alembic import op

revision = "0012"
down_revision = "0011"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("ALTER TABLE topics ADD COLUMN path text[]")
    op.execute("UPDATE topics SET path = ARRAY[field, category]::text[]")
    op.execute("UPDATE topics SET path = array_prepend('Programming', path) WHERE field = '.NET and C#'")
    op.execute("ALTER TABLE topics ALTER COLUMN path SET NOT NULL")
    op.create_check_constraint("path_not_empty", "topics", "cardinality(path) > 0")
    op.execute("ALTER TABLE topics DROP COLUMN field, DROP COLUMN category")


def downgrade() -> None:
    # only the two innermost headings fit in the old columns
    op.execute("ALTER TABLE topics ADD COLUMN field varchar(80) NOT NULL DEFAULT 'Other', ADD COLUMN category varchar(80) NOT NULL DEFAULT 'Other'")
    op.execute("UPDATE topics SET field = path[greatest(cardinality(path) - 1, 1)], category = path[cardinality(path)]")
    op.drop_constraint("path_not_empty", "topics", type_="check")
    op.execute("ALTER TABLE topics DROP COLUMN path")
