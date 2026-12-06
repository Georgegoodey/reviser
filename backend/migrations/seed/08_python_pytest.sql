INSERT INTO topics (slug, title, description)
VALUES ('python-pytest', $$Python: testing with pytest$$, $$How to write fast, isolated and readable tests with pytest: fixtures and scopes, markers, parametrization, monkeypatching, capturing output, async tests, FastAPI's TestClient and keeping tests deterministic.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fixture-default-scope', 'easy',
         $$In pytest, what scope does a fixture have when `@pytest.fixture` is used without a `scope` argument?$$,
         $$The default scope is `function`, so the fixture is set up and torn down around every test that requests it. Broader scopes (`class`, `module`, `package`, `session`) must be requested explicitly and cache one instance across several tests.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html#fixture-scopes',
         ARRAY['pytest', 'fixtures', 'scope']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`session`: it is created once and shared by every test in the run$$, false),
  (1, $$`module`: it is created once per test file and shared by that file's tests$$, false),
  (2, $$`function`: created per test and destroyed when that test ends$$, true),
  (3, $$`class`: it is created once per test class and destroyed with the last test in the class$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'yield-fixture-cleanup', 'easy',
         $$What is the recommended way to make a pytest fixture clean up after the test that used it?$$,
         $$A yield fixture runs up to the `yield`, hands the value to the test, and resumes after the `yield` once the test is done. Code after a `return` can never run, because `return` ends the function.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html#yield-fixtures-recommended',
         ARRAY['pytest', 'fixtures', 'teardown']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `yield` instead of `return`, with the cleanup code after the `yield`$$, true),
  (1, $$Put the cleanup code after a `return` statement; pytest runs it once the test ends$$, false),
  (2, $$Pass `cleanup=True` to `@pytest.fixture` and define a `cleanup()` method on the returned object$$, false),
  (3, $$Return a tuple of the value and a cleanup function, which pytest calls after the test$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conftest-shared-fixtures', 'easy',
         $$Where should you define a fixture so that tests in many different test modules of a directory can use it?$$,
         $$Fixtures placed in `conftest.py` are available to every test module in that directory and below, and a closer `conftest.py` can override them. pytest has no special handling for a file called `fixtures.py`.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html#scope-sharing-fixtures-across-classes-modules-packages-or-session',
         ARRAY['pytest', 'conftest', 'fixtures']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In a file called `fixtures.py`, which pytest imports automatically$$, false),
  (1, $$In a `conftest.py` file in that directory (or in a parent directory)$$, true),
  (2, $$In the `__init__.py` of the tests package, as a module-level variable$$, false),
  (3, $$In the `[pytest]` section of the config file under a `fixtures` key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pytestmark-module-level-mark', 'easy',
         $$How do you apply a mark such as `integration` to every test in a test module at once?$$,
         $$The module-level `pytestmark` variable (a single mark or a list of marks) applies its marks to all test functions and methods in the module. A decorator only affects the one function or class it sits on.$$,
         'https://docs.pytest.org/en/stable/reference/reference.html#globalvar-pytestmark',
         ARRAY['pytest', 'markers', 'pytestmark']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Put `@pytest.mark.integration` above the first test, and pytest applies it to every test after it$$, false),
  (1, $$Name the file `integration_test.py`, so pytest infers the mark from the file name$$, false),
  (2, $$Call `pytest.mark.integration()` once at the top of the module$$, false),
  (3, $$Set a module-level variable: `pytestmark = pytest.mark.integration`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deselect-marker-with-m', 'easy',
         $$A test suite marks slow tests with `@pytest.mark.integration`. Which command runs every test except those?$$,
         $$`-m` takes a marker expression, and `not` deselects the tests carrying that mark. `-k integration` would instead select tests whose name or keywords match, `-x` merely stops at the first failure, and `--skip` is not a pytest option.$$,
         'https://docs.pytest.org/en/stable/example/markers.html',
         ARRAY['pytest', 'markers', 'selection']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`pytest -m "not integration"`$$, true),
  (1, $$`pytest -k integration`$$, false),
  (2, $$`pytest -x integration`$$, false),
  (3, $$`pytest --skip integration`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monkeypatch-undone-after-test', 'easy',
         $$When does pytest undo the changes made through the `monkeypatch` fixture, such as `monkeypatch.setattr(...)`?$$,
         $$All modifications are reverted when the test (or fixture) that requested `monkeypatch` finishes, so one test's patches cannot leak into the next. No manual cleanup is needed.$$,
         'https://docs.pytest.org/en/stable/how-to/monkeypatch.html',
         ARRAY['pytest', 'monkeypatch']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the module that contains the test has finished running$$, false),
  (1, $$At the end of the whole test session, after the last test$$, false),
  (2, $$After the requesting test function or fixture has finished, automatically$$, true),
  (3, $$Never automatically: the test must call `monkeypatch.undo()` itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tmp-path-per-test', 'easy',
         $$What does the built-in `tmp_path` fixture give a test?$$,
         $$`tmp_path` is a `pathlib.Path` for a directory unique to each test function, so tests can write files without affecting each other. The legacy `py.path.local` flavour belongs to the older `tmpdir` fixture.$$,
         'https://docs.pytest.org/en/stable/how-to/tmp_path.html',
         ARRAY['pytest', 'tmp_path', 'isolation']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A string path to one temporary directory shared by every test in the session$$, false),
  (1, $$A `pathlib.Path` to a temporary directory unique to that test function$$, true),
  (2, $$A legacy `py.path.local` object for a directory that is deleted after each module$$, false),
  (3, $$An in-memory file object that is never written to disk$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'test-behaviour-not-implementation', 'easy',
         $$You refactor a class's internals but its public behaviour stays the same. What does this suggest about well-written tests for the class?$$,
         $$Tests that exercise the public API survive refactors and also document how the class is meant to be used. Tests that pin implementation details break whenever the internals move, even though nothing users see has changed.$$,
         'https://testing.googleblog.com/2013/08/testing-on-toilet-test-behavior-not.html',
         ARRAY['testing', 'design', 'refactoring']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They must be rewritten so that they assert the new private method calls$$, false),
  (1, $$They should be deleted and then regenerated from the refactored code$$, false),
  (2, $$They should gain mocks for every new internal collaborator that appears$$, false),
  (3, $$They should not need to change, as they check public behaviour$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fixture-teardown-order', 'medium',
         $$A test is declared as `def test_x(client, db)` and both fixtures use `yield`. In what order does pytest run their teardown code?$$,
         $$Teardown is last-in, first-out: the fixture set up last is torn down first. This lets a fixture such as `db` outlive a `client` that depends on it.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html#note-on-finalizer-order',
         ARRAY['pytest', 'fixtures', 'teardown']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`client` first, then `db`: the same order as setup$$, false),
  (1, $$Both at the same moment, in parallel threads$$, false),
  (2, $$The order is unspecified, so cleanup code must not depend on it$$, false),
  (3, $$`db` first, then `client`: teardown runs in the reverse of the setup order$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conftest-fixture-override', 'medium',
         $$`tests/conftest.py` defines a fixture named `username`, and `tests/sub/conftest.py` defines another fixture with the same name. Which one does a test inside `tests/sub/` receive?$$,
         $$A fixture can be overridden for a directory by redefining the same name in a nearer `conftest.py`, and the override may even request the parent fixture by that name. Plain overriding does not cause duplicate-name errors or extra runs.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html#override-a-fixture-on-a-directory-conftest-level',
         ARRAY['pytest', 'conftest', 'fixtures']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The one from `tests/sub/conftest.py`, which overrides the parent$$, true),
  (1, $$The one from `tests/conftest.py`, because a parent conftest always takes priority$$, false),
  (2, $$Neither: pytest stops with an error about the duplicated fixture name$$, false),
  (3, $$Both: the test runs twice, once with each of the two definitions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'register-custom-markers', 'medium',
         $$Why should a custom marker such as `integration` be registered in the pytest configuration?$$,
         $$pytest warns about unknown marks so a mistyped name does not silently do nothing, and registering the mark removes the warning. The description after the colon is optional, and `--strict-markers` can turn unknown marks into errors.$$,
         'https://docs.pytest.org/en/stable/how-to/mark.html#registering-marks',
         ARRAY['pytest', 'markers', 'configuration']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Without registration pytest aborts before it runs a single test$$, false),
  (1, $$Unregistered marks emit a warning, which catches typos$$, true),
  (2, $$Unregistered marks are silently ignored and produce no message at all$$, false),
  (3, $$Registration is what lets pytest order the tests by their marks$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'skip-from-fixture-setup', 'medium',
         $$A session fixture needs Docker. If Docker is not available, every test using it should be reported as skipped, not failed. What should the fixture do?$$,
         $$`pytest.skip(reason)` can be called imperatively during a test or during setup, and the affected tests are then reported as skipped. A failing assertion or an exception during setup shows up as an error, not a skip.$$,
         'https://docs.pytest.org/en/stable/how-to/skipping.html#skipping-test-functions',
         ARRAY['pytest', 'skip', 'fixtures']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Raise an `AssertionError`, which pytest reports as a skip for fixtures$$, false),
  (1, $$Call `sys.exit(0)` so the run ends quietly$$, false),
  (2, $$Call `pytest.skip("Docker is not available")` while setting up$$, true),
  (3, $$Return `None` and let each test check for it with an `assert`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'capfd-vs-capsys', 'medium',
         $$Which fixture also captures text that a subprocess or C library writes straight to the operating system's stdout and stderr file descriptors, not only text sent through `sys.stdout`?$$,
         $$`capfd` captures at the file-descriptor level (FD 1 and 2), so it sees output from subprocesses and native libraries too. `capsys` and `capsysbinary` only intercept writes to the Python objects `sys.stdout` and `sys.stderr`.$$,
         'https://docs.pytest.org/en/stable/how-to/capture-stdout-stderr.html#accessing-captured-output-from-a-test-function',
         ARRAY['pytest', 'capture', 'capfd']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`capfd`$$, true),
  (1, $$`capsys`$$, false),
  (2, $$`capsysbinary`$$, false),
  (3, $$`monkeypatch`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'asyncio-auto-mode', 'medium',
         $$What does setting `asyncio_mode = "auto"` change for a project that uses pytest-asyncio?$$,
         $$In auto mode pytest-asyncio adds the marker to all async tests and takes ownership of async fixtures however they are decorated. The behaviour described in the first distractor is strict mode, which is the default.$$,
         'https://pytest-asyncio.readthedocs.io/en/stable/concepts.html',
         ARRAY['pytest', 'asyncio', 'pytest-asyncio']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Async fixtures are ignored unless they are decorated with `@pytest_asyncio.fixture`$$, false),
  (1, $$All tests, even synchronous ones, are run inside one shared event loop$$, false),
  (2, $$`async def` tests are converted into synchronous tests run in worker threads$$, false),
  (3, $$`async def` tests get the asyncio marker automatically$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'test-pyramid', 'medium',
         $$Why is it usually advised to have many more fast, low-level tests than slow, broad tests that drive the whole system (the test pyramid)?$$,
         $$Broad-stack tests are slow and expensive, so a suite made mostly of them gives slow feedback. A pyramid of many unit tests and few broad ones keeps the suite fast while still covering the whole system.$$,
         'https://martinfowler.com/bliki/TestPyramid.html',
         ARRAY['testing', 'unit-tests', 'integration-tests']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Low-level tests can check the user interface more accurately than broad ones can$$, false),
  (1, $$Broad tests are unable to detect regressions in existing behaviour$$, false),
  (2, $$Broad tests are slower and costlier, so relying on them lengthens builds$$, true),
  (3, $$pytest refuses to run more than a handful of tests that use real services$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'control-the-clock', 'medium',
         $$How should code that depends on the current time be written so that tests can control it?$$,
         $$The system clock gives a different answer on every call, so tests that read it are non-deterministic. Wrapping it (or injecting the time) lets a test freeze the clock at a known value and keep full control.$$,
         'https://martinfowler.com/articles/nonDeterminism.html',
         ARRAY['testing', 'time', 'determinism']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call the system clock directly everywhere and make tests `sleep()` until the right time$$, false),
  (1, $$Wrap the clock in a replaceable function, or pass the time in$$, true),
  (2, $$Compare against the clock with a very wide tolerance in every assertion made$$, false),
  (3, $$Schedule the test run for a fixed time of day, such as midnight$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saved-responses-for-parsers', 'medium',
         $$A function parses HTML that was downloaded from a third-party website. Which testing approach keeps its tests fast and deterministic?$$,
         $$Remote systems can be slow, change without notice and make tests non-deterministic, so tests should talk to a stand-in that returns known responses. Saved pages are such a stand-in, though they can drift, so refresh them when the real site changes.$$,
         'https://martinfowler.com/articles/nonDeterminism.html',
         ARRAY['testing', 'parsers', 'determinism']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Feed it known responses, such as saved copies of real pages kept with the tests$$, true),
  (1, $$Fetch the live page on every run, so that the test always sees real data$$, false),
  (2, $$Fetch the live page, but retry the test up to three times when it fails$$, false),
  (3, $$Run the test only on the CI server, where the network is faster$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'flaky-test-shared-state', 'medium',
         $$A test passes when run alone but sometimes fails inside the full suite, especially when tests are shuffled or run in parallel. According to pytest's guidance on flaky tests, what is the most likely cause?$$,
         $$pytest says flaky tests usually depend on insufficiently isolated system state or on test order, for example leftovers from a test that did not tidy up. pytest itself is single-threaded and function-scoped fixtures are created per test.$$,
         'https://docs.pytest.org/en/stable/explanation/flaky.html',
         ARRAY['pytest', 'flaky-tests', 'isolation']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$pytest runs tests in multiple threads by default, so tests race each other$$, false),
  (1, $$pytest reuses the cached result of the previous run for any test that passed before$$, false),
  (2, $$It relies on uncontrolled state, such as data another test left behind$$, true),
  (3, $$Function-scoped fixtures are shared between tests, so tests overwrite each other's values$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'addopts-and-ra', 'medium',
         $$A project sets `addopts = "-ra"` in its pytest configuration. What is the effect on every run?$$,
         $$`addopts` is added to the command line of every run as if typed by hand, and `-r` selects which outcomes appear in the short test summary. The letter `a` means all outcomes except passed, whereas the default is only failures and errors.$$,
         'https://docs.pytest.org/en/stable/how-to/output.html#producing-a-detailed-summary-report',
         ARRAY['pytest', 'configuration', 'addopts']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The run also re-runs all the failed tests and then every passed test a second time$$, false),
  (1, $$The run ends with a summary of all outcomes except passes, with reasons$$, true),
  (2, $$The run stops at the very first failure and reports only that one test$$, false),
  (3, $$The run adds a summary listing only the tests that passed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fixture-scope-dependency-direction', 'hard',
         $$Which dependency between fixtures of different scopes is acceptable in pytest?$$,
         $$A fixture may use fixtures with the same or a broader scope, but not the other way round: a longer-lived fixture cannot sensibly depend on one that is created and destroyed per test.$$,
         'https://docs.pytest.org/en/stable/how-to/fixtures.html',
         ARRAY['pytest', 'fixtures', 'scope']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `session`-scoped fixture requesting a `function`-scoped fixture$$, false),
  (1, $$A `function`-scoped fixture requesting a `session`-scoped fixture$$, true),
  (2, $$Both directions, because pytest simply recreates fixtures as needed$$, false),
  (3, $$Neither: a fixture may only request fixtures of exactly the same scope$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raises-match-is-regex-search', 'hard',
         $$In `with pytest.raises(ValueError, match=pattern):`, how is `pattern` applied?$$,
         $$`match` is a regular expression searched in `str(excinfo.value)`, so a fragment of the message is enough and characters like `.` or `(` keep their regex meaning. Escape them with `re.escape` when you want a literal match.$$,
         'https://docs.pytest.org/en/stable/how-to/assert.html#matching-exception-messages',
         ARRAY['pytest', 'exceptions', 'regex']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As a plain string that must equal `str(exception)` exactly, character for character$$, false),
  (1, $$As a regular expression, checked with `re.fullmatch` so it must cover the whole message$$, false),
  (2, $$As a plain string that must equal the name of the exception class$$, false),
  (3, $$As a regex, checked with `re.search` against the exception text$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'patch-where-name-is-looked-up', 'hard',
         $$Module `app` does `from helpers import fetch` and calls `fetch()` inside its functions. A test wants to replace `fetch` with a fake. Which patch takes effect?$$,
         $$You patch the name where it is looked up, not where it is defined. `app` already holds its own reference to the original function, so changing `helpers.fetch` has no effect on it.$$,
         'https://docs.python.org/3/library/unittest.mock.html#where-to-patch',
         ARRAY['pytest', 'monkeypatch', 'mocking']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`monkeypatch.setattr(app, "fetch", fake)`, where `app` looks it up$$, true),
  (1, $$`monkeypatch.setattr(helpers, "fetch", fake)`, because `helpers` is where the function is defined$$, false),
  (2, $$Either one, because Python resolves the import again on every call$$, false),
  (3, $$Neither one, because imported names cannot be replaced at run time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'truncate-foreign-keys-cascade', 'hard',
         $$In PostgreSQL, test cleanup runs `TRUNCATE parent`, but it fails because another table has a foreign key referencing `parent`. How can the statement be made to work?$$,
         $$TRUNCATE refuses tables referenced by foreign keys unless all referencing tables are truncated in the same command, and `CASCADE` adds them automatically. `RESTRICT` is the default refusing behaviour, `RESTART IDENTITY` only resets sequences, and `ONLY` concerns inheritance children.$$,
         'https://www.postgresql.org/docs/current/sql-truncate.html',
         ARRAY['postgresql', 'isolation', 'truncate']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add `RESTART IDENTITY`, which skips foreign-key checks$$, false),
  (1, $$Add `RESTRICT`, which tells PostgreSQL to ignore the references$$, false),
  (2, $$Add `ONLY`, which truncates just the rows that are not referenced$$, false),
  (3, $$Truncate the referencing tables in the same command, or add `CASCADE`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rollback-isolation-savepoint', 'hard',
         $$A test suite uses a SQLAlchemy 2.0 `Session` whose code under test calls `session.commit()`, yet the database must be left unchanged after each test. Which setup do the SQLAlchemy docs describe?$$,
         $$When the Session joins an externally started transaction, its commits only release SAVEPOINTs, so rolling back the outer transaction reverts everything, including calls to `commit()`. A plain `rollback()` after a real commit cannot undo it.$$,
         'https://docs.sqlalchemy.org/en/20/orm/session_transaction.html#joining-a-session-into-an-external-transaction-such-as-for-test-suites',
         ARRAY['sqlalchemy', 'isolation', 'transactions']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Bind the Session to a connection already in a transaction (`join_transaction_mode="create_savepoint"`) and roll that back at teardown$$, true),
  (1, $$Call `session.rollback()` at teardown, which also undoes rows that were already committed earlier$$, false),
  (2, $$Create the Session with `expire_on_commit=False`, so that a commit never reaches the database$$, false),
  (3, $$Call `session.expunge_all()` at teardown, which deletes all the rows the test committed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xfail-strict-regression', 'hard',
         $$A test documents a known bug and is marked `@pytest.mark.xfail(strict=True)`. What happens once the bug is fixed and the test starts passing?$$,
         $$By default neither XFAIL nor XPASS fails the suite, but with `strict=True` an XPASS counts as a failure. That forces the stale marker to be removed so the test then guards against the bug returning.$$,
         'https://docs.pytest.org/en/stable/how-to/skipping.html#strict-parameter',
         ARRAY['pytest', 'xfail', 'regression']
  FROM topics WHERE slug = 'python-pytest'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is reported as `XPASS` and the suite still succeeds$$, false),
  (1, $$The unexpected pass makes the suite fail, which prompts you to remove the marker$$, true),
  (2, $$It silently becomes an ordinary passing test$$, false),
  (3, $$It is skipped from then on, because xfail tests are not re-run once they pass$$, false)
) AS v(position, text, is_correct);
