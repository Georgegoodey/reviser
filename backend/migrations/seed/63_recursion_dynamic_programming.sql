INSERT INTO topics (slug, title, path, description) VALUES ('recursion-dynamic-programming', $$Recursion and dynamic programming$$, ARRAY['Computer science', 'Algorithms and data structures'], $$Ways to solve a problem through smaller versions of itself: base cases and the call stack, divide and conquer, memoisation, dynamic programming from the top down and the bottom up, greedy choices and how to prove them, and backtracking.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'base-case-meaning', 'easy',
         $$What is a base case of a recursive function?$$,
         $$Every chain of recursive calls must reach a base case, or the calls never end. For a factorial, the usual base case is `0! = 1`.$$,
         'https://en.wikipedia.org/wiki/Recursion_(computer_science)#Base_case',
         ARRAY['recursion', 'definitions']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first input that the function is called with$$, false),
  (1, $$The largest input that the function can handle$$, false),
  (2, $$An input that it answers without calling itself$$, true),
  (3, $$An input that makes the function report an error$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unfinished-calls-on-stack', 'easy',
         $$A recursive function usually calls itself before it has finished its own work. Where are the details of the unfinished calls kept?$$,
         $$Each unfinished call has a frame on the stack, with its local variables and the place to return to. Very deep recursion can use up the stack, which is a stack overflow.$$,
         'https://en.wikipedia.org/wiki/Call_stack#Structure',
         ARRAY['recursion', 'call-stack']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the base case$$, false),
  (1, $$In the return value$$, false),
  (2, $$On the call stack$$, true),
  (3, $$In a sorted table$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'memoisation-meaning', 'easy',
         $$What does memoisation do?$$,
         $$When the function is called again with the same input, the stored result is returned at once. This trades memory for time.$$,
         'https://en.wikipedia.org/wiki/Memoization#Overview',
         ARRAY['memoisation', 'definitions']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stores the result for each input and reuses it$$, true),
  (1, $$It replaces slow recursive calls with quick estimates$$, false),
  (2, $$It runs several recursive calls at the same time$$, false),
  (3, $$It deletes results as soon as they have been used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'divide-and-conquer-steps', 'easy',
         $$What are the steps of a divide and conquer algorithm?$$,
         $$The parts are smaller versions of the same problem and are normally solved by recursion. Merge sort is a well-known example.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/book/01-recursion.pdf#page=11',
         ARRAY['divide-and-conquer']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Split the problem, solve the parts, combine their answers$$, true),
  (1, $$Guess an answer, test it, and improve it until it is right$$, false),
  (2, $$Solve the easy part, skip the hard part, estimate the rest$$, false),
  (3, $$Sort the input, remove duplicates, and search what is left$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-meaning', 'easy',
         $$How does a greedy algorithm build its answer?$$,
         $$This makes greedy algorithms simple and often fast. For many problems, though, the best-looking step does not lead to the best answer.$$,
         'https://en.wikipedia.org/wiki/Greedy_algorithm',
         ARRAY['greedy', 'definitions']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It tries every option at each step and keeps the best full answer$$, false),
  (1, $$It takes a random option at each step and then repeats the whole run$$, false),
  (2, $$It takes the best-looking option at each step and never goes back$$, true),
  (3, $$It solves all the smaller problems first and stores their answers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backtracking-dead-end', 'easy',
         $$A backtracking algorithm finds that its partial answer can never be completed. What does it do?$$,
         $$It keeps the earlier choices and steps back only as far as it must. If a choice has no options left, it steps back to the choice before that.$$,
         'https://web.stanford.edu/class/cs106x/res/handouts/11-Recursive-Backtracking-I.pdf#page=1',
         ARRAY['backtracking']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It starts again with an empty answer$$, false),
  (1, $$It returns the partial answer as it is$$, false),
  (2, $$It relaxes the rules until the answer fits$$, false),
  (3, $$It undoes the last choice and tries another$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'naive-fibonacci-repeats', 'easy',
         $$A function finds the `n`th Fibonacci number by calling itself for the two numbers before it, and stores nothing. Why is it so slow for large `n`?$$,
         $$The two calls overlap: both need most of the same smaller numbers. The number of calls grows exponentially, although there are only about `n` different numbers to find.$$,
         'https://en.wikipedia.org/wiki/Dynamic_programming#Fibonacci_sequence',
         ARRAY['overlapping-subproblems', 'recursion']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has to sort the earlier numbers at each step$$, false),
  (1, $$It works out the same numbers again and again$$, true),
  (2, $$It never reaches a number that it knows directly$$, false),
  (3, $$It keeps every earlier number in memory at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trust-smaller-calls', 'easy',
         $$You are checking that a recursive function is correct. It handles its base case correctly. What may you assume about its calls on smaller inputs?$$,
         $$This is proof by induction: if smaller inputs are handled correctly, you only have to check that the current step uses the answers properly. There is no need to follow every call in your head.$$,
         'https://en.wikipedia.org/wiki/Recursion_(computer_science)#Recursive_case',
         ARRAY['recursion', 'correctness']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That they return the correct answers$$, true),
  (1, $$That they take no time at all to run$$, false),
  (2, $$That each of them is made only once$$, false),
  (3, $$That none of them needs a base case$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bottom-up-versus-top-down', 'medium',
         $$How does bottom-up dynamic programming differ from recursion with memoisation?$$,
         $$Both solve each subproblem once and reuse its result. Memoisation starts at the top and fills in results as calls need them, while bottom-up chooses the order in advance and avoids deep recursion.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/9eb3e9a51a7b5b60b0f67c2277f8b0ee_MIT6_006S20_lec15.pdf#page=3',
         ARRAY['dynamic-programming', 'memoisation']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It starts with the full problem and splits it when needed$$, false),
  (1, $$It stores no results, so it uses no more than a few variables$$, false),
  (2, $$It finds a rough answer first and then improves it in rounds$$, false),
  (3, $$It solves the smallest subproblems first, usually in loops$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-sort-no-overlap', 'medium',
         $$Why would memoisation not speed up merge sort on a list of distinct items?$$,
         $$Each call sorts its own part of the list. Storing results helps only when the same subproblem comes up again, which is what separates dynamic programming from plain divide and conquer.$$,
         'https://en.wikipedia.org/wiki/Dynamic_programming#Computer_science',
         ARRAY['overlapping-subproblems', 'divide-and-conquer']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its subproblems are lists, and only single numbers can be stored$$, false),
  (1, $$Its recursion is too shallow to gain anything from stored results$$, false),
  (2, $$Its subproblems overlap, so the stored results would be wrong$$, false),
  (3, $$Its subproblems are all different, so no result is needed twice$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'optimal-substructure-meaning', 'medium',
         $$What does it mean that a problem has optimal substructure?$$,
         $$For example, any stretch of a shortest route is itself a shortest route between its ends. Smaller parts that come up many times are a separate property, called overlapping subproblems.$$,
         'https://en.wikipedia.org/wiki/Optimal_substructure',
         ARRAY['dynamic-programming', 'optimal-substructure']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same smaller parts come up many times while it is being solved$$, false),
  (1, $$A best solution can be built from best solutions to smaller parts$$, true),
  (2, $$A best solution is found by always taking the largest part first$$, false),
  (3, $$Every smaller part of the problem has exactly one best solution$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'largest-coin-first', 'medium',
         $$To pay an amount exactly with as few coins as possible, you always take the largest coin that still fits. When does this give the fewest coins?$$,
         $$It works for many real currencies. With coins 1, 3 and 4, however, it pays 6 as 4 + 1 + 1, while 3 + 3 needs only two coins.$$,
         'https://en.wikipedia.org/wiki/Change-making_problem#Greedy_method',
         ARRAY['greedy']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For every set of coin values that includes a 1$$, false),
  (1, $$For some sets of coin values, but not for all$$, true),
  (2, $$For every set, because large coins cover more$$, false),
  (3, $$For no set at all, except by lucky chance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dp-running-time', 'medium',
         $$How do you usually estimate the running time of a dynamic programming algorithm?$$,
         $$Each subproblem is solved once. The work on it is counted without the smaller subproblems, because their results are simply looked up.$$,
         'https://ocw.mit.edu/courses/6-006-introduction-to-algorithms-spring-2020/28461a74f81101874a13d9679a40584d_MIT6_006S20_lec16.pdf#page=1',
         ARRAY['dynamic-programming', 'running-time']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of subproblems times the work on each one$$, true),
  (1, $$The number of subproblems times the depth of the recursion$$, false),
  (2, $$The number of possible solutions times the work to check one$$, false),
  (3, $$Two to the power of the number of different subproblems$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'earliest-finish-first', 'medium',
         $$You want to attend as many talks as possible, and no two may overlap. You repeatedly pick one of the talks that still fit. Which rule always gives the largest number?$$,
         $$Finishing as early as possible leaves the most time for the rest. The first talk to start may last all day, and a short talk may block two others.$$,
         'https://en.wikipedia.org/wiki/Interval_scheduling#Unweighted',
         ARRAY['greedy', 'scheduling']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Pick the talk that starts first$$, false),
  (1, $$Pick the talk that finishes first$$, true),
  (2, $$Pick the shortest talk$$, false),
  (3, $$Pick the talk that overlaps the fewest others$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prune-partial-answers', 'medium',
         $$Why can backtracking be much faster than building every complete candidate and testing each one?$$,
         $$The earlier a hopeless partial answer is spotted, the more work is saved. If nothing can be rejected early, backtracking is no better than trying everything.$$,
         'https://en.wikipedia.org/wiki/Backtracking#Usage_considerations',
         ARRAY['backtracking', 'pruning']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Storing each tested candidate means that none is ever tested twice$$, false),
  (1, $$Rejecting a partial answer skips every candidate that extends it$$, true),
  (2, $$Looking at the best candidates first means the rest can be ignored$$, false),
  (3, $$Building one step at a time makes the number of candidates smaller$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tail-call-meaning', 'medium',
         $$What makes a recursive call a tail call?$$,
         $$The place in the text does not decide it: `return n * f(n - 1)` still has to multiply afterwards. Some languages reuse the stack frame for tail calls, so the recursion needs only constant stack space.$$,
         'https://en.wikipedia.org/wiki/Tail_call#Description',
         ARRAY['recursion', 'tail-calls']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The call is written on the last line of the function$$, false),
  (1, $$The call is the one that reaches the base case$$, false),
  (2, $$The caller has nothing left to do after the call returns$$, true),
  (3, $$The caller makes the call only once for each input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'knapsack-take-or-leave', 'medium',
         $$You choose whole items, each at most once, to get the most value within a weight limit. Which two results does the usual dynamic programming solution compare for each item?$$,
         $$If you take the item, its value is added to the best result for the weight that is left. If you leave it, the limit stays the same. Both cases use only the earlier items.$$,
         'https://cp-algorithms.com/dynamic_programming/knapsack.html#explanation',
         ARRAY['dynamic-programming', 'knapsack']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value of the item and the value of the next item in the list$$, false),
  (1, $$The weight of the item and the total weight chosen up to now$$, false),
  (2, $$The best value of the lighter items and that of the heavier ones$$, false),
  (3, $$The best value with the item and the best value without it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'state-summarises-past', 'hard',
         $$You want to know whether some of the numbers in a list add up to exactly 100. A recursive program goes through the list and decides whether to take each number. Besides its place in the list, what does each call need to know about the choices already made?$$,
         $$Two sets of choices with the same total leave exactly the same task, so nothing more is needed. Passing on every number taken would make the same task look different each time, and stored results could not be reused.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/book/02-backtracking.pdf#page=10',
         ARRAY['dynamic-programming', 'state']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every number taken so far, in the order they were taken$$, false),
  (1, $$The total taken so far, but not which numbers make it up$$, true),
  (2, $$Nothing, as a call never depends on the choices before it$$, false),
  (3, $$The last number taken, as the older ones no longer matter$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exchange-argument', 'hard',
         $$How does an exchange argument prove that a greedy algorithm gives a best solution?$$,
         $$Take the first place where a best solution differs from the greedy one, and swap in the greedy choice. If this never makes it worse, repeating it shows that the greedy solution is also a best one.$$,
         'https://en.wikipedia.org/wiki/Greedy_algorithm#Correctness',
         ARRAY['greedy', 'correctness']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It compares the greedy solution with every other possible solution$$, false),
  (1, $$It swaps parts of the greedy solution until no swap can improve it$$, false),
  (2, $$It shows that each greedy choice gives the largest gain at that step$$, false),
  (3, $$It turns a best solution into the greedy one without making it worse$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-fails-for-whole-items', 'hard',
         $$You fill a bag that has a weight limit, taking items with the highest value per kilogram first. This is best if items can be cut. Why can it fail when items must be taken whole?$$,
         $$With items that can be cut, part of the next item can fill the space that is left. With whole items, two items of slightly lower value per kilogram may fill it better and be worth more in total.$$,
         'https://www.cs.ucdavis.edu/~bai/ECS122A/Notes/Knapsack.pdf#page=20',
         ARRAY['greedy', 'knapsack']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can choose items whose total weight is more than the limit$$, false),
  (1, $$It can choose the same item twice, when only one is available$$, false),
  (2, $$It can leave space unused that another choice of items would fill$$, true),
  (3, $$It can no longer tell which item has the most value per kilogram$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-rows-lose-the-path', 'hard',
         $$A dynamic programming table is filled row by row, and each row depends only on the row above. To save memory, you keep only two rows. What do you lose?$$,
         $$The last row still gives the correct best value. To list the actual choices, you normally walk back through the whole table, or through choices stored with it. Cleverer methods can recover them in little memory.$$,
         'https://en.wikipedia.org/wiki/Longest_common_subsequence#Reduce_the_required_space',
         ARRAY['dynamic-programming', 'space']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An easy way to trace which choices led to the best value$$, true),
  (1, $$The best value itself, which becomes only an estimate$$, false),
  (2, $$The speed, as each row must now be worked out many times$$, false),
  (3, $$The freedom to choose the values in the first row$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-row-knapsack-order', 'hard',
         $$A knapsack program, in which each item can be used at most once, keeps one row with the best value for each weight limit. It updates the row in place for each item. Why must it go from the largest limit down to the smallest?$$,
         $$Each update reads the entry for a smaller limit. Going down, that entry does not include the current item yet. Going up, it may already include it, which is right only when items can be reused.$$,
         'https://cp-algorithms.com/dynamic_programming/knapsack.html#explanation',
         ARRAY['dynamic-programming', 'knapsack']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Going upwards could leave out the heaviest of the items$$, false),
  (1, $$Going upwards could take the total over the weight limit$$, false),
  (2, $$Going upwards could stop before the last item is reached$$, false),
  (3, $$Going upwards could count the same item more than once$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'memoising-impure-functions', 'hard',
         $$When can memoising a function make a program give wrong results?$$,
         $$The stored result is reused whenever the inputs match. If the function also reads the clock or a variable that changes, the stored result may be out of date. Side effects would be skipped too.$$,
         'https://en.wikipedia.org/wiki/Memoization#Overview',
         ARRAY['memoisation']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When it is called many times with exactly the same inputs$$, false),
  (1, $$When it calls itself more than once for each of its inputs$$, false),
  (2, $$When its result depends on something other than its inputs$$, true),
  (3, $$When it takes much longer for some inputs than for others$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'three-products-not-four', 'hard',
         $$Multiplying two long numbers by halves takes four products of half-length numbers. Karatsuba found a way with only three, plus a few additions. Why does this save far more than a quarter of the work on very long numbers?$$,
         $$Each of the three products is itself split into three, and so on. After `k` levels there are `3^k` products and not `4^k`, so the growth rate falls from `n^2` to about `n^1.58`.$$,
         'https://en.wikipedia.org/wiki/Karatsuba_algorithm#Time_complexity_analysis',
         ARRAY['divide-and-conquer', 'multiplication']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The recursion has only half as many levels as it had before$$, false),
  (1, $$The additions replace all the products at the lower levels$$, false),
  (2, $$The numbers in the three products are shorter than half-length$$, false),
  (3, $$The saving is made again at every level of the recursion$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'huffman-joins-rarest', 'hard',
         $$Huffman's algorithm gives each symbol a string of bits, using a tree in which deeper symbols get longer codes. It starts by joining the two rarest symbols. Why is this greedy step safe?$$,
         $$If a more common symbol were at the deepest level, swapping it with a rarer one could not make the text longer. So nothing is lost by joining the two rarest and then treating them as one symbol.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/book/04-greedy.pdf#page=10',
         ARRAY['greedy', 'huffman-coding']
  FROM topics WHERE slug = 'recursion-dynamic-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some best tree has those two side by side at the deepest level$$, true),
  (1, $$Every best tree has those two directly below its root node$$, false),
  (2, $$Those two together always make up less than half of the text$$, false),
  (3, $$Those two never appear next to each other in the text itself$$, false)
) AS v(position, text, is_correct);
