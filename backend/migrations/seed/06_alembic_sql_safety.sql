INSERT INTO topics (slug, title, description)
VALUES ('alembic-sql-safety', $$Migrations and SQL safety$$, $$Alembic migrations, least-privilege database roles, and defending against SQL injection when running generated SQL.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-down-revision', 'easy',
         $$In an Alembic migration file, what is the purpose of the `down_revision` variable?$$,
         $$Each revision names its parent in `down_revision`, and Alembic links the files into one ordered chain from these values. The first revision has `None` there. It does not hold SQL or any date.$$,
         'https://alembic.sqlalchemy.org/en/latest/tutorial.html',
         ARRAY['alembic', 'revisions']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stores the SQL that `downgrade()` runs when the revision is reverted$$, false),
  (1, $$It gives the date after which the revision may no longer be applied$$, false),
  (2, $$It names the parent revision, which defines the order migrations are applied in$$, true),
  (3, $$It sets how many earlier revisions are reverted when this one is downgraded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-upgrade-twice', 'easy',
         $$You run `alembic upgrade head` on a database that is already at the newest revision. What does Alembic do?$$,
         $$Alembic reads the current revision from its version table and only applies revisions after it, so there is nothing to run. This is why upgrading is safe to repeat on every deploy, and a test can assert that a second upgrade applies nothing.$$,
         'https://alembic.sqlalchemy.org/en/latest/tutorial.html',
         ARRAY['alembic', 'testing', 'idempotence']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing is applied, because the version table already records the newest revision$$, true),
  (1, $$It re-runs every `upgrade()` function from the first revision again$$, false),
  (2, $$It re-runs only the `upgrade()` of the newest revision to be safe$$, false),
  (3, $$It downgrades to the base revision and then upgrades back to head$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-stamp', 'medium',
         $$A database already has exactly the schema that revision `0005` would produce, because it was built by an older tool. Which command tells Alembic the database is at `0005` without running any migration?$$,
         $$`alembic stamp` only writes the given revision into the version table and runs no migrations. `upgrade` would try to execute the revisions and fail on objects that already exist.$$,
         'https://alembic.sqlalchemy.org/en/latest/api/commands.html',
         ARRAY['alembic', 'stamp', 'adoption']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`alembic upgrade 0005`, which skips objects that already exist$$, false),
  (1, $$`alembic downgrade 0005`, which marks the database as being at that revision$$, false),
  (2, $$`alembic revision 0005`, which registers the database at that revision$$, false),
  (3, $$`alembic stamp 0005`, which records the revision and runs no migration$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-multiple-heads', 'medium',
         $$Two developers each add a migration whose `down_revision` is the same parent, and both are merged. What happens on `alembic upgrade head`, and how is it fixed?$$,
         $$Two children of one parent create two heads, and Alembic will not guess between them: `head` fails with a multiple-heads error. `alembic merge` creates a revision whose `down_revision` lists both heads and joins the branches.$$,
         'https://alembic.sqlalchemy.org/en/latest/branches.html',
         ARRAY['alembic', 'branches', 'heads']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Alembic applies both in file name order, and no fix is needed$$, false),
  (1, $$It fails because of multiple heads, and `alembic merge` creates a revision joining them$$, true),
  (2, $$Only the newer file is applied and the older one is silently ignored$$, false),
  (3, $$It fails, and the fix is to delete one file so the chain stays linear$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-offline-no-select', 'medium',
         $$Why does a migration that runs a `SELECT`, then decides what to do from the rows, not work with `alembic upgrade head --sql`?$$,
         $$In offline (`--sql`) mode Alembic only writes SQL text to output, and no database connection exists to run a query or read results. Migrations meant for both modes use directives that emit SQL without needing to read data.$$,
         'https://alembic.sqlalchemy.org/en/latest/offline.html',
         ARRAY['alembic', 'offline-mode', 'sql-script']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Offline mode has no database connection, so there is nothing to run the query or return rows$$, true),
  (1, $$Offline mode only supports `CREATE` statements and rejects every `SELECT`$$, false),
  (2, $$Offline mode runs inside a read-only transaction that blocks queries on data$$, false),
  (3, $$Offline mode skips the version table, so the result of a query is lost on commit$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-nullpool', 'medium',
         $$Alembic's `env.py` commonly creates its engine with `poolclass=NullPool`. Why does that suit a short-lived migration run?$$,
         $$`NullPool` does not pool: it opens a real connection when needed and closes it when released. A command that runs once and exits then leaves no idle pooled connections behind.$$,
         'https://docs.sqlalchemy.org/en/20/core/pooling.html',
         ARRAY['alembic', 'sqlalchemy', 'connection-pool']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps one connection open so later migrations in the run reuse the same session$$, false),
  (1, $$It makes DDL statements transactional so a failed migration rolls back$$, false),
  (2, $$It does not pool, so each connection is really closed when released and none lingers$$, true),
  (3, $$It shares the application's pool so migrations never open an extra connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-autogenerate-rename', 'medium',
         $$You rename a mapped column from `name` to `full_name` and run `alembic revision --autogenerate`. What does the candidate migration contain?$$,
         $$Autogenerate cannot tell a rename from a drop plus an add, so it would delete the old column and its data. Candidate migrations must always be reviewed, and a rename should be hand-edited into a real rename operation.$$,
         'https://alembic.sqlalchemy.org/en/latest/autogenerate.html',
         ARRAY['alembic', 'autogenerate', 'review']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A single `alter_column` call that renames the column and keeps its data$$, false),
  (1, $$A drop of `name` and an add of `full_name`, which loses the data unless edited by hand$$, true),
  (2, $$An empty migration, since a renamed column does not change the schema$$, false),
  (3, $$A rename plus an automatic copy of the data from the old column to the new one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alembic-naming-convention', 'medium',
         $$Why define a `naming_convention` on the `MetaData` that Alembic uses?$$,
         $$Unnamed constraints get names generated by the database, which differ between backends and are hard to predict. A convention gives every constraint a consistent name, so migrations can drop or alter them by name.$$,
         'https://alembic.sqlalchemy.org/en/latest/naming.html',
         ARRAY['alembic', 'constraints', 'naming']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes the database check constraints faster when rows are inserted$$, false),
  (1, $$It lets Alembic skip the version table when comparing schemas$$, false),
  (2, $$It encrypts constraint definitions so they are hidden from other roles$$, false),
  (3, $$It gives constraints predictable names, so a later migration can drop or alter them by name$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exec-driver-sql-paramstyle', 'hard',
         $$SQLAlchemy's `Connection.exec_driver_sql()` is given a SQL string with bound parameters. Which placeholder syntax must the string use?$$,
         $$`exec_driver_sql()` runs the string on the DBAPI cursor with no SQL compilation, so SQLAlchemy does not translate markers. The placeholders must be in the paramstyle of the underlying driver, such as `%(name)s` for psycopg.$$,
         'https://docs.sqlalchemy.org/en/20/core/connections.html',
         ARRAY['sqlalchemy', 'exec_driver_sql', 'paramstyle']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Colon names such as `:name`, which SQLAlchemy rewrites for the driver first$$, false),
  (1, $$Only question marks, because SQLAlchemy converts them to the driver style$$, false),
  (2, $$The paramstyle of the underlying DBAPI driver, since the string is passed through as is$$, true),
  (3, $$None, because `exec_driver_sql()` does not accept bound parameters at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'psycopg-literal-percent', 'medium',
         $$A query is run through psycopg with parameters, and the SQL text itself must contain a literal percent sign (for example inside a `LIKE` pattern). How is it written?$$,
         $$When parameters are used, psycopg treats `%` as a placeholder marker, so a literal percent sign must be doubled as `%%`. A single `%` would be read as the start of a placeholder.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/params.html',
         ARRAY['psycopg', 'placeholders', 'escaping']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Doubled, as `%%`$$, true),
  (1, $$Escaped with a backslash, as `\%`$$, false),
  (2, $$Left as a single `%`, because only `%s` is special$$, false),
  (3, $$Wrapped in square brackets, as `[%]`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'migration-expand-then-contract', 'medium',
         $$During a rolling deploy, old application code may still run against the database after a migration has been applied. Which change is the safest in that migration?$$,
         $$The expand and contract pattern first adds the new structure alongside the old one, with nullable or defaulted columns so existing clients keep working. The old structure is removed only in a later release, once nothing uses it.$$,
         'https://www.prisma.io/dataguide/types/relational/expand-and-contract-pattern',
         ARRAY['migrations', 'zero-downtime', 'compatibility']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rename the old column in place, so both code versions use the new name$$, false),
  (1, $$Drop the old column in the same migration that adds its replacement$$, false),
  (2, $$Add a `NOT NULL` column with no default, so the new code can rely on it$$, false),
  (3, $$Add the new column as nullable or defaulted and keep the old one until it is unused$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-passwords-in-migrations', 'easy',
         $$A migration creates a database role for the application. Where should that role's password come from?$$,
         $$Credentials are configuration and must be kept apart from code, so that the codebase could be published without exposing them. The password should come from per-deployment config such as an environment variable, set outside the migration.$$,
         'https://12factor.net/config',
         ARRAY['secrets', 'configuration', 'migrations']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A constant in the migration file, because the repository is private$$, false),
  (1, $$Deployment configuration such as an environment variable, applied outside the migration$$, true),
  (2, $$A base64 encoded string in the migration, so it is not readable$$, false),
  (3, $$A code comment in the migration, so it is removed when the code runs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'roles-are-cluster-wide', 'easy',
         $$In PostgreSQL, a migration creates a role while connected to one database. Where does that role exist?$$,
         $$Roles are global to the database cluster, not per database, so the role is visible from every database on that server. This is why a downgrade should revoke the role's privileges in this database rather than assume it can drop a role other databases may use.$$,
         'https://www.postgresql.org/docs/current/database-roles.html',
         ARRAY['postgres', 'roles', 'cluster']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only inside that one database, and other databases cannot see it$$, false),
  (1, $$Only inside the `public` schema of that database$$, false),
  (2, $$Across the whole cluster, so every database on the server can see the role$$, true),
  (3, $$Only for the current session, until the connection is closed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alter-role-set-login-time', 'hard',
         $$A role has sessions open when you run `ALTER ROLE app_ro SET statement_timeout = '10s'`. Which sessions get the 10 second timeout?$$,
         $$Role-specific settings are applied only when a session starts, at login. Sessions that are already open keep the values they began with, so they must reconnect to pick up the change.$$,
         'https://www.postgresql.org/docs/current/sql-alterrole.html',
         ARRAY['postgres', 'alter-role', 'settings']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sessions that the role starts afterwards, since the setting is applied at login$$, true),
  (1, $$Every open session of the role, as soon as the command finishes$$, false),
  (2, $$All sessions on the server, after `postgresql.conf` is reloaded$$, false),
  (3, $$Only sessions that run `SET ROLE app_ro` after the command$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'read-only-transaction-truncate', 'easy',
         $$Inside a PostgreSQL `READ ONLY` transaction, which of these commands is rejected?$$,
         $$A read-only transaction disallows commands that change data or schema, including `TRUNCATE`, `INSERT`, `UPDATE`, `DELETE`, and all `CREATE`, `ALTER` and `DROP` commands. Plain queries and `SHOW` are allowed.$$,
         'https://www.postgresql.org/docs/current/sql-set-transaction.html',
         ARRAY['postgres', 'read-only', 'transactions']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SELECT count(*) FROM items`$$, false),
  (1, $$`TRUNCATE items`$$, true),
  (2, $$`SHOW statement_timeout`$$, false),
  (3, $$`EXPLAIN SELECT * FROM items`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'grant-select-on-view-only', 'medium',
         $$A role has `SELECT` on a view but no privileges at all on the tables the view reads. With default view options, what happens when the role queries the view?$$,
         $$By default, access to the underlying tables is checked against the view owner, not the caller. That makes a view a safe way to expose only chosen columns and rows. With `security_invoker = true` the caller's own privileges would be checked instead.$$,
         'https://www.postgresql.org/docs/current/sql-createview.html',
         ARRAY['postgres', 'views', 'least-privilege']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It fails, because privileges on a view cannot be granted without the base tables$$, false),
  (1, $$It works only if the view was created `WITH (security_invoker = true)`$$, false),
  (2, $$It works, because base tables are checked against the view owner's permissions$$, true),
  (3, $$It fails, because base tables are always checked against the calling role$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sql-injection-parameters', 'easy',
         $$Which is the safest way to put a user-supplied value into a SQL query when using a Python database driver?$$,
         $$Passing values separately from the query text lets the driver and server handle them as data. The psycopg docs say never to merge values into a query with `%` or `+`, because untrusted input could then change the SQL.$$,
         'https://www.psycopg.org/psycopg3/docs/basic/params.html',
         ARRAY['sql-injection', 'parameters', 'psycopg']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep the query text constant and pass the value as a separate parameter$$, true),
  (1, $$Build the query with an f-string after replacing every quote in the value$$, false),
  (2, $$Join the value into the query with `+` after removing semicolons from it$$, false),
  (3, $$Format the value into the text with `%` and then pass the final string to the driver$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'allowlist-over-denylist', 'medium',
         $$Why is an allowlist (only these tables may be read) usually stronger than a denylist (these keywords are forbidden) for restricting generated SQL?$$,
         $$A denylist has to recognise every dangerous input in advance, so anything missed passes. An allowlist defines what is accepted and rejects the rest, so cases nobody thought of are still refused.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/Input_Validation_Cheat_Sheet.html',
         ARRAY['allowlist', 'denylist', 'validation']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs faster, because checking a short list of keywords is cheaper than checking tables$$, false),
  (1, $$It lets users write any SQL, since unknown names are assumed to be harmless$$, false),
  (2, $$It removes the need for the database to check privileges at all$$, false),
  (3, $$It rejects anything not known to be safe, so a case nobody foresaw is still refused$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sqlglot-parse-statement-list', 'medium',
         $$What does `sqlglot.parse(sql, read="postgres")` return for the text `SELECT 1; SELECT 2`, and how can a guard use it?$$,
         $$`parse` returns a list of syntax trees, one per statement, so a guard can reject the input when the list does not hold exactly one statement.$$,
         'https://sqlglot.com/sqlglot.html',
         ARRAY['sqlglot', 'parsing', 'sql-guard']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A single syntax tree holding only the first statement, and the second is dropped$$, false),
  (1, $$A list with one syntax tree per statement, so a guard can require exactly one$$, true),
  (2, $$A `ParseError`, because the parser never accepts a semicolon in the text$$, false),
  (3, $$A single `Block` tree merging both statements, so the guard cannot count them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sqlglot-lenient-parser', 'hard',
         $$Which statement about the `sqlglot` parser is accurate, and what does it imply for a SQL safety check?$$,
         $$sqlglot describes itself as a transpiler and not a validator, with a deliberately lenient parser that can accept queries a real engine would reject. A parse check should therefore be backed by limits enforced in the database itself.$$,
         'https://github.com/tobymao/sqlglot',
         ARRAY['sqlglot', 'validation', 'defence-in-depth']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It sends each query to the database first, so accepted SQL is guaranteed to be valid$$, false),
  (1, $$It rejects all SQL outside the ANSI standard, so dialect tricks cannot get through$$, false),
  (2, $$It is lenient and not a validator, so database-side limits are still needed$$, true),
  (3, $$It proves a parsed query is safe, so a database role adds nothing further$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'postgres-nested-block-comments', 'hard',
         $$Which feature of PostgreSQL SQL makes a simple regular expression for stripping `/* ... */` comments unreliable?$$,
         $$PostgreSQL block comments nest, and a comment ends only at its matching `*/`. A regex that stops at the first `*/` can leave part of a comment in the text, which a validator might then misread.$$,
         'https://www.postgresql.org/docs/current/sql-syntax-lexical.html',
         ARRAY['postgres', 'comments', 'regex']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Block comments can nest, so a comment ends at its matching `*/` and not the first one$$, true),
  (1, $$Block comments end at the end of the line, just like `--` comments do$$, false),
  (2, $$Block comments must be closed by a semicolon before the next token$$, false),
  (3, $$Block comments are allowed only at the start of a statement$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'explain-analyze-executes', 'hard',
         $$A guard allows only read-only queries. Why must it still refuse `EXPLAIN ANALYZE DELETE FROM items`?$$,
         $$With `ANALYZE`, the statement is actually executed and only the query output is discarded, so its side effects still happen. A plain `EXPLAIN` without `ANALYZE` only plans the statement.$$,
         'https://www.postgresql.org/docs/current/sql-explain.html',
         ARRAY['postgres', 'explain', 'sql-guard']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`EXPLAIN` always runs in autocommit mode, so its changes can never be rolled back$$, false),
  (1, $$The plan output reveals the contents of the rows that the delete would remove$$, false),
  (2, $$`EXPLAIN ANALYZE` skips permission checks, so any role can delete any row$$, false),
  (3, $$`ANALYZE` really executes the statement, so the delete happens as usual$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'set-config-function', 'hard',
         $$Why would a guard for generated read-only `SELECT` queries block calls to `set_config()`?$$,
         $$`set_config()` is the function form of the `SET` command, so a plain `SELECT` can change settings for the rest of the session, such as a timeout or a read-only default. It does not return table data or create objects.$$,
         'https://www.postgresql.org/docs/current/functions-admin.html',
         ARRAY['postgres', 'set_config', 'sql-guard']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns the full contents of any table the role can name$$, false),
  (1, $$It works like `SET`, so a `SELECT` could change session settings such as timeouts$$, true),
  (2, $$It creates a temporary table that other roles could read$$, false),
  (3, $$It takes a table lock that blocks all other readers until the session ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'defence-in-depth-sql', 'easy',
         $$A service checks generated SQL in code and also runs it as a database role that can only `SELECT` from a few views. Why keep both layers?$$,
         $$Defence in depth means one layer's gap does not decide the outcome. If a validator misses a case, least-privilege database access still limits the damage, and the reverse holds too.$$,
         'https://cheatsheetseries.owasp.org/cheatsheets/SQL_Injection_Prevention_Cheat_Sheet.html',
         ARRAY['defence-in-depth', 'least-privilege', 'sql-injection']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The role cannot enforce anything, so only the code check protects the data$$, false),
  (1, $$The code check is redundant once a role exists and stays only for style$$, false),
  (2, $$If one layer has a gap, the other still limits what a bad query can do$$, true),
  (3, $$The parser cannot work unless the query runs under a restricted role$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'migration-downgrade-roundtrip', 'medium',
         $$A test runs `upgrade head`, then `downgrade base`, then `upgrade head` again on an empty database. What does a failure in the second upgrade usually reveal?$$,
         $$`downgrade base` should undo every revision in reverse order and leave an empty schema. If a `downgrade()` forgot something its `upgrade()` created, the second upgrade fails when it tries to create that object again.$$,
         'https://alembic.sqlalchemy.org/en/latest/tutorial.html',
         ARRAY['alembic', 'testing', 'downgrade']
  FROM topics WHERE slug = 'alembic-sql-safety'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some `downgrade()` left behind an object its `upgrade()` created, so creating it again fails$$, true),
  (1, $$The database server is too old to run any migration written for it$$, false),
  (2, $$Autogenerate missed a model column when the first revision was written$$, false),
  (3, $$The version table was dropped, so Alembic forgot every revision it had applied$$, false)
) AS v(position, text, is_correct);
