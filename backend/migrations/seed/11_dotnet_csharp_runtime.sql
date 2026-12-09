INSERT INTO topics (slug, title, description)
VALUES ('dotnet-csharp', $$.NET: C# language and runtime$$, $$Value and reference types, structs and records, async/await and Task, cancellation, IDisposable and finalizers, garbage collection basics, LINQ deferred execution, nullable reference types, exceptions, equality and hash codes, and Span/ref structs.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'struct-assignment-copies', 'easy',
         $$Given `struct Point { public int X; }`, what is `a.X` after `var a = new Point { X = 1 }; var b = a; b.X = 5;`?$$,
         $$A struct has value semantics, so assigning it to another variable copies the whole value and `b` is independent of `a`. If `Point` were a class, both variables would refer to the same instance and `a.X` would be 5.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/struct',
         ARRAY['value-types', 'structs']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`5`, because `a` and `b` both refer to the same single `Point` instance$$, false),
  (1, $$`0`, because assignment resets the source variable$$, false),
  (2, $$`1`, because assignment copied the struct value into `b`$$, true),
  (3, $$It does not compile, because structs cannot be assigned$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'using-disposes-on-exception', 'easy',
         $$What does a `using` statement guarantee when an exception is thrown inside its block?$$,
         $$The compiler turns `using` into a `try/finally`, so the instance is disposed on every exit path, including exceptions, and the exception then keeps propagating. Dispose is not skipped and the exception is not swallowed.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/using',
         ARRAY['idisposable', 'using', 'exceptions']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The instance is still disposed, and the exception then continues to propagate$$, true),
  (1, $$Dispose is skipped, because the block did not finish normally and the cleanup path is not taken$$, false),
  (2, $$The exception is swallowed so that Dispose can run safely$$, false),
  (3, $$Dispose runs later, only once the garbage collector collects the object$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'string-concat-new-object', 'easy',
         $$What happens at run time for `string b = "h"; b += "ello";`?$$,
         $$Strings are immutable, so the contents of an existing string object can never change. The concatenation creates a new string object and `b` is updated to refer to it, leaving the old object eligible for garbage collection.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/reference-types',
         ARRAY['strings', 'immutability']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The existing string object is extended in place$$, false),
  (1, $$A new string object is created and `b` is made to refer to it$$, true),
  (2, $$The characters are appended to a buffer shared by all strings with that prefix$$, false),
  (3, $$It does not compile, because a string cannot be reassigned after creation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'await-does-not-block-thread', 'easy',
         $$What does `await` do when the awaited task has not completed yet?$$,
         $$`await` is a nonblocking way to wait: the method is suspended and the thread is free to do other work until the task completes. Blocking calls such as `Wait()` are the ones that hold the thread.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/operators/await',
         ARRAY['async', 'await', 'task']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It blocks the current thread until the task finishes$$, false),
  (1, $$It always starts a new dedicated thread and runs the awaited operation on it until it completes$$, false),
  (2, $$It cancels the task if it takes longer than a default timeout$$, false),
  (3, $$It suspends the method without blocking the thread, and the method continues when the task completes$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linq-deferred-execution', 'easy',
         $$When does the filter in `var q = numbers.Where(n => n > 2);` actually run, where `numbers` is a `List<int>`?$$,
         $$`Where` uses deferred execution: the query variable only stores the query, and it executes each time the sequence is enumerated, against whatever the source contains at that moment. Call `ToList` or `ToArray` to run it once and keep the results.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/linq/get-started/introduction-to-linq-queries',
         ARRAY['linq', 'deferred-execution']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Immediately on that line, and the matching items are copied into a separate list held by `q`$$, false),
  (1, $$Each time `q` is enumerated, using the contents of `numbers` at that moment$$, true),
  (2, $$Once, when `q` goes out of scope$$, false),
  (3, $$When the compiler inserts an implicit `ToList()` before the next statement$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nullable-reference-types-compile-time', 'easy',
         $$What does enabling nullable reference types (`<Nullable>enable</Nullable>`) change about a program's behavior at run time?$$,
         $$Nothing: it is entirely a compile-time feature, and `string` and `string?` are the same runtime type. The compiler only issues warnings when your code's use of null does not match the annotations.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/null-safety/nullable-reference-types',
         ARRAY['nullable', 'compiler']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing; it is a compile-time analysis that produces warnings$$, true),
  (1, $$The runtime throws `ArgumentNullException` when null is passed to a non-nullable parameter$$, false),
  (2, $$`string` and `string?` become two different runtime types$$, false),
  (3, $$Null values in non-nullable variables are replaced with empty values$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gc-unmanaged-resources-dispose', 'easy',
         $$A class wraps an operating system file handle. Why should its users call `Dispose` (or use `using`) rather than rely on the garbage collector?$$,
         $$The garbage collector reclaims managed memory, but it has no knowledge of how to clean up an unmanaged resource such as a handle. Dispose releases the resource deterministically; a finalizer is only a fallback with no guaranteed timing.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/fundamentals',
         ARRAY['gc', 'idisposable', 'unmanaged']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The garbage collector closes the handle the instant the last reference to the wrapper goes out of scope$$, false),
  (1, $$Handles are ordinary managed memory, so the garbage collector must compact them$$, false),
  (2, $$The garbage collector manages memory but does not know how to release an unmanaged resource$$, true),
  (3, $$The garbage collector runs at the end of every method and releases the handle then$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rethrow-preserve-stack-trace', 'easy',
         $$Inside a `catch (Exception ex)` block you log the error and want to rethrow it to the caller. Which statement keeps the original stack trace?$$,
         $$A bare `throw;` rethrows the caught exception with its stack trace intact. Writing `throw ex;` restarts the stack trace at the current method, and a new exception built from only the message loses the original trace.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/exceptions/best-practices-for-exceptions',
         ARRAY['exceptions', 'stack-trace']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`throw;`$$, true),
  (1, $$`throw new Exception(ex.Message);`$$, false),
  (2, $$`Exception saved = ex; throw saved;`$$, false),
  (3, $$`throw ex;`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'whenall-concurrent-awaits', 'medium',
         $$You must call three independent async I/O methods and need all of their results. Which approach runs them concurrently without blocking a thread?$$,
         $$Calling the methods first starts all three operations, and `await Task.WhenAll(...)` then waits for them together without blocking. Awaiting each call before starting the next runs them one after another, and `.Wait()` or `.Result` block the thread.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/',
         ARRAY['async', 'task', 'whenall']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call each method and `await` it immediately, so each starts only after the previous one has finished$$, false),
  (1, $$Start all three calls to get their tasks, then `await Task.WhenAll(...)` on them$$, true),
  (2, $$Call `.Wait()` on each task in turn after starting them$$, false),
  (3, $$Wrap each call in `Task.Run` and read `.Result` straight away$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'record-with-shallow-copy', 'medium',
         $$Given `record Order(string Id, List<string> Items);` and `var b = a with { Id = "2" };`, what happens to `a.Items` after `b.Items.Add("x");`?$$,
         $$A `with` expression makes a shallow copy, so both records hold a reference to the same list and `a.Items` also contains "x". Positional record properties are init-only, but that only stops reassigning the property, not mutating the object it refers to.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/record',
         ARRAY['records', 'immutability', 'with-expression']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is unchanged, because `with` deep-copies every reference-type property$$, false),
  (1, $$The call does not compile, because positional record properties are immutable$$, false),
  (2, $$The call throws at run time, because the record is immutable$$, false),
  (3, $$It also contains "x", because both records share the same list instance$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equals-requires-gethashcode', 'medium',
         $$You override `Equals` on a class to compare instances by `Id`. What else must you do so `Dictionary` and `HashSet` behave correctly?$$,
         $$If two objects are equal, they must return the same hash code, so you override `GetHashCode` consistently with `Equals`. Unequal objects are allowed to share a hash code; hash codes do not have to be unique.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.object.gethashcode',
         ARRAY['equality', 'hash-codes', 'collections']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Override `GetHashCode` so that objects that are equal return the same hash code$$, true),
  (1, $$Nothing, because hash-based collections only call `Equals`$$, false),
  (2, $$Override `GetHashCode` so that every unequal pair of objects gets a different hash code$$, false),
  (3, $$Override `GetHashCode` to return a fresh random number on each call$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cancellation-is-cooperative', 'medium',
         $$A caller invokes `cts.Cancel()` on a `CancellationTokenSource`, but the long-running loop that received its token never checks the token. What happens to the loop?$$,
         $$.NET cancellation is cooperative: `Cancel` only signals the token, and each listener must notice the request and stop. Nothing forces the loop to end, so it keeps running.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/threading/cancellation-in-managed-threads',
         ARRAY['cancellation', 'cancellationtoken']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The runtime aborts the thread running the loop straight away$$, false),
  (1, $$The runtime ends the loop at its next iteration, even though the code contains no check of the token$$, false),
  (2, $$It keeps running, because cancellation only takes effect if the code observes the token$$, true),
  (3, $$The loop is paused until the token source is reset$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'finalizer-only-for-unmanaged', 'medium',
         $$When is a finalizer appropriate in a class that implements `IDisposable`?$$,
         $$A finalizer is only needed when the class directly references unmanaged resources, and even then wrapping them in a `SafeHandle` is recommended. A class that only owns managed objects implements the dispose pattern without a finalizer.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/implementing-dispose',
         ARRAY['idisposable', 'finalizers', 'safehandle']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Always, as a safety net, in every class that implements `IDisposable` whether or not it owns unmanaged resources$$, false),
  (1, $$Only when the class directly references unmanaged resources, and a `SafeHandle` is preferred even then$$, true),
  (2, $$Whenever the class owns any `IDisposable` field, so that it is disposed if the caller forgets$$, false),
  (3, $$Whenever the class is not sealed, so that derived classes can clean up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tryparse-for-routine-failures', 'medium',
         $$A method parses text typed by users, and invalid input is common. Which approach does the .NET exception guidance favour?$$,
         $$When a failure is routine rather than truly exceptional, check for it in code; `int.TryParse` returns a Boolean instead of throwing. Using exceptions as normal control flow costs more than checking up front.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/exceptions/best-practices-for-exceptions',
         ARRAY['exceptions', 'parsing', 'control-flow']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Call `int.Parse` inside `try/catch` and treat the exception as the validation result$$, false),
  (1, $$Call `int.Parse` without a `try` and let a top-level handler deal with bad input$$, false),
  (2, $$Call `int.Parse` repeatedly until it stops throwing$$, false),
  (3, $$Call `int.TryParse` and branch on the Boolean it returns$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'large-object-heap-gen2', 'medium',
         $$By default, where does the CLR allocate an array of 100,000 bytes, and when is that memory reclaimed?$$,
         $$Objects of 85,000 bytes or more go on the large object heap, which is logically collected as part of generation 2. It is not allocated in generation 0 and is not reclaimed as soon as the last reference disappears.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/fundamentals',
         ARRAY['gc', 'generations', 'large-object-heap']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On the large object heap, which is collected together with generation 2$$, true),
  (1, $$In generation 0 like any new object, and it is reclaimed in the frequent generation 0 collections$$, false),
  (2, $$On the stack, because arrays of bytes are value types$$, false),
  (3, $$On the large object heap, and it is freed the moment no references remain$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dont-catch-unrecoverable', 'medium',
         $$A method calls a repository, has no cleanup to do and cannot meaningfully recover if the call throws. What does the .NET exception guidance recommend?$$,
         $$If your code cannot recover from an exception it should not catch it, so that methods further up the call stack can recover. Catching and returning null or continuing hides the failure.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/exceptions/best-practices-for-exceptions',
         ARRAY['exceptions', 'error-handling']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Catch `Exception` and return `null` so callers can keep going$$, false),
  (1, $$Catch `Exception`, log it and carry on as if the call had succeeded$$, false),
  (2, $$Do not catch it, and let it propagate to a caller that can recover$$, true),
  (3, $$Catch `Exception` and rethrow it with `throw ex;`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'async-void-avoid', 'medium',
         $$Why should an async method that is not an event handler return `Task` rather than `void`?$$,
         $$A `Task` can be awaited, and an exception thrown inside is stored in the task and rethrown when it is awaited. Callers of an `async void` method can neither await it nor catch its exceptions, which can crash the application.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/async-return-types',
         ARRAY['async', 'task', 'exceptions']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An `async void` method always runs synchronously on the calling thread$$, false),
  (1, $$The compiler rejects `async void` on any method that is not an event handler$$, false),
  (2, $$A `Task` return type moves the method body onto a thread-pool thread$$, false),
  (3, $$Only a `Task` can be awaited and carry its exception back to the caller$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nrt-new-array-null-elements', 'hard',
         $$With nullable reference types enabled, `string[] names = new string[3];` compiles without a warning. What do the elements contain at run time?$$,
         $$A new array of a non-nullable reference type holds null in every element until you assign them, and the static analysis does not catch it. Initialize the elements when creating the array, for example with a collection expression.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/fundamentals/null-safety/nullable-reference-types',
         ARRAY['nullable', 'arrays', 'pitfalls']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Empty strings, because the element type is non-nullable and the runtime fills the slots for you$$, false),
  (1, $$Unassigned slots that fail the build at the first read$$, false),
  (2, $$Nothing yet, because each element is created lazily when first read$$, false),
  (3, $$`null` in all three elements, even though the element type is non-nullable$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'readonly-struct-shallow-immutable', 'hard',
         $$Given `readonly struct Bag { public Bag(List<int> items) => Items = items; public List<int> Items { get; } }`, what is true of `var bag = new Bag(new List<int>()); bag.Items.Add(1);`?$$,
         $$`readonly` only stops the struct's own members being reassigned, so a member of a mutable reference type can still change its own state. The `List<int>` can be added to; only the reference held by `Items` is fixed.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/struct',
         ARRAY['structs', 'readonly', 'immutability']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It fails to compile, because nothing reachable from a readonly struct can change$$, false),
  (1, $$It compiles and works, because only the reference held by `Items` is read-only$$, true),
  (2, $$It compiles but throws `InvalidOperationException` when `Add` runs$$, false),
  (3, $$It compiles only if `Bag` is changed to a class$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'struct-array-ignores-default-ctor', 'hard',
         $$In C# 10 or later, `struct Reading { public double Value; public Reading() { Value = double.NaN; } }` is declared. What is `Value` for the elements of `new Reading[2]`?$$,
         $$Array creation ignores a parameterless struct constructor and fills the array with default values, so each `Value` is 0. The `default` expression behaves the same way; the constructor runs only when you call it with `new Reading()`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/struct',
         ARRAY['structs', 'constructors', 'default-values']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`NaN`, because the parameterless constructor runs once for every element when the array is created$$, false),
  (1, $$`NaN` for the first element only, and `0` for the rest$$, false),
  (2, $$`0`, because array creation uses default values and skips the constructor$$, true),
  (3, $$The array creation throws, because no element is initialized$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutable-hash-key-lost', 'hard',
         $$A class overrides `Equals` and `GetHashCode` using its mutable `Name` property. An instance is added to a `HashSet<T>` and then its `Name` is changed. What is the likely effect on `set.Contains(item)`?$$,
         $$The item was stored under the hash code of its old `Name`, so after the change the lookup probes a different place and may return false, making the object seem lost. Base hash codes on immutable fields, or do not mutate objects while they are in the set.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.object.gethashcode',
         ARRAY['hash-codes', 'collections', 'mutability']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may return false, because the item sits where its old hash code placed it$$, true),
  (1, $$It always returns true, because the set compares by reference$$, false),
  (2, $$It throws `InvalidOperationException`, because the set was modified$$, false),
  (3, $$It returns true, because the set automatically rehashes an item whenever one of its fields changes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dispose-finalizer-path-managed', 'hard',
         $$In the `Dispose(bool disposing)` pattern, why must the `disposing == false` path, which runs from a finalizer, avoid using other managed objects?$$,
         $$The order in which the garbage collector finalizes managed objects is nondeterministic, so objects the finalizer refers to may already have been finalized or disposed. Only unmanaged cleanup should run on that path.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/garbage-collection/implementing-dispose',
         ARRAY['idisposable', 'finalizers', 'dispose-pattern']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Finalizers run before the garbage collector has marked any object, so references are not yet valid$$, false),
  (1, $$Managed objects may only be used on the thread that created them$$, false),
  (2, $$Finalization order is nondeterministic, so those objects may already be finalized or disposed$$, true),
  (3, $$C# forbids reading fields inside a finalizer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'record-computed-property-stale', 'hard',
         $$Given `record Point(int X, int Y) { public double Distance { get; } = Math.Sqrt(X * X + Y * Y); }`, what is `Distance` for `new Point(3, 4) with { Y = 8 }`?$$,
         $$A `with` expression copies the existing instance first and then applies the changes, so the cached `Distance` of 5 is carried over and is now stale. Computing it on access, as in `Distance => Math.Sqrt(X * X + Y * Y)`, gives the correct value.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/record',
         ARRAY['records', 'with-expression', 'pitfalls']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 8.54, because the initializer runs again for the copy with the new `Y`$$, false),
  (1, $$`5`, because the cached value was copied from the original instance$$, true),
  (2, $$`0`, because property initializers do not run for a copy$$, false),
  (3, $$It does not compile, because `with` cannot be used on a record with a computed property$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'whenany-await-completed-task', 'hard',
         $$What is the value of `await Task.WhenAny(t1, t2)`, and what must you still do to get that task's result or exception?$$,
         $$`WhenAny` returns a task that wraps the first task to finish, so the awaited value is that completed task, not its result. You must await the completed task itself to read its result or have a failure thrown.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/',
         ARRAY['async', 'task', 'whenany']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the result of the first task to finish, and nothing more is needed$$, false),
  (1, $$It is the first task to finish, and you await that task to get its result or exception$$, true),
  (2, $$It is the first task to finish, and awaiting `WhenAny` has already thrown any exception it had$$, false),
  (3, $$It is an array of both tasks' results in completion order, and nothing more is needed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ref-struct-no-class-field', 'hard',
         $$Why does the compiler reject a class that declares a field of type `Span<byte>`?$$,
         $$`Span<T>` is a `ref struct`, so its instances must stay on the stack and cannot escape to the managed heap. A class instance lives on the heap, so a `ref struct` cannot be one of its fields.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/builtin-types/ref-struct',
         ARRAY['span', 'ref-struct', 'memory']
  FROM topics WHERE slug = 'dotnet-csharp'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Span<T>` is a reference type, so the field would have to be created with `new` before it could be used$$, false),
  (1, $$`Span<T>` is not thread-safe, so shared fields are forbidden$$, false),
  (2, $$`Span<T>` is read-only, so it cannot be stored in a mutable field$$, false),
  (3, $$`Span<T>` is a `ref struct` that must stay on the stack, while class instances live on the heap$$, true)
) AS v(position, text, is_correct);
