INSERT INTO topics (slug, title, field, category, description)
VALUES ('dotnet-ef-core', $$EF Core and data access$$, '.NET and C#', 'Data and services', $$Change tracker states and detached graphs, loading related data, query translation, projections, split queries, bulk updates, transactions, relationships and delete behaviour, keys and indexes, owned and complex types, value converters, query filters, pagination, context pooling, raw SQL, migrations, connection resiliency, Dapper and testing against a real database.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tracked-entity-updates-changed-columns', 'easy',
         $$`var blog = await db.Blogs.FirstAsync(b => b.Id == 1); blog.Name = "New"; await db.SaveChangesAsync();` There is no call to `Update`. What does EF Core send to the database when it saves?$$,
         $$The entity is tracked because it came from a normal query, so EF Core compares it with the original values when saving. Only the properties that changed go into the `UPDATE`, and calling `Update` here would only make it write every column.$$,
         'https://learn.microsoft.com/en-us/ef/core/change-tracking/#tracking-from-queries',
         ARRAY['change-tracking', 'savechanges']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An `UPDATE` that sets every column of the row$$, false),
  (1, $$Nothing, because `Update` was never called$$, false),
  (2, $$A `DELETE` followed by an `INSERT` of the row$$, false),
  (3, $$An `UPDATE` that sets only the `Name` column$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tolist-before-where-loads-table', 'easy',
         $$`var big = db.Orders.ToList().Where(o => o.Total > 1000).ToList();` returns the right rows but is slow on a large table. Why?$$,
         $$`ToList` runs the query at once, so the later `Where` is LINQ to Objects working on every order in memory. Put the `Where` before `ToList` so that it becomes part of the SQL.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/client-eval#explicit-client-evaluation',
         ARRAY['linq', 'performance']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The filter is sent to the database twice, once for each of the two `ToList()` calls$$, false),
  (1, $$The first `ToList()` loads the whole table, and the filter then runs in memory$$, true),
  (2, $$`Where` on a `decimal` column cannot be translated, so EF Core reads one row at a time$$, false),
  (3, $$`ToList()` locks the table until the second `ToList()` call has finished running$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'select-projection-fewer-columns', 'easy',
         $$A list page shows only the `Id` and `Title` of articles, but the query loads full `Article` entities, including a large `Body` column. What is the simplest improvement?$$,
         $$Projecting with `Select` puts only the named columns in the SQL, so the large column never leaves the database. The results are not entities, which suits a page that only reads.$$,
         'https://learn.microsoft.com/en-us/ef/core/performance/efficient-querying#project-only-properties-you-need',
         ARRAY['projections', 'performance']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Add `.Include(a => a.Body)`, so that the large column is fetched on its own$$, false),
  (1, $$Call `.AsEnumerable()` first and then select the two properties that you need$$, false),
  (2, $$Project with `.Select(a => new { a.Id, a.Title })` before running the query$$, true),
  (3, $$Set `Body` to `null` on every article after the query so that memory is freed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'savechanges-is-atomic', 'easy',
         $$You add three new orders to a context and call `SaveChangesAsync()` once. The third insert violates a unique constraint. With a relational provider and default settings, what is in the database afterwards?$$,
         $$All changes in one `SaveChanges` call are applied in a transaction, so a failure rolls all of them back. An explicit transaction is needed only when several calls must succeed or fail together.$$,
         'https://learn.microsoft.com/en-us/ef/core/saving/transactions#default-transaction-behavior',
         ARRAY['transactions', 'savechanges']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$None of the three orders$$, true),
  (1, $$The first two orders$$, false),
  (2, $$All three, with the third one flagged as invalid$$, false),
  (3, $$The first two orders, until the context is disposed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'migration-rename-column-data-loss', 'easy',
         $$You rename a property, but EF Core does not recognise the rename: the scaffolded migration contains `DropColumn("Name")` followed by `AddColumn("FullName")`. The table holds production data. What should you do?$$,
         $$EF Core detects some simple renames, but it cannot always tell a rename from a removal plus an addition. Applied as it stands, this migration deletes the existing values, so review each migration and use `RenameColumn` where that is what you meant.$$,
         'https://learn.microsoft.com/en-us/ef/core/managing-schemas/migrations/managing#column-renames',
         ARRAY['migrations', 'schema']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Apply it as it is, because EF Core copies the values across$$, false),
  (1, $$Edit the migration to call `RenameColumn` before applying it$$, true),
  (2, $$Swap the two calls, because then the values are kept$$, false),
  (3, $$Delete the migration and rename the column by hand in production$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'explicit-loading-collection', 'easy',
         $$A `blog` has already been loaded and is tracked. In one rare branch you also need its posts. Which statement loads them explicitly?$$,
         $$Explicit loading goes through `Entry`, with `Collection` for a collection navigation and `Reference` for a single one. `Include` only shapes a query that has not run yet, and reading the navigation loads nothing unless lazy loading is set up.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/related-data/explicit#explicit-loading',
         ARRAY['loading', 'related-data']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`await db.Entry(blog).Include(b => b.Posts).SaveAsync();`$$, false),
  (1, $$`db.ChangeTracker.DetectChanges(); var posts = blog.Posts;`$$, false),
  (2, $$`db.Attach(blog); var posts = blog.Posts.ToList();`$$, false),
  (3, $$`await db.Entry(blog).Collection(b => b.Posts).LoadAsync();`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ignore-query-filters-admin-page', 'easy',
         $$The model has `modelBuilder.Entity<Post>().HasQueryFilter(p => !p.IsDeleted);`. An admin page has to list soft-deleted posts as well. What should its query do?$$,
         $$A global query filter is added to every LINQ query for the entity type. `IgnoreQueryFilters` switches it off for one query and leaves the safe default in place everywhere else.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/filters#disabling-filters',
         ARRAY['query-filters', 'soft-delete']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call `AsNoTracking()` on that query$$, false),
  (1, $$Add `.Where(p => p.IsDeleted || !p.IsDeleted)`$$, false),
  (2, $$Call `IgnoreQueryFilters()` on that query$$, true),
  (3, $$Remove the filter and repeat the condition in all other queries$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unique-index-email', 'easy',
         $$Two people must never be able to register with the same email address, even if both requests arrive at the same moment. What should the EF Core model contain?$$,
         $$Only the database can enforce this under concurrency, and a unique index does so by rejecting the second insert. Checking first with a query leaves a gap in which both requests see that no user exists.$$,
         'https://learn.microsoft.com/en-us/ef/core/modeling/indexes#index-uniqueness',
         ARRAY['indexes', 'constraints', 'concurrency']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`HasIndex(u => u.Email).IsUnique()` on the user entity$$, true),
  (1, $$`Property(u => u.Email).IsRequired()` on the user entity$$, false),
  (2, $$`HasIndex(u => u.Email)` with an `AnyAsync` check before each insert$$, false),
  (3, $$`HasQueryFilter(u => u.Email != null)` on the user entity$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'update-detached-overwrites-all', 'medium',
         $$A `PUT` handler builds `new Blog { Id = 1, Name = dto.Name }`, calls `db.Update(blog)` and saves. `Blog` also has an `int Rating` property, which the DTO does not contain. What happens to the stored rating?$$,
         $$`Update` marks every property of a detached entity as modified, because EF Core does not know the original values. `Rating` holds the CLR default, so that value is written. Loading the entity first and setting the changed values avoids this.$$,
         'https://learn.microsoft.com/en-us/ef/core/change-tracking/identity-resolution#call-update',
         ARRAY['change-tracking', 'detached-entities']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is kept, because EF Core updates only the properties that were assigned$$, false),
  (1, $$It is overwritten with `0`, because all properties are marked as modified$$, true),
  (2, $$It is kept, because `Update` reads the current row before it saves anything$$, false),
  (3, $$Saving throws, because `Rating` was not given a value on the new instance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'update-graph-mixed-keys', 'medium',
         $$Keys are generated by the database. What are the entity states after `db.Update(blog)`, where the untracked `blog` has `Id = 1` and its `Posts` contain one post with `Id = 5` and one whose `Id` is not set?$$,
         $$`Update` walks the whole graph. With generated keys, a key that is set means an existing row, so the entity becomes `Modified`, while an unset key means a new row, so it becomes `Added`.$$,
         'https://learn.microsoft.com/en-us/ef/core/saving/disconnected-entities#working-with-graphs',
         ARRAY['change-tracking', 'detached-entities']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Blog and post 5 are `Modified`; the other post is `Added`$$, true),
  (1, $$Blog and both of the posts are `Modified`$$, false),
  (2, $$Blog is `Modified`; both of the posts are `Added`$$, false),
  (3, $$Blog is `Modified`; both of the posts are `Unchanged`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cartesian-explosion-row-count', 'medium',
         $$`db.Blogs.Include(b => b.Posts).Include(b => b.Contributors)` runs as a single query. One blog has 20 posts and 5 contributors. How many rows does the database return for that blog?$$,
         $$The two collections sit at the same level, so the joins return every post paired with every contributor: 20 x 5 = 100. `AsSplitQuery` avoids this cartesian explosion by loading each collection with its own query.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/single-split-queries#cartesian-explosion',
         ARRAY['loading', 'performance', 'split-queries']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$20$$, false),
  (1, $$25$$, false),
  (2, $$26$$, false),
  (3, $$100$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'untranslatable-where-throws', 'medium',
         $$`db.Users.Where(u => Normalise(u.Name) == input).ToListAsync()` calls your own static C# method `Normalise`. What happens at run time?$$,
         $$EF Core cannot turn an arbitrary method into SQL, and evaluating a filter on the client would mean loading the whole table, so it throws. Client evaluation is allowed only in the final `Select`, or after an explicit switch such as `AsEnumerable`.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/client-eval#unsupported-client-evaluation',
         ARRAY['linq', 'query-translation']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It loads all users, runs `Normalise` on each one and logs a warning$$, false),
  (1, $$It creates a database function called `Normalise` and calls it$$, false),
  (2, $$It throws, because the filter cannot be translated to SQL$$, true),
  (3, $$It ignores the filter and returns all of the users$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'composite-index-column-order', 'medium',
         $$The only index on `Orders`, apart from the primary key, is `HasIndex(o => new { o.CustomerId, o.CreatedAt })`. Which query does this index help least with its filter?$$,
         $$A composite index is ordered by its first column, so it serves filters on `CustomerId` alone or on both columns. A filter on only the second column generally needs an index of its own.$$,
         'https://learn.microsoft.com/en-us/ef/core/performance/efficient-querying#use-indexes-properly',
         ARRAY['indexes', 'performance']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Where(o => o.CustomerId == id)`$$, false),
  (1, $$`Where(o => o.CustomerId == id && o.CreatedAt > since)`$$, false),
  (2, $$`Where(o => o.CustomerId == id).OrderBy(o => o.CreatedAt)`$$, false),
  (3, $$`Where(o => o.CreatedAt > since)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'keyset-pagination-tradeoff', 'medium',
         $$An infinite scroll replaces `OrderBy(p => p.Id).Skip(100000).Take(20)` with `OrderBy(p => p.Id).Where(p => p.Id > lastId).Take(20)`. What is gained, and what is given up?$$,
         $$With an offset, the database still has to process all the skipped rows, and concurrent inserts or deletes shift the pages. Keyset pagination seeks through the index instead, but it knows only where the last page ended.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/pagination#keyset-pagination',
         ARRAY['pagination', 'performance']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Users can jump to any page number, but every page now needs two queries$$, false),
  (1, $$Deep pages stay fast, but users cannot jump straight to page 50$$, true),
  (2, $$The results no longer need an ordering, but duplicates become more likely$$, false),
  (3, $$Fewer columns are read, but the primary key can no longer be indexed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'required-relationship-cascade-delete', 'medium',
         $$`Post` has a non-nullable `int BlogId` and a `Blog` navigation, with no other relationship configuration. By default, what happens to a blog's posts when the blog is removed and the change is saved?$$,
         $$A non-nullable foreign key makes the relationship required, and required relationships use cascade delete by convention. Use `OnDelete(DeleteBehavior.Restrict)` if deleting a parent that still has children should fail instead.$$,
         'https://learn.microsoft.com/en-us/ef/core/saving/cascade-delete#when-cascading-behaviors-happen',
         ARRAY['relationships', 'cascade-delete']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They stay, with `BlogId` set to `0`$$, false),
  (1, $$They stay, with `BlogId` set to `NULL`$$, false),
  (2, $$The save fails until the posts are removed by hand$$, false),
  (3, $$They are deleted too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'in-memory-provider-hides-bugs', 'medium',
         $$A test suite uses the EF Core in-memory provider and passes, but the same code fails in production on SQL Server. What does the EF Core documentation recommend for such tests?$$,
         $$The in-memory provider is not a relational database: it ignores transactions, cannot run raw SQL and evaluates queries differently. The documentation discourages it for testing and recommends covering the code against the real database system.$$,
         'https://learn.microsoft.com/en-us/ef/core/testing/choosing-a-testing-strategy#in-memory-as-a-database-fake',
         ARRAY['testing', 'in-memory-provider']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run them against the same database system that production uses$$, true),
  (1, $$Keep the in-memory provider and wrap each test in a transaction$$, false),
  (2, $$Mock each `DbSet` with a list, so that the LINQ runs in memory$$, false),
  (3, $$Keep the in-memory provider and add raw SQL to the tests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dapper-for-read-queries', 'medium',
         $$A service uses EF Core for its writes. A few reports need long, hand-tuned SQL with many joins and return flat, read-only rows. Why might the team use Dapper for the reports, and what do they give up there?$$,
         $$Dapper is a light layer that runs SQL you write and maps the rows to objects, which suits read models. It has no change tracker, so nothing is saved for you, and the two libraries can be used side by side in one service.$$,
         'https://learn.microsoft.com/en-us/archive/msdn-magazine/2016/may/data-points-dapper-entity-framework-and-hybrid-apps',
         ARRAY['dapper', 'raw-sql', 'cqrs']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It translates LINQ into faster SQL than EF Core does, but it can return only one table at a time$$, false),
  (1, $$It caches the reports in memory for every user, but it gives up the use of query parameters$$, false),
  (2, $$It maps plain SQL to objects with little overhead, but gives up change tracking and LINQ$$, true),
  (3, $$It generates the joins from the EF Core model, but it can no longer return read-only rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'executeupdate-stale-tracked-entity', 'hard',
         $$A product has `Stock = 10`. What is stored after this code? `var p = await db.Products.SingleAsync(x => x.Id == 1); await db.Products.Where(x => x.Id == 1).ExecuteUpdateAsync(s => s.SetProperty(x => x.Stock, x => x.Stock - 3)); p.Stock -= 1; await db.SaveChangesAsync();`$$,
         $$`ExecuteUpdate` writes 7 at once but does not touch the tracked instance, which still holds 10. Subtracting 1 gives 9, and `SaveChanges` writes that value over the 7. Avoid mixing the two styles on the same rows.$$,
         'https://learn.microsoft.com/en-us/ef/core/saving/execute-insert-update-delete#change-tracking',
         ARRAY['executeupdate', 'change-tracking']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$6$$, false),
  (1, $$9$$, true),
  (2, $$7$$, false),
  (3, $$10$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'retry-strategy-user-transaction', 'hard',
         $$`EnableRetryOnFailure()` is switched on. Code that calls `BeginTransactionAsync()`, saves twice and then commits now throws `InvalidOperationException`. What is the correct fix?$$,
         $$A retrying strategy must be able to replay the whole unit of work, and it cannot replay a transaction that your code controls. Passing the entire block to the execution strategy as a delegate makes it one retriable operation.$$,
         'https://learn.microsoft.com/en-us/ef/core/miscellaneous/connection-resiliency#execution-strategies-and-transactions',
         ARRAY['resiliency', 'transactions']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Catch the exception and call `BeginTransactionAsync()` again until it finally succeeds$$, false),
  (1, $$Call `SaveChangesAsync(acceptAllChangesOnSuccess: false)` for both of the saves in the block$$, false),
  (2, $$Run the whole block through `db.Database.CreateExecutionStrategy().ExecuteAsync(...)`$$, true),
  (3, $$Raise the maximum retry count, so that both of the saves fit within a single attempt$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'context-pooling-tenant-state', 'hard',
         $$A context takes the current tenant ID in `OnConfiguring` and uses it in a global query filter. The team changes `AddDbContext` to `AddDbContextPool`. What is the danger?$$,
         $$Pooled instances are reused across requests, and `OnConfiguring` runs only when an instance is first created. State that changes per request has to be set each time a context is taken from the pool, for example by a scoped factory.$$,
         'https://learn.microsoft.com/en-us/ef/core/performance/advanced-performance-topics#managing-state-in-pooled-contexts',
         ARRAY['context-pooling', 'multi-tenancy']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A reused context keeps an earlier request's tenant ID and can return another tenant's data$$, true),
  (1, $$Pooling shares one context between simultaneous requests, so their queries fail with threading errors$$, false),
  (2, $$Pooled contexts never apply global query filters, so every query returns the data of all tenants$$, false),
  (3, $$Pooling keeps one database connection open for each tenant, so the server runs out of connections$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'query-filter-drops-children', 'hard',
         $$`Blog` has a soft-delete query filter, and `Post.Blog` is a required navigation. `db.Posts.ToListAsync()` returns 6 posts, but `db.Posts.Include(p => p.Blog).ToListAsync()` returns 3. Why?$$,
         $$For a required navigation, EF Core assumes that the parent always exists and uses `INNER JOIN`. When the filter hides the parent, its posts vanish as well. Making the navigation optional, or giving `Post` a matching filter, keeps the results consistent.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/filters#query-filters-and-required-navigations',
         ARRAY['query-filters', 'loading']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Include` removes duplicates, so only one post is returned for each different blog title$$, false),
  (1, $$`Include` applies a default page size, so the other posts would need a second query$$, false),
  (2, $$Posts with the same blog are merged by the change tracker into one tracked instance$$, false),
  (3, $$The include uses an inner join, so posts whose blog is filtered out disappear too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutable-converter-without-comparer', 'hard',
         $$`Tags` is a `List<string>` that a value converter stores as JSON. No value comparer is configured. A tracked entity runs `item.Tags.Add("new")` and then `SaveChangesAsync()`. Why is the change not saved?$$,
         $$Without a comparer, EF Core keeps the same list reference as its snapshot, so the original and current values are always equal. A `ValueComparer` that copies the list and compares its contents makes the change visible.$$,
         'https://learn.microsoft.com/en-us/ef/core/modeling/value-comparers#background',
         ARRAY['value-converters', 'change-tracking']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The snapshot is the same list instance, so EF Core sees no difference$$, true),
  (1, $$The converter runs only on inserts, so JSON columns cannot be updated$$, false),
  (2, $$Lists are read-only once they are tracked, so `Add` has no effect$$, false),
  (3, $$The JSON is compared as text, and the order of the tags is ignored$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'complex-type-value-semantics', 'hard',
         $$`Address` is mapped as a complex type and used for `ShippingAddress` and `BillingAddress` on `Customer`. What happens when code runs `customer.BillingAddress = customer.ShippingAddress;` and saves?$$,
         $$A complex type has no key or identity, so EF Core compares and stores its property values. Owned types are entity types with a hidden key, and sharing one instance between two navigations is a known source of trouble there.$$,
         'https://learn.microsoft.com/en-us/ef/core/modeling/complex-types#complex-types-vs-owned-entity-types',
         ARRAY['complex-types', 'owned-types', 'modelling']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An exception is thrown, because one instance cannot have two owners$$, false),
  (1, $$Both properties now point to one shared row in an `Address` table$$, false),
  (2, $$The billing columns are updated with the shipping address values$$, true),
  (3, $$Nothing is saved, because complex types are read-only after loading$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'split-query-consistency', 'hard',
         $$A query with two collection includes is switched to `AsSplitQuery()` to avoid duplicated rows. Other users write to the same tables all the time. Which new risk does this bring?$$,
         $$A split query sends several SQL statements, and most databases guarantee consistency only within one statement. A snapshot or serialisable transaction around the query closes the gap, at a cost. Extra round trips are the other price.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/single-split-queries#characteristics-of-split-queries',
         ARRAY['split-queries', 'consistency']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The included entities are no longer tracked, so any later changes to them are silently lost$$, false),
  (1, $$Data can change between the separate statements, so the loaded graph may be inconsistent$$, true),
  (2, $$Each collection comes back as a cross product, so far more rows are sent than before$$, false),
  (3, $$The first statement locks the tables, so other users cannot write until all of them finish$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fromsql-dynamic-column-name', 'hard',
         $$A grid lets users choose which column to filter on. The code is `db.Blogs.FromSql($"SELECT * FROM Blogs WHERE {column} = {value}")`, with `column` set to `Url`. It does not filter by the `Url` column. Why, and what is a safe approach?$$,
         $$Every value interpolated into `FromSql` becomes a parameter, and databases do not allow a parameter in place of a column name, so the SQL compares two values. An identifier has to be put into the SQL text, which is safe only if it comes from a list that you control.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/sql-queries#dynamic-sql-and-parameters',
         ARRAY['raw-sql', 'sql-injection']
  FROM topics WHERE slug = 'dotnet-ef-core'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`FromSql` accepts only one parameter; add the column name to the SQL text with `FromSqlRaw($"...")`$$, false),
  (1, $$`FromSql` escapes the column name with quotes; remove the quotes from the user's input first$$, false),
  (2, $$`FromSql` cannot be used with a `WHERE` clause; load all of the blogs and filter them in memory$$, false),
  (3, $$`column` is sent as a parameter value; map the choice to a fixed list of column names instead$$, true)
) AS v(position, text, is_correct);
