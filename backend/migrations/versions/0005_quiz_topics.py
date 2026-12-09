"""a quiz can draw from several topics

Revision ID: 0005
Revises: 0004

`quizzes.topic_id` held at most one topic. It becomes the link table `quiz_topics`, one row per topic a quiz drew from;
a quiz with no rows drew from every topic, as a null `topic_id` meant before. Existing quizzes keep their topic.
"""
import sqlalchemy as sa
from alembic import op

revision = "0005"
down_revision = "0004"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "quiz_topics",
        sa.Column("quiz_id", sa.Integer(), nullable=False),
        sa.Column("topic_id", sa.Integer(), nullable=False),
        sa.ForeignKeyConstraint(["quiz_id"], ["quizzes.id"], name=op.f("fk_quiz_topics_quiz_id_quizzes"), ondelete="CASCADE"),
        sa.ForeignKeyConstraint(["topic_id"], ["topics.id"], name=op.f("fk_quiz_topics_topic_id_topics"), ondelete="RESTRICT"),
        sa.PrimaryKeyConstraint("quiz_id", "topic_id", name=op.f("pk_quiz_topics")),
    )
    op.create_index(op.f("ix_quiz_topics_topic_id"), "quiz_topics", ["topic_id"], unique=False)
    op.execute("INSERT INTO quiz_topics (quiz_id, topic_id) SELECT id, topic_id FROM quizzes WHERE topic_id IS NOT NULL")
    op.drop_index(op.f("ix_quizzes_topic_id"), table_name="quizzes")
    op.drop_constraint(op.f("fk_quizzes_topic_id_topics"), "quizzes", type_="foreignkey")
    op.drop_column("quizzes", "topic_id")


def downgrade() -> None:
    op.add_column("quizzes", sa.Column("topic_id", sa.Integer(), nullable=True))
    op.create_foreign_key(op.f("fk_quizzes_topic_id_topics"), "quizzes", "topics", ["topic_id"], ["id"], ondelete="RESTRICT")
    op.create_index(op.f("ix_quizzes_topic_id"), "quizzes", ["topic_id"], unique=False)
    # A single topic fits the old column; a quiz that drew from several is kept as "every topic", which is the nearest fit.
    op.execute("""UPDATE quizzes SET topic_id = qt.topic_id
                  FROM (SELECT quiz_id, min(topic_id) AS topic_id FROM quiz_topics
                        GROUP BY quiz_id HAVING count(*) = 1) AS qt
                  WHERE quizzes.id = qt.quiz_id""")
    op.drop_index(op.f("ix_quiz_topics_topic_id"), table_name="quiz_topics")
    op.drop_table("quiz_topics")
