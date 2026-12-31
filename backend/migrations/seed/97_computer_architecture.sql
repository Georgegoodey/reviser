INSERT INTO topics (slug, title, path, description) VALUES ('computer-architecture', $$Computer architecture: processors, caches and memory$$, ARRAY['Computer science', 'Computer architecture and concurrency'], $$How a processor runs programs and why some programs run faster than others: two's complement and byte order, instruction sets, pipelines and hazards, branch prediction and speculation, the memory hierarchy, caches and coherence, vector instructions and GPUs, Amdahl's law and the power limit.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'program-counter-next-instruction', 'easy',
         $$A processor repeats the same steps: fetch an instruction, decode it, execute it. How does it know which instruction to fetch next?$$,
         $$The program counter is a register that moves on to the next instruction at each fetch. A jump works by putting a different address in it.$$,
         'https://diveintosystems.org/book/C5-Arch/instrexec.html#_the_processors_execution_of_program_instructions',
         ARRAY['fetch-execute', 'registers']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The instruction register holds a list of all the instructions left$$, false),
  (1, $$The operating system hands over each instruction in turn$$, false),
  (2, $$The program counter holds the address of that instruction$$, true),
  (3, $$Every instruction contains the address of the one after it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-a-memory-hierarchy', 'easy',
         $$Why does a computer combine small caches with a large main memory, and not build all of its memory from the fastest kind?$$,
         $$Fast memory costs more per byte, takes more room on the chip and uses more power. A small amount of it, holding the data in use, makes a large slow memory seem much faster.$$,
         'https://diveintosystems.org/book/C11-MemHierarchy/devices.html#_primary_storage',
         ARRAY['memory-hierarchy', 'sram']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The fastest memory costs too much and takes up too much space$$, true),
  (1, $$The fastest memory loses its contents if it is not read often$$, false),
  (2, $$The fastest memory can hold instructions but not a program's data$$, false),
  (3, $$The fastest memory can be read by a program but never written$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'temporal-locality-example', 'easy',
         $$Which of these is an example of temporal locality?$$,
         $$Temporal locality means that data used recently is likely to be used again soon. Reading array items in order is spatial locality: the next item is close to the last one in memory.$$,
         'https://diveintosystems.org/book/C11-MemHierarchy/locality.html#_locality',
         ARRAY['locality', 'caches']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A loop reads each item of an array once, in order$$, false),
  (1, $$Two programs take turns to run on the same core$$, false),
  (2, $$A program reads the items of a table at random$$, false),
  (3, $$A loop reads the same variable again on every pass$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instruction-set-shared', 'easy',
         $$Two processors have very different circuits inside, yet both run the same machine-code program and get the same results. What must they have in common?$$,
         $$The instruction set architecture says which instructions exist, how they are encoded and what they do. Each design is free to carry them out in its own way, faster or slower.$$,
         'https://en.wikipedia.org/wiki/Instruction_set_architecture',
         ARRAY['instruction-set', 'microarchitecture']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same clock speed and supply voltage$$, false),
  (1, $$The same instruction set architecture$$, true),
  (2, $$The same pipeline and cache design$$, false),
  (3, $$The same number of execution units$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'little-endian-first-byte', 'easy',
         $$A four-byte integer is stored at addresses 100 to 103 on a little-endian machine. Which of its bytes is at address 100?$$,
         $$Little-endian machines put the least significant byte, the little end, at the lowest address. Big-endian machines store the bytes in the opposite order.$$,
         'https://diveintosystems.org/book/C4-Binary/byte_order.html#_integer_byte_order',
         ARRAY['byte-order', 'integers']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The most significant byte$$, false),
  (1, $$The least significant byte$$, true),
  (2, $$The byte that was changed last$$, false),
  (3, $$It depends on the integer's value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'vector-instruction', 'easy',
         $$What does one vector (SIMD) instruction do?$$,
         $$SIMD stands for single instruction, multiple data. One instruction can, for example, add several pairs of numbers at the same time, which suits long arrays.$$,
         'https://en.algorithmica.org/hpc/simd/',
         ARRAY['simd', 'parallelism']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs several different operations on one data item$$, false),
  (1, $$It repeats the instruction before it a set number of times$$, false),
  (2, $$It starts a new thread on each of the processor's cores$$, false),
  (3, $$It applies one operation to several data items at once$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dram-refresh', 'easy',
         $$Main memory is usually dynamic RAM (DRAM). Why must its contents be refreshed many times a second, even when nothing is being written?$$,
         $$A DRAM cell stores a bit as charge on a tiny capacitor. The charge leaks away, so a circuit keeps rewriting it. Static RAM, used in caches, does not need this.$$,
         'https://en.wikipedia.org/wiki/Dynamic_random-access_memory',
         ARRAY['dram', 'memory']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each bit is a small electric charge that leaks away$$, true),
  (1, $$Each bit is erased when a cache makes a copy of it$$, false),
  (2, $$Each bit must be compared with a copy on the disk$$, false),
  (3, $$Each bit must be moved regularly to prevent wear$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interrupt-not-polling', 'easy',
         $$A program could wait for a network packet by checking the device again and again. What is gained if the device interrupts the processor instead?$$,
         $$Checking in a loop keeps the processor busy with nothing useful. With an interrupt, it does other work until the packet arrives, and then runs code to handle it.$$,
         'https://www.cs.cornell.edu/courses/cs3410/2024fa/notes/interrupt.html#what-are-interrupts-for',
         ARRAY['interrupts', 'devices']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The packet crosses the network in less time than before$$, false),
  (1, $$The processor never has to run any code for the packet$$, false),
  (2, $$The processor can do other work until the packet arrives$$, true),
  (3, $$The packet cannot be lost, even when the memory is full$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-adder-for-signed', 'medium',
         $$In two's complement, the same adder circuit serves both signed and unsigned integers. Why is this possible?$$,
         $$Adding bit by bit gives the same pattern in both cases, and only the meaning of the pattern differs. What does differ is the test for overflow.$$,
         'https://diveintosystems.org/book/C4-Binary/arithmetic_addition.html#_addition',
         ARRAY['twos-complement', 'addition']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The circuit reads the top bit and then picks the right method$$, false),
  (1, $$Negative numbers are turned into positive ones before the addition$$, false),
  (2, $$The sum of two signed numbers always fits in the same number of bits$$, false),
  (3, $$The bits of the sum come out the same in both cases$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sign-extension', 'medium',
         $$The 8-bit two's complement number -5 is copied into a 16-bit register. What must go into the eight new upper bits so that the value stays -5?$$,
         $$This is sign extension: the top bit is repeated. Zeros would turn -5 into a positive number, because the top bit of a negative number must be one.$$,
         'https://diveintosystems.org/book/C4-Binary/signed.html#_sign_extension',
         ARRAY['twos-complement', 'sign-extension']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Zeros, as they add nothing to a number$$, false),
  (1, $$Copies of its old top bit, so all ones$$, true),
  (2, $$A single one at the top, then all zeros$$, false),
  (3, $$A second copy of the original eight bits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pipelining-latency', 'medium',
         $$A simple processor is given a pipeline: it keeps the same steps and clock speed, but starts each instruction before the last one has finished. What happens to the time that a single instruction takes from start to finish?$$,
         $$Pipelining raises throughput, not the speed of one instruction. It is like washing one load of clothes while the load before it is in the dryer.$$,
         'https://diveintosystems.org/book/C5-Arch/pipelining.html#_pipelining_making_the_cpu_faster',
         ARRAY['pipelining', 'latency']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays the same, although more instructions finish per second$$, true),
  (1, $$It falls, because each instruction now goes through fewer steps$$, false),
  (2, $$It falls, because several instructions share the work of each step$$, false),
  (3, $$It doubles, because two instructions are always in progress at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alignment-padding', 'medium',
         $$A record has a 1-byte field followed by a 4-byte integer. Compilers often leave three unused bytes between them. Why?$$,
         $$Processors read data most efficiently when its address is a multiple of its size. The unused bytes are called padding, and they trade a little space for faster access.$$,
         'https://diveintosystems.org/book/C7-x86_64/structs.html#_data_alignment_and_structs',
         ARRAY['alignment', 'memory']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The gap protects the integer if a value too large is written to the first field$$, false),
  (1, $$The gap holds a code that tells the processor the type of each field$$, false),
  (2, $$The integer then starts at a multiple of four, which is quicker to access$$, true),
  (3, $$The first field can then grow to four bytes later without moving the integer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conflict-misses', 'medium',
         $$In a direct-mapped cache, each memory address can go in only one place. A loop uses two variables in turn and keeps missing, although the cache is nearly empty. What is the likely cause?$$,
         $$These are conflict misses. In an associative cache, each address can go in one of several places, so both variables could stay.$$,
         'https://diveintosystems.org/book/C11-MemHierarchy/caching.html#_cache_misses_and_associative_designs',
         ARRAY['caches', 'associativity']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two variables together are too large to fit in the cache$$, false),
  (1, $$The variables had not been used before the loop began$$, false),
  (2, $$Both variables belong in the same place and push each other out$$, true),
  (3, $$The cache throws away its contents each time the loop starts a new pass$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'write-back-fewer-writes', 'medium',
         $$One core writes to the same variable in its cache a million times. The variable stays in the cache all that time, and no other core uses it. How often does the value go to main memory with a write-back cache, and how often with a write-through cache?$$,
         $$Write-back marks the line as changed and writes it to memory only when the line has to leave the cache. Write-through also updates memory on every write.$$,
         'https://diveintosystems.org/book/C11-MemHierarchy/caching.html#_writing_to_cached_data',
         ARRAY['caches', 'write-back']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once with write-back, when the line is evicted, and a million times with write-through$$, true),
  (1, $$A million times with write-back, and once with write-through, when the line is evicted$$, false),
  (2, $$A million times with both, but write-back does not make the core wait for each one$$, false),
  (3, $$Never with write-back, and once with write-through, when the line is evicted$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'amdahl-limit', 'medium',
         $$One tenth of a program's running time is work that cannot be done in parallel. The rest can be split perfectly over any number of cores. What is the most that the program can speed up?$$,
         $$Even if the parallel part took no time, the serial tenth would remain. This limit is Amdahl's law: the best possible speedup is one divided by the serial share.$$,
         'https://diveintosystems.org/book/C14-SharedMemory/performance_basics.html#_amdahls_law',
         ARRAY['amdahls-law', 'parallelism']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nine times, however many cores there are$$, false),
  (1, $$As many times as there are cores$$, false),
  (2, $$There is no limit, but each extra core helps less$$, false),
  (3, $$Ten times, however many cores there are$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gpu-suited-work', 'medium',
         $$Which job suits a graphics processor (GPU) best, compared with an ordinary processor?$$,
         $$A GPU has very many simple cores that run the same instructions in step on different data. It gains little when steps depend on each other or threads must often wait for one another.$$,
         'https://diveintosystems.org/book/C15-Parallel/gpu.html#_gpgpu_computing',
         ARRAY['gpu', 'parallelism']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A long calculation in which each step needs the last result$$, false),
  (1, $$The same calculation on each of a million pixels$$, true),
  (2, $$Many small tasks that must often stop and wait for one another$$, false),
  (3, $$A program that mostly copies data to and from main memory$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'write-invalidate-coherence', 'medium',
         $$Two cores each hold a copy of the same memory block in their own cache. Core 1 writes to its copy. What does a write-invalidate coherence protocol do about core 2's copy?$$,
         $$Core 2 must not go on reading the old value, so its copy is marked as invalid. Its next read of the block fetches the new value.$$,
         'https://diveintosystems.org/book/C11-MemHierarchy/coherency.html#_the_msi_protocol',
         ARRAY['cache-coherence', 'multicore']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It leaves the copy as it is until core 2 takes a lock on the block$$, false),
  (1, $$It blocks the write until core 2 has finished with its own copy$$, false),
  (2, $$It merges the two copies when both of them are written back to memory$$, false),
  (3, $$It marks the copy as out of date, so core 2 must fetch the block again$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signed-overflow-opposite-signs', 'hard',
         $$Two numbers of the same width are added in two's complement. One is negative and the other is positive. Can signed overflow occur?$$,
         $$Signed overflow needs two numbers with the same sign. For -1 + 1, a bit is carried out of the top, yet the result 0 is right: a carry out signals overflow only for unsigned addition.$$,
         'https://diveintosystems.org/book/C4-Binary/overflow.html#_signed_overflow',
         ARRAY['twos-complement', 'overflow']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, whenever a bit is carried out of the top position$$, false),
  (1, $$No, because the result always lies between the two numbers$$, true),
  (2, $$Yes, if both numbers are close to the ends of the range$$, false),
  (3, $$Yes, but only if the positive number is the larger one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sorted-data-predictable-branch', 'hard',
         $$A loop goes through a large array of random numbers from 0 to 99 and adds up those below 50, testing each number with a branch. On typical processors, the loop runs much faster if the array is sorted first, although it does the same work. Why?$$,
         $$The processor guesses each branch from past ones and runs ahead. On random data it is often wrong and must throw work away. On sorted data the answers form one run of yes and one run of no.$$,
         'https://en.algorithmica.org/hpc/pipelining/branching/#pattern-detection',
         ARRAY['branch-prediction', 'pipelining']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The sorted numbers take up less room in the cache$$, false),
  (1, $$The loop stops at the first number that is too large$$, false),
  (2, $$The outcome of each test becomes easy to predict$$, true),
  (3, $$The sorted numbers come from memory in larger blocks$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'load-then-use-stall', 'hard',
         $$In a classic five-stage pipeline, forwarding passes the result of an addition straight to the next instruction, with no delay. Why is there still a delay when an instruction uses a value that the one before it loads from memory?$$,
         $$Forwarding can pass a value on early, but not before it exists. The load gets its data one stage after an addition would have its result, so the next instruction must wait for a cycle.$$,
         'https://courses.cs.vt.edu/cs2506/Spring2013/Notes/L12.PipelineStalls.pdf#page=1',
         ARRAY['pipelining', 'data-hazards']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value arrives after the next instruction would have needed it$$, true),
  (1, $$The value must be written to a register before anything can use it$$, false),
  (2, $$The value may turn out to be wrong and have to be loaded again$$, false),
  (3, $$The two instructions cannot be in the pipeline at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'speculation-leaves-traces', 'hard',
         $$A processor guesses a branch wrongly and runs instructions that should not have run. It then throws away their results. How can they still leak secret data?$$,
         $$The registers and memory look as if nothing had happened, but data loaded by mistake stays in the cache. If the address loaded depends on a secret, timing later reads can reveal it.$$,
         'https://en.wikipedia.org/wiki/Transient_execution_CPU_vulnerability#Overview',
         ARRAY['speculative-execution', 'side-channels']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They may have changed the cache, which shows up in the timing of later reads$$, true),
  (1, $$They leave their results in the registers until another program overwrites them$$, false),
  (2, $$They run in kernel mode, where the processor cannot throw any results away$$, false),
  (3, $$They have already written their results to main memory, where they remain$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependency-chain-limits-width', 'hard',
         $$A processor can start four additions in every cycle and can run instructions out of order. A program's machine code adds up a long list with one running total, so each addition needs the result of the one before. If an addition takes one cycle, how many can it finish per cycle?$$,
         $$Extra execution units help only when there are independent instructions to give them. Reordering cannot remove a true dependency, so here the chain sets the pace.$$,
         'https://en.algorithmica.org/hpc/pipelining/throughput/#example',
         ARRAY['superscalar', 'out-of-order']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Four, because reordering removes the waiting$$, false),
  (1, $$Four, provided that all the numbers are in registers$$, false),
  (2, $$Two, because every other addition can be moved ahead$$, false),
  (3, $$One, because each must wait for the one before$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hit-rate-and-average-time', 'hard',
         $$A cache hit takes 1 cycle, and a miss costs 100 cycles more. A program's hit rate rises from 97% to 99%. How much faster is its average memory access?$$,
         $$With 3 misses in 100 accesses, the misses add 3 cycles on average, for a total of 4. With 1 in 100 the total is 2. When misses are costly, small changes in the hit rate matter a lot.$$,
         'https://www.cs.cmu.edu/afs/cs/academic/class/15213-f15/www/lectures/12-cache-memories.pdf#page=19',
         ARRAY['caches', 'average-access-time']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About 2% faster, as the hit rate has gone up by two points$$, false),
  (1, $$About three times as fast, as there are a third as many misses$$, false),
  (2, $$About twice as fast, as misses take up most of the average time$$, true),
  (3, $$Hardly any faster, as nearly every access was already a hit$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'branchless-code-can-lose', 'hard',
         $$A processor guesses which way a branch will go. A programmer removes a branch: the new code always works out both results and keeps the one it needs. When is the old code, with the branch, likely to be faster?$$,
         $$Code without a branch cannot be guessed wrongly, but it always does the work of both sides. If the guess is nearly always right, the branch costs almost nothing and only one side's work is done.$$,
         'https://en.algorithmica.org/hpc/pipelining/branchless/#when-predication-is-beneficial',
         ARRAY['branch-prediction', 'branchless']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the branch goes each way about half the time, at random$$, false),
  (1, $$When the processor nearly always guesses the branch right$$, true),
  (2, $$When a wrong guess costs the processor a great many cycles$$, false),
  (3, $$When both of the results can be worked out in a single cycle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'clock-speed-power-limit', 'hard',
         $$For years, each new generation of smaller transistors could run at a higher clock speed for the same power per area. From about 2005 this no longer worked. What was the main reason?$$,
         $$Leakage does not shrink along with the transistors, so the power per area began to rise. Designers turned to more cores instead of faster clocks.$$,
         'https://en.wikipedia.org/wiki/Dennard_scaling#Breakdown_of_Dennard_scaling_around_2006',
         ARRAY['clock-speed', 'power']
  FROM topics WHERE slug = 'computer-architecture'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Transistors could not be made any smaller, so chips would have become too big$$, false),
  (1, $$Main memory was too slow, so a faster clock would have brought no gain at all$$, false),
  (2, $$Smaller transistors leaked more current, so chips would have become too hot$$, true),
  (3, $$Programs had too few instructions that could be run at the same time$$, false)
) AS v(position, text, is_correct);
