"""Check the format of seed files that hold a topic's notes.

    python skills/write-notes/scripts/check_notes.py backend/migrations/seed/NN_notes_name.sql [more files] [--code] [--links]

Code is refused unless --code is given: only Programming topics may hold it. With --links it also opens every
source, and reports pages that fail or lack the linked section.

It cannot tell whether a claim is right, a source supports it, or the notes are enough to answer the questions:
another reader has to check that.
"""
import html
import re
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from urllib.parse import unquote, urldefrag

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "add-questions" / "scripts"))
from check_seed import ANCHOR, KEY, open_page  # noqa: E402

WORDS = range(300, 701)
CARDS = range(3, 6)
FEWEST_QUESTIONS = 4
SECTIONS = range(4, 7)

DECK = re.compile(r"INSERT INTO decks \(slug, title, description, managed, topic_id\)\s*SELECT 'learn-' \|\| slug, title, .*?, true, id FROM topics "
                  r"WHERE slug = '([^']+)';", re.S)
SECTION = re.compile(
    r"SELECT id, '([^']+)', (\d+), \$\$(.*?)\$\$, \$note\$(.*?)\$note\$\s*FROM topics WHERE slug = '([^']+)'\s*RETURNING id, topic_id\s*\)"
    r"(.*?)UPDATE mc_questions q SET section_id = s\.id FROM s\s*WHERE q\.topic_id = s\.topic_id AND q\.key IN \((.*?)\);", re.S)
SOURCE = re.compile(r"\((\d+), \$\$(.*?)\$\$, '([^']+)'\)")
FENCED = re.compile(r"^```.*?^```$", re.S | re.M)
FORMULA = re.compile(r"^\$\$\n.*?\n\$\$$|\$[^$\n]+\$", re.S | re.M)      # a block on lines of its own, or inside a line
CARD = re.compile(r"\('([^']+)', \$card\$(.*?)\$card\$, \$card\$(.*?)\$card\$, '([^']+)'\)", re.S)


def words(body: str) -> int:
    """Words to read. A formula counts as one, and so does a block of code."""
    body = FORMULA.sub(" x ", FENCED.sub(" x ", body))
    return len(re.findall(r"[A-Za-z0-9][\w'’.,-]*", body))


def plain(body: str) -> str:
    """The text without its code and formulas."""
    return FORMULA.sub("x", re.sub(r"`[^`\n]*`", "x", FENCED.sub("", body)))


def text_problems(text: str) -> list[str]:
    """Slips in Markdown that the app would show wrongly. `text` has no code or formulas left in it."""
    problems = []
    if "$" in text:
        problems.append("a $ is not part of a formula: is one unclosed, or a $$ not on a line of its own?")
    if "`" in text or "~~~" in text:
        problems.append("a code mark is unclosed, or not written with ```")
    if re.search(r"</?[a-z][^<>\n]*>|<!--", text, re.I):
        problems.append("holds an HTML tag, which is shown as plain text")
    before = ""
    for line in text.split("\n"):
        for what, start in (("list", r"\s*(?:[-*]|\d+\.) "), ("table", r"\s*\|")):
            if re.match(start, line) and before.strip() and not re.match(start, before) and not before.startswith("  "):
                problems.append(f"no blank line before a {what}: {line.strip()[:40]}")
        before = line
    return problems


def check(path: Path, code: bool) -> list[str]:
    sql = path.read_text(encoding="utf-8")
    problems = []
    deck = DECK.search(sql)
    if not deck:
        problems.append("the topic's deck is missing, or not written as in the skill")
    sections = SECTION.findall(sql)
    if len(sections) != sql.count("INSERT INTO note_sections"):
        problems.append(f"only {len(sections)} of {sql.count('INSERT INTO note_sections')} sections have the expected layout")
    if len(sections) not in SECTIONS:
        problems.append(f"{len(sections)} sections, expected {SECTIONS[0]} to {SECTIONS[-1]}")
    if [int(s[1]) for s in sections] != list(range(len(sections))):
        problems.append("positions must count up from 0")

    questions, cards, keys = Counter(), Counter(), Counter()
    for key, _, title, body, slug, rest, question_list in sections:
        def problem(text: str, key: str = key) -> None:
            problems.append(f"{key}: {text}")
        keys[key] += 1
        if deck and slug != deck[1]:
            problem(f"belongs to '{slug}', but the deck to '{deck[1]}'")
        if not KEY.fullmatch(key) or len(key) > 80 or not title.strip():
            problem("a key is at most 80 characters, lower case words joined by hyphens, and a section needs a title")
        count = words(body)
        if count not in WORDS:
            problem(f"{count} words, expected {WORDS[0]} to {WORDS[-1]}")
        text = plain(body)
        for slip in text_problems(text):
            problem(slip)
        if re.search(r"^#{1,2} |^#{4,} ", text, re.M):
            problem("headings inside a section start with ###")

        sources = SOURCE.findall(rest)
        numbers = [int(n) for n, _, _ in sources]
        used = {int(n) for n in re.findall(r"\[(\d+)\](?!\()", text)}
        if not sources or numbers != list(range(1, len(numbers) + 1)):
            problem("sources must be numbered from 1")
        if used != set(numbers):
            problem(f"the text refers to sources {sorted(used)}, but {numbers} are listed")
        if re.search(r"\]\[", text):
            problem("put a space between two source numbers")

        found = CARD.findall(rest)
        rows = re.search(r"JOIN decks d .*?\(VALUES\n(.*?)\n  \) AS v\(key, front, back, source\)", rest, re.S)
        if len(found) not in CARDS or not rows or CARD.sub("", rows[1]).strip(" ,\n"):
            problem(f"{len(found)} flashcards with the expected layout, expected {CARDS[0]} to {CARDS[-1]}")
        if ", true, v.front, v.back, v.source, NULL" not in rest:
            problem("a card's due date must be set to NULL")
        cards.update(card[0] for card in found)
        for url in [u for _, _, u in sources] + [card[3] for card in found]:
            if not url.startswith("https://") or len(url) > 300 or " " in url:
                problem(f"not one https link of at most 300 characters: {url}")
        for card, front, back, _ in found:
            if not KEY.fullmatch(card) or len(card) > 80:
                problem(f"a card's key is at most 80 characters, lower case words joined by hyphens: {card}")
            if not front.strip() or not back.strip():
                problem(f"{card}: a side is empty")
            for slip in text_problems(plain(front)) + text_problems(plain(back)):
                problem(f"{card}: {slip}")
        if not code and ("`" in body or re.search(r"^~~~|\n\n    \S", body, re.M) or any("`" in card[1] + card[2] for card in found)):
            problem("holds code, which only Programming topics may (--code)")

        named = re.findall(r"'([^']+)'", question_list)
        questions.update(named)
        if len(named) < FEWEST_QUESTIONS:
            problem(f"{len(named)} questions, expected at least {FEWEST_QUESTIONS}")
        print(f"  {key}: {count} words, {len(sources)} sources, {len(found)} cards, {len(named)} questions")
    for what, counter in (("section key", keys), ("question", questions), ("card key", cards)):
        problems += [f"repeated {what}: {name}" for name, times in counter.items() if times > 1]
    return problems


def check_links(path: Path) -> list[str]:
    sql = path.read_text(encoding="utf-8")
    urls = sorted({u for _, _, u in SOURCE.findall(sql)} | {c[3] for c in CARD.findall(sql)})
    pages = sorted({urldefrag(u).url for u in urls})
    with ThreadPoolExecutor(8) as pool:
        opened = dict(zip(pages, pool.map(open_page, pages), strict=True))
    problems = []
    for url in urls:
        page, anchor = urldefrag(url)
        error, _, body = opened[page]
        if error:
            problems.append(f"{error}: {page}")
        elif anchor and not body.startswith(b"%PDF"):
            names = {html.unescape("".join(groups)) for groups in ANCHOR.findall(body.decode("utf-8", "replace"))}
            if not {anchor, unquote(anchor), f"user-content-{anchor}"} & names:      # GitHub adds the prefix
                problems.append(f"no section #{anchor} in the page's HTML: {page}")
    return problems


def main() -> int:
    names = [a for a in sys.argv[1:] if not a.startswith("--")]
    if not names:
        print(__doc__)
        return 2
    failed = False
    for name in names:
        print(name)
        problems = check(Path(name), "--code" in sys.argv) + (check_links(Path(name)) if "--links" in sys.argv else [])
        failed |= bool(problems)
        print(f"{'PROBLEMS' if problems else 'OK'}  {name}")
        for problem in problems:
            print(f"  - {problem}")
    return int(failed)


if __name__ == "__main__":
    sys.exit(main())
