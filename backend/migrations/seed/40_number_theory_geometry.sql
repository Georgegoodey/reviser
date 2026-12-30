INSERT INTO topics (slug, title, path, description) VALUES ('number-theory-geometry', $$Primes, sumsets and sphere packing$$, ARRAY['Mathematics', 'Number theory and geometry'], $$Divisibility, modular arithmetic, prime counting and its error terms, sums and differences of sets, doubling, cap sets, pigeonhole and double counting arguments, unit distances, and the density of lattice and sphere packings.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'primes-thin-out', 'easy',
         $$How does the share of primes among the numbers near `x` change as `x` grows?$$,
         $$The share near `x` is about `1 / log x`, which falls very slowly. There are still infinitely many primes.$$,
         'https://t5k.org/howmany.html#3',
         ARRAY['prime-number-theorem', 'estimates']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays about the same at every size$$, false),
  (1, $$It reaches 0 at some point, after which there are no primes$$, false),
  (2, $$It slowly shrinks towards 0, but primes never run out$$, true),
  (3, $$It slowly grows, as larger numbers have more digits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'primitive-set-example', 'easy',
         $$A set of integers greater than 1 is called primitive if no element divides another. Which of these sets is primitive?$$,
         $$None of 6, 10 and 15 divides another, even though every pair shares a factor. In the other sets 3 divides 9, 5 divides 35, and 10 divides 30.$$,
         'https://arxiv.org/html/2202.02384v4',
         ARRAY['divisibility', 'primitive-sets']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`{2, 3, 9}`$$, false),
  (1, $$`{6, 10, 15}`$$, true),
  (2, $$`{5, 7, 35}`$$, false),
  (3, $$`{10, 15, 30}`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fermat-little-use', 'easy',
         $$Fermat's little theorem says that `a^(p−1)` leaves remainder 1 on division by the prime `p`, if `p` does not divide `a`. How does this help you find the remainder of a huge power of `a`?$$,
         $$Multiplying by `a^(p−1)` is the same as multiplying by 1. So only the remainder of the exponent on division by `p − 1` matters.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=286',
         ARRAY['modular-arithmetic', 'fermat-little-theorem']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every power of `a` leaves remainder 1, so nothing has to be worked out$$, false),
  (1, $$The remainder of `a^n` is always the same as the remainder of `a · n`, a small number$$, false),
  (2, $$The power can be split into prime factors, which are easy to divide$$, false),
  (3, $$The remainders repeat every `p − 1` powers, so the exponent can be made small$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'when-integer-solution-exists', 'medium',
         $$`a` and `b` are positive integers. When does `a·x + b·y = c` have a solution in integers, with negative values allowed?$$,
         $$Every sum `a·x + b·y` is a multiple of the greatest common divisor, and every multiple of it can be reached.$$,
         'https://crypto.stanford.edu/pbc/notes/numbertheory/euclid.html',
         ARRAY['gcd', 'divisibility']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly when the greatest common divisor of `a` and `b` divides `c`$$, true),
  (1, $$Exactly when `a` and `b` have no common factor above 1$$, false),
  (2, $$Exactly when `c` is at least as large as `a + b`$$, false),
  (3, $$Exactly when `a` divides `c` or `b` divides `c`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inclusion-exclusion-reason', 'medium',
         $$To count the numbers up to 1,000 that are divisible by 2 or 3, you add the multiples of 2 to the multiples of 3, then subtract the multiples of 6. Why subtract?$$,
         $$A multiple of 6 is a multiple of both 2 and 3, so it appears in both lists. Subtracting it once leaves it counted once.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=591',
         ARRAY['inclusion-exclusion', 'sieves']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They were not counted at all$$, false),
  (1, $$They were counted twice$$, true),
  (2, $$They are not divisible by 3$$, false),
  (3, $$They are never prime$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'when-cancelling-is-safe', 'medium',
         $$`a·b` and `a·c` leave the same remainder on division by `n`. When does it always follow that `b` and `c` leave the same remainder too?$$,
         $$For example, `2·1` and `2·4` leave the same remainder on division by 6, but 1 and 4 do not. The shared factor 2 has absorbed part of the 6.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=281',
         ARRAY['modular-arithmetic', 'dropped-hypotheses']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whenever `a` is not a multiple of `n`$$, false),
  (1, $$Whenever `a` is smaller than `n`$$, false),
  (2, $$When `a` and `n` have no common factor above 1$$, true),
  (3, $$Whenever `a`, `b` and `c` are all smaller than `n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'odd-part-pigeonhole', 'hard',
         $$Every number from 1 to `2n` is an odd number times a power of 2. Why must any `n + 1` of these numbers include two where one divides the other?$$,
         $$With the same odd part, the two differ only by a power of 2, so the smaller divides the larger. This is the pigeonhole principle.$$,
         'https://courses.grainger.illinois.edu/cs173/su2024/ALL-lectures/Lectures/functions4.html',
         ARRAY['pigeonhole', 'primitive-sets']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two of them are neighbours, and one of any two neighbours is always an even number$$, false),
  (1, $$Two of them share the same odd part, as only `n` odd numbers are available$$, true),
  (2, $$Two of them are even, and even numbers always divide each other$$, false),
  (3, $$One of them must be 1, and 1 divides every other number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zeros-control-prime-error', 'hard',
         $$The zeros of the Riemann zeta function describe how far the count of primes strays from its smooth estimate. What would a zero with a larger real part mean?$$,
         $$A zero with real part `s` contributes a wave of size about `x^s`. The Riemann hypothesis says that the real part is never above 1/2, which keeps the error as small as possible.$$,
         'https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/',
         ARRAY['zeta-zeros', 'error-terms']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A smaller error in the estimate$$, false),
  (1, $$A stretch of numbers without primes$$, false),
  (2, $$A larger error in the estimate$$, true),
  (3, $$An end to the list of primes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ratio-is-not-difference', 'hard',
         $$The prime number theorem says that the number of primes up to `x`, divided by `x / log x`, gets closer and closer to 1. What does this not tell you?$$,
         $$Two quantities can have a ratio near 1 while the gap between them grows without limit, like `x` and `x + √x`. Bounds on the gap are a separate and harder question.$$,
         'https://t5k.org/howmany.html#pnt',
         ARRAY['prime-number-theorem', 'error-terms']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the difference between the two stays small$$, true),
  (1, $$That there are infinitely many primes$$, false),
  (2, $$That primes become rarer on average$$, false),
  (3, $$That the two agree to within 1% once `x` is large enough$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-sumset-structure', 'easy',
         $$`A` is a large finite set of integers, and `A + A` is the set of all sums of two of its elements. What does it suggest if `A + A` is only about twice as large as `A`?$$,
         $$With even spacing, many different pairs have the same sum, so few new numbers appear. In a random set, nearly every pair gives a new sum.$$,
         'https://yufeizhao.com/gtacbook/7.pdf#page=3',
         ARRAY['sumsets', 'doubling']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`A` was picked at random from a wide range$$, false),
  (1, $$`A` contains only prime numbers$$, false),
  (2, $$`A` has hardly any pairs of numbers with the same sum$$, false),
  (3, $$`A` is close to a run of evenly spaced numbers$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'xor-dependent-vector', 'easy',
         $$Bit vectors are added with XOR, and the span of a set is everything you can make by adding its members. The vector `c` is the XOR of `a` and `b`. What does adding `c` to the set `{a, b}` do to the span?$$,
         $$Anything made with `c` can be made with `a` and `b` instead. Only a vector from outside the span makes it larger, and then it doubles.$$,
         'https://textbooks.math.gatech.edu/ila/linear-independence.html#linindep-increasing-span',
         ARRAY['subspaces', 'span']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, as `c` was already in it$$, true),
  (1, $$It doubles the number of vectors$$, false),
  (2, $$It adds exactly one vector$$, false),
  (3, $$It adds `c` and removes `a` and `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'more-differences-than-sums', 'easy',
         $$For two different numbers, `a + b` equals `b + a`, but `a − b` is not `b − a`. What does this suggest about all the sums and all the differences you can form from a typical set of numbers?$$,
         $$A pair gives one sum but two differences. It is only a tendency: there are special sets with more sums than differences.$$,
         'https://arxiv.org/abs/math/0608131',
         ARRAY['sumsets', 'difference-sets']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There are usually more sums than differences$$, false),
  (1, $$There are usually more differences than sums$$, true),
  (2, $$There are always exactly as many sums as differences$$, false),
  (3, $$Every sum is also one of the differences$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-prime-modulus-matters', 'medium',
         $$Take a set of at least two remainders modulo a prime, but not all of them. Adding the set to itself always gives a larger set. Why can this fail modulo 12?$$,
         $$The multiples of 4 are closed under addition modulo 12: any two of them add up to another one. A prime modulus has no such set in between.$$,
         'https://sites.math.rutgers.edu/~sk1233/courses/additive-F16/lec1.pdf#page=2',
         ARRAY['sumsets', 'dropped-hypotheses']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$12 is even, so half of the sums fall outside the set of remainders and are lost$$, false),
  (1, $$12 is too small, so sums of different remainders cannot be told apart$$, false),
  (2, $$12 is not prime, so remainders modulo 12 cannot be added$$, false),
  (3, $$12 has divisors, so sets like the multiples of 4 stay the same when added to themselves$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'doubling-one-coset', 'medium',
         $$Let `A` be a non-empty set of `n`-bit vectors, added by XOR, with `|A + A| = |A|`. What must be true of `A`?$$,
         $$Shift `A` by one of its elements `a` to get `H = a + A`, which contains 0. Then `H + H` contains `H` and has the same size, so `H + H = H` and `H` is a subspace. The single set `{v}` with `v ≠ 0` shows that `A` itself need not be a subspace.$$,
         'https://yufeizhao.com/gtacbook/7.pdf#page=2',
         ARRAY['doubling', 'subspaces']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is a subspace or a shifted copy of one$$, true),
  (1, $$It is a subspace, so it must contain the zero vector$$, false),
  (2, $$It has at most two elements$$, false),
  (3, $$It is the set of all `n`-bit vectors$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ruzsa-triangle-meaning', 'medium',
         $$`A − B` is the set of all differences between an element of `A` and one of `B`. The Ruzsa triangle inequality says `|A| · |B − C| ≤ |A − B| · |A − C|`. What does it say in words?$$,
         $$It works like distances: if `B` and `C` are both close to `A`, they are close to each other. "Close" here means that the difference set is small compared with the sets.$$,
         'https://yufeizhao.com/gtacbook/7.pdf#page=4',
         ARRAY['sumsets', 'ruzsa-triangle']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `A − B` is small, then `A − C` must be large$$, false),
  (1, $$The set `B − C` is always larger than both `A − B` and `A − C`$$, false),
  (2, $$If `A − B` and `A − C` are both small, then `B − C` is small too$$, true),
  (3, $$If `B − C` is small, then `B` and `C` must be the same set$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'more-than-half-overlap', 'hard',
         $$`A` holds more than half of the remainders modulo `n`. For any remainder `t`, why can you always write `t` as a sum of two elements of `A`?$$,
         $$The numbers `t − a`, with `a` in `A`, also fill more than half. So some `b` in `A` equals `t − a`, which gives `a + b = t`.$$,
         'https://groupprops.subwiki.org/wiki/Product_of_subsets_whose_total_size_exceeds_size_of_group_equals_whole_group',
         ARRAY['pigeonhole', 'sumsets']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`A` must contain both 0 and `t`, as it leaves out fewer than half$$, false),
  (1, $$`A` must contain a long run of remainders that follow each other$$, false),
  (2, $$`A` must contain every even remainder or every odd remainder$$, false),
  (3, $$`A` and the set of all `t − a` are both too large to have nothing in common$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cap-set-glue', 'hard',
         $$Points have coordinates 0, 1 or 2, added modulo 3. A cap set has no line, meaning no three different points that add up to 0 in every coordinate. You make longer points by writing two points of a cap set one after the other. Why is the new set still a cap set?$$,
         $$In each half, the three points also add up to 0, so there they are all equal or form a line. They cannot be equal in both halves, so one half has a line, which a cap set forbids.$$,
         'https://arxiv.org/pdf/2209.10045#page=2',
         ARRAY['cap-sets', 'product-constructions']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Three long points can never add up to 0 in every coordinate, whatever they are$$, false),
  (1, $$A line among the long points would give a line in one of the two halves$$, true),
  (2, $$The new set has fewer points than the one you started from$$, false),
  (3, $$Long points only form a line if they are all equal$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'square-lattice-density', 'easy',
         $$Circles of radius `1/2` are centred at every point of the plane with integer coordinates, so that neighbours just touch. What fraction of the plane do they cover?$$,
         $$There is one circle for each unit square of the grid, so the density is the area of one circle divided by 1, which is `π · (1/2)^2 = π/4`.$$,
         'https://arxiv.org/pdf/1603.05202#page=12',
         ARRAY['sphere-packing', 'lattices']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`π/6`, about 0.524$$, false),
  (1, $$`1/4`, which is 0.25$$, false),
  (2, $$`π/4`, about 0.785$$, true),
  (3, $$`π/(2√3)`, about 0.907$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unit-pairs-double-count', 'easy',
         $$Eight points in the plane are placed so that each one is at distance exactly 1 from exactly three of the others. How many pairs of points are at distance exactly 1?$$,
         $$Adding up the neighbours of every point gives `8 · 3 = 24`. Each pair at distance 1 was counted twice, once from each end, so there are 12 pairs.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=406',
         ARRAY['double-counting', 'unit-distance']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$12$$, true),
  (1, $$8$$, false),
  (2, $$24$$, false),
  (3, $$28$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lattice-packing-radius', 'medium',
         $$Equal balls are centred at all the points of a lattice. How large can their radius be before they overlap?$$,
         $$Two equal balls just touch when their centres are two radii apart. The closest pair of points sets the limit for all of them.$$,
         'https://arxiv.org/pdf/1603.05202#page=12',
         ARRAY['sphere-packing', 'lattices']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The shortest distance between two lattice points$$, false),
  (1, $$Half the longest side of one lattice cell$$, false),
  (2, $$The distance from a lattice point to the centre of a cell$$, false),
  (3, $$Half the shortest distance between two lattice points$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unit-distance-forbidden-pattern', 'medium',
         $$Mark some points in the plane and join two of them whenever they are at distance exactly 1. Which pattern can never occur?$$,
         $$The common neighbours of `P` and `Q` lie on both unit circles centred at `P` and `Q`, and two different circles meet in at most two points. The others occur: points on a unit circle, a square of side 1, and two equilateral triangles sharing a side.$$,
         'https://yufeizhao.com/gtacbook/1.pdf#page=15',
         ARRAY['unit-distance', 'incidences']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One point that is joined to a hundred other points, none of which are joined to each other or to anything else$$, false),
  (1, $$Two points `P` and `Q` that are both joined to the same three other points$$, true),
  (2, $$Four points joined in a closed loop, with neither of the two diagonals joined$$, false),
  (3, $$Four points with five of the six pairs joined$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saturated-packing-doubling', 'medium',
         $$Equal balls are packed so that no further ball of the same size fits anywhere. What happens if you double every radius and keep the centres where they are?$$,
         $$If a point were not covered, a new small ball centred there would have fitted. Doubling the radius multiplies volume by `2^n` in `n` dimensions, so the packing fills at least `1/2^n` of space.$$,
         'https://arxiv.org/pdf/1603.05202#page=11',
         ARRAY['sphere-packing', 'volume-scaling']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The larger balls still do not overlap$$, false),
  (1, $$The larger balls cover exactly half of space$$, false),
  (2, $$The larger balls cover all of space$$, true),
  (3, $$The larger balls leave gaps the size of a small ball$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lattice-density-ingredients', 'hard',
         $$Balls as large as possible are centred at the points of a lattice in a known dimension. Which two facts are enough to work out what share of space they fill?$$,
         $$The shortest distance gives the size of a ball, and there is one ball for each cell. The lengths of the sides alone do not fix the volume, because the angles matter.$$,
         'https://arxiv.org/pdf/1603.05202#page=12',
         ARRAY['lattices', 'sphere-packing']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The shortest distance between points, and the volume of one cell$$, true),
  (1, $$The lengths of the basis vectors, and the number of them$$, false),
  (2, $$The longest and the shortest side of one cell$$, false),
  (3, $$The number of points, and their average distance from 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-circles-limit', 'hard',
         $$Points in the plane are joined when they are exactly 1 apart. Any two points can have at most two neighbours in common. Which fact about the plane is behind this?$$,
         $$The neighbours of a point lie on the circle of radius 1 around it. A common neighbour lies on both circles, and this limit keeps the number of unit distances down.$$,
         'https://yufeizhao.com/gtacbook/1.pdf#page=15',
         ARRAY['double-counting', 'unit-distance']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two different lines meet in at most one point$$, false),
  (1, $$Two different circles meet in at most two points$$, true),
  (2, $$Three points always lie on some circle or line$$, false),
  (3, $$The three angles of a triangle add up to 180 degrees$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bound-meets-example', 'hard',
         $$Someone proves that no packing of equal balls in 8 dimensions fills more than a share `D` of space. A known lattice packing fills exactly `D`. What follows?$$,
         $$An upper bound and an example that reaches it settle the question together. Whether the best packing is the only one needs a separate argument.$$,
         'https://arxiv.org/pdf/1603.05202#page=55',
         ARRAY['sphere-packing', 'upper-bounds']
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No other packing in 8 dimensions is exactly as dense$$, false),
  (1, $$Every lattice packing in 8 dimensions fills `D`$$, false),
  (2, $$A better proof could still lower the bound$$, false),
  (3, $$No packing in 8 dimensions is denser than that one$$, true)
) AS v(position, text, is_correct);
