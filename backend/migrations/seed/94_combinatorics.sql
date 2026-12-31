INSERT INTO topics (slug, title, path, description) VALUES ('combinatorics', $$Combinatorics: counting and existence$$, ARRAY['Mathematics', 'Combinatorics'], $$Counting without listing, and proving that something must exist: sums and products, overcounting, binomial coefficients, bijections, double counting, inclusion-exclusion, recurrences, generating functions, invariants, pigeonhole, the probabilistic method, Ramsey's theorem and Hall's condition.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sum-or-product', 'easy',
         $$A menu has 4 soups and 6 sandwiches. You may order one soup or one sandwich, but not both. How do you count the possible orders?$$,
         $$Add when each result comes from exactly one of several separate groups. Multiply when you choose from every group: a soup together with a sandwich gives 4 times 6 meals.$$,
         'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#principle-sum',
         ARRAY['sum-rule', 'product-rule']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Multiply 4 by 6, because every soup can go with every sandwich$$, false),
  (1, $$Multiply 4 by 6, because there are two different kinds of dish$$, false),
  (2, $$Add 4 and 6, because every order is in exactly one of the two groups$$, true),
  (3, $$Add 4 and 6, then double it, because either kind may come first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ordered-or-not', 'easy',
         $$Which of these choices from a club of ten people must be counted as an ordered arrangement, not just as a set of people?$$,
         $$If the chair and the secretary swap places, the result is different, so the order counts. In the other three cases only who is chosen matters.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html#sec:combinations%20and%20permutations',
         ARRAY['permutations', 'combinations']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Three different people as chair, secretary and treasurer$$, true),
  (1, $$Three people to form a committee with equal roles$$, false),
  (2, $$Seven people to send home, so that three stay behind$$, false),
  (3, $$Three people who each get the same free ticket$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'divide-by-repeats', 'easy',
         $$You pick a team of three from ten people: 10 ways to pick the first, 9 the second and 8 the third. Why must you then divide `10 · 9 · 8` by 6?$$,
         $$Three people can be picked in 6 orders, and all 6 give the same team. Dividing is right only because every team is repeated equally often.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html#sec:combinations%20and%20permutations',
         ARRAY['overcounting', 'combinations']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only one in six of the counted teams has three different people$$, false),
  (1, $$Each team was counted together with six teams that overlap it$$, false),
  (2, $$Six of the teams were counted with the same person in them twice$$, false),
  (3, $$Each team was counted once for every order of its three members$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'choose-who-stays', 'easy',
         $$Why are there exactly as many ways to choose 3 people out of 10 as to choose 7 people out of 10?$$,
         $$Every group of 3 leaves behind exactly one group of 7, so the two kinds of group pair off perfectly. In symbols, `C(n, k) = C(n, n − k)`.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section01.03.html#thm:pascals%20triangle%20symmetry',
         ARRAY['binomial-coefficients', 'bijections']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both 3 and 7 are odd, so the two counts are built alike$$, false),
  (1, $$Choosing 3 people to go is the same as choosing 7 to stay$$, true),
  (2, $$The numbers 3 and 7 are close to 5, where all counts are equal$$, false),
  (3, $$Seven people can be picked in more orders, which makes up for it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shared-birthday-silence', 'easy',
         $$A room holds 367 people. By the pigeonhole principle, at least two of them share a birthday, because a year has at most 366 days. What else does this argument tell you about the birthdays?$$,
         $$The argument shows that a match exists without finding it. Proofs like this are called non-constructive.$$,
         'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=688',
         ARRAY['pigeonhole', 'existence']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly one day is shared, by exactly two people$$, false),
  (1, $$Nothing about who shares one, or on which day$$, true),
  (2, $$Any 366 of these people have different birthdays$$, false),
  (3, $$Every day of the year is somebody's birthday$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bars-between-bags', 'easy',
         $$You share 10 identical sweets among 3 different bags. To count the ways, you draw 10 stars in a row and place 2 bars among them. What do the bars do?$$,
         $$The stars before the first bar go in the first bag, those between the bars in the second, and the rest in the third. Every way of sharing matches one such row, so counting the ways means choosing where the 2 bars go.$$,
         'https://discrete.openmathbooks.org/dmoi4/sec_counting-multisets.html#subsec-representing-multisets-with-bit-strings',
         ARRAY['stars-and-bars', 'bijections']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They give the sweets a fixed order inside each bag$$, false),
  (1, $$They stand for the sweets that are left over$$, false),
  (2, $$They show which two of the bags must stay empty$$, false),
  (3, $$They mark where one bag ends and the next begins$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'order-of-the-parts', 'easy',
         $$Partitions and compositions both write a whole number as a sum of positive whole numbers. How do they differ?$$,
         $$`1 + 3` and `3 + 1` are two compositions of 4, but only one partition. In both, a number may be used more than once.$$,
         'https://en.wikipedia.org/wiki/Composition_(combinatorics)',
         ARRAY['partitions', 'compositions']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The order of the numbers matters in a composition only$$, true),
  (1, $$The order of the numbers matters in a partition only$$, false),
  (2, $$A composition may not use the same number twice$$, false),
  (3, $$A partition may not use the same number twice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'double-counting-idea', 'easy',
         $$How does a proof by double counting show that two formulas are equal?$$,
         $$Both formulas give the size of the same set, so they must agree. The skill lies in finding a set that can be counted in two natural ways.$$,
         'https://en.wikipedia.org/wiki/Double_counting_(proof_technique)',
         ARRAY['double-counting', 'proofs']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It counts the same set again to check for mistakes$$, false),
  (1, $$It tests both formulas on small numbers to find a pattern$$, false),
  (2, $$It counts one set in two ways, once for each formula$$, true),
  (3, $$It counts every element twice and then divides by two$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pascal-one-person', 'medium',
         $$`C(n, k)` is the number of teams of `k` people chosen from `n`. Ana is one of the `n`, and `1 ≤ k < n`. The rule `C(n, k) = C(n−1, k−1) + C(n−1, k)` splits the teams of `k` into two kinds. Which teams does `C(n−1, k−1)` count?$$,
         $$If Ana is in, you still need `k − 1` of the other `n − 1` people. If she is out, you need all `k` from the others, which gives the second term.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html#thm:pascal%20identity',
         ARRAY['binomial-coefficients', 'pascal']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Those with everybody except Ana$$, false),
  (1, $$Those that leave Ana out$$, false),
  (2, $$Those with fewer than `k` people$$, false),
  (3, $$Those that include Ana$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'at-least-one-overcount', 'medium',
         $$You count the 8-character passwords of letters and digits that contain at least one digit. You choose a place for a digit, choose the digit, then fill the other seven places with any letters or digits. What goes wrong?$$,
         $$A password with three digits is counted three times, once for each digit that could be the chosen one. It is safer to count all passwords and take away those with no digit.$$,
         'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=684',
         ARRAY['overcounting', 'complement']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Passwords with exactly one digit are never counted$$, false),
  (1, $$Passwords with several digits are counted more than once$$, true),
  (2, $$Passwords that begin with a letter are never counted$$, false),
  (3, $$Passwords with no digit at all are counted as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'triple-overlap-zero', 'medium',
         $$To count the elements that lie in at least one of three finite sets, you add the three sizes and subtract the sizes of the three pairwise overlaps. Why must you then add the size of the triple overlap?$$,
         $$So far these elements count for nothing: plus three, minus three. Adding them back once makes every element count exactly once, which is the aim of inclusion-exclusion.$$,
         'https://en.wikipedia.org/wiki/Inclusion%E2%80%93exclusion_principle',
         ARRAY['inclusion-exclusion']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its elements were added twice and then subtracted three times$$, false),
  (1, $$Its elements lie outside all three of the pairwise overlaps$$, false),
  (2, $$Its elements were added three times and subtracted three times$$, true),
  (3, $$Its elements were added three times and subtracted only twice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stairs-last-move', 'medium',
         $$You climb `n` stairs, taking 1 or 2 at a time, and `s(n)` is the number of ways to do it. Why is `s(n) = s(n−1) + s(n−2)` for `n ≥ 3`?$$,
         $$Before a last move of 1 you have climbed `n − 1` stairs, and before a last move of 2 you have climbed `n − 2`. Many recurrences come from splitting the cases by the first or the last step.$$,
         'https://en.wikipedia.org/wiki/Fibonacci_sequence#Mathematics',
         ARRAY['recurrences', 'sum-rule']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The last move is either a 1 or a 2, and never both$$, true),
  (1, $$Each stair can be reached only from the one below it$$, false),
  (2, $$Every climb uses as many moves of 1 as moves of 2$$, false),
  (3, $$A climb of `n−1` stairs is followed by one of `n−2`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exponents-add', 'medium',
         $$In `A(x)`, the coefficient of `xⁿ` is the number of ways to pick `n` apples. `B(x)` does the same for bananas. Why does the product `A(x) · B(x)` count the mixed baskets with `n` pieces of fruit?$$,
         $$A term `xᵏ` for the apples times a term `xⁿ⁻ᵏ` for the bananas gives `xⁿ`. Multiplying out therefore adds up the cases for every `k`, which is just how you would count them by hand.$$,
         'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=746',
         ARRAY['generating-functions']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exponents add, so `xⁿ` gathers every split of `n` into apples and bananas$$, true),
  (1, $$Exponents multiply, so `xⁿ` pairs each single apple with each banana$$, false),
  (2, $$Coefficients multiply in place, so `xⁿ` needs `n` apples and `n` bananas$$, false),
  (3, $$Setting `x` equal to 1 turns the product into the number of pieces$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'catalan-first-bracket', 'medium',
         $$A string of brackets is balanced, such as `(()())()`, and the empty string also counts as balanced. You find the bracket that closes the very first one. How does this split any balanced string that is not empty?$$,
         $$Trying every way to divide the remaining pairs between the two strings gives the rule for the Catalan numbers 1, 1, 2, 5, 14 and so on. A binary tree splits into a left and a right subtree in the same way, so the same numbers count binary trees.$$,
         'https://en.wikipedia.org/wiki/Catalan_number#First_proof',
         ARRAY['catalan', 'recurrences']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Into a balanced string inside that pair, with nothing after it$$, false),
  (1, $$Into a balanced string after that pair and an unbalanced one inside$$, false),
  (2, $$Into one balanced string inside that pair and one after it$$, true),
  (3, $$Into two balanced strings that have the same length$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rub-out-an-edge', 'medium',
         $$A connected graph is drawn in the plane without crossings. Its faces are the regions of the plane between the edges, including the outer one. You rub out one edge that lies on a cycle. What happens to the faces?$$,
         $$The edge had a different face on each side, and these now join. Edges and faces both drop by one, so `V − E + F` stays the same, and repeating this until a tree is left proves Euler's formula.$$,
         'https://en.wikipedia.org/wiki/Planar_graph#Euler%27s_formula',
         ARRAY['euler-formula', 'planar-graphs']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two next to the edge both vanish, so there are two fewer$$, false),
  (1, $$Two of them merge, so there is one fewer$$, true),
  (2, $$One of them splits, so there is one more$$, false),
  (3, $$Their number stays the same, but the graph falls apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'factorial-overtakes', 'medium',
         $$For small `n`, `100ⁿ` is far larger than `n!`. Why does `n!` still overtake it in the end?$$,
         $$Going from `n` to `n + 1` multiplies `100ⁿ` by 100 but `n!` by `n + 1`, which has no limit. In the same way, `n!` finally beats `cⁿ` for every fixed number `c`.$$,
         'https://www.jirka.org/ra/html/sec_factslimsseqs.html#sec_factslimsseqs-6-12',
         ARRAY['growth', 'factorials']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From `n = 100` on, `100ⁿ` no longer grows from step to step$$, false),
  (1, $$For large `n`, `n!` is a product of more factors than `100ⁿ`$$, false),
  (2, $$For large `n`, `n!` doubles at each step, but `100ⁿ` does not$$, false),
  (3, $$From `n = 100` on, each step multiplies `n!` by more than 100$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cups-stay-odd', 'medium',
         $$Seven cups stand upside down. Each move turns over exactly two cups. Why can you never get all seven the right way up?$$,
         $$A move changes the number of upside-down cups by 2, by −2 or not at all, so an odd number stays odd and never becomes 0. A property that no move can change is called an invariant.$$,
         'https://en.wikipedia.org/wiki/Three_cups_problem#Proof_of_impossibility',
         ARRAY['invariants', 'parity']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of upside-down cups can only go up$$, false),
  (1, $$The same two cups have to be turned over each time$$, false),
  (2, $$The number of upside-down cups always stays odd$$, true),
  (3, $$The number of upside-down cups never changes at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'odd-and-even-subsets', 'hard',
         $$A finite set has at least one element. Why does it always have exactly as many subsets of even size as subsets of odd size?$$,
         $$Fix one element: put it in if it is missing, and take it out if it is there. This changes the size by one and undoes itself, so it is a perfect pairing. Taking complements pairs even with odd only when the whole set has odd size.$$,
         'https://arxiv.org/pdf/2108.04902#page=87',
         ARRAY['bijections', 'parity']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There are equally many subsets of every size, and sizes alternate$$, false),
  (1, $$Adding or removing one fixed element pairs even subsets with odd ones$$, true),
  (2, $$Taking the complement always pairs even subsets with odd ones$$, false),
  (3, $$The sizes from 0 up to the full size include as many even as odd numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'colours-balance-only', 'hard',
         $$A domino covers two neighbouring squares of a chessboard, which are always one black and one white. A region made of chessboard squares has equally many black and white squares. What does this tell you about covering it exactly with dominoes?$$,
         $$Unequal colours prove that a covering is impossible, as for a chessboard without two opposite corners. Equal colours only remove this one obstacle: the shape of the region may still make it impossible.$$,
         'https://en.wikipedia.org/wiki/Mutilated_chessboard_problem#Gomory%27s_theorem',
         ARRAY['colouring', 'invariants']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing certain: it may or may not be possible$$, true),
  (1, $$It is possible, because the colours balance$$, false),
  (2, $$It is possible if the region is all in one piece$$, false),
  (3, $$It is impossible unless the region is a rectangle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'most-wins-still-beaten', 'hard',
         $$In a tournament, everyone plays everyone else once and there are no draws. No one has more wins than Ana, yet Ben beat Ana. What must be true?$$,
         $$Otherwise Ben would have beaten everyone whom Ana beat, and Ana as well, so he would have more wins than she has. Taking a largest or smallest case and showing that nothing can beat it is the extremal principle.$$,
         'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=464',
         ARRAY['extremal-principle', 'tournaments']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ben beat everybody whom Ana beat$$, false),
  (1, $$Ben lost to everybody whom Ana beat$$, false),
  (2, $$Ben has as many wins as Ana$$, false),
  (3, $$Ana beat somebody who beat Ben$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'average-below-one', 'hard',
         $$You colour the edges of a finite graph red or blue at random. On average, a colouring has 0.75 triangles with all edges in one colour. What does this prove?$$,
         $$The number of such triangles is a whole number. If every colouring had at least one, the average would be at least 1. This is the probabilistic method: it shows that something exists without building it.$$,
         'https://en.wikipedia.org/wiki/Probabilistic_method#First_example',
         ARRAY['probabilistic-method', 'existence']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No colouring has more than one such triangle$$, false),
  (1, $$At least one colouring has no such triangle$$, true),
  (2, $$Exactly one colouring has no such triangle$$, false),
  (3, $$More than half of the colourings have no such triangle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ramsey-order-unavoidable', 'hard',
         $$You join every two of `n` points by a line that is either red or blue. Call a group of points uniform if all the lines between them have the same colour. What does Ramsey's theorem say for every `k`?$$,
         $$Complete disorder is impossible: a large enough structure always contains an orderly part. You cannot name the colour in advance, because all the lines might be blue. For `k = 3`, six points are enough.$$,
         'https://en.wikipedia.org/wiki/Ramsey%27s_theorem',
         ARRAY['ramsey', 'existence']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `n` is large enough, every colouring has a uniform group of `k`$$, true),
  (1, $$If `n` is large enough, every colouring has a red uniform group of `k`$$, false),
  (2, $$If `n` is large enough, some colouring has no uniform group of `k`$$, false),
  (3, $$If `n` is at least `k`, every colouring has a uniform group of `k`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hall-every-group', 'hard',
         $$Each of several applicants is suited to some of the jobs on offer. Which condition holds exactly when everyone can be given a suitable job, with a different job for each?$$,
         $$If three people are between them suited to only two jobs, one of them must miss out, even if every pair looks fine. Hall's theorem says that such a shortage is the only thing that can go wrong.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section04.01.html#thm:halls%20theorem',
         ARRAY['hall', 'matching']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every two of them are suited, between them, to at least two jobs$$, false),
  (1, $$Each job suits someone, and there are enough jobs for everyone$$, false),
  (2, $$Each is suited to some job, and there are enough jobs for everyone$$, false),
  (3, $$Every group of them is suited, between them, to at least as many jobs$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'symmetric-colourings', 'hard',
         $$You colour each corner of a square red or blue, which gives 16 colourings. Colourings that differ only by a rotation now count as one. Why is the answer not 16 divided by the 4 rotations (including no turn)?$$,
         $$An all-red square looks the same after every turn, so it is in a group of one instead of four. Burnside's lemma deals with this: the answer is the average, over the rotations, of the number of colourings that each one leaves unchanged.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section06.02.html#sec:burnside',
         ARRAY['burnside', 'overcounting']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some rotations do the same to every colouring, so there are fewer than four$$, false),
  (1, $$Some colourings have more than four rotations, so their groups are larger$$, false),
  (2, $$Some colourings look the same after a turn, so their groups are smaller$$, true),
  (3, $$Some rotations change the number of red corners, so they do not count$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hats-settle', 'hard',
         $$`n` people throw their hats in a pile, and each takes one at random. What happens to the chance that nobody gets their own hat as `n` grows?$$,
         $$Each person's chance of a match is `1/n`, and there are `n` people, so the average number of matches is 1 however large `n` is. The two effects balance, and the chance tends to `1/e`, about 0.37.$$,
         'https://www.whitman.edu/mathematics/cgt_online/book/section02.02.html#sec:derangements',
         ARRAY['derangements', 'inclusion-exclusion']
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It falls towards 0%: with more people, some match becomes certain$$, false),
  (1, $$It settles near 37%: more people, but a smaller chance of a match for each$$, true),
  (2, $$It rises towards 100%: each person's own hat gets harder to find$$, false),
  (3, $$It keeps swinging between two values, one for odd `n` and one for even$$, false)
) AS v(position, text, is_correct);
