INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'python-pytest';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'first-tests', 0, $$Writing tests$$, $note$Read the notes on programming basics first. These notes use functions, variables, conditions, lists and dictionaries without explaining them again.

A change to a program can break something that worked before. A **test** is a small function that calls your code and checks the result. Tests that run after every change show a new bug soon after it was made, while it is still easy to find. [1] **pytest** is a tool that finds and runs tests written in Python. These notes describe version 9.

### A first test

A file of Python code is called a **module**. [2] The module `prices.py` holds a function with a bug:

```python
def after_discount(price, percent):
    return price - percent
```

A second module, `test_prices.py`, tests it:

```python
from prices import after_discount

def test_no_discount():
    assert after_discount(50, 0) == 50

def test_ten_percent():
    assert after_discount(50, 10) == 45
```

The `import` line makes a function from another module usable here. [2] `assert` is followed by a condition. If the condition is true, nothing happens. If it is false, the test fails. [3]

You do not call the tests yourself. Type `pytest` in a terminal, the window for typing commands. It looks for files named `test_*.py` or `*_test.py`, where `*` stands for any text, and runs the functions in them whose names start with `test`. [4] This is part of what it shows:

```text
test_prices.py .F
>       assert after_discount(50, 10) == 45
E       assert 40 == 45
1 failed, 1 passed in 0.16s
```

The dot is a test that passed, and `F` is one that failed. The code took away 10 instead of 10 percent.

### Testing for an error

Python reports an error by **raising an exception**, which has a type and usually a message. Your own code can do so with `raise`. [5]

```python
import pytest

def ticket_price(age):
    if age < 0:
        raise ValueError('age must be 0 or more')
    return 12

def test_negative_age():
    with pytest.raises(ValueError, match='must be 0'):
        ticket_price(-3)
```

`with` opens a block that `pytest.raises` watches. The test passes only if the block raises an exception of that type. [6]

`match` also checks the message. Its value is a **regular expression**: a pattern that describes text. pytest looks for it with Python's `re.search`, so it may match any part of the message and need not cover all of it. [6] Most characters in a pattern stand for themselves, but some, such as `.`, `+` and `(`, have a special meaning. [7] To search for a text exactly as written, pass it through `re.escape` first. [8]

### Check what the code does, not how

A **class** bundles data with functions that work on it. [9] Other code uses a class, or a module, through its public functions. Test those, and compare what they give back. If you then rewrite the inside and the results stay the same, the tests normally stay the same too. A test that checks inner steps breaks at every rewrite, even when nothing is wrong. [10]

### Many small tests, few broad ones

A small test checks one function. A broad test drives the whole program, as a user would. Broad tests are usually slower to run, cost more to write, and break more easily. So the common advice, the **test pyramid**, is many small tests and few broad ones. [11]

### Tests must not depend on each other

```python
basket = []

def test_add():
    basket.append('pear')
    assert basket == ['pear']

def test_starts_empty():
    assert basket == []
```

Run alone, `test_starts_empty` passes. After `test_add` it fails, because the pear is still in the list. A test that sometimes passes and sometimes fails is called **flaky**. Broadly, the reason is that it relies on something it does not control, such as data that another test left behind. Another order, or extra tools that run tests in parallel, can then change the result. pytest itself runs tests one after another. [12] Flaky tests do harm: people stop trusting failures, and overlook real ones. [12]$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Martin Fowler: Eradicating Non-Determinism in Tests$$, 'https://martinfowler.com/articles/nonDeterminism.html'),
    (2, $$Python documentation: Modules$$, 'https://docs.python.org/3/tutorial/modules.html#tut-modules'),
    (3, $$pytest documentation: Create your first test$$, 'https://docs.pytest.org/en/stable/getting-started.html#create-your-first-test'),
    (4, $$pytest documentation: Conventions for Python test discovery$$, 'https://docs.pytest.org/en/stable/explanation/goodpractices.html#test-discovery'),
    (5, $$Python documentation: Raising exceptions$$, 'https://docs.python.org/3/tutorial/errors.html#tut-raising'),
    (6, $$pytest documentation: Assertions about expected exceptions$$, 'https://docs.pytest.org/en/stable/how-to/assert.html#assertions-about-expected-exceptions'),
    (7, $$Python documentation: Regular expression HOWTO, matching characters$$, 'https://docs.python.org/3/howto/regex.html#matching-characters'),
    (8, $$pytest documentation: pytest.raises$$, 'https://docs.pytest.org/en/stable/reference/reference.html#pytest.raises'),
    (9, $$Python documentation: Classes$$, 'https://docs.python.org/3/tutorial/classes.html#tut-classes'),
    (10, $$Google Testing Blog: Test Behavior, Not Implementation$$, 'https://testing.googleblog.com/2013/08/testing-on-toilet-test-behavior-not.html'),
    (11, $$Martin Fowler: Test Pyramid$$, 'https://martinfowler.com/bliki/TestPyramid.html'),
    (12, $$pytest documentation: Flaky tests$$, 'https://docs.pytest.org/en/stable/explanation/flaky.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('false-assert', $card$What happens to a pytest test when the condition after an `assert` is false?$card$, $card$The test fails.$card$, 'https://docs.pytest.org/en/stable/getting-started.html#create-your-first-test'),
    ('how-tests-are-found', $card$How does pytest recognise a test function?$card$, $card$By its name, which starts with `test`, in a file named `test_*.py` or `*_test.py`.$card$, 'https://docs.pytest.org/en/stable/explanation/goodpractices.html#test-discovery'),
    ('raises-without-exception', $card$What happens to a test when the block under `pytest.raises` raises nothing?$card$, $card$It fails, because the expected exception did not come.$card$, 'https://docs.pytest.org/en/stable/reference/reference.html#pytest.raises'),
    ('harm-of-flaky-tests', $card$Why does a flaky test do harm?$card$, $card$People stop trusting failures, and overlook real ones.$card$, 'https://docs.pytest.org/en/stable/explanation/flaky.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('raises-match-is-regex-search', 'test-behaviour-not-implementation', 'test-pyramid', 'flaky-test-shared-state');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'fixtures', 1, $$Fixtures: setup and cleanup$$, $note$Many tests need the same things before they can start: a list with some items in it, a file, a connection to a database. Copying those lines into every test is clumsy, and sharing one variable lets tests disturb each other. A **fixture** is a function that prepares something for tests. [1]

### Asking for a fixture

```python
import pytest

@pytest.fixture
def basket():
    return ['pear', 'plum']

def test_add(basket):
    basket.append('fig')
    assert len(basket) == 3

def test_contents(basket):
    assert basket == ['pear', 'plum']
```

The line that starts with `@` is a **decorator**. It stands directly above a function and changes how the function is treated: here, it tells pytest that `basket` is a fixture. [1]

A test asks for a fixture by using the fixture's name as a parameter. pytest sees the name, runs the fixture, and passes the result to the test. [2] Both tests pass, in any order. The fixture runs once for each of them, so the fig that one test adds is not in the other test's list. [3]

### Cleaning up

The work before a test is called **setup**, and the work after it is called **teardown**. A `return` ends a function, so nothing below it could clean up. A fixture with teardown uses `yield` in its place. The fixture runs as far as the `yield` and hands over the value. It waits there during the test, and then runs the lines below the `yield`. [4] They run whether the test passed or failed. [5]

```python
import pytest

@pytest.fixture
def pan():
    print('fetch pan')
    yield 'pan'
    print('wash pan')

@pytest.fixture
def soup(pan):
    print('cook soup')
    yield 'soup in ' + pan
    print('pour soup away')

def test_soup(soup):
    print('taste')
    assert soup == 'soup in pan'
```

pytest normally hides what a passing test prints. With `pytest -s`, it lets this through (the dot for the passed test is left out here):

```text
fetch pan
cook soup
taste
pour soup away
wash pan
```

`soup` asks for `pan`, so `pan` is set up first. Teardown goes the other way.

**Teardown always runs in the reverse order of setup: the fixture that was set up last is torn down first.** [4] The pan must still exist while the soup is poured away. When a test lists several fixtures that do not ask for each other, pytest normally sets them up from left to right, so the rightmost is torn down first. [6] If the order matters, do not rely on the list: let one fixture ask for the other. [7]

### How long a fixture lives

The **scope** of a fixture says how long one value is kept. [8]

| Scope | The value is kept until the end of |
| --- | --- |
| `function`, the default | the test |
| `class` | the last test in a class of tests |
| `module` | the last test in the file |
| `package` | the last test in a folder of tests and the folders below it |
| `session` | the whole run |

Without a scope, every test gets a value of its own. A wider scope must be asked for, as in `@pytest.fixture(scope='module')`. Tests then share one value, which saves time when the setup is slow. [9]

### The usual mistakes

- **Sharing something that tests change.** With `scope='module'`, the fig added to `basket` above would still be there in the next test.
- **Asking for something that lives less long.** A fixture may ask for fixtures with the same scope or a wider one, but never for one with a narrower scope. [10] Suppose a `module` fixture asked for a `function` fixture. After the first test, the value would be gone, while the fixture that depends on it lived on. pytest reports this as an error, `ScopeMismatch`. The other direction is fine: what a fixture depends on must last at least as long as the fixture does.$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$pytest documentation: What fixtures are$$, 'https://docs.pytest.org/en/stable/explanation/fixtures.html#what-fixtures-are'),
    (2, $$pytest documentation: Requesting fixtures$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#requesting-fixtures'),
    (3, $$pytest documentation: Fixtures are reusable$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#fixtures-are-reusable'),
    (4, $$pytest documentation: Yield fixtures$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#yield-fixtures-recommended'),
    (5, $$pytest documentation: pytest.fixture$$, 'https://docs.pytest.org/en/stable/reference/reference.html#pytest.fixture'),
    (6, $$pytest documentation: Note on finalizer order$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#note-on-finalizer-order'),
    (7, $$pytest documentation: Fixture instantiation order$$, 'https://docs.pytest.org/en/stable/reference/fixtures.html#fixture-instantiation-order'),
    (8, $$pytest documentation: Fixture scopes$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#fixture-scopes'),
    (9, $$pytest documentation: Sharing fixtures across classes, modules, packages or session$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#scope-sharing-fixtures-across-classes-modules-packages-or-session'),
    (10, $$pytest documentation: Using fixtures from a fixture function$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#modularity-using-fixtures-from-a-fixture-function')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('what-a-fixture-is', $card$In pytest, what is a fixture?$card$, $card$A function that prepares something for tests.$card$, 'https://docs.pytest.org/en/stable/explanation/fixtures.html#what-fixtures-are'),
    ('asking-for-a-fixture', $card$How does a pytest test ask for a fixture?$card$, $card$It uses the fixture's name as a parameter.$card$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#requesting-fixtures'),
    ('teardown-after-failure', $card$Does a pytest fixture's teardown run when the test has failed?$card$, $card$Yes. It runs whatever the outcome of the test.$card$, 'https://docs.pytest.org/en/stable/reference/reference.html#pytest.fixture'),
    ('fixture-asking-for-fixture', $card$Fixture `a` asks for fixture `b`. Which one does pytest set up first?$card$, $card$`b`, because `a` needs its value.$card$, 'https://docs.pytest.org/en/stable/reference/fixtures.html#fixtures-of-the-same-order-execute-based-on-dependencies'),
    ('why-a-wider-scope', $card$What do you gain by giving a pytest fixture a wider scope?$card$, $card$Time: a slow setup runs once, and several tests share the value.$card$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#scope-sharing-fixtures-across-classes-modules-packages-or-session')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('fixture-default-scope', 'yield-fixture-cleanup', 'fixture-teardown-order', 'fixture-scope-dependency-direction');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'shared-built-in-fixtures', 2, $$Shared and built-in fixtures$$, $note$A fixture written in a test file can be used by the tests in that file. Often a whole folder of tests needs the same one. pytest has a place for fixtures that are shared, and it brings some fixtures of its own.

### Sharing fixtures with `conftest.py`

Put a shared fixture in a file called `conftest.py`. Every test in the same folder, and in the folders below it, can then ask for the fixture by name. You do not import it, because pytest finds the file by itself. [1]

```text
shop/
    conftest.py
    test_total.py
    export/
        conftest.py
        test_label.py
```

Here `shop/conftest.py` holds:

```python
import pytest

@pytest.fixture
def prices():
    return {'tea': 2}
```

And `shop/export/conftest.py` holds a fixture with the same name:

```python
import pytest

@pytest.fixture
def prices(prices):
    prices['tea'] = 3
    return prices
```

This is allowed. pytest looks for a fixture from the test outwards: first in the test's own file, then in the `conftest.py` beside it, then in the folder above, and so on. It uses the first one that it finds. It never looks down into other folders. [1] So the nearest fixture wins, and it is said to **override** the one further away. A test in `test_total.py` gets `{'tea': 2}`, and a test in `test_label.py` gets `{'tea': 3}`.

The fixture in `export` has a parameter with its own name. That parameter means the fixture that it overrides, so it can start from the value of the outer one. [2]

### A folder for each test: `tmp_path`

A test of code that writes files needs a place to write. If tests share one fixed place, a file left by one of them can change the result of another. The built-in fixture `tmp_path` gives each test function a new, empty folder on the disk, which no other test gets. [3]

```python
def save_note(folder, text):
    path = folder / 'note.txt'
    path.write_text(text)

def test_save_note(tmp_path):
    save_note(tmp_path, 'buy milk')
    saved = tmp_path / 'note.txt'
    assert saved.read_text() == 'buy milk'
```

The value is not a string. It is a `Path`, a type from Python's `pathlib` module that stands for the place of a file or folder. [3] Between a `Path` and a name, `/` does not divide: it gives the place of that name inside the folder. [4] `write_text` and `read_text` write and read the file there. You need not delete anything: by default, pytest keeps the folders of the last three runs, so that you can look into them, and removes older ones. [3]

### Checking what was printed: `capsys` and `capfd`

Some code shows its result instead of returning it. To check that, a test must catch the output. Output can take two ways:

- `print` hands its text to a Python object, `sys.stdout`. Error messages go to a second one, `sys.stderr`. [5]
- Below them, the operating system knows each open file or stream by a small number, its **file descriptor**. Number 1 is normal output and number 2 is for errors. [6] Another program that your code starts, or a library written in C, writes straight to these numbers and never touches `sys.stdout`.

`capsys` catches only what goes through the two Python objects. `capfd` catches at the level of the numbers, so it gets what other programs write as well as what Python prints. [7]

```python
import os

def test_with_capsys(capsys):
    os.system('echo hello')
    assert capsys.readouterr().out == ''

def test_with_capfd(capfd):
    os.system('echo hello')
    assert 'hello' in capfd.readouterr().out
```

`os.system` starts another program, here `echo`, which writes `hello`. Both tests pass: `capsys` caught nothing, and `capfd` caught the word. `readouterr()` gives what was caught so far, with normal output in `.out` and errors in `.err`. [7]

**The usual mistake** is to use `capsys` for such a program, and to conclude from the empty text that it wrote nothing.$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$pytest documentation: conftest.py, sharing fixtures across multiple files$$, 'https://docs.pytest.org/en/stable/reference/fixtures.html#conftest-py-sharing-fixtures-across-multiple-files'),
    (2, $$pytest documentation: Override a fixture on a directory level$$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#override-a-fixture-on-a-directory-conftest-level'),
    (3, $$pytest documentation: Temporary directories and files$$, 'https://docs.pytest.org/en/stable/how-to/tmp_path.html#the-tmp-path-fixture'),
    (4, $$Python documentation: pathlib, operators$$, 'https://docs.python.org/3/library/pathlib.html#operators'),
    (5, $$Python documentation: sys.stdout and sys.stderr$$, 'https://docs.python.org/3/library/sys.html#sys.stdout'),
    (6, $$Python documentation: File descriptor operations$$, 'https://docs.python.org/3/library/os.html#file-descriptor-operations'),
    (7, $$pytest documentation: Accessing captured output from a test function$$, 'https://docs.pytest.org/en/stable/how-to/capture-stdout-stderr.html#accessing-captured-output-from-a-test-function')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('using-the-overridden-fixture', $card$How can a pytest fixture use the value of the fixture that it overrides?$card$, $card$It has a parameter with that same name.$card$, 'https://docs.pytest.org/en/stable/how-to/fixtures.html#override-a-fixture-on-a-directory-conftest-level'),
    ('slash-with-a-path', $card$In Python, what does `/` do between a `Path` and a name?$card$, $card$It gives the place of that name inside the folder.$card$, 'https://docs.python.org/3/library/pathlib.html#operators'),
    ('file-descriptor', $card$What is a file descriptor?$card$, $card$A small number by which the operating system knows an open file or stream.$card$, 'https://docs.python.org/3/library/os.html#file-descriptor-operations'),
    ('reading-captured-output', $card$In pytest, what does `capsys.readouterr()` give?$card$, $card$The output caught so far: normal output in `.out`, errors in `.err`.$card$, 'https://docs.pytest.org/en/stable/how-to/capture-stdout-stderr.html#accessing-captured-output-from-a-test-function')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('conftest-shared-fixtures', 'conftest-fixture-override', 'tmp-path-per-test', 'capfd-vs-capsys');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'replacing-parts', 3, $$Replacing what a test cannot control$$, $note$A useful test gives the same result every time until the code changes. That is hard when the code reads the clock or asks another computer for data, because their answers change. [1] The way out is to put something you control in their place. Such a stand-in is called a **test double**. You will also meet the words **fake** and **mock** for kinds of it. [2]

### The clock

Every call to the clock can give a different answer, so a test of code that calls it directly may pass in the morning and fail in the evening. [1] The simplest cure is a parameter: the function is given the time, and does not fetch it.

```python
from datetime import datetime

def current_hour():
    return datetime.now().hour

def bus_fare(hour):
    if hour < 9:
        return 3
    return 2

def test_bus_fare():
    assert bus_fare(8) == 3
    assert bus_fare(9) == 2
```

`datetime.now()` asks the computer for the date and time, and `.hour` takes the hour from it. The rule about fares is now easy to test for any hour. The real program calls `bus_fare(current_hour())`.

If code deep inside a program needs the time, let it call one small function of yours, such as `current_hour`, and never the clock itself. A test can then replace that one function with a fake that always returns the same hour. [1]

### Replacing a function with `monkeypatch`

`monkeypatch` is a fixture that comes with pytest. Its `setattr` makes a name in a module refer to something else for a while. Everything it changed is put back automatically when the test or fixture that asked for it has finished, so the next test sees the original again. [3]

Which module should be changed? `rates.py` defines a function:

```python
def get_rate():
    return 1.25
```

`till.py` uses it:

```python
from rates import get_rate

def in_euros(pounds):
    return pounds * get_rate()
```

The test file:

```python
import till

def fake_rate():
    return 2

def test_in_euros(monkeypatch):
    monkeypatch.setattr(till, 'get_rate', fake_rate)
    assert till.in_euros(10) == 20
```

The three arguments of `setattr` are the module, the name in it as a string, and the new value. The test passes.

**The usual mistake** is to replace the name in `rates`, where the function was written. `till.in_euros(10)` would then still be 12.5. The line `from rates import get_rate` gave `till` a name of its own that refers to the original function. When `in_euros` runs, Python looks the name up in `till`. This is like two variables that refer to one value: giving one of them a new value leaves the other alone.

**So replace a name in the module where the tested code looks it up, not in the module where it was defined.** [4] The two can be the same. Had `till.py` said `import rates` and called `rates.get_rate()`, the lookup would happen in `rates`, and `rates` would be the module to change. [4]

### Data from other computers

A test that calls a live website or service is slow. It can fail because the network is down or because somebody changed the data, although your code is right. Trying again, or using a faster network, does not remove the cause. [1] [5]

Instead, split the work in two: one function fetches the data, and another works on it. Save a real answer once, keep the copy beside the tests, and give that copy to the second function. [6] It is the same at every run, so a failure points to your own code.

The cost is that a saved copy grows old. If the service changes its format, your tests still pass while the real program breaks. To notice this, compare the copy with the live service from time to time, in a check that runs apart from the normal tests. If they differ, save a new copy, and change the code if necessary. [5]$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Martin Fowler: Eradicating Non-Determinism in Tests$$, 'https://martinfowler.com/articles/nonDeterminism.html'),
    (2, $$Martin Fowler: Test Double$$, 'https://martinfowler.com/bliki/TestDouble.html'),
    (3, $$pytest documentation: How to monkeypatch modules and environments$$, 'https://docs.pytest.org/en/stable/how-to/monkeypatch.html#monkeypatching'),
    (4, $$Python documentation: Where to patch$$, 'https://docs.python.org/3/library/unittest.mock.html#where-to-patch'),
    (5, $$Martin Fowler: Contract Test$$, 'https://martinfowler.com/bliki/ContractTest.html'),
    (6, $$Martin Fowler: Self Initializing Fake$$, 'https://martinfowler.com/bliki/SelfInitializingFake.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('test-double', $card$What is a test double?$card$, $card$Something that takes the place of a real part of the program during a test.$card$, 'https://martinfowler.com/bliki/TestDouble.html'),
    ('setattr-arguments', $card$Which three arguments does pytest's `monkeypatch.setattr` usually take?$card$, $card$The module, the name in it as a string, and the new value.$card$, 'https://docs.pytest.org/en/stable/how-to/monkeypatch.html#monkeypatching'),
    ('from-import-makes-a-name', $card$In Python, what does `from rates import get_rate` create in the module that contains the line?$card$, $card$A name of its own, which refers to the same function.$card$, 'https://docs.python.org/3/tutorial/modules.html#tut-moremodules'),
    ('stand-in-grows-old', $card$What is the risk of testing against a stand-in for a remote service?$card$, $card$The real service may change while the tests still pass.$card$, 'https://martinfowler.com/bliki/ContractTest.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('control-the-clock', 'monkeypatch-undone-after-test', 'patch-where-name-is-looked-up', 'saved-responses-for-parsers');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'marks-outcomes', 4, $$Marks, outcomes and settings$$, $note$Not every test should run every time. Some are slow, some need the internet, and some check a bug that is not fixed yet. A **mark** is a label on a test. pytest can choose tests by their marks, and it treats a few built-in marks in a special way. [1]

### Labelling and choosing tests

A mark is written as a decorator, and you may invent its name:

```python
import pytest

@pytest.mark.network
def test_download():
    pass
```

(`pass` is a line that does nothing. It stands in for a real test here.)

The option `-m` chooses tests by mark. [2]

| Command | Runs |
| --- | --- |
| `pytest -m network` | only the tests with the mark |
| `pytest -m "not network"` | all tests except those with the mark |

A similar option, `-k`, chooses by name instead: `-k network` runs the tests that have this word in their name, their file's name or a mark. [3]

A decorator marks only the function or class directly below it. To mark every test in a file, assign the mark to a variable with the special name `pytestmark`, outside any function. [4]

```python
import pytest

pytestmark = pytest.mark.network
```

### Registering marks

List your own marks in the settings file `pytest.ini`, in the main folder of the project. What follows the colon is an optional description. [5]

```text
[pytest]
addopts = -ra
markers =
    network: needs the internet
```

Suppose someone types `@pytest.mark.netwrok`. The test still runs, but `-m "not network"` no longer leaves it out. Because `netwrok` is not on the list, pytest shows a warning, which reveals the slip. A mark that is registered gives no warning. With the setting `strict_markers = true`, an unknown mark is an error instead. [5]

### More than pass and fail

| Shown | Outcome | Meaning |
| --- | --- | --- |
| `.` | passed | every check was true |
| `F` | failed | the test itself went wrong |
| `E` | error | a fixture went wrong, so the test could not be tried |
| `s` | skipped | the test was not carried out, on purpose |
| `x` | xfailed | it failed, as expected |
| `X` | xpassed | it passed, although a failure was expected |

The mark `skip` leaves a test out. [6] The mark `xfail`, short for "expected to fail", is for a known bug: you write the test that the correct code would pass, and mark it until the bug is fixed. The test still runs. [7]

```python
import pytest

def first_letter(word):
    return word[1]

@pytest.mark.xfail(reason='starts at the wrong index')
def test_first_letter():
    assert first_letter('plum') == 'p'

@pytest.mark.skip(reason='printer not ready')
def test_print_label():
    pass
```

With the settings above, `pytest` ends with:

```text
SKIPPED [1] test_labels.py:10: printer not ready
XFAIL test_labels.py::test_first_letter - starts at the wrong index
1 skipped, 1 xfailed in 0.02s
```

By default, neither `x` nor `X` makes the run fail. So when somebody repairs the function, the old mark is easily forgotten. `xfail(strict=True)` prevents that: an unexpected pass then counts as a failure, and you have to take the mark away. From then on it is an ordinary test that guards against the bug. [8]

### Options for every run

`addopts` in the settings file holds options that pytest adds to every command, as if you had typed them. [9]

The option `-r` decides what the summary at the end lists, with one letter for each outcome. Without it, only failures and errors are listed. `-ra` lists **all outcomes except passes**, each with its reason if it has one. That is why the skipped test appears above. `-rA`, with a capital, lists the passes too. [10] `-r` changes only the report. It does not change which tests run.$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$pytest documentation: How to mark test functions$$, 'https://docs.pytest.org/en/stable/how-to/mark.html#mark'),
    (2, $$pytest documentation: Marking test functions and selecting them for a run$$, 'https://docs.pytest.org/en/stable/example/markers.html#marking-test-functions-and-selecting-them-for-a-run'),
    (3, $$pytest documentation: Specifying which tests to run$$, 'https://docs.pytest.org/en/stable/how-to/usage.html#specifying-which-tests-to-run'),
    (4, $$pytest documentation: pytestmark$$, 'https://docs.pytest.org/en/stable/reference/reference.html#globalvar-pytestmark'),
    (5, $$pytest documentation: Registering marks$$, 'https://docs.pytest.org/en/stable/how-to/mark.html#registering-marks'),
    (6, $$pytest documentation: Skipping test functions$$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#skipping-test-functions'),
    (7, $$pytest documentation: XFail, mark test functions as expected to fail$$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#xfail'),
    (8, $$pytest documentation: The strict parameter of xfail$$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#strict-parameter'),
    (9, $$pytest documentation: addopts$$, 'https://docs.pytest.org/en/stable/reference/reference.html#confval-addopts'),
    (10, $$pytest documentation: Producing a detailed summary report$$, 'https://docs.pytest.org/en/stable/how-to/output.html#producing-a-detailed-summary-report')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('what-a-mark-is', $card$In pytest, what is a mark?$card$, $card$A label on a test, by which pytest can choose it or treat it in a special way.$card$, 'https://docs.pytest.org/en/stable/how-to/mark.html#mark'),
    ('failed-or-error', $card$In pytest, how does an error differ from a failure?$card$, $card$In an error, a fixture went wrong, so the test could not be tried.$card$, 'https://docs.pytest.org/en/stable/explanation/fixtures.html#fixture-errors'),
    ('skip-or-xfail', $card$Does pytest run a test marked `skip`? And one marked `xfail`?$card$, $card$`skip`: no. `xfail`: yes, and it expects a failure.$card$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#xfail'),
    ('what-xpassed-means', $card$In pytest, what does the outcome "xpassed" mean?$card$, $card$The test passed, although it was marked as expected to fail.$card$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#xfail'),
    ('small-or-capital-a', $card$In pytest, how does `-rA` differ from `-ra`?$card$, $card$`-rA` lists the tests that passed as well.$card$, 'https://docs.pytest.org/en/stable/how-to/output.html#producing-a-detailed-summary-report')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('pytestmark-module-level-mark', 'deselect-marker-with-m', 'register-custom-markers', 'xfail-strict-regression', 'addopts-and-ra');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'databases-async', 5, $$Databases and async code$$, $note$Some tests need a real service, such as a database. It may be missing on some computers, and it remembers what earlier tests did. Other tests call code that waits for answers in a special way. Each case needs a little more than a plain test function.

### When the service is missing

A missing service is not a bug in your code, so the tests that need it should be skipped. The mark `skip` does not fit, because you only find out during the run. Call the function `pytest.skip` with a reason instead. It works in a test and also during the setup of a fixture. [1]

```python
import pytest

def find_printer():
    return None

@pytest.fixture(scope='session')
def printer():
    found = find_printer()
    if found is None:
        pytest.skip('no printer is connected')
    return found

def test_page(printer):
    pass

def test_photo(printer):
    pass
```

```text
2 skipped in 0.01s
```

`is None` asks whether the value is `None`. One call in the fixture is enough: every test that asks for `printer` is reported as skipped. **The usual mistake** is a false `assert` or another exception in the fixture. Each of these tests would then be reported as an error, not as skipped. [2]

### Emptying tables

A database keeps data in **tables**, which are made of rows. [3] A **foreign key** is a column whose values must exist in another table: each row in `book` may name its author, who must have a row in `author`. [4] `book` then **references** `author`.

In the PostgreSQL database, the command `TRUNCATE` removes all rows of a table quickly. But PostgreSQL refuses `TRUNCATE author` by itself, since `book` references it. Two forms work: [5]

- `TRUNCATE author, book` names every referencing table in the same command.
- `TRUNCATE author CASCADE` adds the referencing tables by itself. It empties them too, so check first what they hold.

Other words do not help. `RESTRICT` is the default, which refuses. `RESTART IDENTITY` only restarts the counters that number new rows. [5]

### Undoing everything after a test

A **transaction** groups changes to a database. A **commit** makes them permanent, and a **rollback** cancels them. [6] So a test could run in a transaction and roll back at the end. But if the tested code commits, a later rollback has nothing left to cancel.

A **savepoint** is a mark inside a transaction. You can cancel back to it, or release it and keep the changes, but the transaction around it stays open either way. [6] The Python library SQLAlchemy 2.0 uses this. Its `Session` is the object through which code reads and writes the database, over a connection. [7]

```python
import pytest
from sqlalchemy.orm import Session

@pytest.fixture
def session(engine):
    connection = engine.connect()
    outer = connection.begin()
    session = Session(bind=connection,
        join_transaction_mode='create_savepoint')
    yield session
    session.close()
    outer.rollback()
    connection.close()
```

`engine` is another fixture, for the object that opens connections.

1. The fixture itself opens a connection and begins the outer transaction.
2. `bind` ties the session to that connection. With `create_savepoint`, the session works inside a savepoint.
3. When the tested code calls `session.commit()`, only the savepoint is released. The code sees its changes, but the outer transaction is still open.
4. Teardown rolls back the outer transaction. All changes disappear, also the "committed" ones. [8]

### Async tests

A function that starts with `async def` can pause while it waits, for example for a database, so that other work goes on. Calling it does not run its body. [9] pytest cannot run such a test alone, and reports a failure. The plugin **pytest-asyncio**, an addition that you install, runs async tests that have the mark `asyncio`. [10]

Its setting `asyncio_mode` has two values: [10]

- `strict`, the default: you write the mark on each async test. Async fixtures need the plugin's own decorator, `@pytest_asyncio.fixture`.
- `auto`: the plugin adds the mark to every `async def` test for you, and also handles async fixtures that have the ordinary decorator.

In both modes, ordinary tests stay as they are, and async tests still run one after another. [10]$note$
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$pytest documentation: Skipping test functions$$, 'https://docs.pytest.org/en/stable/how-to/skipping.html#skipping-test-functions'),
    (2, $$pytest documentation: Fixture errors$$, 'https://docs.pytest.org/en/stable/explanation/fixtures.html#fixture-errors'),
    (3, $$PostgreSQL documentation: Concepts$$, 'https://www.postgresql.org/docs/current/tutorial-concepts.html'),
    (4, $$PostgreSQL documentation: Foreign keys$$, 'https://www.postgresql.org/docs/current/tutorial-fk.html'),
    (5, $$PostgreSQL documentation: TRUNCATE$$, 'https://www.postgresql.org/docs/current/sql-truncate.html'),
    (6, $$PostgreSQL documentation: Transactions$$, 'https://www.postgresql.org/docs/current/tutorial-transactions.html'),
    (7, $$SQLAlchemy 2.0 documentation: What does the Session do?$$, 'https://docs.sqlalchemy.org/en/20/orm/session_basics.html#what-does-the-session-do'),
    (8, $$SQLAlchemy 2.0 documentation: Joining a Session into an external transaction$$, 'https://docs.sqlalchemy.org/en/20/orm/session_transaction.html#joining-a-session-into-an-external-transaction-such-as-for-test-suites'),
    (9, $$Python documentation: Coroutines$$, 'https://docs.python.org/3/library/asyncio-task.html#coroutine'),
    (10, $$pytest-asyncio documentation: Concepts$$, 'https://pytest-asyncio.readthedocs.io/en/stable/concepts.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('foreign-key', $card$In a database, what is a foreign key?$card$, $card$A column whose values must exist in another table.$card$, 'https://www.postgresql.org/docs/current/tutorial-fk.html'),
    ('commit-and-rollback', $card$In a database, how do a commit and a rollback differ?$card$, $card$A commit makes the changes of a transaction permanent. A rollback cancels them.$card$, 'https://www.postgresql.org/docs/current/tutorial-transactions.html'),
    ('savepoint', $card$In a database, what is a savepoint?$card$, $card$A mark inside a transaction. You can cancel back to it without ending the transaction.$card$, 'https://www.postgresql.org/docs/current/tutorial-transactions.html'),
    ('calling-an-async-function', $card$In Python, does calling an `async def` function run its body?$card$, $card$No. Something else has to run it, such as a plugin in the case of a test.$card$, 'https://docs.python.org/3/library/asyncio-task.html#coroutine')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('skip-from-fixture-setup', 'truncate-foreign-keys-cascade', 'rollback-isolation-savepoint', 'asyncio-auto-mode');
