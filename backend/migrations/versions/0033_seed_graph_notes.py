"""seed the notes of 5 graph topics

Revision ID: 0033
Revises: 0032
"""
from pathlib import Path

import sqlalchemy as sa
from alembic import op

revision = "0033"
down_revision = "0032"
branch_labels = None
depends_on = None

SEED_DIR = Path(__file__).resolve().parents[1] / "seed"
TOPICS = {      # topic slug -> its seed file
    "graph-fundamentals": "122_notes_graph_fundamentals.sql",
    "graph-traversal": "123_notes_graph_traversal.sql",
    "graph-dags": "124_notes_graph_dags.sql",
    "graph-shortest-paths": "125_notes_graph_shortest_paths.sql",
    "graph-connectivity": "126_notes_graph_connectivity.sql",
}
WITH_NOTES = f"SELECT id FROM topics WHERE slug IN ({', '.join(repr(slug) for slug in TOPICS)})"

QUESTIONS = [      # corrected questions: topic, key, column, old text, new text
    ("graph-traversal", "python-deque-for-bfs", "front",
     "A Python breadth-first search uses a list as its queue and calls `queue.pop(0)`. Why is `collections.deque` with `popleft()` a better choice?",
     "A breadth-first search keeps its queue in a plain array and always takes out the first item. Why is a queue built for removal at the front a better choice?"),
    ("graph-traversal", "python-deque-for-bfs", "explanation",
     "Removing the first item of a list makes Python move all the others along, which costs `O(n)` each time. A `deque` is built for fast appends and pops at both ends.",
     "When the first item of an array is removed, all the others move up one place, which costs `O(n)` each time. A queue built for the purpose adds at one end and removes at the other without moving anything else."),
    ("graph-traversal", "deep-recursion-explicit-stack", "front",
     "A recursive depth-first search in Python works on small graphs, but raises `RecursionError` on a graph that is one long path of 100,000 vertices. What is the most reliable fix?",
     "A recursive depth-first search works on small graphs, but the call stack overflows on a graph that is one long path of 100,000 vertices. What is the most reliable fix?"),
    ("graph-traversal", "deep-recursion-explicit-stack", "explanation",
     "On a long path the recursion is as deep as the path, far beyond Python's default limit. Raising the limit a lot can crash the interpreter, while a stack kept in a list is limited only by memory.",
     "On a long path the recursion is as deep as the path, and the space for nested calls is limited. A stack that the program keeps as ordinary data is limited only by memory."),
    ("graph-connectivity", "new-edge-strong-components", "source",
     "https://walkccc.me/CLRS/Chap22/22.5/#225-1",
     "https://arxiv.org/pdf/1105.2397#page=26"),
    ("graph-traversal", "python-deque-for-bfs", "source",
     "https://docs.python.org/3/library/collections.html#deque-objects",
     "https://www.cs.usfca.edu/~srollins/courses/cs112-f07/web/notes/queues.html"),
]

CHOICES = [      # corrected choices: topic, key, position, old text, new text
    ("graph-traversal", "python-deque-for-bfs", 0,
     "`pop(0)` removes the newest item, so the search would become depth-first",
     "Taking out the first item removes the newest one, so the search would become depth-first"),
    ("graph-traversal", "python-deque-for-bfs", 1,
     "A list cannot hold vertices that are strings or tuples, while a `deque` can hold any type",
     "An array can only hold vertices that are numbers, while a proper queue can hold any type"),
    ("graph-traversal", "python-deque-for-bfs", 2,
     "`pop(0)` shifts every remaining item, while `popleft()` takes constant time",
     "Taking the first item out of an array shifts every remaining item, while a proper queue takes constant time"),
    ("graph-traversal", "python-deque-for-bfs", 3,
     "A `deque` drops repeated vertices, so no visited marks are needed",
     "A proper queue drops repeated vertices, so no visited marks are needed"),
    ("graph-traversal", "deep-recursion-explicit-stack", 3,
     "Rewrite it as a loop that keeps its own stack in a list",
     "Rewrite it as a loop that keeps its own stack as ordinary data"),
    ("graph-dags", "transitive-reduction-purpose", 2,
     "Edges that would create a cycle if their direction were reversed",
     "Edges that lead to a vertex which already has another incoming edge"),
]
SET_QUESTION = {column: sa.text(f"UPDATE mc_questions q SET {column} = :new FROM topics t "
                                "WHERE t.id = q.topic_id AND t.slug = :topic AND q.key = :key")
                for column in ("front", "explanation", "source")}
SET_CHOICE = sa.text("UPDATE mc_choices c SET text = :new FROM mc_questions q JOIN topics t ON t.id = q.topic_id "
                     "WHERE q.id = c.question_id AND t.slug = :topic AND q.key = :key AND c.position = :position")


def upgrade() -> None:
    raw = op.get_bind().connection.driver_connection      # the raw driver runs a file with many statements
    for name in TOPICS.values():
        raw.execute((SEED_DIR / name).read_text(encoding="utf-8"))
    for topic, key, column, _old, new in QUESTIONS:
        op.execute(SET_QUESTION[column].bindparams(topic=topic, key=key, new=new))
    for topic, key, position, _old, new in CHOICES:
        op.execute(SET_CHOICE.bindparams(topic=topic, key=key, position=position, new=new))


def downgrade() -> None:
    for topic, key, column, old, _new in QUESTIONS:
        op.execute(SET_QUESTION[column].bindparams(topic=topic, key=key, new=old))
    for topic, key, position, old, _new in CHOICES:
        op.execute(SET_CHOICE.bindparams(topic=topic, key=key, position=position, new=old))
    op.execute(f"DELETE FROM decks WHERE topic_id IN ({WITH_NOTES})")      # their cards and reviews go with them
    op.execute(f"UPDATE mc_questions SET section_id = NULL WHERE topic_id IN ({WITH_NOTES})")
    op.execute(f"DELETE FROM note_sections WHERE topic_id IN ({WITH_NOTES})")
