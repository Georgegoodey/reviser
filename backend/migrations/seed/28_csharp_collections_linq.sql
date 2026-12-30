INSERT INTO topics (slug, title, path, description) VALUES ('csharp-collections-linq', $$C#: collections and LINQ$$, ARRAY['Programming', '.NET and C#', 'C#'], $$Choosing between list, dictionary, set, queue, sorted, linked, immutable, frozen and concurrent collections, collection interfaces, iterators and deferred execution, LINQ operators, ordering, captured variables, IQueryable and expression trees.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hashset-for-membership-checks', 'easy',
         $$A loop checks 100,000 incoming ids with `known.Contains(id)`, where `known` is a `List<string>` of 50,000 ids, and it is slow. Order and duplicates do not matter. Which change helps most?$$,
         $$`List<T>.Contains` compares items one by one, so each check gets slower as the list grows. A `HashSet<T>` finds an item by its hash code, which takes about the same time whatever the size of the set.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/collections/#algorithmic-complexity-of-collections',
         ARRAY['collections', 'performance']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Sort the list first, so that `List.Contains` can use a binary search$$, false),
  (1, $$Put the known ids in a `LinkedList<string>` instead$$, false),
  (2, $$Put the known ids in a `HashSet<string>`$$, true),
  (3, $$Call `known.AsEnumerable().Contains(id)`, so that each check is lazy$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-vs-first-duplicates', 'easy',
         $$Exactly one user should have a given email. If two users have it, the code must fail rather than pick one. Which call does that?$$,
         $$`Single` throws when there is no match and also when there is more than one. `First` and `FirstOrDefault` return the first match and never notice that there is a second one.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.single',
         ARRAY['linq', 'element-operators']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`users.Single(u => u.Email == email)`$$, true),
  (1, $$`users.First(u => u.Email == email)`$$, false),
  (2, $$`users.FirstOrDefault(u => u.Email == email)`$$, false),
  (3, $$`users.Where(u => u.Email == email).Take(1)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dictionary-indexer-missing-key', 'easy',
         $$`var stock = new Dictionary<string, int>();` is empty. What does `int n = stock["apple"];` do?$$,
         $$Reading a missing key through the indexer throws. Use `TryGetValue` when the key may not be there, which also avoids looking it up twice.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.dictionary-2.item',
         ARRAY['dictionary', 'exceptions']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns 0, the default value of `int`$$, false),
  (1, $$It adds the key with the value 0 and returns 0$$, false),
  (2, $$It throws `NullReferenceException`$$, false),
  (3, $$It throws `KeyNotFoundException`, because the key is missing$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'selectmany-flattens', 'easy',
         $$Each `Order` has a `List<Line> Lines` property. You need one flat sequence with every line of every order. Which call gives it?$$,
         $$`SelectMany` runs the function for each order and joins the resulting sequences into one. `Select` gives one result per order, so the outcome would be a sequence of lists.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/linq/standard-query-operators/projection-operations#select-versus-selectmany',
         ARRAY['linq', 'projection']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`orders.Select(o => o.Lines)`$$, false),
  (1, $$`orders.SelectMany(o => o.Lines)`$$, true),
  (2, $$`orders.GroupBy(o => o.Lines)`$$, false),
  (3, $$`orders.Select(o => o.Lines.ToList())`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'remove-while-enumerating-list', 'easy',
         $$`foreach (var s in sessions) { if (s.Expired) sessions.Remove(s); }` throws `InvalidOperationException` for a `List<Session>`. Which replacement removes every expired session correctly?$$,
         $$Changing a list while a `foreach` is reading it invalidates the enumerator. `RemoveAll` does the whole job in one call. A forward `for` loop that always increments skips the item that moves into the freed position.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.list-1.removeall',
         ARRAY['collections', 'enumeration']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`foreach (var s in sessions.Where(s => s.Expired)) sessions.Remove(s);`$$, false),
  (1, $$`sessions.RemoveAll(s => s.Expired);`$$, true),
  (2, $$`for (int i = 0; i < sessions.Count; i++) if (sessions[i].Expired) sessions.RemoveAt(i);`$$, false),
  (3, $$The same loop placed inside `lock (sessions) { ... }`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-arrival-order', 'easy',
         $$A single-threaded program collects print jobs and must handle them in the order in which they arrived, removing each one as it is taken. Which collection fits best?$$,
         $$`Queue<T>` is first in, first out: `Enqueue` adds at the end and `Dequeue` removes from the front. A stack gives the newest item first, and the two sets do not keep arrival order.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/collections/selecting-a-collection-class',
         ARRAY['collections', 'queue']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Stack<Job>`$$, false),
  (1, $$`HashSet<Job>`$$, false),
  (2, $$`SortedSet<Job>`$$, false),
  (3, $$`Queue<Job>`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dictionary-add-vs-indexer', 'easy',
         $$A dictionary already contains the key `"a"`. What is the difference between `d["a"] = 2;` and `d.Add("a", 2);`?$$,
         $$Setting a value through the indexer adds the key or overwrites the value it already has. `Add` treats an existing key as an error, which is useful when a duplicate means there is a bug.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.dictionary-2.add',
         ARRAY['dictionary']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The indexer replaces the value, and `Add` throws$$, true),
  (1, $$The indexer throws, and `Add` replaces the value$$, false),
  (2, $$Both replace the value, and `Add` also returns the old one$$, false),
  (3, $$Both throw `ArgumentException`, because the key already exists$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'any-instead-of-count', 'easy',
         $$`IEnumerable<Order> late = orders.Where(IsLate);` comes from a long sequence. You only need to know whether there is at least one late order. Which check does the least work?$$,
         $$`Any()` can stop as soon as it finds the first match. `Count()` has to go through the whole sequence to produce a number that you then only compare with zero.$$,
         'https://learn.microsoft.com/en-us/dotnet/fundamentals/code-analysis/quality-rules/ca1827',
         ARRAY['linq', 'performance']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`late.Count() > 0`$$, false),
  (1, $$`late.ToList().Count > 0`$$, false),
  (2, $$`late.Any()`$$, true),
  (3, $$`late.LongCount() != 0`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multiple-enumeration-side-effect', 'medium',
         $$What is `c` at the end? `int c = 0; var q = new[] { 1, 2, 3 }.Select(n => { c++; return n * 2; }); var sum = q.Sum(); var max = q.Max();`$$,
         $$`q` is a deferred query, not a stored result. `Sum` and `Max` each enumerate it from the start, so the function runs three times for each of them. Call `ToList()` once if you need the results more than once.$$,
         'https://learn.microsoft.com/en-us/dotnet/fundamentals/code-analysis/quality-rules/ca1851',
         ARRAY['linq', 'deferred-execution']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$3$$, false),
  (1, $$0$$, false),
  (2, $$2$$, false),
  (3, $$6$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'iterator-argument-check-delayed', 'medium',
         $$`IEnumerable<int> Take(int n) { if (n < 0) throw new ArgumentOutOfRangeException(nameof(n)); for (int i = 0; i < n; i++) yield return i; }`. When does `var q = Take(-1);` throw?$$,
         $$Calling a method that contains `yield return` only creates the iterator, and none of its body runs until enumeration starts. To check arguments at once, do it in a normal method that then calls a separate iterator.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/yield#execution-of-an-iterator',
         ARRAY['iterators', 'deferred-execution']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On that line, because argument checks run before the first `yield return`$$, false),
  (1, $$Not on that line, but when something starts to enumerate `q`$$, true),
  (2, $$Never, because an iterator swallows its exceptions$$, false),
  (3, $$On that line, but only if `q` is enumerated later in the same method$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'orderby-twice-vs-thenby', 'medium',
         $$Staff must be listed by department, and by name within each department. The code is `staff.OrderBy(s => s.Department).OrderBy(s => s.Name)`. What is wrong?$$,
         $$Each `OrderBy` sorts the whole sequence by its own key, so the last one decides the main order. `ThenBy` adds a second key that is only used when the first keys are equal.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.orderby',
         ARRAY['linq', 'sorting']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, because chained `OrderBy` calls add keys from most to least important$$, false),
  (1, $$It sorts only by department, because an already ordered sequence is not sorted again$$, false),
  (2, $$It sorts mainly by name, and the second call should be `ThenBy`$$, true),
  (3, $$It throws, because a query can only have one `OrderBy`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tolookup-vs-groupby-timing', 'medium',
         $$`words` is a `List<string>` holding only `"apple"`. The code runs `var a = words.ToLookup(w => w[0]); var b = words.GroupBy(w => w[0]); words.Add("bear");`. How many groups do `a` and `b` then give?$$,
         $$`ToLookup` reads the source at once and stores the result, so it only knows about `apple`. `GroupBy` is deferred, so it reads the list when it is enumerated and sees both words.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/linq/get-started/introduction-to-linq-queries#classification-table',
         ARRAY['linq', 'grouping', 'deferred-execution']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a` gives 1 and `b` gives 2$$, true),
  (1, $$`a` gives 2 and `b` gives 1$$, false),
  (2, $$Both give 2, because both read the list when they are enumerated$$, false),
  (3, $$Both give 1, because both read the list when they are created$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'read-only-wrapper-is-a-view', 'medium',
         $$What is `view.Count` after `var list = new List<int> { 1, 2, 3 }; IReadOnlyList<int> view = list.AsReadOnly(); list.Add(4);`?$$,
         $$`AsReadOnly` returns a wrapper without the members that change the collection. It does not copy anything, so `view` shows every change made through `list`. Use an immutable collection or a copy when the contents must stay fixed.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.list-1.asreadonly',
         ARRAY['interfaces', 'immutability']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4, because `view` reads from the same underlying list$$, true),
  (1, $$3, because `AsReadOnly` returns a read-only copy of the list$$, false),
  (2, $$3, because `view` keeps the count it started with$$, false),
  (3, $$None, because `Add` throws once a read-only view of the list exists$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'immutablelist-add-result-ignored', 'medium',
         $$`var list = ImmutableList.Create(1, 2, 3); list.Add(4);`. What is `list.Count` afterwards?$$,
         $$An immutable list never changes. `Add` returns a new list with the extra item, and this code throws that result away. It should be `list = list.Add(4);`.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.immutable.immutablelist-1.add',
         ARRAY['collections', 'immutability']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4, because `Add` changes the list that the variable refers to$$, false),
  (1, $$None, because `Add` throws `NotSupportedException` on an immutable list$$, false),
  (2, $$3, because `Add` returns a new list and leaves this one as it was$$, true),
  (3, $$None, because `ImmutableList<int>` has no `Add` and the code does not compile$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'join-drops-unmatched', 'medium',
         $$`customers.Join(orders, c => c.Id, o => o.CustomerId, (c, o) => ...)` is used for a report of all customers, but customers without orders are missing. Why?$$,
         $$`Join` is an inner join, so an item with no match on the other side does not appear in the result. Use a left outer join, such as `GroupJoin` with `DefaultIfEmpty`, or `LeftJoin` in .NET 10 and later.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/linq/standard-query-operators/join-operations#perform-inner-joins',
         ARRAY['linq', 'join']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Join` keeps one side only, so `orders` must come first to keep all the customers$$, false),
  (1, $$`Join` is an inner join, so it only keeps customers with a matching order$$, true),
  (2, $$`Join` drops keys that appear more than once, so repeat customers are removed$$, false),
  (3, $$`Join` needs both sequences sorted by key and skips other items$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aggregate-empty-sequence', 'medium',
         $$`int total = numbers.Aggregate((a, b) => a + b);` works in tests but fails in production when `numbers` is empty. What happens, and what fixes it?$$,
         $$Without a seed, `Aggregate` uses the first element as the starting value, so an empty sequence is an error. With a seed, the seed itself is the result for an empty sequence.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.aggregate',
         ARRAY['linq', 'aggregation']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It returns `null`, and declaring `total` as `int?` fixes it$$, false),
  (1, $$It never finishes, and calling `ToList()` on `numbers` before `Aggregate` fixes it$$, false),
  (2, $$It throws, and calling `numbers.AsEnumerable().Aggregate((a, b) => a + b)` fixes it$$, false),
  (3, $$It throws, and passing a seed as in `Aggregate(0, (a, b) => a + b)` fixes it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'for-loop-captured-variable', 'medium',
         $$`var actions = new List<Func<int>>(); for (int i = 0; i < 3; i++) actions.Add(() => i);`. What do the three functions return when they are called after the loop?$$,
         $$A lambda captures the variable, not its value at that moment. A `for` loop has one `i` for all its iterations, and it is 3 when the loop ends. Copy it to a local variable inside the loop body to keep each value.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/language-specification/expressions#122263-instantiation-of-local-variables',
         ARRAY['closures', 'lambdas']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$0, 1, 2$$, false),
  (1, $$2, 2, 2$$, false),
  (2, $$3, 3, 3$$, true),
  (3, $$0, 0, 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deferred-query-captured-local', 'hard',
         $$What does this print? `int min = 2; var q = new[] { 1, 2, 3, 4, 5 }.Where(n => n > min); min = 4; Console.WriteLine(q.Count());`$$,
         $$The lambda captures the variable `min`, and `Where` does not run until `Count` enumerates the query. By then `min` is 4, so only 5 passes the filter.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/lambda-expressions#capture-of-outer-variables-and-variable-scope-in-lambda-expressions',
         ARRAY['closures', 'deferred-execution']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$3$$, false),
  (1, $$0$$, false),
  (2, $$5$$, false),
  (3, $$1$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ienumerable-variable-loses-translation', 'hard',
         $$With EF Core, `IEnumerable<Order> q = db.Orders; var late = q.Where(o => o.DueDate < today).ToList();` returns the right rows but is very slow on a large table. Why?$$,
         $$The method is chosen by the declared type. On `IEnumerable<T>` it is `Enumerable.Where`, which takes a delegate and filters in memory after the rows have been fetched. Declared as `IQueryable<Order>`, the filter becomes part of the SQL.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/client-eval#explicit-client-evaluation',
         ARRAY['iqueryable', 'ef-core', 'performance']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Where` is sent as SQL, but one query is run for each row in the table$$, false),
  (1, $$`Where` runs in memory, so every order is loaded from the table first$$, true),
  (2, $$`ToList` runs the query twice, once to count the rows and once to read them$$, false),
  (3, $$`IEnumerable` turns on change tracking, which `IQueryable` queries never use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ef-where-calls-own-method', 'hard',
         $$`db.Orders.Where(o => IsLate(o)).ToList()` compiles, where `IsLate` is an ordinary C# method in the same class. What does EF Core do when the query runs?$$,
         $$The lambda is passed as an expression tree that EF Core translates to SQL. It sees a call to a method it does not know and cannot look inside, so it throws rather than silently loading the whole table. Write the condition directly in the lambda.$$,
         'https://learn.microsoft.com/en-us/ef/core/querying/client-eval#unsupported-client-evaluation',
         ARRAY['expression-trees', 'ef-core', 'iqueryable']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It throws, because it cannot translate the call to `IsLate`$$, true),
  (1, $$It reads the body of `IsLate` and turns it into SQL$$, false),
  (2, $$It creates `IsLate` as a function in the database$$, false),
  (3, $$It loads all orders and calls `IsLate` on each one in memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sorteddictionary-vs-sortedlist', 'hard',
         $$A large set of keyed items is always listed in key order. Items are added and removed all the time, in random key order, and nothing reads them by position. Which collection suits this best?$$,
         $$`SortedDictionary` is a tree, so adding and removing take O(log n). `SortedList` keeps its data in arrays, so adding or removing in the middle moves the items behind it, which is O(n). A plain `Dictionary` does not promise any order.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/collections/sorted-collection-types',
         ARRAY['collections', 'sorting', 'performance']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`SortedList<TKey, TValue>`$$, false),
  (1, $$`SortedDictionary<TKey, TValue>`$$, true),
  (2, $$`Dictionary<TKey, TValue>`$$, false),
  (3, $$`List<T>`, sorted again after each change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linkedlist-find-then-insert', 'hard',
         $$To speed up inserts, a developer replaces a large `List<T>` with a `LinkedList<T>`. Each insert calls `list.Find(value)` and then `list.AddAfter(node, item)`. Why is it still slow?$$,
         $$Inserting next to a node you already hold is O(1), but `Find` walks the list from the start, which is O(n). A linked list only helps when the code keeps references to the nodes it works with.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.generic.linkedlist-1.find',
         ARRAY['collections', 'performance']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Find` walks through the nodes one by one, so each insert is still O(n)$$, true),
  (1, $$`AddAfter` renumbers all the nodes that come after the inserted one$$, false),
  (2, $$`LinkedList<T>` copies its nodes to a larger array whenever it is full$$, false),
  (3, $$`Find` sorts the nodes on its first call after each change to the list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'frozen-dictionary-when', 'hard',
         $$In which case is `FrozenDictionary<TKey, TValue>` a better choice than `Dictionary<TKey, TValue>`?$$,
         $$A frozen dictionary spends more time when it is created so that later reads are faster, and it cannot be changed afterwards. That pays off for data that is built once and read many times over the life of the process.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.frozen.frozendictionary-2',
         ARRAY['collections', 'performance', 'immutability']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A small table is built for each request, read once and thrown away$$, false),
  (1, $$A table that many threads add new entries to while others read it$$, false),
  (2, $$A table is updated often, and each update must leave the old version intact$$, false),
  (3, $$A table is built once at startup and then read constantly$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'list-sort-not-stable', 'hard',
         $$Tickets are in arrival order. They must be sorted by priority, and tickets with the same priority must stay in arrival order. Which approach guarantees this?$$,
         $$LINQ's `OrderBy` is a stable sort, so items with equal keys keep their original order. `List<T>.Sort` and `Array.Sort` are unstable and may swap items that compare as equal, even if small tests happen to look right.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.linq.enumerable.orderby',
         ARRAY['sorting', 'linq']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`tickets.Sort((a, b) => a.Priority.CompareTo(b.Priority))`$$, false),
  (1, $$`Array.Sort(ticketArray, (a, b) => a.Priority.CompareTo(b.Priority))`$$, false),
  (2, $$`tickets.OrderBy(t => t.Priority).ToList()`$$, true),
  (3, $$`tickets.Sort(Comparer<Ticket>.Create((a, b) => a.Priority - b.Priority))`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'concurrentdictionary-enumeration', 'hard',
         $$One thread runs `foreach (var kv in dict)` over a `ConcurrentDictionary` while other threads add and remove entries. What should you expect from the loop?$$,
         $$The enumerator is safe to use alongside reads and writes, but it is not a snapshot, so it may show changes made after it started. Call `ToArray()` when you need a consistent copy at one moment.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.concurrent.concurrentdictionary-2.getenumerator',
         ARRAY['concurrent-collections', 'enumeration']
  FROM topics WHERE slug = 'csharp-collections-linq'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not fail, but it may include some changes made during the loop$$, true),
  (1, $$It throws `InvalidOperationException` as soon as another thread changes an entry$$, false),
  (2, $$It shows exactly the entries that were present at the moment the loop started$$, false),
  (3, $$It holds a lock on the dictionary, so the other threads wait until it ends$$, false)
) AS v(position, text, is_correct);
