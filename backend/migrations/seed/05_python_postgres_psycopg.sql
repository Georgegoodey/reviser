INSERT INTO topics (slug, title, description)
VALUES ('python-postgres-psycopg', $$Python: Postgres access with psycopg$$, $$Using PostgreSQL safely from Python with psycopg 3: parameterised queries, connection pools, transactions, composing SQL, and common PostgreSQL features such as upserts, unnest, advisory locks and window functions.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'params-never-format-values', 'easy',
         $$In psycopg 3, which is the correct way to run a query that filters on a value supplied by a user?$$,
         $$Passing values as the second argument lets psycopg send them separately from the query text, so quotes inside the data cannot change the SQL. Merging values with `%`, an f-string or `+` is the classic route to SQL injection.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/params.html',
         ARRAY['sql-injection', 'parameters']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`cur.execute("SELECT * FROM users WHERE name = '%s'" % name)`$$, false),
  (1, $$`cur.execute(f"SELECT * FROM users WHERE name = '{name}'")`$$, false),
  (2, $$`cur.execute("SELECT * FROM users WHERE name = %s", (name,))`$$, true),
  (3, $$`cur.execute("SELECT * FROM users WHERE name = '" + name + "'")`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'named-placeholders', 'easy',
         $$Which statement about named placeholders such as `%(name)s` in psycopg 3 is correct?$$,
         $$Psycopg accepts `%s` with a sequence or `%(name)s` with a mapping, and named parameters can be given in any order and repeated. Nothing limits them to `executemany()`.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/params.html',
         ARRAY['parameters', 'placeholders']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They take a mapping as the parameters, and the names can appear in any order and be reused in the query$$, true),
  (1, $$They must appear in the query in the same order as the mapping's keys, and each name can be used only once$$, false),
  (2, $$They are only available in `executemany()`, never in `execute()`$$, false),
  (3, $$They are not supported in psycopg 3, which accepts only the positional `%s` style$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compose-identifier-safely', 'medium',
         $$A function must query a table whose name is only known at runtime. Which is the safe way to build the query with psycopg 3?$$,
         $$`Identifier` quotes the name as a SQL identifier, so it cannot inject extra SQL. Bound parameters carry values only, and `sql.SQL` does no escaping, so wrapping an f-string in it changes nothing.$$,
         'https://www.psycopg.org/psycopg3/docs/api/sql.html',
         ARRAY['sql-module', 'identifiers']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`cur.execute("SELECT * FROM %s", (table,))`$$, false),
  (1, $$`cur.execute(sql.SQL(f"SELECT * FROM {table}"))`$$, false),
  (2, $$`cur.execute("SELECT * FROM " + table)`$$, false),
  (3, $$`sql.SQL("SELECT * FROM {}").format(sql.Identifier(table))`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ddl-cannot-bind-parameters', 'medium',
         $$Why does `cur.execute("ALTER ROLE app PASSWORD %s", (pw,))` fail in psycopg 3, and what is the usual fix?$$,
         $$Psycopg 3 sends query and values to the server separately, and PostgreSQL does not accept bound parameters in data definition statements. Composing with `sql.SQL`, `sql.Identifier` and `sql.Literal` escapes the pieces safely, whereas an f-string would not.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/from_pg2.html',
         ARRAY['ddl', 'sql-module']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`%s` placeholders are valid only in SELECT statements, so the value has to be formatted into the string with an f-string$$, false),
  (1, $$Server-side binding does not work for DDL statements, so the statement is composed client-side with `psycopg.sql`, for example using `sql.Literal` for the value$$, true),
  (2, $$Passwords must always be passed as `bytes`, so the tuple needs `pw.encode()` instead of `pw`$$, false),
  (3, $$`ALTER ROLE` needs an open transaction, so the call must be wrapped in `conn.transaction()` to make the placeholder work$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'any-with-python-list', 'medium',
         $$What is the idiomatic way in psycopg 3 to select rows whose `id` is in a Python list of ids?$$,
         $$A Python list is adapted to a PostgreSQL array, and `= ANY(array)` compares against it (and still works for an empty list, where `IN ()` is invalid SQL). Psycopg 3 does not support `IN %s` with a list or tuple.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/adapt.html',
         ARRAY['any', 'lists']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`cur.execute("SELECT * FROM t WHERE id IN %s", [ids])`$$, false),
  (1, $$`cur.execute("SELECT * FROM t WHERE id = ANY(%s)", [ids])`$$, true),
  (2, $$`cur.execute("SELECT * FROM t WHERE id IN %s", (tuple(ids),))`$$, false),
  (3, $$`cur.execute("SELECT * FROM t WHERE id = %s", [ids])`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dict-row-factory', 'easy',
         $$What does setting `row_factory=dict_row` on a psycopg 3 connection change?$$,
         $$`dict_row` produces mappings such as `{'name': 'John', 'age': 33}`, whereas the default is plain tuples. Building instances of your own class is `class_row`, and named tuples are `namedtuple_row`.$$,
         'https://www.psycopg.org/psycopg3/docs/advanced/rows.html',
         ARRAY['row-factory', 'dict_row']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each fetched row becomes an instance of a class that you supply, built from the column names$$, false),
  (1, $$Each fetched row becomes a named tuple whose fields are the column names$$, false),
  (2, $$Rows are streamed lazily from a server-side cursor instead of being fetched all at once$$, false),
  (3, $$Each fetched row is returned as a dictionary keyed by column name instead of a tuple$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pool-kwargs-row-factory', 'medium',
         $$How can every connection created by a psycopg_pool `ConnectionPool` be given `row_factory=dict_row`?$$,
         $$The pool builds connections roughly as `connection_class(conninfo, **kwargs)`, so `kwargs` is the place for connection options such as `row_factory` or `autocommit`. `pool.connection()` only takes a timeout.$$,
         'https://www.psycopg.org/psycopg3/docs/advanced/pool.html',
         ARRAY['pool', 'row-factory']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Pass `kwargs={"row_factory": dict_row}` to `ConnectionPool`, which forwards them when it creates each connection$$, true),
  (1, $$Pass `row_factory=dict_row` to each `pool.connection()` call, because the pool itself accepts no connection settings$$, false),
  (2, $$Convert each result after `fetchall()`, because connections created by a pool cannot use a row factory$$, false),
  (3, $$Set `min_size=dict_row`, since the pool's size arguments also select the row type$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'connection-context-commits-and-closes', 'hard',
         $$In psycopg 3, what happens when a `with psycopg.connect(...) as conn:` block exits without an exception?$$,
         $$In psycopg 3 the connection context commits at the end of the block (or rolls back on an exception) and then closes the connection. The 'ends the transaction but leaves the connection open' behaviour belongs to psycopg 2.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/transactions.html',
         ARRAY['connection', 'transactions']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The transaction is rolled back and the connection is closed, so `conn.commit()` must be called explicitly$$, false),
  (1, $$The transaction is committed but the connection stays open for later reuse$$, false),
  (2, $$The transaction is committed and the connection is closed$$, true),
  (3, $$Nothing is sent to the server, and the connection is closed only when it is garbage collected$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pool-connection-context-rollback', 'medium',
         $$What happens when a `with pool.connection() as conn:` block raises an exception in a psycopg_pool `ConnectionPool`?$$,
         $$Leaving `pool.connection()` normally commits, and leaving it with an exception rolls back, after which the connection is returned to the pool for reuse. A connection that is no longer in a working state is replaced.$$,
         'https://www.psycopg.org/psycopg3/docs/advanced/pool.html',
         ARRAY['pool', 'transactions']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The transaction is committed so partial work is kept, then the connection is closed$$, false),
  (1, $$The connection goes back to the pool with its transaction still open for the next client to clean up$$, false),
  (2, $$The open transaction is rolled back and the connection is returned to the pool$$, true),
  (3, $$The whole pool is shut down, because a failed block means the database is unhealthy$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pool-timeout-raises-pooltimeout', 'medium',
         $$All `max_size` connections of a psycopg_pool `ConnectionPool` are checked out when a new client calls `pool.connection()`. What happens when the pool's `timeout` runs out?$$,
         $$`connection()` waits up to `timeout` seconds (30 by default) for a free connection and then raises `PoolTimeout`, which lets an application turn pool exhaustion into a clear error. The pool never grows beyond `max_size`.$$,
         'https://www.psycopg.org/psycopg3/docs/api/pool.html',
         ARRAY['pool', 'timeout']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A new connection beyond `max_size` is opened for that client$$, false),
  (1, $$The call returns `None` and the caller is expected to retry$$, false),
  (2, $$The oldest checked-out connection is closed and handed to the waiting client$$, false),
  (3, $$A `PoolTimeout` is raised, so the request fails instead of waiting for ever$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pool-min-max-size', 'medium',
         $$A `ConnectionPool` is created with `min_size=1, max_size=8`. What does that mean?$$,
         $$When `max_size` is greater than `min_size` the pool is dynamic: it grows on demand and closes surplus connections after `max_idle`. Each checked-out connection serves one client, and later clients wait for it rather than failing.$$,
         'https://www.psycopg.org/psycopg3/docs/advanced/pool.html',
         ARRAY['pool', 'sizing']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps at least 1 connection and can grow to 8 under load, closing the extra ones after they have been idle for a while$$, true),
  (1, $$It opens 8 connections immediately and keeps all of them open for the life of the pool$$, false),
  (2, $$At most 8 clients may ever use the pool, and a ninth gets `TooManyRequests` straight away$$, false),
  (3, $$Up to 8 connections are open, and each one is shared by several clients at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'idle-in-transaction-select', 'hard',
         $$In psycopg 3's default (non-autocommit) mode, code runs only a `SELECT` and then keeps the connection open without committing or rolling back. What problem can this cause?$$,
         $$By default even a plain `SELECT` begins a transaction, and leaving it open is an undesirable 'idle in transaction' state that holds locks and bloats tables. On a pool, leave the block (or commit/roll back) so the connection is returned clean.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/transactions.html',
         ARRAY['transactions', 'pool', 'idle-in-transaction']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `SELECT` never starts a transaction in psycopg 3, so nothing is affected$$, false),
  (1, $$The session stays "idle in transaction", which can hold locks and stop dead rows being cleaned up, causing table bloat$$, true),
  (2, $$The server rolls the transaction back after one second and the client then sees errors on its next statement$$, false),
  (3, $$The next statement on that connection fails until a `VACUUM` has been run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'statement-timeout-meaning', 'easy',
         $$What does the PostgreSQL setting `statement_timeout` do?$$,
         $$`statement_timeout` aborts a statement once it has taken longer than the set time, which keeps runaway queries from tying up a pooled connection. Lock waits are covered by `lock_timeout`, and idle sessions by separate idle timeouts.$$,
         'https://www.postgresql.org/docs/current/runtime-config-client.html',
         ARRAY['statement_timeout', 'timeouts']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It closes a session that has sent no query for the given time$$, false),
  (1, $$It limits only the time a statement may wait to acquire a lock$$, false),
  (2, $$It limits the time allowed to open a new connection to the server$$, false),
  (3, $$It aborts any statement that runs longer than the given time, and zero (the default) disables it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'set-local-vs-set-pooled', 'hard',
         $$A pooled connection needs a different `statement_timeout` for one unit of work only. Why is `SET LOCAL` safer than plain `SET` here?$$,
         $$The effect of `SET LOCAL` lasts only until the end of the current transaction, committed or not, while `SET` persists for the session once committed. A pooled connection outlives the transaction, so a session-level change would affect later borrowers.$$,
         'https://www.postgresql.org/docs/current/sql-set.html',
         ARRAY['set-local', 'pool', 'statement_timeout']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SET LOCAL` ends with the current transaction, whereas `SET` lasts until the session ends and would leak to the next user of that connection$$, true),
  (1, $$`SET LOCAL` applies to every session of the database role, so all pooled connections get the value at once$$, false),
  (2, $$`SET LOCAL` also works outside a transaction block, whereas plain `SET` requires one$$, false),
  (3, $$`SET` is undone at commit, while `SET LOCAL` is committed permanently$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'on-conflict-do-update-atomic', 'medium',
         $$What does `INSERT ... ON CONFLICT (key) DO UPDATE` guarantee that a `SELECT` followed by a separate `INSERT` or `UPDATE` does not?$$,
         $$PostgreSQL guarantees that one of the two outcomes (insert or update) happens, even under high concurrency, so there is no race between the check and the write. The conflict target must be a unique index or constraint.$$,
         'https://www.postgresql.org/docs/current/sql-insert.html',
         ARRAY['upsert', 'on-conflict']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The conflicting row is deleted and re-inserted with a new primary key$$, false),
  (1, $$Concurrent sessions are serialised by an exclusive lock on the whole table$$, false),
  (2, $$An atomic outcome of either an insert or an update, even under high concurrency$$, true),
  (3, $$It works without any unique index or constraint on the key columns$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'on-conflict-do-nothing-returning', 'hard',
         $$What does `INSERT INTO t (k) VALUES (1), (2) ON CONFLICT DO NOTHING RETURNING k` return when a row with `k = 1` already exists and `k` is unique?$$,
         $$`RETURNING` reports only rows that were inserted (or updated or selected), so a row skipped by `DO NOTHING` is absent. Code that needs the id of an existing row must therefore select it separately or use `DO UPDATE`.$$,
         'https://www.postgresql.org/docs/current/sql-insert.html',
         ARRAY['upsert', 'returning']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both rows, because `RETURNING` echoes every row that was proposed$$, false),
  (1, $$Only the row that was actually inserted (`k = 2`), because skipped rows are not returned$$, true),
  (2, $$No rows at all, because any conflict aborts the whole statement$$, false),
  (3, $$An error, because `DO NOTHING` cannot be combined with `RETURNING`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unnest-batch-update', 'hard',
         $$Which statement updates many rows in one round trip from two equal-length Python lists, `ids` and `values`, passed as parameters?$$,
         $$The multi-array form of `unnest` is allowed in the FROM clause and expands the arrays side by side into rows, which can then be joined to the target table. The other forms either are invalid or would assign the same value to every row.$$,
         'https://www.postgresql.org/docs/current/functions-array.html',
         ARRAY['unnest', 'batch', 'update']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`UPDATE t SET x = unnest(%s) WHERE id = unnest(%s)`$$, false),
  (1, $$`UPDATE t SET x = ANY(%s) WHERE id = ANY(%s)`$$, false),
  (2, $$`UPDATE t SET x = %s WHERE id = ANY(%s)` with the list of values as the first parameter$$, false),
  (3, $$`UPDATE t SET x = v.x FROM unnest(%s::bigint[], %s::numeric[]) AS v(id, x) WHERE t.id = v.id`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'session-advisory-lock-survives-rollback', 'medium',
         $$A process runs `SELECT pg_advisory_lock(42)` on a connection and its transaction is then rolled back. Is the lock still held?$$,
         $$A session-level advisory lock is held until explicitly released or the session ends, regardless of rollback. If it should end with the transaction, use `pg_advisory_xact_lock`, which is released automatically at transaction end.$$,
         'https://www.postgresql.org/docs/current/explicit-locking.html',
         ARRAY['advisory-lock', 'locking']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, session-level advisory locks ignore transaction semantics and stay held until unlocked or the session ends$$, true),
  (1, $$No, every advisory lock is released automatically when the transaction rolls back$$, false),
  (2, $$No, a rollback releases it, although a commit would have kept it$$, false),
  (3, $$Yes, but it is released automatically after `lock_timeout` expires$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'timestamptz-storage', 'easy',
         $$How does PostgreSQL treat a `timestamptz` (`timestamp with time zone`) value?$$,
         $$Input is converted to UTC and the original time zone is not retained, while output is converted to the session's `TimeZone` setting. This is why timestamps with time zone are the safer choice when instants from different zones are compared.$$,
         'https://www.postgresql.org/docs/current/datatype-datetime.html',
         ARRAY['timestamptz', 'time-zones']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stores local time together with the UTC offset the value was written with$$, false),
  (1, $$It stores the value internally as UTC and converts it to the session time zone on output$$, true),
  (2, $$It stores the text exactly as supplied and parses it again on every read$$, false),
  (3, $$It stores UTC only when the session time zone is UTC, and local time otherwise$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'is-not-distinct-from-null', 'hard',
         $$A query runs `WHERE col = %s` and the application passes `None`. What happens, and what is the fix when NULLs should match?$$,
         $$An ordinary comparison with NULL yields NULL (unknown), so the row is filtered out. `IS NOT DISTINCT FROM` returns true when both sides are NULL and behaves like `=` otherwise.$$,
         'https://www.postgresql.org/docs/current/functions-comparison.html',
         ARRAY['null', 'is-not-distinct-from']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rows where `col` is NULL match, because psycopg rewrites `= NULL` to `IS NULL`$$, false),
  (1, $$The query raises a syntax error, so the parameter must be removed by hand$$, false),
  (2, $$No row matches, because `col = NULL` is never true. Use `col IS NOT DISTINCT FROM %s` to treat NULL as a comparable value$$, true),
  (3, $$Every row matches, because a comparison with NULL counts as true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'distinct-on-order-by', 'medium',
         $$Which query returns the most recent report for each `location`?$$,
         $$`DISTINCT ON` keeps the first row of each group, so the `ORDER BY` must start with the `DISTINCT ON` expressions and then order the rows within each group. Without `ORDER BY` the kept row is unpredictable, and plain `DISTINCT` does not reduce to one row per location.$$,
         'https://www.postgresql.org/docs/current/sql-select.html',
         ARRAY['distinct-on', 'order-by']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SELECT DISTINCT ON (location) location, time, report FROM weather_reports ORDER BY location, time DESC`$$, true),
  (1, $$`SELECT DISTINCT ON (location) location, time, report FROM weather_reports`$$, false),
  (2, $$`SELECT DISTINCT ON (location) location, time, report FROM weather_reports ORDER BY time DESC`$$, false),
  (3, $$`SELECT DISTINCT location, time, report FROM weather_reports ORDER BY time DESC`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'filter-aggregate', 'easy',
         $$How can one query count all rows and, separately, only the rows where `status = 'active'`?$$,
         $$`FILTER (WHERE ...)` feeds only matching rows to that aggregate. `count(status = 'active')` counts every row where the comparison is not NULL, so it counts non-matching rows as well.$$,
         'https://www.postgresql.org/docs/current/sql-expressions.html',
         ARRAY['aggregate', 'filter']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SELECT count(*), count(*) WHERE status = 'active' FROM t`$$, false),
  (1, $$`SELECT count(*), count(status = 'active') FROM t`$$, false),
  (2, $$`SELECT count(*), count(*) OVER (WHERE status = 'active') FROM t`$$, false),
  (3, $$`SELECT count(*), count(*) FILTER (WHERE status = 'active') FROM t`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lag-first-row-null', 'easy',
         $$In `lag(price) OVER (PARTITION BY item ORDER BY day)`, what value does the first row of each partition get?$$,
         $$`lag(value, offset, default)` returns the value from `offset` rows earlier in the partition, with offset defaulting to 1 and default to NULL. The first row has no earlier row, so it gets NULL.$$,
         'https://www.postgresql.org/docs/current/functions-window.html',
         ARRAY['window-functions', 'lag']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same row's own `price`$$, false),
  (1, $$`0`, because both the default offset and the default value are zero$$, false),
  (2, $$NULL, because there is no earlier row and no default was given$$, true),
  (3, $$An error, because `lag` requires a default value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'percentile-cont-interpolates', 'medium',
         $$For the values 1, 2, 3 and 4, what does `percentile_cont(0.5) WITHIN GROUP (ORDER BY x)` return, and how does `percentile_disc(0.5)` differ?$$,
         $$`percentile_cont` computes a continuous percentile and interpolates between adjacent inputs, so the median of 1 to 4 is 2.5. `percentile_disc` returns the first input value whose position reaches the fraction, here 2.$$,
         'https://www.postgresql.org/docs/current/functions-aggregate.html',
         ARRAY['percentile', 'aggregate']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2, while `percentile_disc` interpolates to 2.5$$, false),
  (1, $$2.5 by interpolating between adjacent values, while `percentile_disc` returns an actual input value (2)$$, true),
  (2, $$2.5, and `percentile_disc` returns the same because both interpolate$$, false),
  (3, $$3, because `percentile_cont` rounds up to the next input value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'executemany-bulk-copy', 'easy',
         $$The psycopg 3 documentation says `cursor.executemany()` is more efficient than separate `execute()` calls. What does it suggest considering for bulk inserts?$$,
         $$`executemany()` runs the same command for each parameter set, but for bulk `INSERT`s the documentation points to `copy()` as the better option. String-formatting rows would also reintroduce injection risks.$$,
         'https://www.psycopg.org/psycopg3/docs/api/cursors.html',
         ARRAY['executemany', 'bulk', 'copy']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Cursor.copy()`, which uses the COPY protocol$$, true),
  (1, $$A loop of `execute()` calls with `autocommit` enabled$$, false),
  (2, $$Formatting all rows into one huge `INSERT ... VALUES` string$$, false),
  (3, $$Calling `executemany()` with `returning=True`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'postgis-dwithin-index', 'medium',
         $$With PostGIS, why is `ST_DWithin(a, b, 500)` generally preferred to `ST_Distance(a, b) < 500` for finding nearby features?$$,
         $$The PostGIS docs state that `ST_DWithin` makes use of available indexes through a bounding-box comparison, and describe `ST_Distance` as non-indexable. Filtering with `ST_DWithin` first avoids computing distances for every row.$$,
         'https://postgis.net/docs/ST_DWithin.html',
         ARRAY['postgis', 'spatial-index']
  FROM topics WHERE slug = 'python-postgres-psycopg'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`ST_DWithin` returns the distance in metres, which `ST_Distance` cannot do$$, false),
  (1, $$`ST_DWithin` is the only function that accepts the `geography` type$$, false),
  (2, $$`ST_DWithin` includes a bounding-box test that can use a spatial index, whereas an `ST_Distance` comparison cannot$$, true),
  (3, $$`ST_Distance` accepts points only, while `ST_DWithin` accepts any geometry$$, false)
) AS v(position, text, is_correct);
