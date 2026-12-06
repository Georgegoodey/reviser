INSERT INTO topics (slug, title, description)
VALUES ('python-async-concurrency', $$Python: async, threads and background jobs$$, $$Asyncio blocking and offloading, locks, queues, tasks and cancellation, contextvars, FastAPI threading, retries with jitter, and APScheduler background jobs.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'to-thread-purpose', 'easy',
         $$What does `asyncio.to_thread(func, *args)` do?$$,
         $$It runs the blocking `func` in a separate thread and hands back a coroutine, so awaiting it does not freeze the event loop. It does not start a process or speed the function up.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.to_thread',
         ARRAY['asyncio', 'threads']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Runs `func` in a new child process and returns its result$$, false),
  (1, $$Runs `func` on the event loop thread but yields control between bytecode instructions$$, false),
  (2, $$Runs `func` in a separate thread and returns a coroutine you await for the result$$, true),
  (3, $$Rewrites `func` into an `async def` function so the event loop can run it faster$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'to-thread-gil-limit', 'hard',
         $$Why is `asyncio.to_thread` typically only useful for I/O-bound functions, not for pure-Python CPU-bound work?$$,
         $$Because of the GIL, threads cannot execute Python bytecode in parallel, so offloading CPU-bound Python code to a thread does not make it truly non-blocking. Threads help when the function spends its time waiting on I/O or in extension code that releases the GIL.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.to_thread',
         ARRAY['asyncio', 'threads', 'gil']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Because of the GIL, threads cannot run Python bytecode in parallel, so it can typically only make I/O-bound functions non-blocking$$, true),
  (1, $$Because `to_thread` refuses to run any function that does not perform network or file access$$, false),
  (2, $$Because worker threads cannot send a return value back to the event loop unless the function waits on I/O$$, false),
  (3, $$Because each call starts a fresh interpreter, so CPU-bound work is repeated for every call$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'await-sleep-not-time-sleep', 'easy',
         $$Inside an `async def` function on a running event loop, how do you pause for two seconds while letting other tasks keep running?$$,
         $$`await asyncio.sleep(2)` suspends only the current task, so other tasks run meanwhile. `time.sleep(2)` suspends the whole thread and freezes the event loop, and `asyncio.run()` cannot be called from inside a running loop.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.sleep',
         ARRAY['asyncio', 'blocking']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`time.sleep(2)`$$, false),
  (1, $$`asyncio.run(asyncio.sleep(2))`$$, false),
  (2, $$`asyncio.sleep(2)` called without `await`$$, false),
  (3, $$`await asyncio.sleep(2)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'max-instances-default', 'easy',
         $$In APScheduler 3.x, what happens by default when a job is due again while its previous run is still executing?$$,
         $$By default only one instance of a job may run at a time, so the new run is treated as a misfire and skipped. Raise `max_instances` for a job to allow overlapping runs.$$,
         'https://apscheduler.readthedocs.io/en/3.x/userguide.html#limiting-the-number-of-concurrently-executing-instances-of-a-job',
         ARRAY['apscheduler', 'scheduling']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A second copy starts and runs alongside the first one$$, false),
  (1, $$The new run is skipped as a misfire, because only one instance of a job may run at once$$, true),
  (2, $$The scheduler cancels the running instance and starts a fresh one$$, false),
  (3, $$The new run is queued and starts as soon as the first one finishes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lock-locked-skip-overlap', 'medium',
         $$A background job must not overlap with itself: if a run is requested while the previous one is still going, it should be skipped, not queued. With a per-job `asyncio.Lock`, which approach does that?$$,
         $$`Lock.locked()` reports whether the lock is held, so the code can return early instead of waiting. `async with lock` (that is, `acquire()`) does not raise but waits its turn, and `release()` on a lock you do not hold is an error.$$,
         'https://docs.python.org/3/library/asyncio-sync.html#asyncio.Lock',
         ARRAY['asyncio', 'lock']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Return early if `lock.locked()` is true, otherwise run inside `async with lock`$$, true),
  (1, $$Always use `async with lock`, which raises an error at once if the lock is already held$$, false),
  (2, $$Call `lock.release()` first so the new run takes the lock over from the old run$$, false),
  (3, $$Call `lock.acquire()` and let it give up after a built-in default timeout$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'event-signal-many-tasks', 'easy',
         $$Which asyncio primitive lets one task notify several other tasks that something has happened, for example "stop working now"?$$,
         $$`asyncio.Event` holds a flag: `set()` wakes every task waiting in `wait()`, and `is_set()` can be polled. A `Lock` provides mutual exclusion and semaphores limit how many tasks enter a section at once.$$,
         'https://docs.python.org/3/library/asyncio-sync.html#asyncio.Event',
         ARRAY['asyncio', 'event']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`asyncio.Lock`$$, false),
  (1, $$`asyncio.Semaphore`$$, false),
  (2, $$`asyncio.BoundedSemaphore`$$, false),
  (3, $$`asyncio.Event`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-join-task-done', 'hard',
         $$What does `await queue.join()` wait for on an `asyncio.Queue`?$$,
         $$The queue counts unfinished items: it goes up on every `put()` and down on every `task_done()`, and `join()` returns when it reaches zero. An empty queue is not enough, because an item can be taken with `get()` and still be mid-processing.$$,
         'https://docs.python.org/3/library/asyncio-queue.html#asyncio.Queue.join',
         ARRAY['asyncio', 'queue']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Until `get()` has removed every item, so that the queue is empty$$, false),
  (1, $$Until `task_done()` has been called for every item that was put in the queue$$, true),
  (2, $$Until every producer task that called `put()` has finished$$, false),
  (3, $$Until `queue.full()` returns `True`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'queue-from-thread-threadsafe', 'hard',
         $$Code in a plain worker thread must hand an item to an `asyncio.Queue` that the event loop consumes. Which call is correct?$$,
         $$Almost all asyncio objects are not thread safe, so the worker must ask the loop to run the call: `loop.call_soon_threadsafe(queue.put_nowait, item)`. Calling the queue directly from another thread is unsafe, and `asyncio.run()` would start a different event loop.$$,
         'https://docs.python.org/3/library/asyncio-dev.html#concurrency-and-multithreading',
         ARRAY['asyncio', 'threads', 'queue']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`queue.put_nowait(item)` called directly in the worker thread$$, false),
  (1, $$`await queue.put(item)` written inside the worker thread function$$, false),
  (2, $$`loop.call_soon_threadsafe(queue.put_nowait, item)`$$, true),
  (3, $$`asyncio.run(queue.put(item))` called in the worker thread$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gather-first-error-others-run', 'hard',
         $$With `asyncio.gather(a(), b(), c())` and the default `return_exceptions=False`, `a()` raises an exception. What happens to the other two awaitables?$$,
         $$The first exception is propagated to the awaiting task, but the other awaitables are not cancelled and keep running. If you want the siblings cancelled on the first failure, use a `TaskGroup`.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.gather',
         ARRAY['asyncio', 'gather']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are not cancelled and keep running while the exception reaches the awaiting task$$, true),
  (1, $$They are cancelled immediately, as in a `TaskGroup`$$, false),
  (2, $$They are paused until the exception is handled and then resumed$$, false),
  (3, $$They finish normally and all results come back in one list together with the exception$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'create-task-keep-reference', 'medium',
         $$Why should you keep a reference to the object returned by `asyncio.create_task()` when the task is fire-and-forget?$$,
         $$The event loop only keeps weak references to tasks, so a task nobody references can be garbage collected and vanish mid-execution. Keeping it in a set also lets you cancel it on shutdown.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.create_task',
         ARRAY['asyncio', 'tasks']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Without a reference the task runs synchronously on the calling thread$$, false),
  (1, $$Without a reference the coroutine inside the task never starts running$$, false),
  (2, $$Without a reference the event loop raises an error when the task finishes$$, false),
  (3, $$The loop holds only weak references, so an unreferenced task may be garbage collected mid-run$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'task-set-done-callback', 'medium',
         $$What is the documented pattern for keeping background tasks alive without letting the collection of tasks grow forever?$$,
         $$Add each task to a set (a strong reference) and register `task.add_done_callback(tasks.discard)` so finished tasks remove themselves. Cancelling the task or never clearing a list does not solve both problems.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.create_task',
         ARRAY['asyncio', 'tasks']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Append each task to a list and clear the list at the next application start$$, false),
  (1, $$Add each task to a set and register `task.add_done_callback(tasks.discard)`$$, true),
  (2, $$Call `task.cancel()` right after creating it so that the loop retains it$$, false),
  (3, $$Wrap each task in `asyncio.shield()` and then discard the task object$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cancellederror-baseexception', 'easy',
         $$In modern Python, which class does `asyncio.CancelledError` directly subclass?$$,
         $$`CancelledError` derives directly from `BaseException`, so a plain `except Exception:` block does not catch it. That keeps ordinary error handling from accidentally swallowing a cancellation.$$,
         'https://docs.python.org/3/library/asyncio-task.html#task-cancellation',
         ARRAY['asyncio', 'cancellation']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Exception`$$, false),
  (1, $$`RuntimeError`$$, false),
  (2, $$`BaseException`$$, true),
  (3, $$`TimeoutError`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cancellederror-reraise', 'medium',
         $$A coroutine catches `asyncio.CancelledError` so it can record that it was interrupted. What should it normally do next?$$,
         $$After cleanup it should re-raise, because the cancellation must propagate. Swallowing it can make constructs built on cancellation, such as `TaskGroup` and `asyncio.timeout()`, misbehave.$$,
         'https://docs.python.org/3/library/asyncio-task.html#task-cancellation',
         ARRAY['asyncio', 'cancellation']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Finish its clean-up and re-raise the exception$$, true),
  (1, $$Return normally so that the caller sees a successful result$$, false),
  (2, $$Await `asyncio.sleep(0)` and carry on with its loop as if nothing happened$$, false),
  (3, $$Convert it into a `RuntimeError` so callers treat it as an ordinary failure$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monotonic-for-deadlines', 'medium',
         $$Why use `time.monotonic()` rather than `time.time()` to compute a deadline such as "stop after 240 seconds"?$$,
         $$A monotonic clock cannot go backwards and is not affected by system clock updates, so differences between two readings are reliable. `time.time()` can return a lower value if the system clock is set back.$$,
         'https://docs.python.org/3/library/time.html#time.monotonic',
         ARRAY['time', 'deadlines']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`time.monotonic()` returns a calendar timestamp that is safe to store in a database$$, false),
  (1, $$`time.time()` is slow and blocks the event loop while it reads the clock$$, false),
  (2, $$`time.time()` only has a resolution of whole seconds$$, false),
  (3, $$`time.monotonic()` cannot go backwards and ignores system clock changes, unlike `time.time()`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fastapi-def-threadpool', 'easy',
         $$In FastAPI, what happens when a path operation function is declared with plain `def` instead of `async def`?$$,
         $$FastAPI runs a plain `def` path operation in an external threadpool and awaits it, so a blocking call inside does not stall the event loop. `async def` functions run directly on the loop.$$,
         'https://fastapi.tiangolo.com/async/#path-operation-functions',
         ARRAY['fastapi', 'threads']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is called directly on the event loop thread and may block it$$, false),
  (1, $$It is run in an external threadpool and awaited, so it does not block the event loop$$, true),
  (2, $$It is run in a separate process for every request$$, false),
  (3, $$FastAPI rejects it, because every path operation must be a coroutine$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fastapi-blocking-in-async-def', 'medium',
         $$An `async def` FastAPI endpoint calls a synchronous database driver directly, with no `await`. What is the effect while that call runs?$$,
         $$Code in an `async def` function runs on the event loop, so a blocking call stops the loop from serving other requests until it returns. Declare the endpoint with `def` (run in a threadpool) or move the call to a thread.$$,
         'https://fastapi.tiangolo.com/async/#very-technical-details',
         ARRAY['fastapi', 'blocking']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$FastAPI detects the blocking call and moves it to a threadpool automatically$$, false),
  (1, $$Only that one request is slowed, because each request has its own event loop$$, false),
  (2, $$The event loop is blocked, so other requests wait until the call returns$$, true),
  (3, $$The call fails with a `RuntimeError`, because blocking calls are not allowed in coroutines$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'anyio-thread-limiter', 'hard',
         $$FastAPI runs plain `def` endpoints on worker threads taken from AnyIO's default limiter. How can you change the maximum number of those threads?$$,
         $$AnyIO exposes the limiter as `anyio.to_thread.current_default_thread_limiter()`, and setting its `total_tokens` changes the cap (the default is 40). This does not touch the default executor of asyncio itself, and extra worker processes do not change a single process's cap.$$,
         'https://anyio.readthedocs.io/en/stable/threads.html#adjusting-the-default-maximum-worker-thread-count',
         ARRAY['fastapi', 'threads', 'anyio']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Set `total_tokens` on the limiter returned by `anyio.to_thread.current_default_thread_limiter()`$$, true),
  (1, $$Call `loop.set_default_executor()` with a `ThreadPoolExecutor` of the size you want$$, false),
  (2, $$Start the server with more worker processes, which raises each process's thread cap$$, false),
  (3, $$Pass a `max_threads` argument when constructing the `FastAPI()` application$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contextvar-per-task-copy', 'medium',
         $$Why is `contextvars.ContextVar` a better fit than a module-level global for per-job or per-request data, such as a log correlation id, in asyncio code?$$,
         $$Thread-locals are not enough when many tasks interleave on one thread, and a global would be overwritten by whichever task ran last. Each asyncio task runs in its own copy of the context, so concurrent tasks keep separate values.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.create_task',
         ARRAY['contextvars', 'asyncio']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Context variables are stored in the database, so they survive a restart$$, false),
  (1, $$Context variables are shared automatically by all tasks, so every task sees the latest value$$, false),
  (2, $$Context variables are slower but safer because every read takes a lock$$, false),
  (3, $$Each task runs in its own copy of the context, so concurrent tasks do not overwrite each other's values$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contextvar-reset-token', 'medium',
         $$Code runs `var.set("a")`, then `token = var.set("b")`, then `var.reset(token)`. What does `var.get()` return afterwards?$$,
         $$`reset(token)` restores the variable to the value it had before the `set` call that created the token, here `"a"`. It does not unset the variable or jump back to the constructor default.$$,
         'https://docs.python.org/3/library/contextvars.html#contextvars.ContextVar.reset',
         ARRAY['contextvars']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"b"`, because `reset` only invalidates the token$$, false),
  (1, $$`"a"`, the value the variable had before the `set` that created the token$$, true),
  (2, $$The variable's constructor default, because `reset` always discards every value$$, false),
  (3, $$It raises `LookupError`, because `reset` leaves the variable unset$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'to-thread-propagates-context', 'easy',
         $$A function run with `asyncio.to_thread` reads a `ContextVar` that the calling task set earlier. What value does it see?$$,
         $$`asyncio.to_thread` propagates the current `contextvars.Context` to the worker thread, so the function sees the value set by the calling task. Threads do not start with an empty context in this case.$$,
         'https://docs.python.org/3/library/asyncio-task.html#asyncio.to_thread',
         ARRAY['contextvars', 'threads', 'asyncio']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The default value, because threads always start with an empty context$$, false),
  (1, $$Nothing: the read raises `LookupError`, because context variables only exist on the loop thread$$, false),
  (2, $$The value set by the calling task, because the current context is propagated to the thread$$, true),
  (3, $$The value from the first task ever created, because all threads share one global context$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'jitter-spreads-retries', 'medium',
         $$Why add random jitter to the delay between retries (or between paced requests to a shared service)?$$,
         $$Without randomness, clients that fail together also retry together, which produces repeated spikes of contention. Jitter spreads the calls out toward a roughly constant rate and cuts total work and load.$$,
         'https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/',
         ARRAY['retries', 'jitter', 'rate-limiting']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It spreads out clients that would otherwise retry in lockstep, reducing spikes and contention$$, true),
  (1, $$It guarantees that every request succeeds on its second attempt$$, false),
  (2, $$It makes every client retry sooner, so the service recovers faster$$, false),
  (3, $$It lets a client get around rate limits that the server applies per IP address$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'idempotent-state-driven-jobs', 'medium',
         $$A background job can be interrupted or run twice (a crash, a restart, a missed schedule). Which design makes that safe?$$,
         $$Jobs should be reentrant: making the operation idempotent means repeating it gives the same result. A job driven by stored state that only does the still-pending work is safe to rerun and simply catches up after a miss.$$,
         'https://12factor.net/disposability',
         ARRAY['jobs', 'idempotency', 'reliability']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep an in-memory counter of how many times the job has run$$, false),
  (1, $$Process the whole dataset from scratch on each run and append every result$$, false),
  (2, $$Refuse to start again if an earlier run ever failed$$, false),
  (3, $$Make the job idempotent and driven by stored state, so each run only does the work still pending$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apscheduler-coalesce', 'medium',
         $$In APScheduler 3.x, what does `coalesce=True` do for a job whose runs were missed while the scheduler was down?$$,
         $$Coalescing rolls all the queued missed executions of a job into one run instead of running it several times in succession. It is separate from `misfire_grace_time`, which decides whether a late run is still allowed.$$,
         'https://apscheduler.readthedocs.io/en/3.x/userguide.html#missed-job-executions-and-coalescing',
         ARRAY['apscheduler', 'scheduling']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It merges the job with other jobs that share the same trigger$$, false),
  (1, $$It rolls the missed executions into a single run when the scheduler resumes$$, true),
  (2, $$It runs every missed execution one after another in order$$, false),
  (3, $$It discards every missed run and waits for the next regular time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apscheduler-misfire-grace-time', 'medium',
         $$What does the `misfire_grace_time` option of an APScheduler 3.x job control?$$,
         $$It is the number of seconds after the designated run time during which the job is still allowed to run. A run that is later than that counts as misfired and is skipped.$$,
         'https://apscheduler.readthedocs.io/en/3.x/modules/schedulers/base.html#apscheduler.schedulers.base.BaseScheduler.add_job',
         ARRAY['apscheduler', 'scheduling']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How long a running job may execute before it is stopped$$, false),
  (1, $$The minimum number of seconds that must pass between two runs of the job$$, false),
  (2, $$How many seconds after its scheduled time the job may still be run$$, true),
  (3, $$How long the job stays in the job store after it has finished$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apscheduler-stable-id-replace', 'easy',
         $$An application adds its jobs to a persistent APScheduler 3.x job store on every start-up. How do you avoid a new duplicate of each job after every restart?$$,
         $$The guide says to give each job an explicit id and use `replace_existing=True`, otherwise you get a new copy of the job every restart. Leaving out the id makes APScheduler generate a fresh one each time.$$,
         'https://apscheduler.readthedocs.io/en/3.x/userguide.html#adding-jobs',
         ARRAY['apscheduler', 'scheduling']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give every job an explicit, stable `id` and pass `replace_existing=True`$$, true),
  (1, $$Call `scheduler.start()` twice so that the duplicates cancel each other out$$, false),
  (2, $$Leave out the `id` so that APScheduler can match jobs by function name$$, false),
  (3, $$Set `coalesce=True`, which merges identical jobs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apscheduler-one-scheduler-per-store', 'hard',
         $$An app runs several worker processes, and each starts its own APScheduler 3.x scheduler against the same persistent job store. What does the APScheduler documentation say about this?$$,
         $$The documentation states that job stores must never be shared between schedulers. Run the scheduler in exactly one process, or you risk duplicated and conflicting job runs.$$,
         'https://apscheduler.readthedocs.io/en/3.x/userguide.html#basic-concepts',
         ARRAY['apscheduler', 'scheduling', 'processes']
  FROM topics WHERE slug = 'python-async-concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the recommended way to scale, because the schedulers split the jobs between them$$, false),
  (1, $$It is fine as long as every scheduler uses a different executor$$, false),
  (2, $$It is fine as long as `coalesce=True`, because duplicate runs get merged across processes$$, false),
  (3, $$Job stores must never be shared between schedulers, so only one scheduler should use a given store$$, true)
) AS v(position, text, is_correct);
