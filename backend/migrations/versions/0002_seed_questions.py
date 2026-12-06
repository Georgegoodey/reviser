"""seed the multiple choice question bank

Revision ID: 0002
Revises: 0001

Runs every file in migrations/seed/ in name order, inside this migration's transaction. Each file adds one topic and its
questions. Questions added later go in a new migration with a new file, so history stays reproducible.
"""
from pathlib import Path

from alembic import op

revision = "0002"
down_revision = "0001"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
FILES = ("01_docker_compose", "02_docker_testing_ci", "03_python_settings_typing", "04_python_async_concurrency",
         "05_python_postgres_psycopg", "06_alembic_sql_safety", "07_python_fastapi_api", "08_python_pytest",
         "09_python_data_modelling", "10_python_logging_http")


def upgrade() -> None:
    # psycopg's own connection, in the migration's transaction. Given no parameters it sends the text as written, so a `%`
    # in question text is not mistaken for a placeholder (SQLAlchemy's exec_driver_sql would pass an empty parameter set).
    raw = op.get_bind().connection.driver_connection
    for name in FILES:
        raw.execute((SEED_DIR / f"{name}.sql").read_text(encoding="utf-8"))


def downgrade() -> None:
    op.execute("DELETE FROM topics")     # questions and choices go with them; refused if a quiz used them
