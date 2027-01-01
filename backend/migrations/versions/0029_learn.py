"""notes to read: sections of a topic with their sources, questions and flashcards

Revision ID: 0029
Revises: 0028
"""
import sqlalchemy as sa
from alembic import op

revision = "0029"
down_revision = "0028"
branch_labels = None
depends_on = None


def finish_pending_checks() -> None:
    # The seeds leave "exactly one correct choice" to be checked at commit, and Postgres will not alter the table before that.
    op.execute("SET CONSTRAINTS ALL IMMEDIATE")
    op.execute("SET CONSTRAINTS ALL DEFERRED")


def upgrade() -> None:
    finish_pending_checks()
    op.create_table(
        "note_sections",
        sa.Column("id", sa.Integer(), nullable=False),
        sa.Column("topic_id", sa.Integer(), nullable=False),
        sa.Column("key", sa.String(80), nullable=False),
        sa.Column("position", sa.Integer(), nullable=False),
        sa.Column("title", sa.String(200), nullable=False),
        sa.Column("body", sa.Text(), nullable=False),
        sa.CheckConstraint("position >= 0", name=op.f("ck_note_sections_position_not_negative")),
        sa.ForeignKeyConstraint(["topic_id"], ["topics.id"], name=op.f("fk_note_sections_topic_id_topics"), ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("id", name=op.f("pk_note_sections")),
        sa.UniqueConstraint("topic_id", "key", name=op.f("uq_note_sections_topic_id_key")),
        sa.UniqueConstraint("topic_id", "position", name=op.f("uq_note_sections_topic_id_position")),
        sa.UniqueConstraint("topic_id", "id", name=op.f("uq_note_sections_topic_id_id")),
    )
    op.create_table(
        "note_sources",
        sa.Column("section_id", sa.Integer(), nullable=False),
        sa.Column("number", sa.Integer(), autoincrement=False, nullable=False),
        sa.Column("title", sa.String(200), nullable=False),
        sa.Column("url", sa.String(300), nullable=False),
        sa.CheckConstraint("number > 0", name=op.f("ck_note_sources_number_positive")),
        sa.CheckConstraint("url ~ '^https://'", name=op.f("ck_note_sources_url_is_https")),
        sa.ForeignKeyConstraint(["section_id"], ["note_sections.id"], name=op.f("fk_note_sources_section_id_note_sections"),
                                ondelete="CASCADE"),
        sa.PrimaryKeyConstraint("section_id", "number", name=op.f("pk_note_sources")),
    )

    op.add_column("mc_questions", sa.Column("section_id", sa.Integer(), nullable=True))
    op.create_foreign_key(op.f("fk_mc_questions_topic_id_section_id_note_sections"), "mc_questions", "note_sections",
                          ["topic_id", "section_id"], ["topic_id", "id"])
    op.create_index(op.f("ix_mc_questions_section_id"), "mc_questions", ["section_id"])

    op.add_column("quizzes", sa.Column("section_id", sa.Integer(), nullable=True))
    op.create_foreign_key(op.f("fk_quizzes_section_id_note_sections"), "quizzes", "note_sections", ["section_id"], ["id"],
                          ondelete="SET NULL")
    op.create_index(op.f("ix_quizzes_section_id"), "quizzes", ["section_id"])

    op.add_column("decks", sa.Column("topic_id", sa.Integer(), nullable=True))
    op.create_foreign_key(op.f("fk_decks_topic_id_topics"), "decks", "topics", ["topic_id"], ["id"], ondelete="CASCADE")
    op.create_unique_constraint(op.f("uq_decks_topic_id"), "decks", ["topic_id"])

    op.add_column("flashcards", sa.Column("section_id", sa.Integer(), nullable=True))
    op.create_foreign_key(op.f("fk_flashcards_section_id_note_sections"), "flashcards", "note_sections", ["section_id"], ["id"],
                          ondelete="CASCADE")
    op.create_index(op.f("ix_flashcards_section_id"), "flashcards", ["section_id"])
    op.alter_column("flashcards", "due_at", nullable=True)
    op.create_check_constraint(op.f("ck_flashcards_due_once_started"), "flashcards",
                               "CASE WHEN section_id IS NULL THEN due_at IS NOT NULL "
                               "ELSE (due_at IS NULL) = (last_reviewed_at IS NULL) END")


def downgrade() -> None:
    finish_pending_checks()
    op.execute("DELETE FROM flashcards WHERE section_id IS NOT NULL")     # their reviews go with them
    op.execute("DELETE FROM decks WHERE topic_id IS NOT NULL")
    op.drop_constraint(op.f("ck_flashcards_due_once_started"), "flashcards")
    op.alter_column("flashcards", "due_at", nullable=False)
    op.drop_column("flashcards", "section_id")
    op.drop_column("decks", "topic_id")
    op.drop_column("quizzes", "section_id")
    op.drop_constraint(op.f("fk_mc_questions_topic_id_section_id_note_sections"), "mc_questions")
    op.drop_column("mc_questions", "section_id")
    op.drop_table("note_sources")
    op.drop_table("note_sections")
