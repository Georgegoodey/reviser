INSERT INTO topics (slug, title, description)
VALUES ('python-settings-typing', $$Python: settings, typing and tooling$$, $$Configuration with pydantic-settings, type hints and mypy, Ruff linting, and dependency management with pyproject.toml and uv.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'env-var-beats-dotenv', 'easy',
         $$A `BaseSettings` field `database_url` is set by a real environment variable `DATABASE_URL` and also by a line in the configured `.env` file, with different values. Which value does the settings object use?$$,
         $$Real environment variables always take priority over values loaded from a dotenv file, so the `.env` file works as a fallback for local development. Neither source causes a conflict, and there is no timestamp rule.$$,
         'https://docs.pydantic.dev/latest/concepts/pydantic_settings/',
         ARRAY['pydantic-settings', 'env']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `.env` value, because the file is the more explicit source$$, false),
  (1, $$Whichever of the two was written most recently, judged by timestamps$$, false),
  (2, $$The environment variable, since real env vars outrank dotenv values$$, true),
  (3, $$Neither; pydantic-settings raises an error because the same key is defined twice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multiple-env-files-order', 'medium',
         $$A settings class sets `env_file=('.env', '.env.prod')`. Both files define `LOG_LEVEL`, and no real environment variable of that name exists. Which value is used?$$,
         $$Files in a tuple are loaded in order and later files override earlier ones, so `.env.prod` wins. The first file does not stop the search, and a key repeated across files is not an error.$$,
         'https://docs.pydantic.dev/latest/concepts/pydantic_settings/',
         ARRAY['pydantic-settings', 'dotenv']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value in `.env.prod`, because later files in the list override earlier ones$$, true),
  (1, $$The value in `.env`, because the first file found wins and the rest are skipped$$, false),
  (2, $$A `ValidationError`, because the same key appears in two files$$, false),
  (3, $$A list holding both values, in file order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'extra-default-forbid', 'hard',
         $$A `BaseSettings` subclass keeps the pydantic-settings defaults and loads a `.env` file shared with other tools. The file contains keys that match no field of the class. What happens when the settings object is created?$$,
         $$`BaseSettings` defaults to `extra='forbid'`, so unknown keys from a dotenv file raise a `ValidationError`; setting `extra='ignore'` drops them quietly. Real environment variables that match no field are ignored either way.$$,
         'https://docs.pydantic.dev/latest/concepts/pydantic_settings/',
         ARRAY['pydantic-settings', 'extra', 'dotenv']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The unknown keys are silently ignored$$, false),
  (1, $$The unknown keys are kept and become extra attributes on the settings object$$, false),
  (2, $$A warning is logged and the unknown keys are dropped$$, false),
  (3, $$A `ValidationError` is raised, because `extra` defaults to `'forbid'`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'list-from-env-needs-json', 'hard',
         $$A settings field is declared `ports: list[int]` and is filled from a real environment variable. Which value does pydantic-settings parse correctly by default?$$,
         $$Complex types such as lists, sets and dicts are read from the environment as JSON strings, so `PORTS=[80,443]` works, while a comma-separated value fails with a settings error. This decoding can be changed with options such as `NoDecode`.$$,
         'https://docs.pydantic.dev/latest/concepts/pydantic_settings/',
         ARRAY['pydantic-settings', 'env', 'parsing']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`PORTS=80,443`$$, false),
  (1, $$`PORTS=[80,443]`$$, true),
  (2, $$`PORTS=80 443`$$, false),
  (3, $$`PORTS=(80,443)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-validator-cross-field', 'medium',
         $$A settings model declares `environment` first and `database_url` later. A rule must reject `environment == 'production'` combined with an empty `database_url`. Which pydantic feature fits best?$$,
         $$An `after` model validator runs once the whole model is validated, receives the instance and returns it, so every field is available. A field validator on the earlier field cannot see a field declared after it, because that value is not validated yet.$$,
         'https://docs.pydantic.dev/latest/concepts/validators/',
         ARRAY['pydantic', 'validators']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `@model_validator(mode='after')` that checks both fields$$, true),
  (1, $$A `@field_validator('environment')` that reads `database_url` from `info.data`$$, false),
  (2, $$A `Field(min_length=1)` constraint on `database_url`$$, false),
  (3, $$The `extra='forbid'` option in the model config$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'validator-valueerror-not-assert', 'hard',
         $$Inside a pydantic validator, why is raising `ValueError` preferred over using an `assert` statement to reject bad input?$$,
         $$`ValueError` is the usual way to fail a validator and is reported as a `ValidationError`. `assert` also works, but assertions are skipped when Python runs with `-O`, so the check could vanish in production.$$,
         'https://docs.pydantic.dev/latest/concepts/validators/',
         ARRAY['pydantic', 'validators', 'assert']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`ValueError` is the only exception type pydantic converts into a validation error$$, false),
  (1, $$`assert` statements are not allowed inside methods of a pydantic model$$, false),
  (2, $$Assertions are skipped under `python -O`, so the check could silently disappear$$, true),
  (3, $$`ValueError` runs faster because it avoids building an assertion message$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'literal-type-checker-meaning', 'easy',
         $$What does the annotation `mode: Literal['text', 'json']` tell a static type checker?$$,
         $$`Literal` tells type checkers that the value must equal one of the listed literals. It is a static hint: Python itself does not reject other values at runtime, which is why libraries such as pydantic add their own validation.$$,
         'https://docs.python.org/3/library/typing.html',
         ARRAY['typing', 'literal']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That `mode` may be any `str`, and the two values are only examples$$, false),
  (1, $$That `mode` must be exactly `'text'` or `'json'`$$, true),
  (2, $$That Python raises `TypeError` whenever another value is assigned to `mode`$$, false),
  (3, $$That `mode` is a tuple holding both strings$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lru-cache-settings-singleton', 'medium',
         $$A function `get_settings()` takes no arguments, builds a settings object that reads a `.env` file, and is decorated with `@lru_cache`. What does the decorator achieve here?$$,
         $$The first call builds the object and later calls return the same cached instance, so the file is read once and the function still acts as an overridable dependency. The decorator neither reloads settings nor makes the object immutable.$$,
         'https://fastapi.tiangolo.com/advanced/settings/',
         ARRAY['functools', 'lru_cache', 'settings']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The returned object becomes immutable, so no field can be changed$$, false),
  (1, $$The settings are reloaded automatically whenever an environment variable changes$$, false),
  (2, $$The call runs in a background thread so the `.env` read does not block$$, false),
  (3, $$It is built once on the first call, and later calls return the same instance$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lru-cache-concurrent-first-call', 'hard',
         $$Two threads call an `@lru_cache`-decorated function with the same arguments at nearly the same moment, before any result is cached. What does the standard library documentation say can happen?$$,
         $$The cache itself is threadsafe, but the docs warn the wrapped function may be called more than once if another thread calls it before the first call has finished and been cached. So the function body should be safe to run twice.$$,
         'https://docs.python.org/3/library/functools.html',
         ARRAY['functools', 'lru_cache', 'threads']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The cache stays consistent, but the wrapped function may run more than once$$, true),
  (1, $$The decorator holds a lock, so the function body is guaranteed to run exactly once$$, false),
  (2, $$The second thread gets a `RuntimeError` until the first call has finished$$, false),
  (3, $$The cache is not threadsafe, so its internal state may become corrupted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'optional-is-not-optional-argument', 'medium',
         $$In `def f(arg: int | None) -> None`, what does the `| None` part express?$$,
         $$`X | None` is the same as `Optional[X]` and only says that `None` is an allowed value. An argument becomes optional to pass only when it has a default value.$$,
         'https://docs.python.org/3/library/typing.html',
         ARRAY['typing', 'unions', 'optional']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`arg` may be left out of the call, and Python fills in `None` for it$$, false),
  (1, $$`arg` can only be passed as a keyword argument, never by position$$, false),
  (2, $$`None` is allowed, but `arg` must still be passed since it has no default$$, true),
  (3, $$`arg` is evaluated lazily, only when the function first uses it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pydantic-optional-still-required', 'hard',
         $$In Pydantic v2, a model field is declared `nickname: str | None` with no default. What happens when the model is created without any `nickname` value?$$,
         $$Pydantic v1 gave `Optional` fields an implicit default of `None`, but v2 no longer does: the field is required, and `None` must be passed explicitly unless a default is declared. Skipping it therefore fails validation.$$,
         'https://docs.pydantic.dev/latest/concepts/fields/',
         ARRAY['pydantic', 'unions', 'required']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The field is set to `None` automatically, as it was in Pydantic v1$$, false),
  (1, $$A missing-field `ValidationError`, because `None` must be passed explicitly$$, true),
  (2, $$The field is left unset, and reading it later raises `AttributeError`$$, false),
  (3, $$The field is set to an empty string `''` and a warning is logged$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'protocol-structural-typing', 'easy',
         $$What makes a class compatible with a `typing.Protocol` when a type checker analyses the code?$$,
         $$Protocols use structural subtyping: a class that has the required methods and attributes with compatible types is accepted without inheriting from the protocol. Explicit subclassing is optional and only documents intent.$$,
         'https://mypy.readthedocs.io/en/stable/protocols.html',
         ARRAY['typing', 'protocol']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It must list the protocol as a base class$$, false),
  (1, $$It must be registered with the protocol by calling `Protocol.register()`$$, false),
  (2, $$It must be decorated with `@runtime_checkable`$$, false),
  (3, $$It has the required methods and attributes with compatible types$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'protocol-runtime-checkable-limits', 'hard',
         $$`@runtime_checkable` is applied to a protocol that has a method `close(self) -> None`. What does `isinstance(obj, ThatProtocol)` verify?$$,
         $$The runtime check only confirms that every protocol member exists on the object; it does not compare signatures or types. Static type checkers are what verify the types.$$,
         'https://mypy.readthedocs.io/en/stable/protocols.html',
         ARRAY['typing', 'protocol', 'isinstance']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only that the members exist on `obj`; their types are not compared$$, true),
  (1, $$That `close` has a compatible signature and returns `None` when called$$, false),
  (2, $$That the class of `obj` inherits from the protocol, directly or indirectly$$, false),
  (3, $$That calling `obj.close()` succeeds without raising an exception$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'type-checking-import-cycles', 'medium',
         $$Module `a` needs class `B` from module `b` only inside annotations, and `b` imports `a` at runtime. Which approach avoids a runtime import cycle?$$,
         $$`TYPE_CHECKING` is false at runtime and true for type checkers, so an import placed under it never runs. The annotation then must not be evaluated at runtime, so it is written as a string or `from __future__ import annotations` is used.$$,
         'https://mypy.readthedocs.io/en/stable/runtime_troubles.html',
         ARRAY['typing', 'type-checking', 'imports']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Import `B` at the top of `a` as usual, because Python resolves import cycles automatically$$, false),
  (1, $$Import `B` under `if not TYPE_CHECKING:` so it is skipped by type checkers$$, false),
  (2, $$Import `B` under `if TYPE_CHECKING:` and write the annotation as a string$$, true),
  (3, $$Add `# type: ignore` to the top-level import so Python skips it at runtime$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'annotated-metadata-ignored', 'easy',
         $$How does a static type checker treat the annotation `Annotated[int, 'metadata']`?$$,
         $$`Annotated[T, x]` attaches metadata to a type. Type checkers ignore the metadata and treat it as `T`, while other tools or frameworks can read it at runtime.$$,
         'https://docs.python.org/3/library/typing.html',
         ARRAY['typing', 'annotated']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As a separate type that is not compatible with `int`$$, false),
  (1, $$As a plain `int`; the metadata is ignored by the checker$$, true),
  (2, $$As the union `int | str`, because the metadata is a string$$, false),
  (3, $$As an error, because metadata must itself be a type$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mypy-disallow-untyped-defs', 'easy',
         $$Which mypy option reports an error for every function definition that lacks type annotations?$$,
         $$`disallow_untyped_defs` flags functions with missing or incomplete annotations. `check_untyped_defs` is different: it type-checks the bodies of unannotated functions but does not require annotations.$$,
         'https://mypy.readthedocs.io/en/stable/command_line.html',
         ARRAY['mypy', 'typing', 'strict']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`check_untyped_defs`$$, false),
  (1, $$`warn_return_any`$$, false),
  (2, $$`ignore_missing_imports`$$, false),
  (3, $$`disallow_untyped_defs`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mypy-warn-return-any', 'medium',
         $$A function is declared `-> int` but returns a value that mypy infers as `Any`, for example from an untyped library. What does `warn_return_any` do?$$,
         $$It makes mypy warn when a value of type `Any` is returned from a function whose declared return type is not `Any`, because the declared type is otherwise not backed by a real check. It does not change annotations or add runtime checks.$$,
         'https://mypy.readthedocs.io/en/stable/command_line.html',
         ARRAY['mypy', 'typing', 'any']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It warns, because returning `Any` weakens the declared return type$$, true),
  (1, $$It changes the declared return type to `Any` for that function$$, false),
  (2, $$It inserts a runtime `isinstance` check before the value is returned$$, false),
  (3, $$It forbids writing `Any` anywhere in annotations$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mypy-warn-unused-ignores', 'medium',
         $$A line has `# type: ignore[arg-type]`, but the underlying typing problem has since been fixed. What does mypy do when `warn_unused_ignores` is enabled?$$,
         $$With this option mypy reports a `# type: ignore` comment on a line that no longer produces an error. That keeps stale suppressions from piling up and hiding future problems.$$,
         'https://mypy.readthedocs.io/en/stable/command_line.html',
         ARRAY['mypy', 'type-ignore', 'hygiene']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps silently accepting the comment, since ignores are always allowed$$, false),
  (1, $$It deletes the comment from the source file automatically$$, false),
  (2, $$It reports an error on the comment, since the ignore suppresses nothing$$, true),
  (3, $$It reports the comment only if it has no error code in brackets$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ruff-s-rules-bandit', 'easy',
         $$In Ruff, what does selecting the `S` rule prefix enable?$$,
         $$The `S` prefix covers the flake8-bandit rules, which flag security problems such as unsafe use of `assert`, weak random generators or SQL built by string formatting. The other options describe different linters: simplifications, import sorting and syntax upgrades.$$,
         'https://docs.astral.sh/ruff/rules/',
         ARRAY['ruff', 'bandit', 'security']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The flake8-simplify rules, which suggest shorter code$$, false),
  (1, $$The flake8-bandit rules, which flag likely security problems$$, true),
  (2, $$The isort rules, which sort and group imports$$, false),
  (3, $$The pyupgrade rules, which modernise syntax for newer Python$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ruff-async-blocking-sleep', 'medium',
         $$Ruff's `ASYNC` rules flag a call to `time.sleep(1)` inside an `async def` function. What is the reason, and what is the fix?$$,
         $$`time.sleep` blocks the whole event loop, so no other task can run while it waits. `await asyncio.sleep(1)` suspends only the current task and lets the loop keep working.$$,
         'https://docs.astral.sh/ruff/rules/blocking-sleep-in-async-function/',
         ARRAY['ruff', 'async', 'asyncio']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is deprecated in async code; use `time.sleep_async(1)` instead$$, false),
  (1, $$It raises `RuntimeError` inside a running loop; wrap it in `try/except`$$, false),
  (2, $$It sleeps less accurately in coroutines; use `time.monotonic()` for waiting$$, false),
  (3, $$It blocks the event loop; use `await asyncio.sleep(1)` instead$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'noqa-with-rule-code', 'medium',
         $$What is the main benefit of writing `# noqa: S310` instead of a bare `# noqa` on a line that Ruff flags?$$,
         $$A rule code suppresses only that rule on that line, so other violations there are still reported. A bare `# noqa` hides everything on the line, and Ruff's `RUF100` can flag suppressions that no longer apply.$$,
         'https://docs.astral.sh/ruff/linter/',
         ARRAY['ruff', 'noqa', 'hygiene']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It hides only that rule; other violations on the line are still shown$$, true),
  (1, $$It silences that rule for the whole file, not just on that one line$$, false),
  (2, $$A bare `# noqa` is rejected by Ruff, so a code is always mandatory$$, false),
  (3, $$It makes Ruff apply the automatic fix for that rule on the line$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'requires-python-purpose', 'medium',
         $$What does `requires-python = ">=3.11"` in the `[project]` table of `pyproject.toml` do, compared with Trove classifiers such as `Programming Language :: Python :: 3.11`?$$,
         $$`requires-python` declares the minimum interpreter the project supports and is used to restrict which Python versions can install it. Classifiers are only used for searching and browsing on PyPI, not for installing.$$,
         'https://packaging.python.org/en/latest/guides/writing-pyproject-toml/',
         ARRAY['packaging', 'pyproject', 'requires-python']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It selects which Python the build backend downloads, while classifiers are ignored entirely$$, false),
  (1, $$It sets the minimum `pip` version needed, while classifiers set the Python version$$, false),
  (2, $$It limits which Python versions can install the project; classifiers only aid PyPI search$$, true),
  (3, $$It is informational only, and classifiers are what installers actually check$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependency-groups-not-published', 'medium',
         $$How do PEP 735 dependency groups (`[dependency-groups]`) differ from extras (`[project.optional-dependencies]`)?$$,
         $$Groups are named lists of requirements, such as `test` or `lint`, that build backends must not put into the built distribution's metadata, so they are not part of the published interface. Extras are published metadata that users can request.$$,
         'https://peps.python.org/pep-0735/',
         ARRAY['pep-735', 'pyproject', 'dependency-groups']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Groups are installed automatically whenever the package is installed by a user$$, false),
  (1, $$Groups are left out of the built package's metadata; extras are published$$, true),
  (2, $$Groups may contain only one requirement each, while extras may list many$$, false),
  (3, $$Groups can be requested by users at install time, while extras cannot$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'uv-locked-vs-frozen', 'hard',
         $$What is the difference between `uv sync --locked` and `uv sync --frozen`?$$,
         $$`--locked` checks the lockfile and fails if it is out of date with `pyproject.toml`, which suits CI. `--frozen` installs from the lockfile exactly as it is, without checking whether it still matches.$$,
         'https://docs.astral.sh/uv/concepts/projects/sync/',
         ARRAY['uv', 'lockfile', 'ci']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`--locked` uses the lockfile without checking it, while `--frozen` errors if it is out of date$$, false),
  (1, $$`--locked` rewrites the lockfile silently, while `--frozen` deletes it before installing$$, false),
  (2, $$They behave the same, and differ only in whether dev dependencies are installed$$, false),
  (3, $$`--locked` fails if the lockfile is stale, while `--frozen` skips that check$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'version-bounds-lower-and-upper', 'easy',
         $$Which versions does the dependency specifier `httpx>=0.28,<1` allow?$$,
         $$A comma between clauses means logical AND, so a version must satisfy both. That allows 0.28 and later 0.x releases, but not 1.0 or anything above it.$$,
         'https://packaging.python.org/en/latest/specifications/version-specifiers/',
         ARRAY['packaging', 'version-specifiers', 'dependencies']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Versions from 0.28 up to, but not including, 1.0$$, true),
  (1, $$Versions from 0.28 up to and including 1.0$$, false),
  (2, $$Versions from 0.28 upwards, with no upper limit$$, false),
  (3, $$Only 0.28 and 1.x releases, because the comma means OR$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'twelve-factor-config-in-env', 'easy',
         $$According to the twelve-factor methodology, where should settings that vary between deploys, such as database credentials, be stored?$$,
         $$The method asks for strict separation of config from code and stores config in environment variables, which are easy to change per deploy and unlikely to be committed by accident. Config files can be committed by mistake, so a `.env` file must stay out of version control.$$,
         'https://12factor.net/config',
         ARRAY['12-factor', 'config', 'env']
  FROM topics WHERE slug = 'python-settings-typing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In constants defined in the source code$$, false),
  (1, $$In environment variables, kept apart from the code$$, true),
  (2, $$In named groups such as a committed `settings_production.py`$$, false),
  (3, $$In a configuration file that is checked in with the code$$, false)
) AS v(position, text, is_correct);
