INSERT INTO topics (slug, title, path, description) VALUES ('algorithm-complexity', $$Algorithm complexity$$, ARRAY['Computer science', 'Algorithms and data structures'], $$How the cost of an algorithm grows with its input: big O, Omega and Theta, growth rates, worst-case, average-case and amortised cost, auxiliary space, recurrences, lower bounds, how input size is measured, and tractable and intractable problems.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'big-o-upper-bound', 'easy',
         $$A running time `f(n)` is `O(g(n))`. What does this say?$$,
         $$Big O is an upper bound that ignores constant factors and small sizes. A lower bound of the same kind is written with a big Omega, `Ω`.$$,
         'https://xlinux.nist.gov/dads/HTML/bigOnotation.html',
         ARRAY['big-o', 'definitions']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Beyond some size, `f(n)` is at most a fixed multiple of `g(n)`$$, true),
  (1, $$Beyond some size, `f(n)` is at least a fixed multiple of `g(n)`$$, false),
  (2, $$At every size, `f(n)` and `g(n)` are exactly the same$$, false),
  (3, $$The average of `f(n)` over all sizes is equal to `g(n)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'slowest-growing-function', 'easy',
         $$Which of these functions grows most slowly as `n` gets very large?$$,
         $$A logarithm grows by only a fixed amount each time `n` doubles. The usual order is `log n`, `n`, `n log n`, `n^2`.$$,
         'https://en.wikipedia.org/wiki/Big_O_notation#Common_big-O_orders_of_functions',
         ARRAY['growth-rates']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n`$$, false),
  (1, $$`n^2`$$, false),
  (2, $$`log n`$$, true),
  (3, $$`n log n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nested-loop-pairs', 'easy',
         $$A program compares every item in a list of `n` items with every other item. Each comparison takes the same time. How does the total time grow?$$,
         $$Each of the `n` items is compared with about `n` others. Counting each pair only once halves the work, but it is still proportional to `n^2`.$$,
         'https://en.wikipedia.org/wiki/Analysis_of_algorithms#Evaluating_run-time_complexity',
         ARRAY['growth-rates', 'loops']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In proportion to `n`$$, false),
  (1, $$In proportion to `n^2`$$, true),
  (2, $$In proportion to `n log n`$$, false),
  (3, $$In proportion to `2^n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'halving-is-logarithmic', 'easy',
         $$At each step, an algorithm does a constant amount of work and throws away half of the items that are left. What is the tightest bound on its time for `n` items?$$,
         $$A list of `n` items can be halved only about `log n` times before one item is left. Each halving costs a constant amount.$$,
         'https://en.wikipedia.org/wiki/Time_complexity#Logarithmic_time',
         ARRAY['growth-rates', 'logarithms']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`O(log n)`$$, true),
  (1, $$`O(1)`$$, false),
  (2, $$`O(n)`$$, false),
  (3, $$`O(n log n)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constant-time-meaning', 'easy',
         $$What does it mean that an operation takes constant time, `O(1)`?$$,
         $$Constant time means bounded by a fixed value, however large the input is. That value can be large, so on a small input an `O(n)` operation may still be faster.$$,
         'https://en.wikipedia.org/wiki/Time_complexity#Table_of_common_time_complexities',
         ARRAY['big-o', 'constant-time']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its time has a limit that does not depend on the input size$$, true),
  (1, $$It takes exactly one step, whatever the size of the input$$, false),
  (2, $$It takes the same number of seconds on every kind of computer$$, false),
  (3, $$It is faster than any `O(n)` operation, even on tiny inputs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'worst-case-meaning', 'easy',
         $$What does an algorithm's worst-case running time describe?$$,
         $$Inputs of the same size can take different times. The worst case is the maximum for each size, so it is a guarantee for every input of that size.$$,
         'https://en.wikipedia.org/wiki/Computational_complexity_theory#Best,_worst_and_average_case_complexity',
         ARRAY['worst-case', 'definitions']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The time it takes on the largest input that fits in memory$$, false),
  (1, $$The time it takes on the slowest computer$$, false),
  (2, $$The longest it takes on any input of a given size$$, true),
  (3, $$The time it takes on a typical input of a given size$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'auxiliary-space', 'easy',
         $$What does an algorithm's auxiliary space count?$$,
         $$Total space includes the input. Auxiliary space leaves the input out, which shows how much extra memory the algorithm itself needs.$$,
         'https://en.wikipedia.org/wiki/Space_complexity#Auxiliary_space_complexity',
         ARRAY['space', 'definitions']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The memory that holds its input and nothing else$$, false),
  (1, $$The memory that is still free when it has finished$$, false),
  (2, $$The memory that holds the instructions of the program$$, false),
  (3, $$The memory it uses beyond the space for its input$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exponential-one-more-item', 'easy',
         $$An algorithm takes `2^n` steps on an input of `n` items. What happens to the number of steps when one more item is added?$$,
         $$`2^(n+1)` is twice `2^n`. This is why exponential algorithms become hopeless after only a modest increase in input size.$$,
         'https://en.wikipedia.org/wiki/Exponential_growth#Computer_science',
         ARRAY['growth-rates', 'exponential']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It goes up by two$$, false),
  (1, $$It is squared$$, false),
  (2, $$It doubles$$, true),
  (3, $$It goes up by `n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'theta-adds-lower-bound', 'medium',
         $$An algorithm's worst-case running time is `Θ(n^2)`. What does this tell you that `O(n^2)` alone does not?$$,
         $$Big O gives only an upper bound, so an algorithm that takes linear time is also `O(n^2)`. Theta adds a matching lower bound. It still hides constant factors and says nothing about other cases.$$,
         'https://xlinux.nist.gov/dads/HTML/theta.html',
         ARRAY['theta', 'big-o']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The worst case grows no more slowly than `n^2`$$, true),
  (1, $$The worst case grows no faster than `n^2`$$, false),
  (2, $$Every input of size `n` takes about `n^2` steps$$, false),
  (3, $$The worst case takes exactly `n^2` steps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'amortised-append-promise', 'medium',
         $$Appending to a resizable array takes `O(1)` amortised time. What does this promise?$$,
         $$An amortised bound is a worst-case guarantee for a whole sequence of operations. One append may be slow because it copies the array, but such appends are rare. No probability is involved.$$,
         'https://algs4.cs.princeton.edu/14analysis/#amortized',
         ARRAY['amortised', 'dynamic-arrays']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any `n` appends to an empty array take `O(n)` time in total$$, true),
  (1, $$Every single append takes `O(1)` time, even the slowest one$$, false),
  (2, $$Appends take `O(1)` time as long as the items are in random order$$, false),
  (3, $$Appends will probably take `O(1)` time, but there is no guarantee$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'grow-by-doubling', 'medium',
         $$When a resizable array is full, its items are copied to a larger one. For a long series of appends, why is doubling the size better than adding 100 slots each time?$$,
         $$With a fixed increase, every 100 appends copy the whole array again, so the total time is quadratic. With doubling, the copies add up to a small multiple of `n`. The price is more unused space.$$,
         'https://cs3110.github.io/textbook/chapters/ds/amortized.html#amortized-analysis-of-hash-tables',
         ARRAY['amortised', 'dynamic-arrays']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each copy moves fewer items, so no single append is ever slow$$, false),
  (1, $$Fewer slots are left unused, so the array always takes less memory$$, false),
  (2, $$The old items stay where they are, so nothing has to be copied$$, false),
  (3, $$Copying gets rarer as the array grows, so total time stays linear$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'logarithm-base-irrelevant', 'medium',
         $$Why do people write `O(log n)` without giving the base of the logarithm?$$,
         $$Logarithms to two different bases differ by a constant factor, and big O ignores constant factors.$$,
         'https://en.wikipedia.org/wiki/Time_complexity#Logarithmic_time',
         ARRAY['logarithms', 'big-o']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The base is always 2, because computers work in binary$$, false),
  (1, $$Changing the base only multiplies the result by a constant$$, true),
  (2, $$The base matters only for very large values of `n`$$, false),
  (3, $$Logarithms of the same number are equal in every base$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-input-crossover', 'medium',
         $$Algorithm A takes `Θ(n log n)` time and algorithm B takes `Θ(n^2)` time. Can B still be the faster one on some inputs?$$,
         $$The bounds promise only that A wins once `n` is large enough. If B has a much smaller constant, it can win below that point, so many programs switch to a simple method for small inputs.$$,
         'https://en.wikipedia.org/wiki/Analysis_of_algorithms#Constant_factors',
         ARRAY['constant-factors', 'growth-rates']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, on small inputs, because the bounds hide constant factors$$, true),
  (1, $$Yes, on very large inputs, where the constant factors matter most$$, false),
  (2, $$No, because `n log n` is smaller than `n^2` for every large `n`$$, false),
  (3, $$No, unless one of the two bounds has been worked out wrongly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recurrence-extra-term', 'medium',
         $$The running time of a recursive algorithm is `T(n) = 2T(n/2) + n`. What does the `+ n` stand for?$$,
         $$`2T(n/2)` is the time for two calls, each on half the input. The rest is the work done outside those calls.$$,
         'https://en.wikipedia.org/wiki/Master_theorem_(analysis_of_algorithms)#Introduction',
         ARRAY['recurrences']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The time taken by the two recursive calls together$$, false),
  (1, $$The number of recursive calls that are made in total$$, false),
  (2, $$The work of splitting the input and combining the results$$, true),
  (3, $$The number of levels before the recursion stops$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'polynomial-not-always-practical', 'medium',
         $$A problem is often called tractable if it can be solved in polynomial time. Why is this only a rough guide to what is practical?$$,
         $$A running time of `n^50` is polynomial but useless in practice. In the other direction, an exponential algorithm can be fine for small inputs.$$,
         'https://en.wikipedia.org/wiki/Computational_complexity_theory#Intractability',
         ARRAY['tractability', 'polynomial-time']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A polynomial-time algorithm gives only an approximate answer$$, false),
  (1, $$A polynomial grows faster than an exponential on large inputs$$, false),
  (2, $$A polynomial bound says nothing about the worst inputs of each size$$, false),
  (3, $$A polynomial with a huge power or constant can still be too slow$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-input-sizes', 'medium',
         $$For each of `m` users, a program scans a full list of `n` products. The two sizes are unrelated. What is the tightest bound on its time?$$,
         $$The scan costs `n` steps and is done `m` times, so the costs multiply. `O(n^2)` would be wrong whenever there are far more users than products.$$,
         'https://en.wikipedia.org/wiki/Big_O_notation#Product',
         ARRAY['big-o', 'loops']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`O(m + n)`$$, false),
  (1, $$`O(mn)`$$, true),
  (2, $$`O(n^2)`$$, false),
  (3, $$`O(m log n)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'average-case-assumption', 'medium',
         $$You want to work out the average-case running time of an algorithm that makes no random choices. What must you assume first?$$,
         $$An average needs a probability for each input, for example that all orders of a list are equally likely. If real inputs follow a different pattern, the average-case result may not apply to them.$$,
         'https://en.wikipedia.org/wiki/Computational_complexity_theory#Best,_worst_and_average_case_complexity',
         ARRAY['average-case']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That all inputs of a given size take equal time$$, false),
  (1, $$That the input is too large for constants to matter$$, false),
  (2, $$How likely each input of a given size is$$, true),
  (3, $$That the worst case never occurs in practice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bounds-are-not-cases', 'hard',
         $$Someone says: "Big O is the worst case and big Omega is the best case." What is wrong with this?$$,
         $$First choose a case, such as the worst case, which gives a function of `n`. Then bound that function from above with big O or from below with big Omega. "The worst case is `Ω(n^2)`" makes perfect sense.$$,
         'https://opendsa-server.cs.vt.edu/ODSA/Books/CS3/html/AnalMisunderstanding.html',
         ARRAY['big-o', 'omega', 'worst-case']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the wrong way round: big O is the best case, big Omega the worst$$, false),
  (1, $$Big O is the average case, and only big Omega is the worst case$$, false),
  (2, $$Nothing is wrong, provided that the input is large enough$$, false),
  (3, $$Both are bounds on a function, and either can be given for any case$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constant-in-exponent', 'hard',
         $$Big O ignores constant factors. Why is `2^(2n)` still not `O(2^n)`?$$,
         $$The 2 in the exponent is not a constant factor of the whole. `2^(2n)` equals `4^n`, and exponentials with different bases do not have the same order of growth.$$,
         'https://en.wikipedia.org/wiki/Big_O_notation#Exponentials_dominate_powers',
         ARRAY['exponential', 'big-o']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first is twice the second, and a factor of two does matter here$$, false),
  (1, $$The first is `2^n` times the second, and that factor keeps growing$$, true),
  (2, $$Big O can be used only for polynomials, not for exponentials$$, false),
  (3, $$The first is smaller than the second once `n` is large enough$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'algorithm-bound-not-problem-bound', 'hard',
         $$You prove that one algorithm for a problem needs at least `n^2` steps in its worst case. What follows for the problem itself?$$,
         $$One algorithm can only show how fast a problem can be solved. A lower bound for the problem must cover every possible algorithm, including those not yet found, which is much harder to prove.$$,
         'https://en.wikipedia.org/wiki/Computational_complexity_theory#Upper_and_lower_bounds_on_the_complexity_of_problems',
         ARRAY['lower-bounds']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every algorithm for the problem needs at least `n^2` steps$$, false),
  (1, $$No lower bound follows, as another algorithm may be faster$$, true),
  (2, $$The problem can be solved in `n^2` steps, but no faster$$, false),
  (3, $$The problem is intractable, as its cost is not linear$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'input-size-is-digits', 'hard',
         $$To test whether `N` is prime, a program tries every whole number from 2 up to the square root of `N` as a divisor. Why does this not count as polynomial time?$$,
         $$Writing `N` down takes only about `log N` digits. Two extra decimal digits make the square root ten times larger, so the work explodes as the input gets longer.$$,
         'https://en.wikipedia.org/wiki/Pseudo-polynomial_time#Primality_testing',
         ARRAY['input-size', 'polynomial-time']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The square root of `N` is often not a whole number, so it cannot be a polynomial$$, false),
  (1, $$The number of primes below `N` grows exponentially as `N` gets larger and larger$$, false),
  (2, $$The time for one division grows exponentially with the number of digits in `N`$$, false),
  (3, $$The input size is the number of digits, and the square root is exponential in that$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shrinking-work-sums-to-linear', 'hard',
         $$An algorithm does `n` steps on `n` items, then repeats the process on just one half of them, and so on. Why is the total `O(n)` and not `O(n log n)`?$$,
         $$There are about `log n` levels, but their costs `n`, `n/2`, `n/4` and so on shrink fast, so the first level dominates. `O(n log n)` arises when every level costs `n`, as when both halves are processed.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/book/01-recursion.pdf#page=13',
         ARRAY['recurrences']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each level does `n` steps, but there are only two or three levels$$, false),
  (1, $$The work halves at each level, so it adds up to less than `2n`$$, true),
  (2, $$There is just one level, as the other half is thrown away$$, false),
  (3, $$The last level does nearly all of the work, about `n` steps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'time-limits-space', 'hard',
         $$An algorithm takes `O(n)` steps. Each step can write to only a constant number of memory cells. What does this tell you about how many different cells it writes to?$$,
         $$Writing to a cell takes time, so a time limit is also a limit on space. The reverse is not true: cells can be reused, so an algorithm with little memory can run for a very long time.$$,
         'https://faculty.cc.gatech.edu/~ladha/toc/L20.pdf#page=1',
         ARRAY['space', 'time']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can grow like `n^2`, as time and memory are not related$$, false),
  (1, $$It is `O(1)`, as each step writes to a constant number of cells$$, false),
  (2, $$It is at least `n`, as every step has to use a new cell$$, false),
  (3, $$It is `O(n)`, as there are too few steps to write to more$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximum-needs-every-loser', 'hard',
         $$An algorithm can learn about items only by comparing two at a time. Why does it need at least `n - 1` comparisons to find the largest of `n` distinct items?$$,
         $$An item that has never been the smaller one could still be the largest. Each comparison has just one smaller item, so ruling out `n - 1` items takes at least `n - 1` comparisons.$$,
         'https://en.wikipedia.org/wiki/Selection_algorithm#Lower_bounds',
         ARRAY['lower-bounds', 'comparisons']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every other item must be the smaller one in some comparison$$, true),
  (1, $$Every pair of items has to be compared at least once$$, false),
  (2, $$The items have to be sorted before the largest is known$$, false),
  (3, $$Each comparison rules out half of the items that are left$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'log-power-versus-small-power', 'hard',
         $$Which is larger once `n` is big enough: `(log n)^100` or `n^0.01`?$$,
         $$Powers of `n` beat powers of `log n`, however small the first power and however large the second. The crossover can be far beyond any practical input, so the result is about growth, not about real speed.$$,
         'https://en.wikipedia.org/wiki/Big_O_notation#Powers_dominate_logarithms',
         ARRAY['growth-rates', 'logarithms']
  FROM topics WHERE slug = 'algorithm-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`(log n)^100`, as a power of 100 outgrows any power below 1$$, false),
  (1, $$Neither, as the two differ only by a constant factor in the end$$, false),
  (2, $$`n^0.01`, as any positive power of `n` outgrows any power of `log n`$$, true),
  (3, $$It depends on the base of the logarithm, which is not given here$$, false)
) AS v(position, text, is_correct);
