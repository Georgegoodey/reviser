INSERT INTO topics (slug, title, description)
VALUES ('python-logging-http', $$Python: logging, HTTP clients and retries$$, $$The logging module, structured logs and context variables, reusing httpx clients with explicit timeouts, and retrying only transient HTTP failures politely with tenacity.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'logger-name-dunder-name', 'easy',
         $$What is the conventional way to get a logger inside a module of an application or library, and why?$$,
         $$The docs recommend a module-level `logging.getLogger(__name__)`, so logger names follow the package and module hierarchy and can be configured by prefix. A shared fixed name or the unnamed root logger throws that structure away.$$,
         'https://docs.python.org/3/howto/logging.html',
         ARRAY['logging', 'loggers']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`logging.getLogger()` with no argument, so every module shares the root logger$$, false),
  (1, $$`logging.getLogger("main")` in every module, so all output is grouped under one name$$, false),
  (2, $$`logging.getLogger(__name__)` at module level, so logger names follow the package hierarchy$$, true),
  (3, $$`logging.getLogger(__file__)`, so each logger is named after its file path on disk$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'root-default-level-warning', 'easy',
         $$In a script with no logging configuration at all, what happens when code calls `logging.getLogger(__name__).info("hello")`?$$,
         $$The root logger's default level is `WARNING`, so events below it, such as `INFO` and `DEBUG`, are not shown unless logging is configured otherwise. Only `WARNING` and above get through by default.$$,
         'https://docs.python.org/3/howto/logging.html',
         ARRAY['logging', 'levels']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing visible is printed, because the default level only lets `WARNING` and above through$$, true),
  (1, $$`INFO:__main__:hello` is printed to standard output, because `INFO` is the default level$$, false),
  (2, $$A `RuntimeError` is raised, because logging must be configured before the first call$$, false),
  (3, $$The message is queued in memory until `logging.basicConfig()` is called, then flushed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lazy-log-arguments', 'medium',
         $$Why is `log.info("fetched %s rows", n)` usually preferred over `log.info(f"fetched {n} rows")`?$$,
         $$With `%s`-style arguments the message is only built when a record is actually formatted, so a disabled level skips that work. An f-string is always evaluated before the call, even if the record is later discarded.$$,
         'https://docs.python.org/3/howto/logging.html',
         ARRAY['logging', 'performance']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$f-strings raise an exception when they are used inside `logging` calls$$, false),
  (1, $$The `%s` arguments are merged into the message only when it is really needed, so skipped records cost little$$, true),
  (2, $$`%s` arguments make the call thread-safe, which an f-string does not$$, false),
  (3, $$`%s` arguments are written to the log as separate structured fields automatically$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'logger-exception-traceback', 'easy',
         $$What does `log.exception("lookup failed")` do, and where may it be called?$$,
         $$`Logger.exception()` logs at `ERROR` level and attaches the current exception's traceback. The docs say it should only be called from an exception handler.$$,
         'https://docs.python.org/3/library/logging.html',
         ARRAY['logging', 'exceptions']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It logs at `CRITICAL` level and then terminates the program with `SystemExit`$$, false),
  (1, $$It logs at `ERROR` level and adds the current traceback, so call it only inside an `except` block$$, true),
  (2, $$It logs at `WARNING` level without a traceback, and may be called anywhere$$, false),
  (3, $$It logs at `ERROR` level and then re-raises the exception that is being handled$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'filter-return-value', 'easy',
         $$What happens to a log record when the `filter()` method of a `logging.Filter` attached to a handler returns a false value?$$,
         $$A filter decides whether a record is to be processed: true means yes and false means no. A record rejected by a handler's filter is not emitted by that handler.$$,
         'https://docs.python.org/3/library/logging.html',
         ARRAY['logging', 'filters']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The filter's exception handling logs the record at `DEBUG` level instead$$, false),
  (1, $$A `ValueError` is raised, because filters must always return the record$$, false),
  (2, $$The record is not processed by that handler, so it is dropped there$$, true),
  (3, $$The record is still emitted but marked with an extra attribute named `filtered`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contextvar-module-level', 'easy',
         $$Where should a `contextvars.ContextVar` normally be created?$$,
         $$The docs say context variables should be created at the top module level and never in closures, because `Context` objects hold strong references to them and they could not be garbage collected properly. Creating one per call would leak them.$$,
         'https://docs.python.org/3/library/contextvars.html',
         ARRAY['contextvars', 'asyncio']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At module top level, never inside a closure or a function that runs per request$$, true),
  (1, $$Inside each coroutine that reads it, so every task gets a fresh variable$$, false),
  (2, $$Inside the function that sets the value, so the variable disappears afterwards$$, false),
  (3, $$As an attribute of an object that is created for every request$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'httpx-default-timeout', 'easy',
         $$What is the default timeout behaviour of an `httpx` request when no `timeout` argument is given?$$,
         $$HTTPX raises a `TimeoutException` after 5 seconds of network inactivity by default. Disabling timeouts requires passing `timeout=None` explicitly, which is unlike libraries that wait forever by default.$$,
         'https://www.python-httpx.org/advanced/timeouts/',
         ARRAY['httpx', 'timeouts']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It never times out and waits for the server as long as needed$$, false),
  (1, $$It raises a `TimeoutException` after 5 seconds of network inactivity$$, true),
  (2, $$It raises a `TimeoutException` once the whole request has taken 30 seconds$$, false),
  (3, $$It waits 60 seconds for the connection, then retries once automatically$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'follow-redirects-default', 'easy',
         $$An `httpx.AsyncClient` receives a `301` redirect response to a `get()` call. What happens by default?$$,
         $$HTTPX does not follow redirects by default. The redirect response is returned as it is, and you opt in with `follow_redirects=True` on the request or the client.$$,
         'https://www.python-httpx.org/quickstart/',
         ARRAY['httpx', 'redirects']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It follows up to 20 redirects silently, then returns the final response$$, false),
  (1, $$It raises `HTTPStatusError` because every `3xx` response is treated as an error$$, false),
  (2, $$The `301` response is returned as it is, unless `follow_redirects=True` is set$$, true),
  (3, $$It follows the redirect only when the request method is `GET`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tenacity-default-forever', 'easy',
         $$What does tenacity's bare `@retry` decorator (with no arguments) do when the wrapped function keeps raising?$$,
         $$By default tenacity retries forever and without waiting whenever an exception is raised. A stop condition and a wait strategy must be added to bound and space out attempts.$$,
         'https://tenacity.readthedocs.io/en/latest/',
         ARRAY['tenacity', 'retries']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It retries 3 times with a one-second wait, then raises the exception$$, false),
  (1, $$It does not retry unless a `retry=` condition is also given$$, false),
  (2, $$It retries 5 times with exponential backoff, then raises `RetryError`$$, false),
  (3, $$It retries forever, with no wait between attempts$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'silence-noisy-library-logger', 'medium',
         $$A third-party library writes many `INFO` lines through a logger named `somelib`. How can you quiet it while keeping your own `INFO` messages?$$,
         $$Set the level on that library's own logger, with `logging.getLogger("somelib").setLevel(logging.WARNING)`. Raising the root level would also hide your own loggers, which inherit it, and `propagate` is already true by default.$$,
         'https://docs.python.org/3/library/logging.html',
         ARRAY['logging', 'levels', 'third-party']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`logging.getLogger().setLevel(logging.WARNING)`, which changes the root logger$$, false),
  (1, $$`logging.getLogger("somelib").setLevel(logging.WARNING)`, which changes only that logger$$, true),
  (2, $$`logging.getLogger("somelib").propagate = True`, which stops its lower-level messages$$, false),
  (3, $$`logging.getLogger(__name__).setLevel(logging.WARNING)` in your own module$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'basicconfig-noop-with-handlers', 'medium',
         $$Why can a second call to `logging.basicConfig(level=...)` appear to do nothing?$$,
         $$`basicConfig()` does nothing if the root logger already has handlers, unless `force=True` is passed, which removes and closes the existing root handlers first. That is why it is no tool for reconfiguring logging at run time.$$,
         'https://docs.python.org/3/library/logging.html',
         ARRAY['logging', 'configuration']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does nothing if the root logger already has handlers, unless `force=True` is given$$, true),
  (1, $$It can only be called once per process and later calls raise `RuntimeError`$$, false),
  (2, $$It ignores the `level` keyword, which can only be set with `Logger.setLevel()`$$, false),
  (3, $$It only configures named loggers and never touches the root logger$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'json-default-hook', 'medium',
         $$A JSON log formatter calls `json.dumps(payload, default=str)`. What does `default=str` do?$$,
         $$The `default` function is called only for objects that `json` cannot serialise itself, such as `datetime` or `Decimal`, and its return value is encoded instead. Without it `dumps` raises `TypeError` for such objects.$$,
         'https://docs.python.org/3/library/json.html',
         ARRAY['json', 'logging', 'structured-logs']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It converts every value in the payload, including numbers, to a string$$, false),
  (1, $$It supplies a default string for keys that are missing from the dictionary$$, false),
  (2, $$It turns non-ASCII characters into `\uXXXX` escape sequences$$, false),
  (3, $$It is called for objects `json` cannot serialise, using their string form instead of raising `TypeError`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'client-reuse-pooling', 'medium',
         $$Why should an application create one long-lived `httpx.AsyncClient` and reuse it, instead of creating a new client for every request?$$,
         $$A client pools connections, so repeated requests to the same host can reuse an open connection instead of paying for a new TCP (and TLS) handshake each time. Creating a client per request throws that benefit away.$$,
         'https://www.python-httpx.org/advanced/clients/',
         ARRAY['httpx', 'connection-pooling']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A client per request is not allowed and raises `RuntimeError` on the second request$$, false),
  (1, $$Only a long-lived client is able to send asynchronous requests$$, false),
  (2, $$Only a long-lived client retries failed requests automatically$$, false),
  (3, $$The client pools connections, so later requests to a host reuse open connections$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'raise-for-status-explicit', 'medium',
         $$With `httpx`, a server answers a `get()` call with status `503`. When does an exception for that status get raised?$$,
         $$HTTPX returns the response and does not raise for a status code on its own. `response.raise_for_status()` raises `HTTPStatusError` for `4xx` and `5xx` responses, and you have to call it, usually right after the request.$$,
         'https://www.python-httpx.org/exceptions/',
         ARRAY['httpx', 'errors']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Never, because `httpx` only raises for network and timeout errors$$, false),
  (1, $$When you call `response.raise_for_status()`, which raises `HTTPStatusError`$$, true),
  (2, $$Always, `httpx` raises `HTTPStatusError` as soon as the response arrives$$, false),
  (3, $$Only when the client was created with `follow_redirects=True`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-if-exception-type', 'medium',
         $$With tenacity, which argument retries only on `httpx.TransportError` and lets every other exception, such as a custom `Blocked` error, propagate immediately?$$,
         $$`retry_if_exception_type(httpx.TransportError)` retries only when an exception of that type was raised. Leaving the `retry` argument out retries on any exception, and `retry_if_not_exception_type` does the reverse.$$,
         'https://tenacity.readthedocs.io/en/latest/',
         ARRAY['tenacity', 'retries']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`retry=retry_if_exception_type(httpx.TransportError)`$$, true),
  (1, $$`retry=retry_if_not_exception_type(httpx.TransportError)`$$, false),
  (2, $$`retry=retry_if_result(lambda r: r is None)`$$, false),
  (3, $$No `retry` argument, because tenacity retries only network errors by default$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tenacity-reraise', 'medium',
         $$In tenacity, what does `reraise=True` change once all attempts have failed?$$,
         $$With `reraise=True` the last original exception is raised to the caller. Without it tenacity raises a `RetryError`, which hides the real cause in the middle of the stack trace.$$,
         'https://tenacity.readthedocs.io/en/latest/',
         ARRAY['tenacity', 'exceptions']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes tenacity swallow the error and return `None` to the caller$$, false),
  (1, $$It adds one extra final attempt after the stop condition has been met$$, false),
  (2, $$The final original exception is raised, instead of a `RetryError` wrapping it$$, true),
  (3, $$It keeps retrying until the wrapped function stops raising$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backoff-jitter', 'medium',
         $$Why add random jitter to a backoff delay when many clients retry against the same struggling service?$$,
         $$Without jitter, clients that failed together retry together and hit the service in synchronised waves (a thundering herd). Randomised waits spread those retries out over time.$$,
         'https://tenacity.readthedocs.io/en/latest/',
         ARRAY['retries', 'backoff', 'jitter']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes every wait shorter, so the retries finish sooner$$, false),
  (1, $$It spreads retries out so clients do not all return at the same moment$$, true),
  (2, $$It removes the need for any limit on the number of attempts$$, false),
  (3, $$It makes the server process retried requests ahead of new ones$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-after-429', 'medium',
         $$A server replies `429 Too Many Requests` with `Retry-After: 120`. What is the right behaviour for a polite client?$$,
         $$`429` means rate limiting, and `Retry-After` states how long to wait before sending a new request. A polite client waits at least that long, or gives up for now, instead of retrying with its own short backoff.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Retry-After',
         ARRAY['http', 'rate-limiting', 'retry-after']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retry straight away with a different `User-Agent` header, since the limit is per agent$$, false),
  (1, $$Retry after one second and double the delay on each failure, ignoring the header$$, false),
  (2, $$Treat it as a permanent failure for that URL and never request it again$$, false),
  (3, $$Send nothing to that server for at least 120 seconds, or stop for this run$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-retry-403', 'medium',
         $$Why should a retry loop for transient failures not retry a `403 Forbidden` response?$$,
         $$`403` means the server understood the request but refuses it, and repeating the same request is expected to fail the same way. Retries suit temporary conditions, such as network failures and some `5xx` errors, not refusals.$$,
         'https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/403',
         ARRAY['http', 'retries', 'status-codes']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The server understood the request and refuses it, so repeating it unchanged will fail again$$, true),
  (1, $$`403` only means the server is briefly overloaded, so a retry would add to its load$$, false),
  (2, $$The HTTP specification forbids a client from ever repeating a request after a `4xx` status$$, false),
  (3, $$`403` means the connection was dropped, so there is no response to retry$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'custom-stop-exception', 'medium',
         $$Why define a dedicated exception class, such as `class Blocked(Exception)`, to tell callers "stop, do not retry"?$$,
         $$`except` clauses (and retry conditions) match on the exception's class, so a dedicated class lets callers handle that case on its own while other errors are retried or handled differently. Exceptions should derive from `Exception`.$$,
         'https://docs.python.org/3/tutorial/errors.html',
         ARRAY['exceptions', 'retries']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Python only lets user-defined exception classes be raised inside a `with` block$$, false),
  (1, $$Built-in exceptions are not allowed to carry a message string$$, false),
  (2, $$Handlers and retry rules can match the class, so this case is told apart from other errors$$, true),
  (3, $$A subclass of `Exception` is skipped by `finally` blocks, so cleanup does not run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contextvar-set-token', 'hard',
         $$What does `ContextVar.set(value)` return, and what is it for?$$,
         $$`set()` returns a `Token`, which can be passed to `ContextVar.reset()` to restore the value the variable had before that `set()` call. It does not return the old value itself.$$,
         'https://docs.python.org/3/library/contextvars.html',
         ARRAY['contextvars']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `Token` that `reset()` accepts to restore the variable's previous state$$, true),
  (1, $$The previous value, so the caller can assign it back manually$$, false),
  (2, $$`None`, because `set()` only changes the variable in place$$, false),
  (3, $$A copy of the current `Context`, which can be entered later with `run()`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'task-context-copy', 'hard',
         $$A request handler sets a `ContextVar` to `"a"`, then starts `asyncio.create_task(job())`. Inside `job`, the variable is set to `"b"`. What does the handler read from the variable afterwards?$$,
         $$A new task runs in a copy of the context that was current when it was created, so changes made inside the task do not leak back. The handler still reads `"a"`, while the task sees its own `"b"`.$$,
         'https://docs.python.org/3/library/asyncio-task.html',
         ARRAY['contextvars', 'asyncio']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"b"`, because the task and its creator share one context$$, false),
  (1, $$A `LookupError`, because the task detached the variable from the handler$$, false),
  (2, $$`"a"`, because the task works in a copy made when it was created$$, true),
  (3, $$`"b"` or `"a"`, depending on which finishes first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'httperror-base-class', 'hard',
         $$Which single `httpx` exception class catches both a failed connection and the error raised by `raise_for_status()`?$$,
         $$`HTTPError` is the base of `RequestError` (with `TransportError` and its timeouts and network errors) and also of `HTTPStatusError`. The other three classes each cover only one of the two branches.$$,
         'https://www.python-httpx.org/exceptions/',
         ARRAY['httpx', 'errors']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`httpx.TransportError`$$, false),
  (1, $$`httpx.RequestError`$$, false),
  (2, $$`httpx.HTTPStatusError`$$, false),
  (3, $$`httpx.HTTPError`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'robots-5xx-disallow', 'hard',
         $$According to the Robots Exclusion Protocol (RFC 9309), how should a crawler act when requesting `/robots.txt` returns a `503` server error?$$,
         $$A `5xx` response or an unreachable server makes the rules undefined, and the crawler must assume complete disallow. Only a `4xx` response lets it treat the file as unavailable and crawl freely.$$,
         'https://www.rfc-editor.org/rfc/rfc9309.html',
         ARRAY['robots', 'scraping', 'politeness']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Treat the file as missing and crawl everything, as it would after a `404`$$, false),
  (1, $$Assume the whole site is disallowed rather than crawling it$$, true),
  (2, $$Crawl only the pages that are listed in a sitemap$$, false),
  (3, $$Use the rules for the `*` user agent from a previously guessed default$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'httpx-keepalive-limit', 'hard',
         $$In `httpx.Limits`, what does `max_keepalive_connections` cap?$$,
         $$It caps the number of idle connections the pool keeps open for reuse. The total number of connections is `max_connections`, and how long an idle connection may live is `keepalive_expiry`.$$,
         'https://www.python-httpx.org/advanced/resource-limits/',
         ARRAY['httpx', 'connection-pooling']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The total number of connections the client may have open at once$$, false),
  (1, $$The number of requests that may be sent over one connection$$, false),
  (2, $$The number of idle connections the pool keeps open for reuse$$, true),
  (3, $$The number of seconds an idle connection may stay open$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bounded-semaphore', 'hard',
         $$How does `asyncio.BoundedSemaphore` differ from `asyncio.Semaphore`?$$,
         $$A plain `Semaphore` lets you call `release()` more often than `acquire()`, which silently raises its limit. `BoundedSemaphore` raises `ValueError` if `release()` would push the counter above its initial value, which catches such bugs.$$,
         'https://docs.python.org/3/library/asyncio-sync.html',
         ARRAY['asyncio', 'concurrency']
  FROM topics WHERE slug = 'python-logging-http'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It allows several tasks at once, while `Semaphore` allows only one$$, false),
  (1, $$It is thread-safe, while `Semaphore` can only be used within one thread$$, false),
  (2, $$It stops waiting tasks after a timeout, while `Semaphore` waits forever$$, false),
  (3, $$It raises `ValueError` when released above its initial value, which `Semaphore` allows$$, true)
) AS v(position, text, is_correct);
