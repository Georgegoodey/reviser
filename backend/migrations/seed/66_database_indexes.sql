INSERT INTO topics (slug, title, path, description) VALUES ('database-indexes', $$Databases: indexes and query plans$$, ARRAY['Infrastructure and data', 'Databases'], $$How a database finds rows quickly and decides how to run a query: B-trees, composite, covering, partial and expression indexes, selectivity, the cost of indexes when data changes, kinds of scan and join, statistics and row estimates, and the ideas needed to read a query plan.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-separate-structure', 'easy',
         $$What is an ordinary B-tree index on a column?$$,
         $$The index is a separate structure with its own space on disk. It keeps the values in order, each with a reference to its row, and leaves the rows in the table where they are.$$,
         'https://use-the-index-luke.com/sql/anatomy#main-title',
         ARRAY['indexes', 'b-tree']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A rule that no two rows may hold the same value in the column$$, false),
  (1, $$A saved copy of the results of earlier queries on the column$$, false),
  (2, $$A list of the queries that have used the column most often$$, false),
  (3, $$A sorted copy of the column's values that points to the rows$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unused-index-cost', 'easy',
         $$No query ever uses a certain index. What does keeping it still cost?$$,
         $$The database keeps every index in step with its table, whether or not anything reads it. An index that is never used is therefore worth removing.$$,
         'https://www.postgresql.org/docs/17/indexes-intro.html#INDEXES-INTRO',
         ARRAY['indexes', 'writes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Extra locks that stop other users reading the table$$, false),
  (1, $$Extra work whenever rows are added to the table$$, true),
  (2, $$Nothing, as an unused index is no longer updated$$, false),
  (3, $$Slower queries, as each one must read it first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sequential-scan', 'easy',
         $$What does a sequential scan of a table do?$$,
         $$It goes through the table from start to end and tests each row against any condition. This is the simplest kind of scan and needs no index.$$,
         'https://www.postgresql.org/docs/17/using-explain.html#USING-EXPLAIN-BASICS',
         ARRAY['scans']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reads the whole index, from first entry to last$$, false),
  (1, $$Reads the rows in order of their primary key$$, false),
  (2, $$Reads the whole table and checks every row$$, true),
  (3, $$Reads only the pages that hold matching rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'b-tree-balanced', 'easy',
         $$A B-tree index is a balanced tree. What does balanced mean here?$$,
         $$All leaves are at the same depth, so finding any value takes the same number of steps down the tree. Balanced does not mean binary: a node can have hundreds of children.$$,
         'https://use-the-index-luke.com/sql/anatomy/the-tree#TreeNodes',
         ARRAY['b-tree']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every leaf is the same number of steps from the root$$, true),
  (1, $$Every page of the tree holds exactly the same number of entries$$, false),
  (2, $$Every node has exactly two other nodes below it$$, false),
  (3, $$Every value in the index occurs equally often$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'covering-index', 'easy',
         $$When does an index cover a query?$$,
         $$If the index holds all the columns that the query uses, the answer can come from the index without fetching rows from the table. Some databases let you add extra columns to an index just for this.$$,
         'https://www.postgresql.org/docs/17/indexes-index-only-scans.html#INDEXES-INDEX-ONLY-SCANS',
         ARRAY['covering-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When it has an entry for every row in the table$$, false),
  (1, $$When it is built on the table's primary key$$, false),
  (2, $$When it is small enough to be kept in memory$$, false),
  (3, $$When it holds every column that the query uses$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-index', 'easy',
         $$In PostgreSQL, what is a partial index?$$,
         $$It leaves out the rows that do not meet its condition. An index on only the unpaid orders, for example, stays small and is quick to search and maintain.$$,
         'https://www.postgresql.org/docs/17/indexes-partial.html#INDEXES-PARTIAL',
         ARRAY['partial-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An index that holds each value once, however often it occurs$$, false),
  (1, $$An index with entries only for rows that meet a condition$$, true),
  (2, $$An index that is still being built while queries are running$$, false),
  (3, $$An index on some of the columns in a table, but not all of them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'selectivity', 'easy',
         $$A query planner estimates the selectivity of a `WHERE` condition. What is that?$$,
         $$The planner multiplies this fraction by the size of the table to estimate how many rows will come back. That estimate helps it to choose between plans.$$,
         'https://www.postgresql.org/docs/17/planner-stats.html#PLANNER-STATS-SINGLE-COLUMN',
         ARRAY['selectivity', 'planner']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of columns that the condition mentions$$, false),
  (1, $$The time that it takes to check the condition once$$, false),
  (2, $$The fraction of the rows that match the condition$$, true),
  (3, $$The number of indexes that fit the condition$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'query-plan', 'easy',
         $$What is a query plan?$$,
         $$SQL says what is wanted, not how to get it. The planner compares ways to scan, join and sort the data, and picks the plan that it expects to be cheapest.$$,
         'https://www.postgresql.org/docs/17/using-explain.html#USING-EXPLAIN',
         ARRAY['query-plans', 'planner']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The steps that the database has chosen to run a query$$, true),
  (1, $$The queries that are waiting for their turn to run$$, false),
  (2, $$The indexes that a table ought to have for its queries$$, false),
  (3, $$The text of a query after its mistakes are corrected$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equality-before-range', 'medium',
         $$A common query has `WHERE status = 'open' AND created_at > '2026-01-01'`. In which B-tree index do all the matching entries sit side by side, with no others among them?$$,
         $$With `status` first, the open entries sit together in date order, so a scan reads one stretch and nothing else. With `created_at` first, the open entries are spread through all the later dates.$$,
         'https://use-the-index-luke.com/sql/where-clause/searching-for-ranges/greater-less-between-tuning-sql-access-filter-predicates#tip-equality-first',
         ARRAY['composite-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One on `(created_at, status)`$$, false),
  (1, $$One on `created_at` alone$$, false),
  (2, $$One on `(status, created_at)`$$, true),
  (3, $$One on `status` alone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'function-on-indexed-column', 'medium',
         $$The only index on a table is a B-tree on `email`. Why can it not be used to look up `WHERE lower(email) = 'ann@example.org'`?$$,
         $$The order of the original values says nothing about where a given lower case value would be. An index on the expression `lower(email)` holds the values that the query looks for.$$,
         'https://www.postgresql.org/docs/17/indexes-expressional.html#INDEXES-EXPRESSIONAL',
         ARRAY['expression-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can be used for numbers, but not for text$$, false),
  (1, $$It is sorted by `email`, not by `lower(email)`$$, true),
  (2, $$It is ignored if the query names one column$$, false),
  (3, $$It leaves out values that have capital letters$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'leading-wildcard', 'medium',
         $$A B-tree index on `name` can narrow a search for `LIKE 'Smi%'`, but not one for `LIKE '%son'`. Why?$$,
         $$The index is ordered from the first character on, so a known start marks out one stretch of it. Names that end in `son` can be anywhere in that order.$$,
         'https://use-the-index-luke.com/sql/where-clause/searching-for-ranges/like-performance-tuning#fig-like',
         ARRAY['b-tree', 'pattern-matching']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Names that end in the same letters are stored only once$$, false),
  (1, $$An index entry holds only the first few letters of a name$$, false),
  (2, $$A pattern that starts with `%` matches every row there is$$, false),
  (3, $$Entries are sorted by how names start, not how they end$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hash-join', 'medium',
         $$How does a hash join find the matching rows of two inputs?$$,
         $$It reads one input into a hash table, keyed on the join columns, and then looks up each row of the other input. Sorting both inputs and walking through them together is a merge join.$$,
         'https://www.postgresql.org/docs/17/planner-optimizer.html#PLANNER-OPTIMIZER-GENERATING-POSSIBLE-PLANS',
         ARRAY['joins']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It puts one input in a hash table and looks up the other's rows in it$$, true),
  (1, $$It sorts both inputs, then walks through the two of them side by side$$, false),
  (2, $$It looks up each row of one input in an index on the other input$$, false),
  (3, $$It compares every row of one input with every row of the other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nested-loop-join', 'medium',
         $$When is a nested loop join likely to be the best choice?$$,
         $$For each row of the first input, the database looks for matches in the second. This is quick when there are few such lookups and an index serves each one.$$,
         'https://learn.microsoft.com/en-us/sql/relational-databases/performance/joins?view=sql-server-ver17#understand-nested-loops-joins',
         ARRAY['joins']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both inputs have many rows and neither has an index on the join column$$, false),
  (1, $$One input has few rows and the other has an index on the join column$$, true),
  (2, $$Both inputs have many rows and most rows on each side find a match$$, false),
  (3, $$One input has many rows and the other has no index on the join column$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bitmap-scan-order', 'medium',
         $$In PostgreSQL, a bitmap scan first collects the locations of matching rows from an index, and then visits the table in physical order. What does this avoid?$$,
         $$A plain index scan visits rows in index order, so it may jump about and return to a page many times. The bitmap scan loses the order of the index, so an `ORDER BY` needs its own sort.$$,
         'https://www.postgresql.org/message-id/12553.1135634231@sss.pgh.pa.us',
         ARRAY['scans']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading any of the pages of the table itself$$, false),
  (1, $$Checking whether the query is allowed to see each row$$, false),
  (2, $$Sorting the result if there is an `ORDER BY`$$, false),
  (3, $$Going back to the same table page several times$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'most-rows-match', 'medium',
         $$A condition matches 80% of a large table, and the query returns every column. There is an ordinary index on the column. Why might the planner still read the whole table?$$,
         $$Each match found in the index means a separate trip to the table. When most rows match, reading the table once from start to end is cheaper.$$,
         'https://www.postgresql.org/docs/17/using-explain.html#USING-EXPLAIN-BASICS',
         ARRAY['scans', 'selectivity']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An index has no entries for values that are common$$, false),
  (1, $$An index can return only a few hundred rows for each query$$, false),
  (2, $$Fetching so many rows one at a time would cost more$$, true),
  (3, $$A planner uses an index only for a primary key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wrong-row-estimate', 'medium',
         $$`EXPLAIN ANALYZE` shows that PostgreSQL expected 5 rows from a step in the plan, but got 500,000. Why does this matter?$$,
         $$The planner compares costs using its row estimates, so a bad estimate can lead to a bad choice of join or scan. Old statistics are a common cause, and `ANALYZE` refreshes them.$$,
         'https://www.postgresql.org/docs/17/planner-stats.html#PLANNER-STATS-SINGLE-COLUMN',
         ARRAY['statistics', 'query-plans']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The plan was chosen for far fewer rows than there are$$, true),
  (1, $$The query has returned rows that do not match it$$, false),
  (2, $$The index on the table still has entries for deleted rows$$, false),
  (3, $$The step was stopped before it had read all the rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-order-with-limit', 'medium',
         $$A large table has a B-tree index on `created_at`. Why can `ORDER BY created_at DESC LIMIT 10` be very fast?$$,
         $$The entries are already in order and can be read from either end. Without the index, the database would have to look at every row to find the ten newest.$$,
         'https://www.postgresql.org/docs/17/indexes-ordering.html#INDEXES-ORDERING',
         ARRAY['b-tree', 'sorting']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It sorts ten rows that it has picked from the table at random$$, false),
  (1, $$It keeps the ten newest rows in memory from the last query$$, false),
  (2, $$It reads ten entries from one end of the index and stops$$, true),
  (3, $$It finds the rows of the table stored in order of `created_at`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'correlated-conditions', 'hard',
         $$Every address in Lyon is in France. A PostgreSQL query has `city = 'Lyon' AND country = 'France'`, and the planner has only its usual statistics on single columns. What is wrong with its row estimate?$$,
         $$The planner multiplies the two fractions, as if the city said nothing about the country. The second condition in fact removes no rows. Extended statistics on both columns can correct this.$$,
         'https://www.postgresql.org/docs/17/planner-stats.html#PLANNER-STATS-EXTENDED',
         ARRAY['statistics', 'selectivity']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is too high, as the second condition is not counted at all$$, false),
  (1, $$It is too low, as the conditions are treated as independent$$, true),
  (2, $$It is too high, as the matches for each condition are added up$$, false),
  (3, $$It is too low, as a row that meets both conditions is skipped$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'most-selective-first', 'hard',
         $$Every query on a table tests both `a = ?` and `b = ?`. Someone says that a B-tree index on the two columns must start with the more selective one. What is true for these queries?$$,
         $$When both columns are fixed by equality, the matching entries sit together in either order. Order matters for queries that test only one column, so let those decide which comes first.$$,
         'https://use-the-index-luke.com/sql/where-clause/the-equals-operator/concatenated-keys#tip-colum-order',
         ARRAY['composite-indexes', 'selectivity']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The more selective column has to come first$$, false),
  (1, $$The less selective column has to come first$$, false),
  (2, $$Neither order can use more than one column$$, false),
  (3, $$Either order narrows the search equally well$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'condition-after-range', 'hard',
         $$In PostgreSQL 17, a B-tree index is on `(city, age, name)`. A query has `city = 'Leeds' AND age > 30 AND name = 'Ali'`. If the scan uses this index, what does the condition on `name` do?$$,
         $$After a range on `age`, the names are no longer in one order, so they cannot mark out a shorter stretch. The check on `name` in the index still saves visits to the table.$$,
         'https://www.postgresql.org/docs/17/indexes-multicolumn.html#INDEXES-MULTICOLUMN',
         ARRAY['composite-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is checked on each index entry read, but does not cut how many are read$$, true),
  (1, $$It lets the scan jump straight to the entries for Ali, whatever their ages$$, false),
  (2, $$It is left until the full row has been read from the table, then checked$$, false),
  (3, $$It makes the scan start at Ali and then read the ages that are over 30$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-only-scan-reads-table', 'hard',
         $$A PostgreSQL index holds every column that a query uses, yet an index-only scan still visits the table for some rows. Why?$$,
         $$Which transactions may see a row version is recorded in the table, not in the index. The visit is skipped for pages marked as visible to everyone, so this scan works best on tables that change little.$$,
         'https://www.postgresql.org/docs/17/indexes-index-only-scans.html#INDEXES-INDEX-ONLY-SCANS',
         ARRAY['covering-indexes', 'mvcc']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The index holds shortened copies of the longer values$$, false),
  (1, $$The index does not say whether the query may see a row$$, true),
  (2, $$The index lists new rows only after the next vacuum has run$$, false),
  (3, $$The index can lose its order when rows are updated$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'update-adds-to-every-index', 'hard',
         $$A PostgreSQL table has five ordinary B-tree indexes on five different columns. An `UPDATE` changes one of those columns in one row. How many of the indexes get a new entry?$$,
         $$PostgreSQL writes a new version of the row, and each index needs an entry that leads to it. It can avoid this only when no indexed column changes and the new version fits on the same page.$$,
         'https://www.postgresql.org/docs/17/btree.html#BTREE-DELETION',
         ARRAY['writes', 'mvcc']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One, as the values in the other four indexes have not changed$$, false),
  (1, $$None, as indexes are brought up to date by the next vacuum$$, false),
  (2, $$All five, as each one has to lead to the new version of the row$$, true),
  (3, $$Two, the index on that column and the one for the primary key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rows-removed-by-filter', 'hard',
         $$A PostgreSQL plan has an index scan that runs once and returns 10 rows. Its details include `Filter: (status = 'late')` and `Rows Removed by Filter: 90000`. What does this tell you?$$,
         $$A filter is tested on rows that the scan has already fetched, so it does not narrow the search. An index with `status` as one of its key columns might avoid most of this work.$$,
         'https://www.postgresql.org/docs/17/using-explain.html#USING-EXPLAIN-ANALYZE',
         ARRAY['query-plans', 'scans']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 90,000 rows were fetched and then thrown away$$, true),
  (1, $$About 90,000 rows were skipped without being fetched$$, false),
  (2, $$About 90,000 rows are missing from the index$$, false),
  (3, $$About 90,000 rows have no value in `status`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-index-not-usable', 'hard',
         $$A PostgreSQL index is defined as `ON orders (order_no) WHERE billed IS NOT TRUE`. Why can the query `SELECT * FROM orders WHERE order_no = 3501` not use it?$$,
         $$A partial index can be used only if the query's own condition guarantees that every row it wants is in the index. This query says nothing about `billed`.$$,
         'https://www.postgresql.org/docs/17/indexes-partial.html#INDEXES-PARTIAL-EX2',
         ARRAY['partial-indexes']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A partial index cannot be used to look up a single row$$, false),
  (1, $$The index is sorted by `billed`, and not by `order_no`$$, false),
  (2, $$A partial index holds no values, only a yes or no$$, false),
  (3, $$Order 3501 might be billed, and so not be in the index$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clustered-table-second-index', 'hard',
         $$In MySQL's InnoDB, a table is stored inside its primary key index. How does an entry in another index on the table lead to its row?$$,
         $$Rows in an ordered structure can move when pages split, so a physical address would not stay right. The entry holds the primary key instead, and finding the row means a second search.$$,
         'https://use-the-index-luke.com/sql/clustering/index-organized-clustered-index#sb-physical-rowid-iot',
         ARRAY['clustered-tables', 'b-tree']
  FROM topics WHERE slug = 'database-indexes'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gives the row's place on disk, which can never change$$, false),
  (1, $$It gives the primary key, which is then searched for as well$$, true),
  (2, $$It holds a full copy of the row, so no other step is needed$$, false),
  (3, $$It gives the page that the row was on when it was inserted$$, false)
) AS v(position, text, is_correct);
