INSERT INTO topics (slug, title, path, description) VALUES ('database-modelling', $$Databases: data modelling$$, ARRAY['Infrastructure and data', 'Databases'], $$How to turn facts about the world into sound tables: keys, relationships and constraints, normal forms and the problems they prevent, surrogate and natural keys, what NULL means, denormalising, choosing types, keeping history, many-to-many links and trees.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'primary-key', 'easy',
         $$In PostgreSQL, what does declaring a column as the primary key guarantee about its values?$$,
         $$A primary key identifies each row, so its values must be unique and cannot be missing. A `UNIQUE` constraint on its own still allows `NULL`.$$,
         'https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-PRIMARY-KEYS',
         ARRAY['keys', 'constraints']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are all different but may be `NULL`$$, false),
  (1, $$They can never be changed once stored$$, false),
  (2, $$They are all different and never `NULL`$$, true),
  (3, $$They are numbers that rise with each row$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'foreign-key', 'easy',
         $$The column `orders.customer_id` is a foreign key to `customers`. What does this prevent?$$,
         $$Any customer named in an order must exist in `customers`. A customer with no orders is fine, and so is one with many.$$,
         'https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-FK',
         ARRAY['keys', 'constraints']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An order for a customer who does not exist$$, true),
  (1, $$A customer who has not placed any orders$$, false),
  (2, $$Two orders placed by the very same customer$$, false),
  (3, $$An order that does not have any products on it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'many-to-many', 'easy',
         $$A student can take many courses, and a course can have many students. How is this usually stored in relational tables?$$,
         $$Each row of the third table links one student to one course with two foreign keys. The pair of keys can serve as its primary key.$$,
         'https://en.wikipedia.org/wiki/Many-to-many_(data_model)#Data_relationships',
         ARRAY['relationships', 'many-to-many']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In a column of `students` that holds a list of the course numbers$$, false),
  (1, $$In a `course_id` column in the table of students$$, false),
  (2, $$In one wide table with a column for every course$$, false),
  (3, $$In a third table, with a row for each student on each course$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-to-many', 'easy',
         $$A book has one publisher, and a publisher has many books. Where does the foreign key usually go?$$,
         $$Each book row needs to name only one publisher, so one column in `books` is enough. A publisher row would need room for any number of books.$$,
         'https://en.wikipedia.org/wiki/Foreign_key#Summary',
         ARRAY['relationships', 'keys']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In `publishers`, pointing to `books`$$, false),
  (1, $$In `books`, pointing to `publishers`$$, true),
  (2, $$In both tables, each pointing to the other$$, false),
  (3, $$In neither, as one table must hold them both$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'update-anomaly', 'easy',
         $$A table of products repeats the supplier's phone number on every product row. What problem does this invite?$$,
         $$If a change reaches only some of the rows, the table gives two answers to one question. Storing the number once, in a table of suppliers, prevents this.$$,
         'https://en.wikipedia.org/wiki/Database_normalization#Objectives',
         ARRAY['normalisation', 'anomalies']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Changing it on any one row changes it on all of the others too$$, false),
  (1, $$A supplier can no longer have more than one product in the table$$, false),
  (2, $$Changing it on only some of the rows leaves two different numbers$$, true),
  (3, $$A search for a product by name will find the supplier instead$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'surrogate-key', 'easy',
         $$What is a surrogate key?$$,
         $$It is a generated value, such as a number that counts up, used only to identify the row. A natural key is made of real data, such as a country code.$$,
         'https://en.wikipedia.org/wiki/Surrogate_key#Surrogates_in_practice',
         ARRAY['keys']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An identifier that the system makes up, with no other meaning$$, true),
  (1, $$An identifier from the real world, such as the ISBN of a book$$, false),
  (2, $$A column that points to the primary key of some other table$$, false),
  (3, $$A second primary key, used when the first one is not known$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'first-normal-form', 'easy',
         $$A `phones` column holds text such as `'0113 111, 0113 222'`. What does first normal form ask for instead?$$,
         $$Each field should hold a single value, not a list. With one number in each row, the database can search, check and link the numbers one by one.$$,
         'https://en.wikipedia.org/wiki/First_normal_form#Design_that_complies_with_1NF',
         ARRAY['normalisation']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One long column, so that no list is cut off$$, false),
  (1, $$The same list, with the main number first$$, false),
  (2, $$The same list, with a count stored beside it$$, false),
  (3, $$One number per row, in a separate table$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'money-type', 'easy',
         $$Why is an exact decimal type a better choice than binary floating point for amounts of money?$$,
         $$Binary floating point stores many decimal fractions as close approximations. The small errors can show up in totals and comparisons.$$,
         'https://www.postgresql.org/docs/17/datatype-numeric.html#DATATYPE-FLOAT',
         ARRAY['data-types']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Floating point cannot store amounts that are below zero$$, false),
  (1, $$Floating point cannot store an amount such as 0.10 exactly$$, true),
  (2, $$Floating point values always take up more space on disk$$, false),
  (3, $$Floating point values cannot be added up by the database$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'second-normal-form', 'medium',
         $$`order_items` has the key `(order_id, product_id)` and the columns `quantity` and `product_name`. Each product has one name. Which column breaks second normal form, and why?$$,
         $$The name depends on `product_id` alone, so it is repeated in every order for that product. It belongs in a table of products. The quantity needs both parts of the key.$$,
         'https://en.wikipedia.org/wiki/Second_normal_form#Design_which_violates_2NF',
         ARRAY['normalisation']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`product_name`, as it depends on only part of the key$$, true),
  (1, $$`product_name`, as two products might share one name$$, false),
  (2, $$`quantity`, as it depends on both parts of the key$$, false),
  (3, $$`quantity`, as the same number is found in many rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'third-normal-form', 'medium',
         $$A `patients` table has the key `patient_id` and the columns `doctor_id` and `doctor_name`. Each doctor has one name, which two doctors may share. Why does this break third normal form?$$,
         $$The name is a fact about the doctor, not about the patient. It is stored again for each of the doctor's patients, and belongs in a table of doctors.$$,
         'https://en.wikipedia.org/wiki/Third_normal_form#Definition_of_third_normal_form',
         ARRAY['normalisation']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`doctor_name` depends on only one part of the table's key$$, false),
  (1, $$`doctor_id` is found in many rows, so it is not unique$$, false),
  (2, $$`doctor_name` depends on `doctor_id`, which is not a key$$, true),
  (3, $$`doctor_id` belongs to another table, so it is not allowed here$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'natural-key-changes', 'medium',
         $$A `users` table has the email address as its primary key, and many other tables refer to it. What is the drawback when a user changes address?$$,
         $$The address is copied into every row that refers to the user. With a generated key, the address would be stored once and could change without touching other tables.$$,
         'https://en.wikipedia.org/wiki/Surrogate_key#Stability',
         ARRAY['keys']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every row that refers to the user has to be deleted$$, false),
  (1, $$The new address can no longer be checked as unique$$, false),
  (2, $$The old address must stay in the table for good$$, false),
  (3, $$Every row that refers to the user has to change too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'on-delete-cascade', 'medium',
         $$When is `ON DELETE CASCADE` a sensible choice for a foreign key?$$,
         $$Deleting the parent then deletes its child rows too. That suits the lines of an order. It is dangerous if the child rows matter in their own right.$$,
         'https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-FK',
         ARRAY['constraints', 'relationships']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the child rows are records that must be kept after the parent$$, false),
  (1, $$When the child rows are parts that mean nothing without the parent$$, true),
  (2, $$When a parent must not be deleted while it still has any child rows$$, false),
  (3, $$When the child rows and the parent stand for quite separate things$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'denormalised-count', 'medium',
         $$You add a `comment_count` column to `posts`, so that pages do not have to count the comments. What do you take on in return?$$,
         $$The count repeats a fact that the comments already give, so the two can disagree. Denormalising makes reading faster and in return makes writing harder.$$,
         'https://en.wikipedia.org/wiki/Denormalization#DBA_implementation',
         ARRAY['denormalising']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The comments can no longer be kept in their own table$$, false),
  (1, $$The count has to become part of the primary key of `posts`$$, false),
  (2, $$The count has to be kept right whenever comments change$$, true),
  (3, $$The posts can no longer be joined to their comments$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'overwritten-history', 'medium',
         $$A report adds up past sales by the customer's region, which it reads from the `customers` table. A customer moves, and their region is overwritten. What does last year's report show when it is run again?$$,
         $$The table knows only the current region, so the past seems to change. To avoid this, add a new row for each change and link each sale to the row that was valid then.$$,
         'https://en.wikipedia.org/wiki/Slowly_changing_dimension#Type_1:_overwrite',
         ARRAY['history']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their old sales are now counted in the new region$$, true),
  (1, $$Their old sales are still counted in the old region$$, false),
  (2, $$Their old sales are now left out of every region$$, false),
  (3, $$Their old sales are now counted in both regions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tree-any-depth', 'medium',
         $$In a `categories` table, each row has a `parent_id` that points to its parent in the same table. How can one standard SQL query find everything below a category, however deep the tree is?$$,
         $$A recursive query uses each level it finds to look up the next one. A join of the table to itself goes down only one level for each join written.$$,
         'https://www.postgresql.org/docs/17/queries-with.html#QUERIES-WITH-RECURSIVE',
         ARRAY['hierarchies']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$With one join of the table to itself on the `parent_id` column$$, false),
  (1, $$With a filter that keeps the rows that have the same `parent_id`$$, false),
  (2, $$With a sort on `parent_id`, so that each branch comes out together$$, false),
  (3, $$With a recursive query that follows `parent_id` down each level$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unique-and-null', 'medium',
         $$In PostgreSQL, a column has a `UNIQUE` constraint with the default settings and no `NOT NULL`. How many rows can have `NULL` in it?$$,
         $$`NULL` stands for an unknown value, and PostgreSQL does not treat two of them as equal here. Add `NULLS NOT DISTINCT` to allow only one. Some other databases allow only one by default.$$,
         'https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-UNIQUE-CONSTRAINTS',
         ARRAY['null', 'constraints']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only one, as a second one would be a duplicate$$, false),
  (1, $$Any number, as two of them do not count as equal$$, true),
  (2, $$None, as `UNIQUE` does not allow missing values$$, false),
  (3, $$Any number, until the table is given a primary key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'duplicates-with-generated-id', 'medium',
         $$A `customers` table has a generated `id` as its primary key. What should you add so that the same customer cannot be entered twice?$$,
         $$The generated `id` is different on every new row, so it never notices a repeat. The columns that identify the customer in real life need a unique constraint of their own.$$,
         'https://en.wikipedia.org/wiki/Surrogate_key#Normalization',
         ARRAY['keys', 'constraints']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A unique constraint on columns that identify the customer$$, true),
  (1, $$A unique constraint on the `id` and all the other columns$$, false),
  (2, $$A foreign key on the `id` that points back to the table$$, false),
  (3, $$A second generated number stored next to the first one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'check-and-null', 'hard',
         $$In PostgreSQL, a column has only the constraint `CHECK (price > 0)`. What happens to a new row whose price is `NULL`?$$,
         $$Comparing `NULL` with 0 gives neither true nor false, and a check rejects a row only when the result is false. To rule out missing prices, add `NOT NULL`.$$,
         'https://www.postgresql.org/docs/17/ddl-constraints.html#DDL-CONSTRAINTS-CHECK-CONSTRAINTS',
         ARRAY['null', 'constraints']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is accepted, as `NULL` counts as a number above zero$$, false),
  (1, $$It is rejected, as the check does not come out as true$$, false),
  (2, $$It is accepted, as the check does not come out as false$$, true),
  (3, $$It is rejected, as `NULL` is treated as zero in a check$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-in-with-null', 'hard',
         $$`SELECT * FROM users WHERE id NOT IN (SELECT user_id FROM orders)` returns no rows, although some users have no orders. What is the likely reason?$$,
         $$`NULL` might stand for any user, so the database can never be sure that an `id` is not in the list. The condition is then never true. `NOT EXISTS` does not have this problem.$$,
         'https://www.postgresql.org/docs/17/functions-subquery.html#FUNCTIONS-SUBQUERY-NOTIN',
         ARRAY['null']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At least one user has more than one order$$, false),
  (1, $$The `orders` table has more rows than `users`$$, false),
  (2, $$The `user_id` column in `orders` has no index$$, false),
  (3, $$At least one `user_id` in `orders` is `NULL`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bcnf-beyond-3nf', 'hard',
         $$A table is in third normal form but not in Boyce-Codd normal form. What does it still contain?$$,
         $$Third normal form makes an exception for columns that belong to a key. Boyce-Codd normal form removes it: whatever determines another column must identify the whole row.$$,
         'https://en.wikipedia.org/wiki/Third_normal_form#Definition_of_third_normal_form',
         ARRAY['normalisation']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A column outside every key that depends on only part of a key$$, false),
  (1, $$A key column that depends on others that do not identify a row$$, true),
  (2, $$A column outside every key that depends on another such column$$, false),
  (3, $$A column that holds a list of values instead of a single value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fourth-normal-form', 'hard',
         $$Each row of a table holds an employee, a skill and a language, and the key is all three columns. A person's skills have nothing to do with their languages. What is wrong with this design?$$,
         $$Two separate facts about the person are forced into one row, so every skill must be paired with every language. Fourth normal form asks for two tables, one for each fact.$$,
         'https://en.wikipedia.org/wiki/Fourth_normal_form#Example',
         ARRAY['normalisation']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each skill has to be shared by all the people who speak a language$$, false),
  (1, $$Each person can be given only one skill and only one language$$, false),
  (2, $$Each skill has to be repeated for each of the person's languages$$, true),
  (3, $$Each row has a column that depends on only one part of the key$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lossless-split', 'hard',
         $$A table is split into two that share one column. All you know is which columns determine which others. When can you be sure that joining the two gives back exactly the original rows?$$,
         $$Each row on one side then meets at most one row on the other, so the join cannot invent combinations. If the shared value repeats on both sides, false rows can appear.$$,
         'https://en.wikipedia.org/wiki/Lossless_join_decomposition#Criteria',
         ARRAY['normalisation', 'decomposition']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the shared column is a key of at least one of the new tables$$, true),
  (1, $$When the shared column holds at least one value found in both tables$$, false),
  (2, $$When both of the new tables have the same number of rows as each other$$, false),
  (3, $$When both of the new tables have an index on the column that they share$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-kinds-of-time', 'hard',
         $$A price rose on 1 June, but the change was entered only on 10 June. For each price, you store the date it took effect. What else must be kept to show later which price the database gave on 5 June?$$,
         $$The date a fact was true is called valid time, and the date it was recorded is called transaction time. Only the second can show what the database held before a late correction.$$,
         'https://en.wikipedia.org/wiki/Temporal_database#Bitemporal_modelling',
         ARRAY['history']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The date on which each price stopped applying$$, false),
  (1, $$The date on which each price was recorded$$, true),
  (2, $$The number of times each price has changed$$, false),
  (3, $$The name of the person who agreed each price$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'attribute-value-rows', 'hard',
         $$A shop stores product details as rows of `(product_id, attribute, value)`, with every value held as text. What does this design give up?$$,
         $$A single `value` column has one type and one set of rules for every attribute. The gain is that new attributes need no new columns, and products with few details take little space.$$,
         'https://en.wikipedia.org/wiki/Entity%E2%80%93attribute%E2%80%93value_model#Metadata',
         ARRAY['data-types', 'attribute-value']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Letting a new attribute be added without changing the table$$, false),
  (1, $$Letting some products have far fewer details than other products$$, false),
  (2, $$Letting two products have different values for the same attribute$$, false),
  (3, $$Letting the column's type make sure that a weight is a number$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'key-is-a-rule', 'hard',
         $$No two rows in a `people` table happen to share a surname at the moment. What does this tell you about whether `surname` is a key?$$,
         $$A key is a promise about all the data the table may ever hold, so it comes from the meaning of the data. Existing rows can show that something is not a key, but not that it is.$$,
         'https://en.wikipedia.org/wiki/Superkey#Example',
         ARRAY['keys']
  FROM topics WHERE slug = 'database-modelling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It shows that it is one, as every surname in the table is different$$, false),
  (1, $$It shows that it is one, as long as no surname in the table is `NULL`$$, false),
  (2, $$It does not show that it is one, as later rows may repeat a surname$$, true),
  (3, $$It shows that it is not one, as a key has to be a generated number$$, false)
) AS v(position, text, is_correct);
