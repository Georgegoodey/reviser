"""The shipped multiple choice questions: the checks that make them trustworthy to learn from."""
from collections import Counter

from sqlalchemy import text

from app.db.database import Database


def _rows(db: Database, sql: str):
    with db.engine.connect() as conn:
        return conn.execute(text(sql)).all()


def test_the_whole_bank_is_loaded(db: Database):
    assert _rows(db, "SELECT count(*) FROM mc_questions")[0][0] >= 2430


def test_every_question_has_four_choices_and_one_correct(db: Database):
    bad = _rows(db, """SELECT question_id FROM mc_choices GROUP BY question_id
                       HAVING count(*) <> 4 OR count(*) FILTER (WHERE is_correct) <> 1""")
    assert bad == []
    no_choices = _rows(db, "SELECT id FROM mc_questions WHERE id NOT IN (SELECT question_id FROM mc_choices)")
    assert no_choices == []


def test_every_question_has_a_source_and_an_explanation(db: Database):
    assert _rows(db, "SELECT id FROM mc_questions WHERE source !~ '^https://[^ ]+$' OR length(explanation) < 20") == []


def test_difficulties_are_mixed_in_every_topic(db: Database):
    per_topic: dict[str, Counter] = {}
    for slug, difficulty, n in _rows(db, """SELECT t.slug, q.difficulty, count(*) FROM mc_questions q
                                            JOIN topics t ON t.id = q.topic_id GROUP BY 1, 2"""):
        per_topic.setdefault(slug, Counter())[difficulty] = n
    assert len(per_topic) >= 97
    for slug, counts in per_topic.items():
        assert sum(counts.values()) >= 20, slug
        assert set(counts) == {"easy", "medium", "hard"}, slug


def test_correct_answers_are_spread_over_all_positions(db: Database):
    counts = Counter(p for (p,) in _rows(db, "SELECT position FROM mc_choices WHERE is_correct"))
    total = sum(counts.values())
    assert set(counts) == {0, 1, 2, 3}
    assert all(0.15 < n / total < 0.35 for n in counts.values()), counts


def test_every_topic_sits_under_named_headings(db: Database):
    assert _rows(db, "SELECT slug FROM topics WHERE cardinality(path) < 2 OR 'Other' = ANY(path) OR '' = ANY(path)") == []


def test_a_heading_appears_in_one_place(db: Database):
    parents: dict[str, set[tuple[str, ...]]] = {}
    for (path,) in _rows(db, "SELECT path FROM topics"):
        for depth, heading in enumerate(path):
            parents.setdefault(heading, set()).add(tuple(path[:depth]))
    assert {h: p for h, p in parents.items() if len(p) > 1} == {}


def test_dotnet_is_nested_under_programming(db: Database):
    (path,) = _rows(db, "SELECT path FROM topics WHERE slug = 'aspnet-web-apis'")[0]
    assert path == ["Programming", ".NET and C#", "ASP.NET Core"]


def test_no_question_is_asked_twice(db: Database):
    assert _rows(db, "SELECT front FROM mc_questions GROUP BY front HAVING count(*) > 1") == []


def test_questions_are_about_principles_not_one_project(db: Database):
    banned = ("lettings", "dashboard")
    for (front, explanation) in _rows(db, "SELECT front, explanation FROM mc_questions"):
        assert not any(b in (front + explanation).lower() for b in banned), front
    assert _rows(db, "SELECT 1 FROM topics WHERE source_project IS NOT NULL") == []
