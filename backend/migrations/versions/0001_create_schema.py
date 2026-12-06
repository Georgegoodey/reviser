"""create schema

Revision ID: 0001
Revises:

Tables come from the models. The trigger at the end is written by hand: Alembic cannot generate it.
"""
import sqlalchemy as sa
from alembic import op
from sqlalchemy.dialects import postgresql

revision = '0001'
down_revision = None
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table('decks',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('slug', sa.String(length=80), nullable=False),
    sa.Column('title', sa.String(length=200), nullable=False),
    sa.Column('description', sa.Text(), server_default='', nullable=False),
    sa.Column('source_project', sa.String(length=200), nullable=True),
    sa.Column('managed', sa.Boolean(), server_default='false', nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_decks')),
    sa.UniqueConstraint('slug', name=op.f('uq_decks_slug'))
    )
    op.create_table('topics',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('slug', sa.String(length=80), nullable=False),
    sa.Column('title', sa.String(length=200), nullable=False),
    sa.Column('description', sa.Text(), server_default='', nullable=False),
    sa.Column('source_project', sa.String(length=200), nullable=True),
    sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_topics')),
    sa.UniqueConstraint('slug', name=op.f('uq_topics_slug'))
    )
    op.create_table('flashcards',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('deck_id', sa.Integer(), nullable=False),
    sa.Column('key', sa.String(length=80), nullable=True),
    sa.Column('managed', sa.Boolean(), server_default='false', nullable=False),
    sa.Column('front', sa.Text(), nullable=False),
    sa.Column('back', sa.Text(), nullable=False),
    sa.Column('explanation', sa.Text(), server_default='', nullable=False),
    sa.Column('difficulty', sa.String(length=10), server_default='medium', nullable=False),
    sa.Column('source', sa.String(length=300), nullable=True),
    sa.Column('tags', postgresql.ARRAY(sa.Text()), server_default=sa.text("'{}'::text[]"), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.Column('ease', sa.Float(), server_default='2.5', nullable=False),
    sa.Column('interval_days', sa.Integer(), server_default='0', nullable=False),
    sa.Column('repetitions', sa.Integer(), server_default='0', nullable=False),
    sa.Column('lapses', sa.Integer(), server_default='0', nullable=False),
    sa.Column('due_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.Column('last_reviewed_at', sa.DateTime(timezone=True), nullable=True),
    sa.CheckConstraint("difficulty IN ('easy', 'medium', 'hard')", name=op.f('ck_flashcards_difficulty')),
    sa.CheckConstraint("source IS NULL OR source ~ '^https://'", name=op.f('ck_flashcards_source_is_https')),
    sa.CheckConstraint('ease >= 1.3', name=op.f('ck_flashcards_ease_floor')),
    sa.CheckConstraint('interval_days >= 0 AND repetitions >= 0 AND lapses >= 0', name=op.f('ck_flashcards_counters_not_negative')),
    sa.CheckConstraint('managed = (key IS NOT NULL)', name=op.f('ck_flashcards_managed_has_key')),
    sa.ForeignKeyConstraint(['deck_id'], ['decks.id'], name=op.f('fk_flashcards_deck_id_decks'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_flashcards')),
    sa.UniqueConstraint('deck_id', 'key', name=op.f('uq_flashcards_deck_id_key'))
    )
    op.create_index(op.f('ix_flashcards_deck_id'), 'flashcards', ['deck_id'], unique=False)
    op.create_index('ix_flashcards_due_at', 'flashcards', ['due_at'], unique=False)
    op.create_table('mc_questions',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('topic_id', sa.Integer(), nullable=False),
    sa.Column('key', sa.String(length=80), nullable=False),
    sa.Column('difficulty', sa.String(length=10), server_default='medium', nullable=False),
    sa.Column('front', sa.Text(), nullable=False),
    sa.Column('explanation', sa.Text(), server_default='', nullable=False),
    sa.Column('source', sa.String(length=300), nullable=False),
    sa.Column('tags', postgresql.ARRAY(sa.Text()), server_default=sa.text("'{}'::text[]"), nullable=False),
    sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.CheckConstraint("difficulty IN ('easy', 'medium', 'hard')", name=op.f('ck_mc_questions_difficulty')),
    sa.CheckConstraint("source ~ '^https://'", name=op.f('ck_mc_questions_source_is_https')),
    sa.ForeignKeyConstraint(['topic_id'], ['topics.id'], name=op.f('fk_mc_questions_topic_id_topics'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_mc_questions')),
    sa.UniqueConstraint('topic_id', 'key', name=op.f('uq_mc_questions_topic_id_key'))
    )
    op.create_index('ix_mc_questions_topic_difficulty', 'mc_questions', ['topic_id', 'difficulty'], unique=False)
    op.create_table('quizzes',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('topic_id', sa.Integer(), nullable=True),
    sa.Column('difficulty', sa.String(length=10), nullable=True),
    sa.Column('started_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.Column('finished_at', sa.DateTime(timezone=True), nullable=True),
    sa.CheckConstraint("difficulty IS NULL OR difficulty IN ('easy', 'medium', 'hard')", name=op.f('ck_quizzes_difficulty')),
    sa.ForeignKeyConstraint(['topic_id'], ['topics.id'], name=op.f('fk_quizzes_topic_id_topics'), ondelete='RESTRICT'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_quizzes'))
    )
    op.create_index(op.f('ix_quizzes_started_at'), 'quizzes', ['started_at'], unique=False)
    op.create_index(op.f('ix_quizzes_topic_id'), 'quizzes', ['topic_id'], unique=False)
    op.create_table('flashcard_reviews',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('flashcard_id', sa.Integer(), nullable=False),
    sa.Column('grade', sa.String(length=10), nullable=False),
    sa.Column('reviewed_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.Column('interval_days_after', sa.Integer(), nullable=False),
    sa.Column('ease_after', sa.Float(), nullable=False),
    sa.CheckConstraint("grade IN ('again', 'hard', 'good', 'easy')", name=op.f('ck_flashcard_reviews_grade')),
    sa.ForeignKeyConstraint(['flashcard_id'], ['flashcards.id'], name=op.f('fk_flashcard_reviews_flashcard_id_flashcards'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_flashcard_reviews'))
    )
    op.create_index(op.f('ix_flashcard_reviews_flashcard_id'), 'flashcard_reviews', ['flashcard_id'], unique=False)
    op.create_index(op.f('ix_flashcard_reviews_reviewed_at'), 'flashcard_reviews', ['reviewed_at'], unique=False)
    op.create_table('mc_choices',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('question_id', sa.Integer(), nullable=False),
    sa.Column('position', sa.Integer(), nullable=False),
    sa.Column('text', sa.Text(), nullable=False),
    sa.Column('is_correct', sa.Boolean(), server_default='false', nullable=False),
    sa.CheckConstraint('position >= 0', name=op.f('ck_mc_choices_position_not_negative')),
    sa.ForeignKeyConstraint(['question_id'], ['mc_questions.id'], name=op.f('fk_mc_choices_question_id_mc_questions'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_mc_choices')),
    sa.UniqueConstraint('question_id', 'id', name=op.f('uq_mc_choices_question_id_id')),
    sa.UniqueConstraint('question_id', 'position', name=op.f('uq_mc_choices_question_id_position'))
    )
    op.create_index('uq_mc_choices_one_correct', 'mc_choices', ['question_id'], unique=True, postgresql_where=sa.text('is_correct'))
    op.create_table('quiz_questions',
    sa.Column('id', sa.Integer(), nullable=False),
    sa.Column('quiz_id', sa.Integer(), nullable=False),
    sa.Column('question_id', sa.Integer(), nullable=False),
    sa.Column('position', sa.Integer(), nullable=False),
    sa.CheckConstraint('position >= 0', name=op.f('ck_quiz_questions_position_not_negative')),
    sa.ForeignKeyConstraint(['question_id'], ['mc_questions.id'], name=op.f('fk_quiz_questions_question_id_mc_questions'), ondelete='RESTRICT'),
    sa.ForeignKeyConstraint(['quiz_id'], ['quizzes.id'], name=op.f('fk_quiz_questions_quiz_id_quizzes'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('id', name=op.f('pk_quiz_questions')),
    sa.UniqueConstraint('id', 'question_id', name=op.f('uq_quiz_questions_id_question_id')),
    sa.UniqueConstraint('quiz_id', 'position', name=op.f('uq_quiz_questions_quiz_id_position')),
    sa.UniqueConstraint('quiz_id', 'question_id', name=op.f('uq_quiz_questions_quiz_id_question_id'))
    )
    op.create_index(op.f('ix_quiz_questions_question_id'), 'quiz_questions', ['question_id'], unique=False)
    op.create_table('quiz_answers',
    sa.Column('quiz_question_id', sa.Integer(), nullable=False),
    sa.Column('question_id', sa.Integer(), nullable=False),
    sa.Column('choice_id', sa.Integer(), nullable=False),
    sa.Column('answered_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=False),
    sa.ForeignKeyConstraint(['question_id', 'choice_id'], ['mc_choices.question_id', 'mc_choices.id'], name=op.f('fk_quiz_answers_question_id_choice_id_mc_choices'), ondelete='RESTRICT'),
    sa.ForeignKeyConstraint(['quiz_question_id', 'question_id'], ['quiz_questions.id', 'quiz_questions.question_id'], name=op.f('fk_quiz_answers_quiz_question_id_question_id_quiz_questions'), ondelete='CASCADE'),
    sa.PrimaryKeyConstraint('quiz_question_id', name=op.f('pk_quiz_answers'))
    )
    op.create_index(op.f('ix_quiz_answers_answered_at'), 'quiz_answers', ['answered_at'], unique=False)

    # Every question must have exactly one correct choice. The partial unique index above allows at most one; this
    # constraint trigger, checked at commit, demands at least one. Deferred so a question and its choices can be inserted
    # in any order inside one transaction.
    op.execute("""
        CREATE FUNCTION check_one_correct_choice() RETURNS trigger LANGUAGE plpgsql AS $fn$
        DECLARE qid integer;
        BEGIN
            IF TG_TABLE_NAME = 'mc_questions' THEN
                qid := NEW.id;
            ELSIF TG_OP = 'DELETE' THEN
                qid := OLD.question_id;
            ELSE
                qid := NEW.question_id;
            END IF;
            IF EXISTS (SELECT 1 FROM mc_questions WHERE id = qid)
               AND (SELECT count(*) FROM mc_choices WHERE question_id = qid AND is_correct) <> 1 THEN
                RAISE EXCEPTION 'mc_question % must have exactly one correct choice', qid
                    USING ERRCODE = 'check_violation';
            END IF;
            RETURN NULL;
        END
        $fn$
    """)
    op.execute("""
        CREATE CONSTRAINT TRIGGER trg_mc_choices_one_correct
        AFTER INSERT OR UPDATE OR DELETE ON mc_choices
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION check_one_correct_choice()
    """)
    op.execute("""
        CREATE CONSTRAINT TRIGGER trg_mc_questions_one_correct
        AFTER INSERT ON mc_questions
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION check_one_correct_choice()
    """)


def downgrade() -> None:
    op.execute('DROP TRIGGER trg_mc_questions_one_correct ON mc_questions')
    op.execute('DROP TRIGGER trg_mc_choices_one_correct ON mc_choices')
    op.execute('DROP FUNCTION check_one_correct_choice()')
    op.drop_index(op.f('ix_quiz_answers_answered_at'), table_name='quiz_answers')
    op.drop_table('quiz_answers')
    op.drop_index(op.f('ix_quiz_questions_question_id'), table_name='quiz_questions')
    op.drop_table('quiz_questions')
    op.drop_index('uq_mc_choices_one_correct', table_name='mc_choices', postgresql_where=sa.text('is_correct'))
    op.drop_table('mc_choices')
    op.drop_index(op.f('ix_flashcard_reviews_reviewed_at'), table_name='flashcard_reviews')
    op.drop_index(op.f('ix_flashcard_reviews_flashcard_id'), table_name='flashcard_reviews')
    op.drop_table('flashcard_reviews')
    op.drop_index(op.f('ix_quizzes_topic_id'), table_name='quizzes')
    op.drop_index(op.f('ix_quizzes_started_at'), table_name='quizzes')
    op.drop_table('quizzes')
    op.drop_index('ix_mc_questions_topic_difficulty', table_name='mc_questions')
    op.drop_table('mc_questions')
    op.drop_index('ix_flashcards_due_at', table_name='flashcards')
    op.drop_index(op.f('ix_flashcards_deck_id'), table_name='flashcards')
    op.drop_table('flashcards')
    op.drop_table('topics')
    op.drop_table('decks')
