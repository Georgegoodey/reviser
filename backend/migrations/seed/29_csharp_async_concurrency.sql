INSERT INTO topics (slug, title, path, description) VALUES ('csharp-async-concurrency', $$C#: async, threading and concurrency$$, ARRAY['Programming', '.NET and C#', 'C#'], $$Task and ValueTask, I/O-bound and CPU-bound work, ConfigureAwait, deadlocks, thread pool starvation, locks, semaphores, Interlocked, parallel loops, channels, async streams, exceptions, timeouts, linked cancellation tokens and concurrent dictionaries.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'io-bound-no-task-run', 'easy',
         $$An async method in a web API downloads a file with `await client.GetStringAsync(url)`. A colleague suggests `await Task.Run(() => client.GetStringAsync(url))` instead. What is the best answer?$$,
         $$Waiting for a network reply is I/O-bound work and does not need a thread while it waits. `Task.Run` is meant for CPU-bound work, and here it only adds the cost of queuing work to another thread.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/async-scenarios#recognize-cpu-bound-and-io-bound-scenarios',
         ARRAY['async', 'task-run']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `Task.Run`, because otherwise the request thread is blocked during the download$$, false),
  (1, $$Use `Task.Run`, because an `HttpClient` call only becomes asynchronous on a pool thread$$, false),
  (2, $$Keep the direct `await`, because waiting for I/O needs no extra thread$$, true),
  (3, $$Use `client.GetStringAsync(url).Result`, to avoid the cost of `await`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cpu-bound-ui-task-run', 'easy',
         $$A button handler in a desktop app runs `Calculate()`, a heavy computation that takes three seconds, and the window freezes. Which change keeps the window responsive?$$,
         $$The work is CPU-bound, so it has to run on another thread to free the UI thread. Marking a method `async` does not move its code to another thread, and blocking on the task would freeze the window again.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/async-scenarios#cpu-bound-example-run-game-calculation',
         ARRAY['async', 'task-run', 'ui']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`var r = await Task.Run(() => Calculate());`$$, true),
  (1, $$`var r = Task.Run(() => Calculate()).Result;`$$, false),
  (2, $$`await Task.FromResult(Calculate());`$$, false),
  (3, $$Mark `Calculate` as `async` and leave its code as it is$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'increment-race-lost-updates', 'easy',
         $$Two threads each run `count++` one million times on the same `int` field, with no synchronization. What can you say about the final value?$$,
         $$`count++` reads the value, adds one and writes it back. Two threads can read the same value, and then one of the increments is lost.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/threading/managed-threading-best-practices#race-conditions',
         ARRAY['race-conditions', 'threads']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is always two million, because `++` on an `int` is a single atomic step$$, false),
  (1, $$It may be more than two million, because some increments can be applied twice$$, false),
  (2, $$The program throws, because two threads may not share a field$$, false),
  (3, $$It may be less than two million, because some increments can be lost$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'await-inside-lock', 'easy',
         $$What happens with `lock (_gate) { await SaveAsync(); }`?$$,
         $$The compiler does not allow `await` in the body of a `lock` statement. A lock belongs to the thread that took it, and the code after an `await` may continue on a different thread.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/lock',
         ARRAY['lock', 'async']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It compiles and holds the lock until `SaveAsync` completes$$, false),
  (1, $$It does not compile$$, true),
  (2, $$It compiles, but the lock is released while `SaveAsync` runs$$, false),
  (3, $$It compiles, but always deadlocks when `SaveAsync` completes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'semaphoreslim-async-mutual-exclusion', 'easy',
         $$Only one caller at a time may run a section of code that contains an `await`. Which approach is right?$$,
         $$`SemaphoreSlim` can be awaited and does not belong to a thread, so it works across an `await`. Releasing it in `finally` makes sure that an exception does not leave everyone else waiting forever.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/async-coordination-primitives-advanced#async-lock-mutual-exclusion-across-awaits',
         ARRAY['semaphoreslim', 'async']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Monitor.Enter(gate);` before the `await`, with `Monitor.Exit(gate);` in a `finally` block after it$$, false),
  (1, $$`await sem.WaitAsync();` on a `SemaphoreSlim(1, 1)`, with `sem.Release();` in a `finally` block$$, true),
  (2, $$A `volatile bool busy` field that callers check first and set to `true` before they go in$$, false),
  (3, $$`await sem.WaitAsync();` on a `SemaphoreSlim(0, 1)`, with `sem.Release();` in a `finally` block$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interlocked-increment-counter', 'easy',
         $$Many threads count processed items in a shared `int` field. Which statement adds one safely?$$,
         $$`Interlocked.Increment` reads, adds and writes as one atomic step. `volatile` affects how reads and writes are ordered and seen, but `n++` on a volatile field is still separate steps.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.threading.interlocked',
         ARRAY['interlocked', 'race-conditions']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n++;` with `n` declared as `volatile`$$, false),
  (1, $$`n = Interlocked.Add(ref n, 0) + 1;`$$, false),
  (2, $$`await Task.Run(() => n++);`$$, false),
  (3, $$`Interlocked.Increment(ref n);`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'await-foreach-async-stream', 'easy',
         $$`IAsyncEnumerable<Row> ReadRowsAsync()` fetches rows page by page. How should a caller process each row as it arrives?$$,
         $$`await foreach` waits asynchronously for each next element of an async stream, so the thread is free while a page is being fetched. A plain `foreach` does not accept an `IAsyncEnumerable<T>`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/iteration-statements#await-foreach',
         ARRAY['async-streams']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`await foreach (var row in ReadRowsAsync()) { ... }`$$, true),
  (1, $$`foreach (var row in ReadRowsAsync()) { ... }`$$, false),
  (2, $$`foreach (var row in await ReadRowsAsync()) { ... }`$$, false),
  (3, $$`foreach (await var row in ReadRowsAsync()) { ... }`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'task-delay-vs-thread-sleep', 'easy',
         $$An async method must pause for two seconds between retries without tying up a thread. Which line should it use?$$,
         $$`Task.Delay` returns a task that completes after the time has passed, and awaiting it frees the thread. `Thread.Sleep` blocks the thread, and so does waiting for the delay with `Wait()`.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/async-scenarios',
         ARRAY['async', 'delay']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Thread.Sleep(2000);`$$, false),
  (1, $$`Task.Delay(2000).Wait();`$$, false),
  (2, $$`await Task.Delay(2000);`$$, true),
  (3, $$`await Task.Run(() => Thread.Sleep(2000));`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'configureawait-false-library', 'medium',
         $$What does `await task.ConfigureAwait(false)` do in a library method that is called from a desktop app's UI thread?$$,
         $$By default `await` goes back to the captured context, such as the UI thread. `ConfigureAwait(false)` says that this is not needed, which suits general library code but not code that touches UI controls after the `await`.$$,
         'https://learn.microsoft.com/en-us/dotnet/fundamentals/code-analysis/quality-rules/ca2007',
         ARRAY['configureawait', 'synchronization-context']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The awaited task runs on a pool thread instead of the UI thread$$, false),
  (1, $$Exceptions from the awaited task are no longer thrown to the caller$$, false),
  (2, $$The method returns at once without waiting for the task$$, false),
  (3, $$The code after the `await` need not return to the UI thread$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sync-context-deadlock', 'medium',
         $$A WPF button handler runs `var data = GetDataAsync().Result;`. `GetDataAsync` awaits an HTTP call without `ConfigureAwait(false)`. The app hangs forever. Why?$$,
         $$After the HTTP call, the rest of `GetDataAsync` has to run on the captured UI context. The UI thread is blocked on `.Result` and waits for that same code to finish, so neither can go on. Use `await` in the handler instead.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/common-async-bugs#deadlocks-from-blocking-on-async-code',
         ARRAY['deadlock', 'synchronization-context']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`.Result` cancels the HTTP call, so the task that the handler waits for never gets a result$$, false),
  (1, $$`GetDataAsync` needs the UI thread to continue, but that thread is blocked by `.Result`$$, true),
  (2, $$The HTTP call needs a pool thread, and WPF apps have no thread pool until `Task.Run` is used$$, false),
  (3, $$`.Result` starts `GetDataAsync` a second time, and the two calls wait for each other's connection$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-foreachasync-throttle', 'medium',
         $$You must call an async API for 1,000 URLs, with at most 10 calls in progress at any time. Which option does this directly?$$,
         $$`Parallel.ForEachAsync` awaits an async body for each item and never runs more than `MaxDegreeOfParallelism` of them at once. `Task.WhenAll` only waits for tasks, and by then all 1,000 calls have been started.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.threading.tasks.paralleloptions.maxdegreeofparallelism',
         ARRAY['parallel', 'async']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`await Task.WhenAll(urls.Select(CallAsync))`, which runs ten tasks at a time$$, false),
  (1, $$`await Task.WhenAny(urls.Select(CallAsync))`, repeated in a loop ten times$$, false),
  (2, $$`Parallel.ForEachAsync` with `MaxDegreeOfParallelism = 10`$$, true),
  (3, $$`Parallel.ForEach` with an `async` lambda and `MaxDegreeOfParallelism = 10`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bounded-channel-full', 'medium',
         $$A producer calls `await channel.Writer.WriteAsync(item)` on a channel made with `Channel.CreateBounded<Item>(100)`. The consumer is slower than the producer. What happens when the channel holds 100 items?$$,
         $$The default full mode of a bounded channel is `Wait`, so `WriteAsync` completes only when there is room. This slows the producer to the speed of the consumer and keeps memory use limited.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/channels#full-mode-behavior',
         ARRAY['channels', 'back-pressure']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The producer waits asynchronously until the consumer makes room$$, true),
  (1, $$`WriteAsync` throws, and the producer has to retry later$$, false),
  (2, $$The oldest item is dropped to make room for the one being written$$, false),
  (3, $$The channel grows beyond 100, because the capacity is only a starting size$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'whenall-multiple-exceptions', 'medium',
         $$Two of the tasks passed to `Task.WhenAll` fail with different exceptions. The code uses `await Task.WhenAll(tasks)` in a `try` block. What does the `catch (Exception ex)` block get?$$,
         $$`await` rethrows only one of the exceptions. The task returned by `WhenAll` holds all of them in its `Exception` property, so keep that task in a variable if you need to log every failure.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/consuming-the-task-based-asynchronous-pattern#taskwhenall',
         ARRAY['exceptions', 'whenall']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One of the two exceptions, while the `WhenAll` task holds both$$, true),
  (1, $$An `AggregateException` that contains both of the exceptions$$, false),
  (2, $$One of the two exceptions, and the other one is lost for good$$, false),
  (3, $$The first exception, as soon as it occurs and before the other tasks end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linked-cancellation-token', 'medium',
         $$A method receives a `CancellationToken` from its caller and also wants its own five-second timeout. The HTTP call it makes takes only one token. What should it pass?$$,
         $$A linked token source is cancelled when any of its tokens is cancelled, and it can have its own timeout as well. Passing only one of the two would ignore either the caller or the timeout.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/coalesce-cancellation-tokens-from-timeouts#use-a-linked-token-source-for-caller-token-plus-timeout',
         ARRAY['cancellation', 'timeouts']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The token of a `new CancellationTokenSource(TimeSpan.FromSeconds(5))`, as it replaces the caller's token$$, false),
  (1, $$The caller's token, after calling `CancelAfter` for 5 seconds directly on that `CancellationToken`$$, false),
  (2, $$The token of a source from `CreateLinkedTokenSource(callerToken)`, after `CancelAfter` for 5 seconds$$, true),
  (3, $$`CancellationToken.None`, with a check of the caller's token after the call has returned to the method$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lock-order-deadlock', 'medium',
         $$`Transfer(from, to)` runs `lock (from) { lock (to) { ... } }`. Now and then the app hangs when one thread moves money from A to B while another moves money from B to A. What is the standard fix?$$,
         $$Each thread holds one lock and waits for the one that the other thread holds. If every thread takes the locks in the same order, for example by account id, this circle of waiting cannot form.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.threading.lock',
         ARRAY['deadlock', 'lock']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Make both balance fields `volatile`, so that each thread sees the latest value$$, false),
  (1, $$Always take the two locks in the same order, such as by account id$$, true),
  (2, $$Take the outer lock twice, so that the inner one is free$$, false),
  (3, $$Mark `Transfer` as `async`, so that a waiting thread returns to the pool$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lock-on-this', 'medium',
         $$Why is `private readonly object _gate = new();` with `lock (_gate)` better than `lock (this)`?$$,
         $$Any code with a reference to the object can also lock it, which can cause contention or a deadlock that is hard to find. A private object can only be locked by the class itself. The same problem affects locks on `typeof(X)` and on strings.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/language-reference/statements/lock#guidelines',
         ARRAY['lock']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`lock (this)` only blocks threads that call the same method on the object$$, false),
  (1, $$`lock (this)` only compiles if the class is `sealed`$$, false),
  (2, $$`lock (this)` locks every instance of the class instead of only one$$, false),
  (3, $$Outside code can also lock the instance, but cannot reach `_gate`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'valuetask-awaited-twice', 'medium',
         $$`ValueTask<int> vt = cache.GetAsync(key);` is followed by `int a = await vt; int b = await vt;`. What is the problem?$$,
         $$A `ValueTask` may be backed by an object that is reused for another operation once it has been awaited, so a second `await` can give a wrong result or throw. It only works by luck when a plain value or a `Task` is behind it. Await it once, or call `AsTask()` once and await that task as often as you need.$$,
         'https://learn.microsoft.com/en-us/dotnet/fundamentals/code-analysis/quality-rules/ca2012',
         ARRAY['valuetask']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `ValueTask` must be awaited in the same statement or it does not compile$$, false),
  (1, $$The second `await` always calls `GetAsync` again, which doubles the work$$, false),
  (2, $$A `ValueTask` should be awaited only once, even if a second `await` happens to work$$, true),
  (3, $$Nothing, because a `ValueTask` keeps its result just like a `Task` does$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'getoradd-factory-runs-twice', 'hard',
         $$`cache.GetOrAdd(key, k => LoadFromDatabase(k))` is called on a `ConcurrentDictionary` by several threads at once for the same missing key. What can happen?$$,
         $$The factory runs outside the dictionary's lock, so several threads may run it at the same time. Only one result is stored, and all callers get that one. Store a `Lazy<T>` as the value if the expensive work must run only once.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/collections/thread-safe/how-to-add-and-remove-items',
         ARRAY['concurrent-collections', 'race-conditions']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The load runs exactly once, because the other threads wait until the value is stored$$, false),
  (1, $$The load may run more than once, and the last value to be loaded replaces the others$$, false),
  (2, $$The load runs once, and the other threads get the default value until it is stored$$, false),
  (3, $$The load may run more than once, but every caller gets the same stored value$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'thread-pool-starvation-symptoms', 'hard',
         $$Under load, a web API has slow responses but low CPU use, the thread pool's thread count keeps climbing and its queue is long. Handlers call `GetCustomerAsync().Result`. What is the most likely cause?$$,
         $$Each `.Result` holds a pool thread that does nothing but wait. New work is queued until the pool adds threads, which it does slowly, and that is called thread pool starvation. Using `await` all the way through frees the threads.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/diagnostics/debug-threadpool-starvation',
         ARRAY['thread-pool', 'sync-over-async']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The threads are deadlocked on the request context that ASP.NET Core gives to each request$$, false),
  (1, $$Pool threads are blocked waiting on tasks, so queued work has no thread to run on$$, true),
  (2, $$The garbage collector pauses all threads, because every `.Result` allocates a large object$$, false),
  (3, $$The thread pool has too many threads, so most of the time is spent switching between them$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-foreach-async-lambda', 'hard',
         $$`Parallel.ForEach(files, async f => await UploadAsync(f)); Console.WriteLine("done");` prints `done` before the uploads have finished. Why?$$,
         $$`Parallel.ForEach` expects an `Action<T>`, so the lambda becomes `async void` and returns to the loop at its first incomplete `await`. The loop cannot wait for the rest or see its exceptions. Use `await Parallel.ForEachAsync(...)` instead.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/async-lambda-pitfalls#parallelforeach-with-async-lambdas',
         ARRAY['parallel', 'async-void']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The lambda becomes `async void`, so the loop cannot wait for the uploads$$, true),
  (1, $$`Parallel.ForEach` returns a task, and the code forgot to `await` that task$$, false),
  (2, $$`Parallel.ForEach` starts its work on a timer after the method has returned$$, false),
  (3, $$The loop waits for only as many uploads as there are processor cores$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'enumerator-cancellation-attribute', 'hard',
         $$An async iterator is declared as `async IAsyncEnumerable<int> GetAsync([EnumeratorCancellation] CancellationToken ct = default)`. What does the attribute do?$$,
         $$A consumer may only have the stream and not be able to pass a token to the method that made it. With the attribute, the token given to `WithCancellation` arrives in `ct`. The iterator still has to use `ct`, for example by passing it to the calls it awaits.$$,
         'https://learn.microsoft.com/en-us/dotnet/csharp/asynchronous-programming/generate-consume-asynchronous-stream',
         ARRAY['async-streams', 'cancellation']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cancels `ct` automatically when the consumer leaves the `await foreach` early$$, false),
  (1, $$It passes a token given to `WithCancellation(token)` on to the `ct` parameter$$, true),
  (2, $$It makes the iterator check `ct` before each `yield return` without any more code$$, false),
  (3, $$It makes the compiler reject callers that do not pass a token to the method$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'concurrentdictionary-read-modify-write', 'hard',
         $$Several threads run `counts[word] = counts[word] + 1;` on a `ConcurrentDictionary<string, int>` in which every word already exists. The totals come out too low. What is the right fix?$$,
         $$Each read and each write is thread-safe on its own, but another thread can change the value between them. `AddOrUpdate` tries again if the value has changed since it was read, so no increment is lost.$$,
         'https://learn.microsoft.com/en-us/dotnet/api/system.collections.concurrent.concurrentdictionary-2.addorupdate',
         ARRAY['concurrent-collections', 'race-conditions']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `counts.AddOrUpdate(word, 1, (_, n) => n + 1)`$$, true),
  (1, $$Use `counts.TryAdd(word, counts[word] + 1)`$$, false),
  (2, $$Use `counts.GetOrAdd(word, w => counts[w] + 1)`$$, false),
  (3, $$Read with `counts.TryGetValue` and then write with the indexer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'waitasync-timeout-keeps-running', 'hard',
         $$`await SaveAsync().WaitAsync(TimeSpan.FromSeconds(5));` throws `TimeoutException`. `SaveAsync` takes no cancellation token. What is the state of the save?$$,
         $$`WaitAsync` limits only how long the caller waits. It has no way to stop the original task, so the save may still succeed or fail later. To stop the work itself, the operation must accept a cancellation token and react to it.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/asynchronous-programming-patterns/cancel-non-cancelable-async-operations#cancel-only-the-wait-by-using-taskwaitasync',
         ARRAY['timeouts', 'cancellation']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has been cancelled, and its task ends in the `Canceled` state$$, false),
  (1, $$It has been aborted, and any partial work has been rolled back$$, false),
  (2, $$It is paused, and it continues when `WaitAsync` is called again$$, false),
  (3, $$It goes on running, because only the wait has ended$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'channel-reader-never-ends', 'hard',
         $$A consumer runs `await foreach (var x in channel.Reader.ReadAllAsync()) { ... }`. The producer has written its last item and returned, all items have been processed, but the consumer never finishes. What is missing?$$,
         $$The reader cannot know that no more items will come until the writer says so. Calling `Complete()` on the writer lets `ReadAllAsync` end once the remaining items have been read. With several producers, call it after all of them have finished.$$,
         'https://learn.microsoft.com/en-us/dotnet/core/extensions/channels#multiple-producers-and-consumers',
         ARRAY['channels', 'async-streams']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The producer must write a final `null` item$$, false),
  (1, $$The channel must be created with `CreateBounded` instead of `CreateUnbounded`$$, false),
  (2, $$The producer must call `channel.Writer.Complete()`$$, true),
  (3, $$The consumer must call `channel.Reader.TryRead` after each item$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'timeout-vs-caller-cancellation', 'hard',
         $$A method links the caller's token `ct` with its own timeout and passes the linked token to an async call, which throws `OperationCanceledException`. How can the method tell that its timeout fired and not the caller?$$,
         $$The exception carries the linked token, not the one that caused the cancellation, so the original tokens have to be checked. If the caller's token has not been cancelled, the timeout must have been the reason.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/threading/how-to-listen-for-multiple-cancellation-requests',
         ARRAY['cancellation', 'timeouts', 'exceptions']
  FROM topics WHERE slug = 'csharp-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check that the exception's `CancellationToken` equals `ct`$$, false),
  (1, $$Check that the linked token's `IsCancellationRequested` is `true`$$, false),
  (2, $$Catch `TimeoutException`, which a linked source throws on a timeout$$, false),
  (3, $$Check that `ct.IsCancellationRequested` is `false`$$, true)
) AS v(position, text, is_correct);
