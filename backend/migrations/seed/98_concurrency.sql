INSERT INTO topics (slug, title, path, description) VALUES ('concurrency', $$Concurrency: threads, locks and memory models$$, ARRAY['Computer science', 'Computer architecture and concurrency'], $$How threads work together safely, in any language: races and critical sections, locks and semaphores, condition variables, deadlock, livelock and starvation, atomic operations and lock-free code, memory ordering and visibility, message passing, thread pools, futures and transactional memory.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'concurrency-without-parallelism', 'easy',
         $$A computer has one processor core, which runs one stream of instructions at a time. Two threads have both started, and neither has finished. How can they run?$$,
         $$Concurrent threads overlap in time, and a single core can manage that by switching between them. Parallel threads run at the same instant, which takes more than one core.$$,
         'https://diveintosystems.org/book/C14-SharedMemory/multicore.html#_the_impact_of_multicore_systems_on_process_execution',
         ARRAY['concurrency', 'parallelism']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In parallel, but not concurrently$$, false),
  (1, $$Concurrently, but not in parallel$$, true),
  (2, $$Both concurrently and in parallel$$, false),
  (3, $$Neither concurrently nor in parallel$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutual-exclusion', 'easy',
         $$Threads use a lock to protect a critical section, the code that updates shared data. What does the lock guarantee?$$,
         $$This is mutual exclusion. A thread may still be paused inside the critical section, but the others must wait outside until it leaves.$$,
         'https://www.cs.cornell.edu/courses/cs3410/2024fa/notes/sync.html#mutex',
         ARRAY['locks', 'critical-section']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The thread in the critical section cannot be paused$$, false),
  (1, $$Threads enter in the order in which they arrived$$, false),
  (2, $$Each thread enters the critical section exactly once$$, false),
  (3, $$Only one thread at a time is in the critical section$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'semaphore-as-a-limit', 'easy',
         $$A semaphore starts at 5. Each thread waits on it before a section of code and signals it afterwards. Waiting lowers the number by one, or blocks while it is zero, and signalling raises it by one. What does this achieve?$$,
         $$The number says how many more threads may enter. A semaphore that starts at 1 therefore works like a lock.$$,
         'https://greenteapress.com/semaphores/LittleBookOfSemaphores.pdf#page=33',
         ARRAY['semaphores']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Threads enter the section in groups of five$$, false),
  (1, $$The section is closed after it has run five times$$, false),
  (2, $$At most five threads are in the section at once$$, true),
  (3, $$Each thread can enter the section five times at most$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'immutable-needs-no-lock', 'easy',
         $$An object is completely built before other threads can reach it, and nothing in it ever changes afterwards. Why can many threads use it without a lock?$$,
         $$Threads get in each other's way only when at least one of them changes data that others use. Readers alone cannot disturb each other.$$,
         'https://web.mit.edu/6.005/www/fa15/classes/20-thread-safety/#strategy_2_immutability',
         ARRAY['immutability', 'thread-safety']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A race needs shared data that changes, and this never does$$, true),
  (1, $$Each thread is given a private copy of the object to work with$$, false),
  (2, $$The processor puts a lock on such objects without being asked$$, false),
  (3, $$Reading an object takes one step, which cannot be interrupted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'thread-confinement', 'easy',
         $$Each thread builds up a subtotal in a local variable that no other thread can reach. What protection do the updates of a subtotal need?$$,
         $$This is thread confinement: data used by only one thread cannot be part of a race. Only the final step, where the subtotals are combined, needs care.$$,
         'https://web.mit.edu/6.005/www/fa15/classes/20-thread-safety/#strategy_1_confinement',
         ARRAY['thread-confinement', 'thread-safety']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One lock, shared by all of the threads$$, false),
  (1, $$A separate lock for each of the threads$$, false),
  (2, $$None, because the variable is not shared$$, true),
  (3, $$An atomic add in place of an ordinary one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'actor-private-state', 'easy',
         $$In the actor model, each actor has a private state. How can one actor cause a change in another actor's state?$$,
         $$An actor alone reads and writes its own state, and it decides how to respond to each message. As no state is shared, it needs no lock.$$,
         'https://en.wikipedia.org/wiki/Actor_model',
         ARRAY['actors', 'message-passing']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$By taking a lock on the state before writing to it$$, false),
  (1, $$By sending a message that the other actor acts on$$, true),
  (2, $$By calling a function that writes to it directly$$, false),
  (3, $$By writing to it with a single atomic instruction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'future-stands-for-a-result', 'easy',
         $$A function starts a long calculation on another thread and at once returns a future. What is the future?$$,
         $$The caller can carry on and ask the future for the result later. If the result is not ready by then, the caller can wait for it.$$,
         'https://en.wikipedia.org/wiki/Futures_and_promises',
         ARRAY['futures']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An object that stands for a result that may not exist yet$$, true),
  (1, $$An object that holds the part of the result found so far$$, false),
  (2, $$An estimate of the time at which the result will be ready$$, false),
  (3, $$A copy of the thread that is working out the result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'barrier', 'easy',
         $$Several threads work on a problem in phases. What does a barrier at the end of a phase do?$$,
         $$The barrier brings the threads together before any of them starts the next phase, which may use the results of all the others.$$,
         'https://diveintosystems.org/book/C14-SharedMemory/other_syncs.html#_barriers',
         ARRAY['barriers']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It lets the threads go past it only one at a time$$, false),
  (1, $$It stops the slowest threads so that the rest can go on$$, false),
  (2, $$It keeps each thread out of the others' memory$$, false),
  (3, $$It holds each thread until all of them have reached it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'livelock-after-back-off', 'medium',
         $$Two threads each need locks A and B, but take them in opposite orders. If a thread finds its second lock taken, it releases its first lock and at once tries again. This prevents deadlock. What can still go wrong?$$,
         $$This is livelock: the threads keep running but get nowhere. Waiting for a random time before each new attempt makes it unlikely that they stay in step.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-bugs.pdf#page=9',
         ARRAY['livelock', 'deadlock']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both may keep trying in step and never get both locks$$, true),
  (1, $$Each may hold one lock and wait for ever for the other$$, false),
  (2, $$Both may get past the locks and change the data at once$$, false),
  (3, $$One may release a lock that belongs to the other thread$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reader-preference-starves-writers', 'medium',
         $$A readers-writer lock lets readers share the lock, but a writer needs it alone. New readers may join while others are reading, even if a writer is waiting. What is the risk when reads are very frequent?$$,
         $$There may always be at least one reader inside, so the writer never gets its turn. A lock can prevent this by making new readers wait once a writer is waiting.$$,
         'https://greenteapress.com/semaphores/LittleBookOfSemaphores.pdf#page=83',
         ARRAY['readers-writers', 'starvation']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The readers may see data that the waiting writer has half changed$$, false),
  (1, $$Two writers may be let in together once the last reader has left$$, false),
  (2, $$The writer may wait for ever, as the lock is never free of readers$$, true),
  (3, $$The readers may wait for ever, as the writer is ahead of them in the queue$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-lock-per-bucket', 'medium',
         $$A hash table that never resizes is protected by one lock. The lock is replaced by one lock for each bucket. What is the main gain?$$,
         $$This is finer lock granularity: each lock protects less data, so threads compete for it less often. Two threads that need the same bucket still have to take turns.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-locks-usage.pdf#page=12',
         ARRAY['lock-granularity', 'scalability']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Threads that use the same bucket no longer have to wait for each other$$, false),
  (1, $$Threads that only read no longer need to take any lock at all$$, false),
  (2, $$Threads that work alone now take fewer locks for each operation$$, false),
  (3, $$Threads that use different buckets no longer wait for each other$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spin-for-short-waits', 'medium',
         $$On a machine with several cores, a thread finds a lock taken. It can check the lock again and again in a loop, or ask the operating system to put it to sleep until the lock is free. When is the loop the better choice?$$,
         $$Putting a thread to sleep and waking it again takes time. A loop avoids that cost, but it wastes the core for as long as the wait lasts.$$,
         'https://donporter.github.io/courses/cse506/s16/slides/sync.pdf#page=22',
         ARRAY['spin-locks', 'blocking']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the thread that holds the lock is waiting for data from a disk$$, false),
  (1, $$When the lock will be free sooner than a sleep and wake-up would take$$, true),
  (2, $$When there are many more threads ready to run than there are cores$$, false),
  (3, $$When the lock is usually held for a very long time before it is released$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compare-and-swap', 'medium',
         $$A thread calls compare-and-swap with an address, an expected value and a new value. What happens, as one atomic step?$$,
         $$If another thread has changed the value in the meantime, nothing is stored and the caller is told so. It can then read the value again and retry.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-locks.pdf#page=10',
         ARRAY['compare-and-swap', 'atomics']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new value is stored only if the expected value is at the address$$, true),
  (1, $$The new value is stored, and the thread is told if others also wrote$$, false),
  (2, $$The new value is stored as soon as the expected value turns up there$$, false),
  (3, $$The new value is stored only if it differs from the expected value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reader-must-synchronise-too', 'medium',
         $$One thread changes several ordinary variables while it holds a lock. Another thread reads them without taking the lock, because it never writes. Why is this a mistake?$$,
         $$A lock works only between threads that all take it. A reader that does not may look while the writer is halfway through, so reads need the lock as well as writes.$$,
         'https://web.mit.edu/6.005/www/fa15/classes/23-locks/#monitor_pattern',
         ARRAY['happens-before', 'visibility']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The reader may cause the writer to lose its lock halfway$$, false),
  (1, $$The reader is blocked for as long as the writer has the lock$$, false),
  (2, $$The reader may write its old copies back over the new values$$, false),
  (3, $$The reader may see some of the changes but not the others$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pool-waits-on-itself', 'medium',
         $$A thread pool has a fixed number of threads and one queue of tasks. Every thread is running a task that has added a second task to the queue and is blocked, doing nothing else, until that second task is done. What happens next?$$,
         $$The pool is in deadlock: the running tasks wait for the queued ones, and the queued ones wait for a thread. Tasks in a fixed pool should not block on other tasks in the same pool.$$,
         'https://docs.python.org/3/library/concurrent.futures.html#threadpoolexecutor',
         ARRAY['thread-pools', 'deadlock']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The blocked threads run the second tasks while they wait$$, false),
  (1, $$Nothing, as no thread is free to run the second tasks$$, true),
  (2, $$The second tasks move ahead of the first and finish early$$, false),
  (3, $$The first tasks are put back in the queue and run again later$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'work-stealing', 'medium',
         $$Each worker thread has its own queue and puts the tasks that it creates there. A worker takes a task from another queue only when its own is empty. What is the advantage over giving each new task to some worker as soon as it is created?$$,
         $$This is work stealing. While all the workers are busy, they need not coordinate at all. The effort of moving tasks falls on workers that have nothing else to do.$$,
         'https://klasses.cs.uchicago.edu/archive/2011/winter/32102-1/reading/steal.pdf#page=2',
         ARRAY['work-stealing', 'scheduling']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tasks always finish in the order in which they were created$$, false),
  (1, $$Tasks can use shared data without any locks$$, false),
  (2, $$Tasks move between workers only when a worker has run out$$, true),
  (3, $$Tasks are always spread evenly over all of the workers' queues$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'print-hides-a-race', 'medium',
         $$A test of a program with several threads fails now and then. A programmer adds print statements to find the cause, and the test then passes every time. What is the most likely explanation?$$,
         $$Whether a race does harm depends on exact timing, and printing is slow enough to change it. For the same reason, a test that passes says little about whether a race exists.$$,
         'https://web.mit.edu/6.031/www/sp22/classes/21-concurrency/#concurrency_is_hard_to_test_and_debug',
         ARRAY['testing', 'race-conditions']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Printing changed the timing and hid a race that is still there$$, true),
  (1, $$Printing made each change to the shared data happen in a single step$$, false),
  (2, $$Printing led the compiler to find the race and remove it$$, false),
  (3, $$Printing gave each thread its own copy of the shared data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'race-without-shared-memory', 'hard',
         $$Two cash machines share no memory. They send messages to an account, which handles them one at a time. Each machine asks for the balance and, if it is at least 1, sends `withdraw 1`. The account holds 1 and makes no checks of its own. Can it be overdrawn?$$,
         $$Message passing removes races on memory, but messages can still interleave in a harmful order. One message that means `withdraw 1 if there is enough` would put the check and the change together.$$,
         'https://web.mit.edu/6.031/www/sp22/classes/21-concurrency/#message_passing_example',
         ARRAY['message-passing', 'race-conditions']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, but only if one of the messages is lost or delivered twice$$, false),
  (1, $$No, because the account handles only one message at a time$$, false),
  (2, $$No, because a race needs memory that both machines can reach$$, false),
  (3, $$Yes, if both machines get the balance before either withdraws$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wait-releases-lock-atomically', 'hard',
         $$A thread finds that the condition it needs is false, so it calls `wait` on a condition variable. This releases the lock and puts the thread to sleep as one atomic step. What could go wrong if it released the lock first and went to sleep a moment later?$$,
         $$A signal wakes only threads that are already asleep, and it is not remembered. If it comes in the gap, the thread goes to sleep after the event it was waiting for.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-cv.pdf#page=5',
         ARRAY['condition-variables', 'lost-wake-up']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A signal could come in between, and the thread might then sleep for ever$$, true),
  (1, $$The thread could go to sleep while it still held the lock, and block the rest$$, false),
  (2, $$The thread could be woken before it had released the lock, and then deadlock$$, false),
  (3, $$A second thread could start to wait on the same condition variable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-condition-variable-wrong-wake', 'hard',
         $$Producers and consumers share a buffer that holds one item. They all wait on the same condition variable, and a signal wakes just one waiting thread. A consumer empties the buffer and signals. What can go wrong, even though each thread checks the buffer again when it wakes?$$,
         $$The buffer is empty, so the woken consumer goes back to sleep, and nobody wakes the producer. The usual cure is two condition variables, so that a consumer always signals producers.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-cv.pdf#page=11',
         ARRAY['condition-variables', 'producer-consumer']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The signal wakes a producer, which then adds an item to a full buffer$$, false),
  (1, $$The signal wakes no thread, as the consumer still holds the lock$$, false),
  (2, $$The signal wakes another consumer, and in the end every thread is asleep$$, true),
  (3, $$The signal wakes a consumer, which then takes an item that is no longer there$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aba-problem', 'hard',
         $$A thread reads the value A from a shared location. Later it uses compare-and-swap to replace A with a new value, and this succeeds. Which of these does not follow?$$,
         $$Another thread may have changed A to B and back again in between, which is called the ABA problem. It matters when A is an address that has been freed and reused, and is often solved with a version number.$$,
         'https://en.wikipedia.org/wiki/ABA_problem',
         ARRAY['aba-problem', 'compare-and-swap']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The location held A at the moment of the compare-and-swap$$, false),
  (1, $$The location has held A the whole time since it was read$$, true),
  (2, $$This thread has stored its new value at the location$$, false),
  (3, $$No other thread wrote between the comparison and the store$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lock-free-not-wait-free', 'hard',
         $$An algorithm is lock-free but not wait-free. What can happen to a single thread that uses it?$$,
         $$Lock-free means that at least one thread always makes progress, even if others are paused. Wait-free is stronger: every thread finishes its operation in a limited number of steps.$$,
         'https://en.wikipedia.org/wiki/Non-blocking_algorithm#Lock-freedom',
         ARRAY['lock-free', 'wait-free']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may be stuck because a paused thread has not finished its work$$, false),
  (1, $$It may be in deadlock with another thread that uses the algorithm$$, false),
  (2, $$It may find that no thread at all can complete its operation$$, false),
  (3, $$It may have to retry again and again while other threads succeed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'double-checked-locking', 'hard',
         $$A shared object is created on first use. Each thread tests an ordinary pointer without a lock. Only if it is empty does the thread take the lock, test again and create the object. Other threads may see ordinary writes out of order. What may a thread get if its first test finds the pointer set?$$,
         $$The thread never takes the lock, so it may see the new pointer before it sees the object's fields. The cure is to mark the pointer so that the language keeps the order, for example with `volatile` in Java.$$,
         'https://www.cs.umd.edu/~pugh/java/memoryModel/jsr-133-faq.html#dcl',
         ARRAY['double-checked-locking', 'publication']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A second object, as two threads may both have created one$$, false),
  (1, $$An object that still looks only partly built to this thread$$, true),
  (2, $$An object that is locked until its creator has finished$$, false),
  (3, $$An object that belongs only to the thread that created it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sequential-consistency-lost-update', 'hard',
         $$Under sequential consistency, all reads and writes seem to happen one after another in a single order, which keeps the order within each thread. Two threads each run `x = x + 1` once. Can one of the additions be lost?$$,
         $$Sequential consistency makes single reads and writes orderly, but it does not turn a read followed by a write into one step. That takes a lock or an atomic operation.$$,
         'https://docs.oracle.com/javase/specs/jls/se21/html/jls-17.html#jls-17.4.3',
         ARRAY['sequential-consistency', 'atomicity']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because both threads may read `x` before either writes it$$, true),
  (1, $$Yes, but only if a write takes time to reach the other thread$$, false),
  (2, $$No, because each thread sees every write as soon as it happens$$, false),
  (3, $$No, because one of the additions must come first in the order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-output-in-a-transaction', 'hard',
         $$With software transactional memory, a block of code runs as a transaction. If it conflicts with another, its changes are undone and it runs again. Why should such a block not send an email directly?$$,
         $$Undoing works for memory, whose changes can be held back until the transaction succeeds. Input and output reach the outside world and cannot be taken back.$$,
         'https://arxiv.org/pdf/1701.00854v6#page=396',
         ARRAY['transactional-memory']
  FROM topics WHERE slug = 'concurrency'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The email would take so long that the transaction would deadlock$$, false),
  (1, $$The email would be seen by other transactions as a change to memory$$, false),
  (2, $$The email cannot be taken back, and a rerun would send it again$$, true),
  (3, $$The email would hold a lock that the rerun needs in order to start$$, false)
) AS v(position, text, is_correct);
