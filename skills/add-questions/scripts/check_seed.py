"""Check the format of question seed files.

    python skills/add-questions/scripts/check_seed.py backend/migrations/seed/NN_name.sql [more files] [--links]

With --links it also opens every source, and reports pages that fail or lack the linked section. It
only notes a redirect.

A file that creates a topic must hold the topic's 25 questions. A file without a topic adds questions to an
existing one, so only the shares are checked.

It cannot tell whether an answer is right or a source supports it: another reader has to check that.
"""
import html
import re
import sys
import urllib.error
import urllib.parse
import urllib.request
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

PER_TOPIC = {"easy": 8, "medium": 9, "hard": 8}
MOST_LONGEST = 9 / 25     # share of questions in which the correct choice may be the longest one
KEY = re.compile(r"[a-z0-9]+(-[a-z0-9]+)*")
TOPIC = re.compile(r"INSERT INTO topics \(slug, title, (path|category|field, category), description\)\s*VALUES \('([^']+)'")
QUESTION = re.compile(
    r"SELECT id, '([^']+)', '(\w+)',\s*\$\$(.*?)\$\$,\s*\$\$(.*?)\$\$,\s*'([^']+)',\s*ARRAY\[.*?\]\s*"
    r"FROM topics WHERE slug = '([^']+)'\s*RETURNING id\s*\)(.*?)AS v\(position, text, is_correct\);", re.S)
ANCHOR = re.compile(r"""\b(?:id|name)\s*=\s*(?:"([^"]*)"|'([^']*)'|([^"'\s>]+))""", re.I)
CHOICE = re.compile(r"\((\d), \$\$(.*?)\$\$, (true|false)\)", re.S)


def check(path: Path) -> list[str]:
    sql = path.read_text(encoding="utf-8")
    problems = []
    topic = TOPIC.search(sql)
    if not topic and "INSERT INTO topics" in sql:
        problems.append("the topic must be written as `INSERT INTO topics (slug, title, path, description) VALUES ('slug', ...`")
    questions = QUESTION.findall(sql)
    path_list = re.search(r"\$\$, ARRAY\[([^\]]*)\], \$\$", sql.split("WITH q AS")[0])
    if topic and topic[1] == "path" and (not path_list or path_list[1].count("'") < 4):
        problems.append("the topic's path needs at least two headings")
    if not questions:
        return [*problems, "no questions found"]
    if len(questions) != sql.count("INSERT INTO mc_questions"):
        problems.append(f"only {len(questions)} of {sql.count('INSERT INTO mc_questions')} questions have the expected layout")

    levels, positions, longest, shortest = Counter(), Counter(), 0, 0
    for key, level, front, explanation, source, slug, body in questions:
        levels[level] += 1
        choices = CHOICE.findall(body)
        right = [c for c in choices if c[2] == "true"]
        if [c[0] for c in choices] != list("0123"):
            problems.append(f"{key}: needs four choices at positions 0 to 3")
        if len({c[1] for c in choices}) != len(choices):
            problems.append(f"{key}: two choices are the same")
        if len(right) != 1:
            problems.append(f"{key}: {len(right)} correct choices")
        else:
            positions[right[0][0]] += 1
            longest += len(right[0][1]) == max(len(c[1]) for c in choices)
            shortest += len(right[0][1]) == min(len(c[1]) for c in choices)
        if not KEY.fullmatch(key) or len(key) > 80:
            problems.append(f"{key}: a key is lower case words joined by hyphens, at most 80 characters")
        if not source.startswith("https://") or len(source) > 300 or " " in source:
            problems.append(f"{key}: the source must be one https link of at most 300 characters")
        if not front.strip() or len(explanation.strip()) < 20:
            problems.append(f"{key}: the question or its explanation is missing or too short")
        if "```" in front + explanation + body:
            problems.append(f"{key}: use single backticks, not a code block")
        if slug != (topic[2] if topic else questions[0][5]):
            problems.append(f"{key}: belongs to '{slug}', but a file holds one topic")

    for name, index in (("key", 0), ("question", 2)):
        for value, times in Counter(q[index] for q in questions).items():
            if times > 1:
                problems.append(f"repeated {name}: {value[:70]}")
    if "INSERT INTO topics" in sql and dict(levels) != PER_TOPIC:
        problems.append(f"difficulties are {dict(levels)}, expected {PER_TOPIC}")
    spread = [positions[p] for p in "0123"]
    if max(spread) - min(spread) > 1:
        problems.append(f"correct positions 0 to 3 are used {spread} times, expected an even spread")
    allowed = round(len(questions) * MOST_LONGEST)
    if longest > allowed:
        problems.append(f"the correct choice is the longest in {longest} questions, at most {allowed} allowed")
    print(f"{path.name}: {'new topic' if topic else 'adds to'} '{questions[0][5]}', {dict(levels)}, "
          f"correct positions {spread}, correct choice longest in {longest} and shortest in {shortest} of {len(questions)}")
    return problems


def open_page(url: str) -> tuple[str, str, bytes]:
    """(problem, final address, body) of a page; the problem is empty when it loads."""
    request = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0", "Accept": "text/html,*/*"})
    try:
        with urllib.request.urlopen(request, timeout=30) as response:
            return "", response.url, response.read()
    except (urllib.error.URLError, OSError, ValueError) as error:
        return str(error), url, b""


def check_links(path: Path) -> list[str]:
    sources = {q[0]: q[4] for q in QUESTION.findall(path.read_text(encoding="utf-8"))}
    pages = sorted({urllib.parse.urldefrag(source).url for source in sources.values()})
    with ThreadPoolExecutor(8) as pool:
        opened = dict(zip(pages, pool.map(open_page, pages), strict=True))
    problems = []
    for key, source in sources.items():
        page, anchor = urllib.parse.urldefrag(source)
        error, final, body = opened[page]
        if error:
            problems.append(f"{key}: {error}: {page}")
            continue
        if urllib.parse.urldefrag(final).url != page:
            print(f"  note: {key} redirects to {final}")
        if anchor and not body.startswith(b"%PDF"):
            found = ANCHOR.findall(body.decode("utf-8", "replace"))
            names = {html.unescape("".join(groups)) for groups in found}
            if not {anchor, urllib.parse.unquote(anchor), f"user-content-{anchor}"} & names:      # GitHub adds the prefix
                problems.append(f"{key}: no section #{anchor} in the page's HTML: {page}")
    return problems


def main() -> int:
    names = [a for a in sys.argv[1:] if a != "--links"]
    if not names:
        print(__doc__)
        return 2
    failed = False
    for name in names:
        problems = check(Path(name)) + (check_links(Path(name)) if "--links" in sys.argv else [])
        failed |= bool(problems)
        print(f"{'PROBLEMS' if problems else 'OK'}  {name}")
        for problem in problems:
            print(f"  - {problem}")
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
