INSERT INTO topics (slug, title, path, description) VALUES ('database-transactions', $$Databases: transactions and isolation$$, ARRAY['Infrastructure and data', 'Databases'], $$How a database keeps data correct when many users work at once and when it crashes: ACID, isolation levels and the anomalies they allow, multiple row versions, row locks and deadlocks, optimistic and pessimistic control, write-ahead logging, and retrying after a serialisation failure.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'atomicity', 'easy',
         $$A transaction takes £50 from one account and adds it to another. The server crashes after the first update, before the commit. What does atomicity guarantee after the restart?$$,
         $$Atomicity means that all of a transaction happens or none of it does. This one never committed, so its first update is undone as well.$$,
         'https://www.postgresql.org/docs/17/glossary.html#GLOSSARY-ATOMICITY',
         ARRAY['acid', 'atomicity']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The second update is made as well$$, false),
  (1, $$Neither update has taken effect$$, true),
  (2, $$The first update is kept on its own$$, false),
  (3, $$Both updates wait to be confirmed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'durability', 'easy',
         $$What does durability, the D in ACID, promise?$$,
         $$Once the database has reported a commit, the change is recorded on storage that keeps its contents without power. A crash straight afterwards cannot undo it.$$,
         'https://www.postgresql.org/docs/17/glossary.html#GLOSSARY-DURABILITY',
         ARRAY['acid', 'durability']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A backup is made after every transaction$$, false),
  (1, $$A transaction never has to wait for another$$, false),
  (2, $$A started transaction always commits$$, false),
  (3, $$A committed transaction survives a crash$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'acid-consistency', 'easy',
         $$What does consistency, the C in ACID, promise?$$,
         $$If a transaction's result would break a constraint, it cannot commit and is rolled back. This C is about rules inside the database, not about copies on different servers.$$,
         'https://www.postgresql.org/docs/17/glossary.html#GLOSSARY-CONSISTENCY',
         ARRAY['acid', 'constraints']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$After a commit, the data still meets the rules declared for it$$, true),
  (1, $$A transaction gives the same result each time that it is run$$, false),
  (2, $$Every query takes about the same time, however busy the server is$$, false),
  (3, $$Every server that holds a copy of the data shows the same version$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dirty-read', 'easy',
         $$What is a dirty read?$$,
         $$The other transaction may still roll back. The reader has then used a value that never officially existed.$$,
         'https://en.wikipedia.org/wiki/Isolation_(database_systems)#Dirty_reads',
         ARRAY['isolation', 'anomalies']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading a value that breaks a constraint$$, false),
  (1, $$Reading a row that was deleted long ago$$, false),
  (2, $$Reading a change that has not been committed$$, true),
  (3, $$Reading a page that is not yet in memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'non-repeatable-read', 'easy',
         $$A transaction reads a row. Another transaction changes that row and commits. The first reads the row again and sees the new value. What is this called?$$,
         $$The same read gave two answers inside one transaction. It is not a dirty read, because the change had been committed by the time it was seen.$$,
         'https://en.wikipedia.org/wiki/Isolation_(database_systems)#Non-repeatable_reads',
         ARRAY['isolation', 'anomalies']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A serialisation failure$$, false),
  (1, $$A non-repeatable read$$, true),
  (2, $$A dirty read$$, false),
  (3, $$A lost update$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deadlock', 'easy',
         $$What is a deadlock between two transactions?$$,
         $$Neither can go on until the other lets go, so waiting longer does not help. It often happens when two transactions lock the same rows in opposite orders.$$,
         'https://www.postgresql.org/docs/17/explicit-locking.html#LOCKING-DEADLOCKS',
         ARRAY['locking', 'deadlocks']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each one has changed the same row to a different value$$, false),
  (1, $$One waits for a lock that a slow transaction holds$$, false),
  (2, $$One has ended without letting go of its locks$$, false),
  (3, $$Each one waits for a lock that the other one holds$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'optimistic-control', 'easy',
         $$How does optimistic concurrency control deal with possible conflicts?$$,
         $$It hopes that transactions will not clash, and tests this just before the commit. If another transaction has changed the same data, this one rolls back and can be tried again.$$,
         'https://en.wikipedia.org/wiki/Optimistic_concurrency_control#Phases_of_optimistic_concurrency_control',
         ARRAY['optimistic-control']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It lets work go ahead and checks for conflicts before the commit$$, true),
  (1, $$It locks each row before it is read, so conflicts cannot occur$$, false),
  (2, $$It runs all of the transactions one after another$$, false),
  (3, $$It lets the last transaction to commit overwrite the rest$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-statement-transaction', 'easy',
         $$In PostgreSQL, you run one `UPDATE` without `BEGIN`. It changes 999 rows and then fails on the next one. How many rows stay changed?$$,
         $$PostgreSQL wraps a statement in a transaction of its own if you do not start one. When any part of the statement fails, all of it is undone.$$,
         'https://www.postgresql.org/docs/17/tutorial-transactions.html#TUTORIAL-TRANSACTIONS',
         ARRAY['atomicity']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$999, as each row is saved as soon as it is changed$$, false),
  (1, $$999, until you run `ROLLBACK` to undo them all$$, false),
  (2, $$None, as the statement is a transaction of its own$$, true),
  (3, $$1,000, as the row that failed is tried once more$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'savepoint', 'medium',
         $$A PostgreSQL transaction inserts row A, sets a savepoint, inserts row B, rolls back to the savepoint and then commits. Which rows are saved?$$,
         $$Rolling back to a savepoint undoes only what came after it. The transaction stays open, and its earlier work can still be committed.$$,
         'https://www.postgresql.org/docs/17/tutorial-transactions.html#TUTORIAL-TRANSACTIONS',
         ARRAY['savepoints']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Row B only$$, false),
  (1, $$Both rows$$, false),
  (2, $$Neither row$$, false),
  (3, $$Row A only$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-makes-commit-safe', 'medium',
         $$With write-ahead logging, a commit can be reported before the changed table pages reach the disk. Why is it still safe?$$,
         $$The log records that describe the changes are written to disk before the commit is reported. After a crash, the database reads the log and makes any missing changes again.$$,
         'https://www.postgresql.org/docs/17/wal-intro.html#WAL-INTRO',
         ARRAY['write-ahead-logging', 'durability']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The changed pages have been sent to a second server$$, false),
  (1, $$The log on disk can be used to make the changes again$$, true),
  (2, $$The server will not stop until the pages are written$$, false),
  (3, $$The table can be rebuilt from the values in its indexes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'phantom-read', 'medium',
         $$How does a phantom read differ from a non-repeatable read?$$,
         $$In a phantom read, rows have joined or left the set that meets a condition. In a non-repeatable read, one row that was already read has changed.$$,
         'https://en.wikipedia.org/wiki/Isolation_(database_systems)#Phantom_reads',
         ARRAY['isolation', 'anomalies']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A repeated search returns a different set of rows$$, true),
  (1, $$A repeated search returns uncommitted changes$$, false),
  (2, $$It occurs when two transactions write one row$$, false),
  (3, $$It occurs when a transaction reads a table once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'read-committed-snapshots', 'medium',
         $$At PostgreSQL's default isolation level, a transaction runs the same `SELECT` twice. Can the second result include a change that another transaction committed in between?$$,
         $$The default is Read Committed, where every statement gets a fresh snapshot. At Repeatable Read, both statements would use the same snapshot.$$,
         'https://www.postgresql.org/docs/17/transaction-iso.html#XACT-READ-COMMITTED',
         ARRAY['isolation', 'read-committed']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as each statement also sees what others have not committed$$, false),
  (1, $$No, as the whole transaction sees the data as it was at the start$$, false),
  (2, $$Yes, as each statement sees what was committed before it began$$, true),
  (3, $$No, as the first `SELECT` locks the rows until the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'readers-do-not-wait', 'medium',
         $$In PostgreSQL, one transaction has updated a row but has not committed. Another runs a plain `SELECT` that returns that row. What happens?$$,
         $$PostgreSQL keeps the old version of the row while others may need it. With several versions, reading does not block writing and writing does not block reading.$$,
         'https://www.postgresql.org/docs/17/mvcc-intro.html#MVCC-INTRO',
         ARRAY['mvcc', 'locking']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns the old version of the row at once$$, true),
  (1, $$It waits until the first transaction has ended$$, false),
  (2, $$It returns the new, uncommitted version at once$$, false),
  (3, $$It fails at once, as the row has been locked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deadlock-detected', 'medium',
         $$PostgreSQL finds that two transactions are in a deadlock. What does it do?$$,
         $$Ending one transaction releases its locks. You cannot rely on which one is chosen, so an application should be ready to run its transaction again.$$,
         'https://www.postgresql.org/docs/17/explicit-locking.html#LOCKING-DEADLOCKS',
         ARRAY['deadlocks']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cancels both of them and undoes all their changes$$, false),
  (1, $$It leaves both to wait until someone ends one by hand$$, false),
  (2, $$It lets both go on as if there were no locks$$, false),
  (3, $$It cancels one of them so that the other can go on$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'optimistic-when-rare', 'medium',
         $$When does optimistic concurrency control tend to do better than taking locks in advance?$$,
         $$With few conflicts, almost every check passes and nobody has waited for a lock. With many conflicts, much work is thrown away and done again.$$,
         'https://en.wikipedia.org/wiki/Optimistic_concurrency_control',
         ARRAY['optimistic-control', 'locking']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When transactions often change the same few rows$$, false),
  (1, $$When transactions seldom touch the same data$$, true),
  (2, $$When work that fails must never be done again$$, false),
  (3, $$When every transaction updates one shared total$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'select-for-update', 'medium',
         $$At PostgreSQL's default isolation level, a transaction reads a stock level, works out a new one in application code and writes it back. What does reading with `SELECT ... FOR UPDATE` add?$$,
         $$The lock stops another transaction from changing the stock between the read and the write, so its change cannot be overwritten. A plain `SELECT` can still read the row.$$,
         'https://www.postgresql.org/docs/17/explicit-locking.html#LOCKING-ROWS',
         ARRAY['locking', 'lost-updates']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No other transaction can read the row until this one ends$$, false),
  (1, $$The write is repeated if another transaction undoes it$$, false),
  (2, $$No other transaction can change the row until this one ends$$, true),
  (3, $$The write is kept even if this transaction rolls back$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'checkpoint', 'medium',
         $$A database with a write-ahead log makes a checkpoint from time to time. What is gained by this?$$,
         $$At a checkpoint, all changes up to that point are written to the data files. After a crash, only the log from there on has to be replayed.$$,
         'https://www.postgresql.org/docs/17/wal-configuration.html#WAL-CONFIGURATION',
         ARRAY['write-ahead-logging', 'recovery']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Users can go back to that moment with a `ROLLBACK`$$, false),
  (1, $$Transactions that are still open are committed up to there$$, false),
  (2, $$Commits after it no longer have to be written to the log$$, false),
  (3, $$Recovery after a crash has less of the log to go through$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'write-skew', 'hard',
         $$Two doctors are on call, and at least one must stay on. In PostgreSQL at Repeatable Read, two transactions each see that both are on call, and each takes a different doctor off. Both commit. Why was this not stopped?$$,
         $$Each check was true in its own snapshot, and the two updates did not touch the same row. This is called write skew. At Serializable, one of the two would fail.$$,
         'https://en.wikipedia.org/wiki/Snapshot_isolation#Definition',
         ARRAY['isolation', 'write-skew']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They changed different rows, so neither saw a conflict$$, true),
  (1, $$They both read changes that were not yet committed$$, false),
  (2, $$They each took a new snapshot just before the update$$, false),
  (3, $$They each overwrote the change that the other had made$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'concurrent-increment', 'hard',
         $$At PostgreSQL's Read Committed level, two transactions each run `UPDATE t SET n = n + 1 WHERE id = 1` at the same moment. `n` is 5. What is it after both have committed?$$,
         $$The first update locks the row. When the second gets its turn, it works from the newly committed row. An update can be lost if the application reads `n` first and then writes back a number.$$,
         'https://www.postgresql.org/docs/17/transaction-iso.html#XACT-READ-COMMITTED',
         ARRAY['lost-updates', 'read-committed']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$6, as both of them read 5 before either one writes$$, false),
  (1, $$7, as the second waits and then uses the new value$$, true),
  (2, $$6, as the second is cancelled when it meets the lock$$, false),
  (3, $$7, but only if both had first locked the whole table$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'repeatable-read-conflict', 'hard',
         $$A PostgreSQL transaction at Repeatable Read tries to update a row. Since its snapshot was taken, another transaction has changed that row and committed. What happens?$$,
         $$The transaction may not change a row version that its snapshot cannot see. It stops with a serialisation failure, and a new attempt will start from the current data.$$,
         'https://www.postgresql.org/docs/17/transaction-iso.html#XACT-REPEATABLE-READ',
         ARRAY['isolation', 'serialisation-failures']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It updates the new version of the row and carries on$$, false),
  (1, $$It overwrites the other change and gives no warning$$, false),
  (2, $$It gets an error and has to be run again from the start$$, true),
  (3, $$It waits until its own snapshot has been brought up to date$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'isolation-minimums', 'hard',
         $$The SQL standard allows phantom reads at Repeatable Read. PostgreSQL's Repeatable Read prevents them. Does this break the standard?$$,
         $$The standard lists the anomalies that must not happen at each level. A database is free to give more protection than that, so the same level name can behave differently elsewhere.$$,
         'https://www.postgresql.org/docs/17/transaction-iso.html#MVCC-ISOLEVEL-TABLE',
         ARRAY['isolation', 'anomalies']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, as the standard leaves each database to define its own levels$$, false),
  (1, $$No, as the standard sets only the least that a level must prevent$$, true),
  (2, $$Yes, as a level must allow every anomaly that is listed for it$$, false),
  (3, $$Yes, as only Serializable is permitted to prevent phantom reads$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'serializable-order', 'hard',
         $$Two Serializable transactions overlap in time and both commit. What does this isolation level guarantee about the result?$$,
         $$There must be some order of running them one after the other that gives the same result. It need not match the order in which they really began or committed.$$,
         'https://www.postgresql.org/docs/17/transaction-iso.html#TRANSACTION-ISO',
         ARRAY['isolation', 'serializable']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the same as running them one at a time, in the order they began$$, false),
  (1, $$It is the same as running them one at a time, in the order they committed$$, false),
  (2, $$It is the same whenever these two transactions are run on this data again$$, false),
  (3, $$It is the same as running them one at a time, in one order or the other$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'asynchronous-commit', 'hard',
         $$A PostgreSQL server runs with `synchronous_commit` set to `off`, and it crashes. What is the worst that this setting can cause?$$,
         $$Commits are reported before their log records are safely on disk, so the newest may vanish. The log is replayed in order up to its last record, so what is left makes sense as a whole.$$,
         'https://www.postgresql.org/docs/17/wal-async-commit.html#WAL-ASYNC-COMMIT',
         ARRAY['durability', 'write-ahead-logging']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The last few commits are lost, but the rest is consistent$$, true),
  (1, $$The last few commits are half applied, so tables may be damaged$$, false),
  (2, $$All work since the last backup is lost, but the rest is consistent$$, false),
  (3, $$No commit is lost, but the server needs longer to start again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-automatic-retry', 'hard',
         $$PostgreSQL ends a transaction with a serialisation failure. Why does it leave the retry to the application?$$,
         $$The application may have chosen its later statements from values that it read earlier. Those values may now be different, so the decisions have to be made again as well.$$,
         'https://www.postgresql.org/docs/17/mvcc-serialization-failure-handling.html#MVCC-SERIALIZATION-FAILURE-HANDLING',
         ARRAY['serialisation-failures', 'retries']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same statements would be certain to fail for a second time$$, false),
  (1, $$The server keeps its locks until the application disconnects$$, false),
  (2, $$The application may need to send different statements this time$$, true),
  (3, $$The changes made before the failure have already been saved$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unrecoverable-schedule', 'hard',
         $$T1 writes a value and does not commit. T2 reads that value, uses it and commits. T1 then rolls back. Why is this a serious problem?$$,
         $$If T2 were still open, it could be rolled back too. A committed transaction cannot be, so its result now rests on data that was withdrawn. Forbidding dirty reads prevents this.$$,
         'https://en.wikipedia.org/wiki/Database_transaction_schedule#Recoverable',
         ARRAY['recovery', 'anomalies']
  FROM topics WHERE slug = 'database-transactions'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$T2 used a value that was withdrawn, and T2 can no longer be undone$$, true),
  (1, $$T2 still holds a lock on the value, so T1 cannot finish rolling back$$, false),
  (2, $$T1 has to keep its change, because another transaction has read it$$, false),
  (3, $$T1 takes the changes made by T2 away with it when it rolls back$$, false)
) AS v(position, text, is_correct);
