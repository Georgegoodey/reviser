INSERT INTO topics (slug, title, path, description) VALUES ('operating-systems', $$Operating systems: processes and memory$$, ARRAY['Computer science', 'Operating systems and networking'], $$How an operating system shares a computer between programs: processes and threads, system calls and kernel mode, scheduling and context switches, virtual memory, paging and page faults, stack and heap, caches and locality, locks and deadlock, and files and buffering.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'process-is-running-program', 'easy',
         $$What does an operating system mean by a process?$$,
         $$The program is the file of instructions. The process is that program in action, with its own memory, registers and open files. One program can be running as several processes at once.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-intro.pdf#page=2',
         ARRAY['processes', 'definitions']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A program that is stored on disk, ready to be started$$, false),
  (1, $$A part of the kernel that serves one program$$, false),
  (2, $$A program that is running, with its own state$$, true),
  (3, $$One of the processor cores that programs run on$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'threads-share-heap', 'easy',
         $$Two threads run in the same process. Which of these do they share?$$,
         $$Threads of one process use the same address space, so both can reach the same heap data. Each still has its own registers, program counter and stack.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-intro.pdf#page=1',
         ARRAY['threads', 'memory']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The data on the heap$$, true),
  (1, $$The program counter$$, false),
  (2, $$The processor registers$$, false),
  (3, $$The stack of local variables$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'system-call-purpose', 'easy',
         $$What does a program do when it makes a system call?$$,
         $$Work such as reading a disk needs rights that ordinary programs do not have. A system call switches the processor to kernel mode, the kernel does the work, and control then returns to the program.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-mechanisms.pdf#page=3',
         ARRAY['system-calls', 'kernel']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It starts a second program and waits for it to end$$, false),
  (1, $$It gives itself kernel rights until it has finished$$, false),
  (2, $$It sends a message to all of the other processes$$, false),
  (3, $$It asks the kernel to do something on its behalf$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'privileged-instruction-user-mode', 'easy',
         $$A program in user mode tries to run an instruction that only the kernel may use, such as one that controls a disk. What happens?$$,
         $$User mode exists to limit what programs can do. The processor refuses the instruction and raises an exception, and the kernel then usually ends the program.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-mechanisms.pdf#page=3',
         ARRAY['user-mode', 'kernel']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The instruction runs, but at a lower priority than usual$$, false),
  (1, $$The processor raises an exception and the kernel takes over$$, true),
  (2, $$The program switches to kernel mode and then carries on$$, false),
  (3, $$The instruction waits until the kernel has no other work to do$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'context-switch-registers', 'easy',
         $$The operating system switches a processor from process A to process B. What must it save so that A can carry on later?$$,
         $$The registers, including the program counter and stack pointer, say exactly where A was. The memory of A can stay where it is while B runs.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-mechanisms.pdf#page=9',
         ARRAY['context-switch', 'scheduling']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A copy on disk of all of A's memory$$, false),
  (1, $$The results that A has printed so far$$, false),
  (2, $$The values in A's processor registers$$, true),
  (3, $$The machine code of A's program file$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-address-different-data', 'easy',
         $$Two copies of a program run at once. Both print the same memory address for a variable, yet each sees its own value there. Why?$$,
         $$The addresses a program sees are virtual. The system maps the same virtual address to a different place in physical memory for each process.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/intro.pdf#page=6',
         ARRAY['virtual-memory', 'processes']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two processes take turns to use that address$$, false),
  (1, $$The second copy is waiting for the first to finish$$, false),
  (2, $$Each process keeps its variables in the registers$$, false),
  (3, $$Each process has its own private set of addresses$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'page-fault-valid-address', 'easy',
         $$A program reads one of its own valid addresses, and the access causes a page fault. What is the usual reason?$$,
         $$The kernel handles the fault by bringing the page into memory, and the program then repeats the access without noticing. A page fault is not always an error.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-beyondphys.pdf#page=4',
         ARRAY['virtual-memory', 'page-faults']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The page is not in physical memory at the moment$$, true),
  (1, $$The page has become damaged and must be repaired$$, false),
  (2, $$The page belongs to a different running process$$, false),
  (3, $$The page holds a value of the wrong data type$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stack-memory-freed-on-return', 'easy',
         $$In a C function, `int x;` declares an ordinary local variable, which is kept on the stack. When is its memory released?$$,
         $$Stack memory is handled for you: space is made when the function is called and given back when it returns. Memory from `malloc` is on the heap and stays until it is freed.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-api.pdf#page=1',
         ARRAY['stack', 'heap', 'memory']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the program calls `free`$$, false),
  (1, $$When the function returns$$, true),
  (2, $$When the whole program ends$$, false),
  (3, $$When nothing points to it any more$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'timer-interrupt-regains-control', 'medium',
         $$A computer has one processor. A program on it is stuck in an endless loop that makes no system calls. How does the kernel get to run again?$$,
         $$While the program runs, the kernel does not, so it cannot step in by itself. It sets a hardware timer beforehand, and the timer's interrupt passes control back to the kernel.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-mechanisms.pdf#page=8',
         ARRAY['interrupts', 'scheduling']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The kernel watches the program and spots the loop$$, false),
  (1, $$A hardware timer interrupts the running program$$, true),
  (2, $$The program checks a clock and then gives way$$, false),
  (3, $$The compiler puts a pause in every loop$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'thread-switch-keeps-address-space', 'medium',
         $$On one processor core, the kernel can switch between two threads of the same process, or between threads of two different processes. Why is the first switch usually cheaper?$$,
         $$Registers must be saved and restored in both cases. Only a switch to another process also changes the address space, which means using a different page table.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-intro.pdf#page=1',
         ARRAY['threads', 'context-switch']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Threads of one process have no registers to save$$, false),
  (1, $$Threads of one process use a single shared stack$$, false),
  (2, $$The kernel plays no part in the first switch$$, false),
  (3, $$The address space stays the same for both threads$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'time-slice-too-short', 'medium',
         $$A round-robin scheduler gives each ready process a short turn on the processor, over and over. What is the drawback of making the turns extremely short?$$,
         $$Short turns make the system feel quick, because nobody waits long for a turn. But each switch has a cost, and with tiny turns that cost takes up much of the time.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/cpu-sched.pdf#page=8',
         ARRAY['scheduling', 'context-switch']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Much of the time goes on switching between processes$$, true),
  (1, $$Each process waits longer before it gets its first turn$$, false),
  (2, $$Long processes can never reach the end of their work$$, false),
  (3, $$A process can no longer be interrupted during its turn$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tlb-saves-page-table-lookup', 'medium',
         $$With paging, each virtual address must be translated by means of a page table. What does the translation lookaside buffer (TLB) do?$$,
         $$The page table itself is in main memory, so looking up every address there would add slow memory accesses. The TLB is a small, fast cache in the processor that holds recent translations.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-tlbs.pdf#page=1',
         ARRAY['paging', 'tlb']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It holds pages that are waiting to be written to disk$$, false),
  (1, $$It records which pages each process is allowed to share$$, false),
  (2, $$It keeps recently used translations inside the processor$$, true),
  (3, $$It reads the next page from disk shortly before the program asks for it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evict-unmodified-page', 'medium',
         $$Memory is full, so the kernel must remove a page to make room. Why might it prefer a page that has not been changed since it was read from disk?$$,
         $$The copy on disk is still correct, so the memory can be reused at once. A changed page must first be written back, which costs a slow disk write.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-beyondphys-policy.pdf#page=13',
         ARRAY['paging', 'page-replacement']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It will certainly not be needed again$$, false),
  (1, $$It takes up less space in memory than a changed page$$, false),
  (2, $$It must be the page that was loaded first$$, false),
  (3, $$It can be dropped without writing it to disk$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'row-order-cache-lines', 'medium',
         $$A large matrix in a C program is stored row by row. Why is reading it row by row usually faster than reading it column by column?$$,
         $$Memory moves into the cache in blocks called cache lines, so reading one element brings in its neighbours too. Going down a column jumps to a new line each time and wastes the rest of it.$$,
         'https://en.wikipedia.org/wiki/Loop_interchange#The_utility_of_loop_interchange',
         ARRAY['caches', 'locality']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading by column has to visit more of the elements$$, false),
  (1, $$The neighbouring elements are often in the cache already$$, true),
  (2, $$Rows are kept in memory, but columns stay on disk$$, false),
  (3, $$Reading by column needs a separate system call for each element$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'priority-inheritance', 'medium',
         $$A low-priority thread holds a lock that a high-priority thread needs. A medium-priority thread, which does not need the lock, keeps the only processor busy. What does priority inheritance do about this?$$,
         $$The high-priority thread is really waiting for the low-priority one, which never gets a turn. Lending it the high priority lets it finish and release the lock. The problem itself is called priority inversion.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-locks.pdf#page=17',
         ARRAY['locks', 'scheduling', 'priority-inversion']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It raises the high-priority thread above all of the others$$, false),
  (1, $$It raises the low-priority thread until it releases the lock$$, true),
  (2, $$It takes the lock away and gives it to the high-priority thread$$, false),
  (3, $$It gives all three threads equal turns until the lock is free$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'write-returns-before-disk', 'medium',
         $$On Linux, a program saves data with an ordinary `write()` call, which reports success. The power fails a second later and the data is gone. Why is this possible?$$,
         $$`write()` normally copies the data into memory held by the kernel, which sends it to the disk later. A program that must be sure calls `fsync()` and checks its result.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/file-intro.pdf#page=12',
         ARRAY['files', 'buffering']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The call reports success before it looks at the data$$, false),
  (1, $$The kernel removes any file that a program has not closed properly$$, false),
  (2, $$The data was still in the kernel's memory, not yet on disk$$, true),
  (3, $$The disk cancels all writes of the last few seconds$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'delete-open-file-linux', 'medium',
         $$On Linux, a program has a file open on a local disk. Someone runs `rm` on the file's only name. What happens?$$,
         $$Deleting removes the name. The file itself, and the disk space it uses, stay until the last process that has it open closes it.$$,
         'https://man7.org/linux/man-pages/man2/unlink.2.html#DESCRIPTION',
         ARRAY['files']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The name goes, and the program's next read fails$$, false),
  (1, $$The name goes, but the program can still read the file$$, true),
  (2, $$The file is emptied, and the program reads no more data$$, false),
  (3, $$The command fails, because the file is still open$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tlb-miss-says-little', 'hard',
         $$The processor looks for an address translation in its translation cache (the TLB) and does not find it. What does this alone tell you about the page?$$,
         $$The TLB holds only some of the translations. The page table may show that the page is in memory, and then the access simply carries on. A page fault happens only if the page is not there.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-beyondphys.pdf#page=6',
         ARRAY['tlb', 'page-faults']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Very little, as the page may well be in memory$$, true),
  (1, $$It has been moved out of memory to the disk$$, false),
  (2, $$The program has no permission to access the page$$, false),
  (3, $$It has not been used since the program started$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'thrashing-more-processes', 'hard',
         $$A computer is so short of memory that its processes spend nearly all their time waiting for pages from disk. The processor is almost idle. Why would starting more processes make things worse?$$,
         $$This state is called thrashing. The processor is idle because of the page faults, not because of a lack of work. Running fewer processes, so that the pages they are using fit in memory, gets more done.$$,
         'https://www.cs.uic.edu/~jbell/CourseNotes/OperatingSystems/9_VirtualMemory.html',
         ARRAY['paging', 'thrashing']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The processor cannot run anything while a page is being read$$, false),
  (1, $$New processes always run before those that wait for the disk$$, false),
  (2, $$Each process would have fewer pages in memory and fault more$$, true),
  (3, $$The page tables would become too large for the disk to hold$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fork-copy-on-write', 'hard',
         $$On Linux, `fork()` quickly makes a child process from a parent that uses a lot of memory. The child then changes one ordinary variable. What happens to the memory?$$,
         $$After `fork()` the two processes share the same physical pages, marked so that a write is noticed. A page is copied only when one of them writes to it, which is called copy-on-write.$$,
         'https://man7.org/linux/man-pages/man2/fork.2.html#NOTES',
         ARRAY['processes', 'copy-on-write']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All of the parent's memory is copied at that point$$, false),
  (1, $$Nothing is copied, and the parent sees the new value$$, false),
  (2, $$Nothing is copied, as `fork()` already did that$$, false),
  (3, $$Only the page of memory that holds the variable is copied$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lru-loop-worst-case', 'hard',
         $$A program reads the same pages in the same order, again and again. There is one page too many to fit in memory, and the system always removes the least recently used page. After the first round, how often is the page that the program needs next missing from memory?$$,
         $$The page unused for longest is exactly the one the loop needs next, and it has just been removed. Using the past to predict the future fails here, and even removing a random page does better.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/vm-beyondphys-policy.pdf#page=10',
         ARRAY['page-replacement', 'lru']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once in each round$$, false),
  (1, $$Every single time$$, true),
  (2, $$About half of the time$$, false),
  (3, $$Never, after the first round$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'false-sharing-counters', 'hard',
         $$Two threads on different cores each update a counter of their own and never touch the other's. Moving the two counters far apart in memory makes the program much faster. What was slowing it down?$$,
         $$Cores keep their caches in step one whole line at a time. When both counters are in one line, each update makes the other core's copy out of date. This is called false sharing.$$,
         'https://docs.kernel.org/kernel-hacking/false-sharing.html#what-is-false-sharing',
         ARRAY['caches', 'threads']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two threads needed the same lock$$, false),
  (1, $$Some updates were lost and had to be repeated$$, false),
  (2, $$The two counters were in the same cache line$$, true),
  (3, $$The two counters were on a page that was on disk$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recheck-condition-after-wake', 'hard',
         $$Several threads wait on a condition variable for work to appear in a queue. Another thread adds one item and signals. In most systems, why must a woken thread check the queue again before it takes the item?$$,
         $$A signal only says that something may have changed. Between the signal and the moment the woken thread runs, another thread can get the lock first and empty the queue. So the wait belongs in a `while` loop.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-cv.pdf#page=9',
         ARRAY['condition-variables', 'threads']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Another thread may have taken the item in the meantime$$, true),
  (1, $$The signal is always sent before the item has been added$$, false),
  (2, $$The woken thread cannot hold the lock after a wait$$, false),
  (3, $$The item becomes visible only after a second look$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spin-lock-single-processor', 'hard',
         $$A computer has a single processor core. A thread is interrupted while it holds a spin lock, and a second thread is then run and tries to take the lock. Why is it pointless for the second thread to keep trying in a loop?$$,
         $$Only one thread can run at a time. While the second thread spins, the holder makes no progress, so the whole turn is wasted. On several cores the holder could finish at the same time, and a short spin makes sense.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-locks.pdf#page=9',
         ARRAY['locks', 'scheduling']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The loop would let both threads into the protected code$$, false),
  (1, $$The loop would push the holder out of the lock's queue$$, false),
  (2, $$The lock can be taken only once by each thread$$, false),
  (3, $$The holder cannot run and release the lock meanwhile$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'take-all-locks-at-once', 'hard',
         $$Deadlock is possible only while several conditions all hold. A program makes each thread take every lock it needs in one single step, or else take none and wait. Which condition does this rule remove directly?$$,
         $$A waiting thread now holds nothing, so it cannot block another thread while it waits. The drawback is that locks are taken early and held for longer than necessary.$$,
         'https://pages.cs.wisc.edu/~remzi/OSTEP/threads-bugs.pdf#page=8',
         ARRAY['deadlock', 'locks']
  FROM topics WHERE slug = 'operating-systems'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A thread holds one lock while it waits for another$$, true),
  (1, $$Only one thread at a time can hold a given lock$$, false),
  (2, $$A lock cannot be taken away from the thread holding it$$, false),
  (3, $$Several threads are allowed to run at the same time$$, false)
) AS v(position, text, is_correct);
