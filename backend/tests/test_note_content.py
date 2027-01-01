"""The shipped notes: what makes a topic's sections, sources, flashcards and section tests complete.

These read a database built from nothing by the migrations, because the shared test database has its decks emptied."""
import re
from collections.abc import Iterator

import pytest
from sqlalchemy import create_engine, text
from sqlalchemy.engine import Engine, make_url

from app.db import migrate

NAME = "reviser_test_notes"


@pytest.fixture(scope="module")
def shipped(database_url: str) -> Iterator[Engine]:
    url = make_url(database_url)
    admin = create_engine(url.set(database="postgres"), isolation_level="AUTOCOMMIT")
    with admin.connect() as conn:
        conn.execute(text(f'DROP DATABASE IF EXISTS "{NAME}" WITH (FORCE)'))
        conn.execute(text(f'CREATE DATABASE "{NAME}"'))
    url = url.set(database=NAME)
    engine = create_engine(url)
    try:
        migrate.upgrade(url.render_as_string(hide_password=False))
        yield engine
    finally:
        engine.dispose()
        with admin.connect() as conn:
            conn.execute(text(f'DROP DATABASE "{NAME}" WITH (FORCE)'))
        admin.dispose()


def rows(engine: Engine, sql: str) -> list:
    with engine.connect() as conn:
        return list(conn.execute(text(sql)).all())


def test_topics_with_notes_have_four_to_six_sections(shipped: Engine):
    counts = dict(rows(shipped, "SELECT t.slug, count(*) FROM note_sections s JOIN topics t ON t.id = s.topic_id GROUP BY 1"))
    assert len(counts) >= 11
    assert all(4 <= n <= 6 for n in counts.values()), counts


def test_every_question_of_a_topic_with_notes_has_a_section(shipped: Engine):
    assert rows(shipped, "SELECT key FROM mc_questions WHERE NOT retired AND section_id IS NULL "
                         "AND topic_id IN (SELECT topic_id FROM note_sections)") == []


def test_every_section_has_enough_questions(shipped: Engine):
    assert rows(shipped, """SELECT s.key, count(q.id) FROM note_sections s
                            LEFT JOIN mc_questions q ON q.section_id = s.id AND NOT q.retired
                            GROUP BY s.id HAVING count(q.id) < 4""") == []


def test_source_numbers_match_the_listed_sources(shipped: Engine):
    listed = rows(shipped, "SELECT s.key, s.body, array_agg(n.number ORDER BY n.number) FROM note_sections s "
                           "JOIN note_sources n ON n.section_id = s.id GROUP BY s.id")
    assert len(listed) == rows(shipped, "SELECT count(*) FROM note_sections")[0][0]
    for key, body, numbers in listed:
        prose = re.sub(r"```.*?```|`[^`]*`|\$\$.*?\$\$|\$[^$]*\$", "", body, flags=re.S)      # an index in d[4][3] is no source
        assert sorted({int(n) for n in re.findall(r"\[(\d+)\]", prose)}) == numbers, key


def test_every_section_has_three_to_five_cards_in_its_topics_deck(shipped: Engine):
    assert rows(shipped, "SELECT s.key, count(c.id) FROM note_sections s LEFT JOIN flashcards c ON c.section_id = s.id "
                         "GROUP BY s.id HAVING count(c.id) NOT BETWEEN 3 AND 5") == []
    assert rows(shipped, """SELECT c.key FROM flashcards c
                            JOIN note_sections s ON s.id = c.section_id JOIN decks d ON d.id = c.deck_id
                            WHERE d.topic_id IS DISTINCT FROM s.topic_id OR NOT d.managed
                            OR c.source IS NULL OR c.due_at IS NOT NULL""") == []


def test_only_programming_notes_hold_code(shipped: Engine):
    assert rows(shipped, "SELECT s.key FROM note_sections s JOIN topics t ON t.id = s.topic_id "
                         "WHERE t.path[1] <> 'Programming' AND s.body LIKE '%`%'") == []
    assert rows(shipped, """SELECT c.key FROM flashcards c
                            JOIN note_sections s ON s.id = c.section_id JOIN topics t ON t.id = s.topic_id
                            WHERE t.path[1] <> 'Programming' AND c.front || c.back LIKE '%`%'""") == []
