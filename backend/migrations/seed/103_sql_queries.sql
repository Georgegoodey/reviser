INSERT INTO topics (slug, title, path, description) VALUES ('sql-queries', $$Databases: SQL queries$$, ARRAY['Infrastructure and data', 'Databases'], $$What a SQL query really returns: the order in which its parts are evaluated, joins and the rows they repeat or lose, `NULL` and three-valued logic, grouping and aggregates. It also covers window functions, subqueries, recursion, sorting, paging and date ranges.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'where-or-having', 'easy',
         $$A query groups orders by customer. You want only the customers whose orders add up to more than 1000. Where does the condition on the sum go?$$,
         $$`WHERE` chooses rows before they are grouped, when there is no sum yet. `HAVING` chooses groups, after the sums have been worked out.$$,
         'https://www.postgresql.org/docs/current/tutorial-agg.html',
         ARRAY['having', 'group-by']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In `WHERE`, which filters the single rows$$, false),
  (1, $$In `ON`, which filters the rows to be joined$$, false),
  (2, $$In `HAVING`, which filters the whole groups$$, true),
  (3, $$In `ORDER BY`, which puts the sums in order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'left-join-without-a-match', 'easy',
         $$`customers` is left joined to `orders`. What does the result contain for a customer who has no orders?$$,
         $$A left join keeps every row of the left table. Where the right table has no match, its columns are filled with `NULL`. An inner join would leave this customer out.$$,
         'https://www.postgresql.org/docs/current/tutorial-join.html',
         ARRAY['joins', 'left-join']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One row, with `NULL` in each of the columns of `orders`$$, true),
  (1, $$One row, with 0 or empty text in the columns of `orders`$$, false),
  (2, $$No row, as there is nothing in `orders` to join it to$$, false),
  (3, $$One row for each of the orders of the other customers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'count-rows-or-values', 'easy',
         $$A table has 10 rows, and `email` is `NULL` in 3 of them. What do `COUNT(*)` and `COUNT(email)` return, in this order?$$,
         $$`COUNT(*)` counts rows, whatever they contain. `COUNT(email)` counts only the rows in which `email` is not `NULL`.$$,
         'https://www.postgresql.org/docs/current/functions-aggregate.html',
         ARRAY['count', 'null']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$10 and 10$$, false),
  (1, $$7 and 7$$, false),
  (2, $$10 and `NULL`$$, false),
  (3, $$10 and 7$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'union-removes-duplicates', 'easy',
         $$Two queries each return exactly one row, and it is the same row, `('Ann', 'Leeds')`. What do you get if you combine them with `UNION`, and with `UNION ALL`?$$,
         $$`UNION` removes duplicate rows from the combined result. `UNION ALL` keeps every row, and is the better choice when duplicates are wanted or cannot occur.$$,
         'https://www.postgresql.org/docs/current/queries-union.html',
         ARRAY['union', 'duplicates']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`UNION` gives two rows, and `UNION ALL` gives one$$, false),
  (1, $$`UNION` gives one row, and `UNION ALL` gives two$$, true),
  (2, $$Both give one row, but `UNION ALL` is slower$$, false),
  (3, $$Both give two rows, but `UNION` also sorts them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-order-without-order-by', 'easy',
         $$A query has no `ORDER BY`. So far, its rows have always come back in the order of the primary key. What order can you rely on next time?$$,
         $$Without `ORDER BY`, the database may return the rows in whatever order suits its plan, and the plan can change. An order that you happened to see is no promise.$$,
         'https://www.postgresql.org/docs/current/queries-order.html',
         ARRAY['order-by']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same order, as it is a primary key$$, false),
  (1, $$The order in which the rows were added$$, false),
  (2, $$None, as the query does not ask for one$$, true),
  (3, $$The same order, until the rows change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equals-null-finds-nothing', 'easy',
         $$Some rows have `NULL` in `phone`. What does the condition `WHERE phone = NULL` return in standard SQL?$$,
         $$`NULL` stands for an unknown value, so comparing anything with it gives unknown, not true. `WHERE` keeps only the rows for which the condition is true. Write `phone IS NULL` instead.$$,
         'https://www.postgresql.org/docs/current/functions-comparison.html',
         ARRAY['null', 'comparison']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No rows, as the condition is never true$$, true),
  (1, $$The rows in which `phone` is `NULL`$$, false),
  (2, $$All rows, as `NULL` matches any value$$, false),
  (3, $$The rows in which `phone` is not `NULL`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'window-function-keeps-rows', 'easy',
         $$A table has 100 sales in 4 regions. How many rows does `SELECT region, SUM(amount) OVER (PARTITION BY region) FROM sales` return?$$,
         $$A window function adds a value to each row and leaves the rows as they are. `GROUP BY region` would turn each region into a single row.$$,
         'https://www.postgresql.org/docs/current/tutorial-window.html',
         ARRAY['window-functions', 'group-by']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4, each with the total of its own region$$, false),
  (1, $$100, each with the total of all the regions$$, false),
  (2, $$1, with the total of all the regions together$$, false),
  (3, $$100, each with the total of its own region$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'column-outside-the-groups', 'easy',
         $$`staff` has the primary key `id`. Why does standard SQL reject `SELECT dept, name, MAX(salary) FROM staff GROUP BY dept`?$$,
         $$Each group becomes one row, so every column has to have a single value for the group. The query does not say which name to take, and `MAX(salary)` does not choose the name of the person who earns it.$$,
         'https://www.postgresql.org/docs/current/queries-table-expressions.html#QUERIES-GROUP',
         ARRAY['group-by', 'aggregates']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A query with `MAX` may not show any other columns$$, false),
  (1, $$A department can have many names, and none is chosen$$, true),
  (2, $$A query with `GROUP BY` may not show the grouped column$$, false),
  (3, $$A column of text may not stand beside a column of numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alias-in-where', 'medium',
         $$In PostgreSQL, `SELECT price * qty AS total FROM lines WHERE total > 100` fails, because there is no column `total`. Which change makes it work?$$,
         $$`WHERE` is evaluated before the `SELECT` list, so the name `total` does not exist yet. You can use such a name in `ORDER BY`, which comes later.$$,
         'https://www.postgresql.org/docs/current/sql-select.html#SQL-SELECT-LIST',
         ARRAY['evaluation-order', 'aliases']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Write `HAVING total > 100` instead$$, false),
  (1, $$Write `WHERE "total" > 100` instead$$, false),
  (2, $$Write `WHERE price * qty > 100` instead$$, true),
  (3, $$Move the `WHERE` to the end of the query$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'where-undoes-a-left-join', 'medium',
         $$`customers` is left joined to `orders`. The query then has `WHERE orders.status = 'open'`. Why does it leave out the customers who have no orders?$$,
         $$The `WHERE` is applied after the join, when these customers have `NULL` as the status. To keep them, put the condition on the status into the `ON` clause.$$,
         'https://www.postgresql.org/docs/current/queries-table-expressions.html#QUERIES-JOIN',
         ARRAY['left-join', 'where', 'null']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `WHERE` is applied before the two tables are joined$$, false),
  (1, $$Their `status` is `NULL`, so the condition is not true$$, true),
  (2, $$Any left join leaves out the rows that have no match$$, false),
  (3, $$The missing `status` is filled in with another value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'join-counts-totals-twice', 'medium',
         $$Each order has a `total`, and an order can have several lines. A query joins `orders` to `order_lines` and takes `SUM(orders.total)`. What is wrong with the result?$$,
         $$The join gives one row for each line, and the order's total is repeated on each of them. Sum the totals before the join, or join to lines that are already grouped by order.$$,
         'https://docs.cloud.google.com/looker/docs/best-practices/understanding-symmetric-aggregates#1',
         ARRAY['joins', 'double-counting']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An order's total is added only if it has a single line$$, false),
  (1, $$An order's total is divided between all of its lines$$, false),
  (2, $$Orders that have the same total are added only once$$, false),
  (3, $$An order's total is added once for each of its lines$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-does-not-repeat', 'medium',
         $$You want each customer who has placed at least one order, listed once. Why does `WHERE EXISTS (...)` on their orders fit better than an inner join to `orders`?$$,
         $$`EXISTS` only asks whether there is a match, so each customer appears at most once. After a join, you would have to remove the repeated customers again, for example with `DISTINCT`.$$,
         'https://www.postgresql.org/docs/current/functions-subquery.html#FUNCTIONS-SUBQUERY-EXISTS',
         ARRAY['exists', 'joins']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The join gives a customer once for every order$$, true),
  (1, $$The join also gives customers without any orders$$, false),
  (2, $$`EXISTS` also gives the columns of each order$$, false),
  (3, $$`EXISTS` works without comparing the customer ids$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'average-leaves-out-null', 'medium',
         $$Three people were asked to rate a film. Two of them gave 4 and 2, and the third rating is `NULL`. What is `AVG(rating)`?$$,
         $$Aggregate functions such as `AVG` and `SUM` skip `NULL`, so this is 6 divided by 2. If a missing rating should count as 0, you have to say so, for example with `COALESCE(rating, 0)`.$$,
         'https://www.postgresql.org/docs/current/functions-aggregate.html',
         ARRAY['aggregates', 'null']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2, as the missing rating counts as 0$$, false),
  (1, $$3, as the missing rating is left out$$, true),
  (2, $$`NULL`, as one of the ratings is unknown$$, false),
  (3, $$An error, as one of the ratings is unknown$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rank-after-a-tie', 'medium',
         $$The scores 9, 7, 7 and 5 are ranked from the highest to the lowest. Which ranks do `RANK()` and `DENSE_RANK()` give to the score 5, in this order?$$,
         $$Both give the two scores of 7 the rank 2. `RANK` then leaves a gap, because three scores are higher than 5. `DENSE_RANK` leaves no gap, because only two different scores are higher.$$,
         'https://www.postgresql.org/docs/current/functions-window.html',
         ARRAY['window-functions', 'ranking']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4 and 3$$, true),
  (1, $$3 and 4$$, false),
  (2, $$4 and 4$$, false),
  (3, $$3 and 3$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'end-of-month-with-times', 'medium',
         $$`created_at` holds a date and a time. Why is `created_at >= '2026-01-01' AND created_at < '2026-02-01'` a better test for January than `created_at BETWEEN '2026-01-01' AND '2026-01-31'`?$$,
         $$`'2026-01-31'` here means midnight at the start of that day, and everything later is outside the range. A range that includes its start and excludes its end needs no last moment, and the next range can begin exactly where it stops.$$,
         'https://wiki.postgresql.org/wiki/Don%27t_Do_This#Don%27t_use_BETWEEN_(especially_with_timestamps)',
         ARRAY['dates', 'ranges']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `BETWEEN` test loses the first moment of 1 January$$, false),
  (1, $$The `BETWEEN` test also takes the start of 1 February$$, false),
  (2, $$The `BETWEEN` test looks at the times but not the dates$$, false),
  (3, $$The `BETWEEN` test loses almost the whole of 31 January$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'window-result-in-where', 'medium',
         $$`ROW_NUMBER()` numbers each customer's orders, starting with the newest. Why can you not keep just the newest with `WHERE ROW_NUMBER() OVER (...) = 1`?$$,
         $$The window sees only the rows that `WHERE` has let through, so its result cannot be used there. Compute the number in a subquery or a common table expression, and filter in the query around it.$$,
         'https://www.postgresql.org/docs/current/tutorial-window.html',
         ARRAY['window-functions', 'evaluation-order', 'top-per-group']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Window functions need a `GROUP BY` in the query$$, false),
  (1, $$`ROW_NUMBER` starts to count at 0, and not at 1$$, false),
  (2, $$Window functions are computed after the `WHERE`$$, true),
  (3, $$`ROW_NUMBER` counts all the customers together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subquery-finds-two-rows', 'medium',
         $$A PostgreSQL query has the condition `price = (SELECT price FROM offers WHERE product_id = 7)`. Today, product 7 has one offer. What happens once it has two?$$,
         $$A subquery that stands for a single value may return at most one row. If it finds none, the value is `NULL`. Use `IN` if any of several values will do. Not every database reports this error: SQLite takes the first row.$$,
         'https://www.postgresql.org/docs/current/sql-expressions.html#SQL-SYNTAX-SCALAR-SUBQUERIES',
         ARRAY['subqueries']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The condition is true if either price matches$$, false),
  (1, $$The query fails, as one value was expected$$, true),
  (2, $$The query uses the offer that was stored first$$, false),
  (3, $$The condition is unknown, so it finds no rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'left-table-condition-in-on', 'hard',
         $$A query has `customers LEFT JOIN orders ON orders.customer_id = customers.id AND customers.active = true`. It has no `WHERE`. What happens to a customer who has orders but is not active?$$,
         $$The `ON` clause only decides which orders match. A left join keeps every customer, even one for whom nothing can match. To leave these customers out, put the condition into `WHERE`.$$,
         'https://www.postgresql.org/docs/current/queries-table-expressions.html#QUERIES-JOIN',
         ARRAY['left-join', 'on-clause']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are left out, as the condition is false for them$$, false),
  (1, $$They appear once for each order, as any customer does$$, false),
  (2, $$They appear once, with `NULL` in place of an order$$, true),
  (3, $$They appear once, with the first of their orders$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-is-no-complement', 'hard',
         $$Some rows have `NULL` in `city`. One query has `WHERE city = 'Leeds'`, and another has `WHERE NOT (city = 'Leeds')`. Does every row appear in one of the two results?$$,
         $$With `NULL`, the comparison is unknown, and `NOT` of unknown is still unknown. `WHERE` keeps a row only if the condition is true. `city IS DISTINCT FROM 'Leeds'` would include the rows without a city.$$,
         'https://en.wikipedia.org/wiki/Null_(SQL)#Law_of_the_excluded_fourth_(in_WHERE_clauses)',
         ARRAY['null', 'three-valued-logic']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, rows without a city appear in neither one$$, true),
  (1, $$No, rows without a city appear in both of them$$, false),
  (2, $$Yes, rows without a city appear in the first$$, false),
  (3, $$Yes, rows without a city appear in the second$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'running-total-with-ties', 'hard',
         $$`SUM(amount) OVER (ORDER BY day)` is meant to give a running total. The first day has two payments, of 10 and 20. Which running totals do these two rows show?$$,
         $$By default, the sum for a row also takes in all the rows that are level with it in the `ORDER BY`. Add a column that breaks the ties, or write `ROWS UNBOUNDED PRECEDING`, to go one row at a time.$$,
         'https://www.postgresql.org/docs/current/tutorial-window.html',
         ARRAY['window-functions', 'running-total']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$10 and 30, as each row adds its own amount to the total$$, false),
  (1, $$10 and 20, as the total starts again at rows that are level$$, false),
  (2, $$15 and 15, as the amounts of rows that are level are shared$$, false),
  (3, $$30 and 30, as rows with the same day are added together$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'depth-column-brings-back-the-loop', 'hard',
         $$A recursive query follows links between pages, and some links form a circle. With `UNION`, the query stops. You add a column `depth`, which goes up by 1 at each step, and now it never stops. Why?$$,
         $$`UNION` drops a row only if the whole row has been seen before, and that ends the recursion when nothing new is found. To stop with a depth column, keep track of the pages on the path or set a limit.$$,
         'https://www.postgresql.org/docs/current/queries-with.html#QUERIES-WITH-CYCLE',
         ARRAY['recursion', 'common-table-expressions']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `UNION` in a recursive query compares only the last column$$, false),
  (1, $$A page seen again has a new depth, so its row is not a duplicate$$, true),
  (2, $$A calculated column makes `UNION` behave just like `UNION ALL`$$, false),
  (3, $$A depth makes the query follow each path to its end before the next$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'next-page-after-a-tie', 'hard',
         $$A list is sorted by `day`, newest first, with 20 rows to a page. The next page is fetched with `WHERE day < ?`, using the `day` of the last row shown. Many rows can have the same `day`. What can go wrong?$$,
         $$The condition skips every row of that day, including rows that did not fit on the page. Sort by `day` and then by a unique column such as `id`, and continue after that pair of values.$$,
         'https://use-the-index-luke.com/sql/partial-results/fetch-next-page',
         ARRAY['pagination', 'ties']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Rows with that `day` that were not shown yet are skipped$$, true),
  (1, $$Rows with that `day` that were already shown appear again$$, false),
  (2, $$Rows that are added at the top move each later page by one$$, false),
  (3, $$Rows on later pages come back in the order of their `id`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'else-zero-is-counted', 'hard',
         $$A query is meant to count the late orders with `COUNT(CASE WHEN status = 'late' THEN 1 ELSE 0 END)`. What does it return?$$,
         $$`COUNT` counts every value that is not `NULL`, and 0 is a value. Without the `ELSE`, the other orders give `NULL` and are not counted. `SUM` would work with the `ELSE 0`.$$,
         'https://modern-sql.com/feature/filter#emulate-count',
         ARRAY['case', 'count', 'conditional-aggregation']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of late orders, as intended$$, false),
  (1, $$The number of orders that are not late$$, false),
  (2, $$1 if any order is late, and otherwise 0$$, false),
  (3, $$The number of all orders, late or not$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sum-of-no-rows', 'hard',
         $$A query on `customers` has `WHERE (SELECT SUM(amount) FROM payments WHERE payments.customer_id = customers.id) < 100`. Does it keep a customer who has no payments?$$,
         $$The sum of no rows is `NULL`, not 0, and comparing `NULL` with 100 gives unknown. `COALESCE((SELECT ...), 0) < 100` would keep this customer.$$,
         'https://www.postgresql.org/docs/current/functions-aggregate.html',
         ARRAY['aggregates', 'null', 'subqueries']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, as a subquery that finds no rows is an error$$, false),
  (1, $$No, as the sum is `NULL`, and the test is not true$$, true),
  (2, $$Yes, as the sum is 0, which is less than 100$$, false),
  (3, $$Yes, as the sum is `NULL`, which sorts below 100$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lag-is-the-row-before', 'hard',
         $$A table has one row for each day with sales, and no row for a day without any. A report shows `amount - LAG(amount) OVER (ORDER BY day)` as the change since the day before. What does it show for the first row after a gap?$$,
         $$`LAG` goes back by one row, and knows nothing about dates. To compare real days, first join to a list of all the days, so that a day without sales has a row as well.$$,
         'https://www.postgresql.org/docs/current/functions-window.html',
         ARRAY['window-functions', 'lag']
  FROM topics WHERE slug = 'sql-queries'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`NULL`, as the day before does not have a row$$, false),
  (1, $$The whole amount, as the gap counts as 0$$, false),
  (2, $$The change since the last day that has a row$$, true),
  (3, $$The change up to the next day that has a row$$, false)
) AS v(position, text, is_correct);
