"""List the questions flagged in the app, with everything needed to decide on a change. Read only.

Run it from the repository root with the backend's Python:
    backend/.venv/Scripts/python skills/question-feedback/scripts/list_flagged.py [--flag bad_wording] [--topic graph-dags]
(on Linux and macOS: backend/.venv/bin/python). It reads the same database as the app.
"""
import argparse
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "backend"))

from app.core.config import get_settings
from sqlalchemy import create_engine, text

FLAGS = ["too_hard", "too_easy", "irrelevant", "bad_wording"]
QUESTIONS = text("""
    SELECT q.id, t.slug, array_to_string(t.path || t.title, ' > ') AS heading, q.key, q.difficulty, q.front, q.explanation,
           q.source, q.feedback
    FROM mc_questions q JOIN topics t ON t.id = q.topic_id
    WHERE q.feedback <> '{}' AND NOT q.retired
      AND (CAST(:flag AS text) IS NULL OR CAST(:flag AS text) = ANY (q.feedback))
      AND (CAST(:topic AS text) IS NULL OR t.slug = :topic)
    ORDER BY t.path, t.title, q.id
""")
CHOICES = text("""
    SELECT c.position, c.text, c.is_correct, count(a.choice_id) AS picked
    FROM mc_choices c LEFT JOIN quiz_answers a ON a.choice_id = c.id
    WHERE c.question_id = :id GROUP BY c.id ORDER BY c.position
""")


def main() -> None:
    parser = argparse.ArgumentParser(description="List flagged questions")
    parser.add_argument("--flag", choices=FLAGS)
    parser.add_argument("--topic", help="topic slug")
    args = parser.parse_args()
    sys.stdout.reconfigure(encoding="utf-8")

    with create_engine(get_settings().database_url).connect() as conn:
        questions = conn.execute(QUESTIONS, {"flag": args.flag, "topic": args.topic}).all()
        for q in questions:
            choices = conn.execute(CHOICES, {"id": q.id}).all()
            answered = sum(c.picked for c in choices)
            right = sum(c.picked for c in choices if c.is_correct)
            print(f"[{', '.join(q.feedback)}] {q.heading}")
            print(f"{q.slug} / {q.key} ({q.difficulty}), right {right} of {answered}\n\n{q.front}")
            for c in choices:
                print(f"  {'*' if c.is_correct else ' '} {c.position}. {c.text}  (picked {c.picked})")
            print(f"\nWhy: {q.explanation}\nSource: {q.source}\n\n{'-' * 80}\n")
    counts = ", ".join(f"{flag} {sum(flag in q.feedback for q in questions)}" for flag in FLAGS)
    print(f"{len(questions)} flagged: {counts}")


if __name__ == "__main__":
    main()
