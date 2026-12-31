INSERT INTO topics (slug, title, path, description) VALUES ('groups-rings-fields', $$Groups, rings and fields$$, ARRAY['Mathematics', 'Sets, algebra and categories'], $$The main structures of abstract algebra: groups and their axioms, subgroups, order, cyclic and permutation groups, homomorphisms and kernels, cosets and Lagrange's theorem, normal subgroups, group actions and symmetry, rings, ideals, units and zero divisors, integral domains, fields and their characteristic.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spot-the-group', 'easy',
         $$Which of these is a group?$$,
         $$Addition is associative, 0 is the identity and `-n` is the inverse of `n`. Under multiplication 2 has no inverse, the positive integers have no 0, and subtraction is not associative.$$,
         'https://en.wikipedia.org/wiki/Group_(mathematics)#First_example:_the_integers',
         ARRAY['groups', 'axioms']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The integers under multiplication$$, false),
  (1, $$The positive integers under addition$$, false),
  (2, $$The integers under addition$$, true),
  (3, $$The integers under subtraction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'order-of-a-quarter-turn', 'easy',
         $$What is the order of a quarter turn in the group of symmetries of a square?$$,
         $$The order of an element is the smallest positive number of times you must repeat it to get the identity, which here means no movement at all.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/order.pdf#page=1',
         ARRAY['groups', 'order', 'symmetry']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2, because a turn and its opposite cancel each other out$$, false),
  (1, $$8, because the square has eight symmetries altogether$$, false),
  (2, $$90, because a quarter turn moves it through 90 degrees$$, false),
  (3, $$4, because four of them bring the square back to the start$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'abelian-meaning', 'easy',
         $$What does it mean that a group is abelian?$$,
         $$Abelian means `ab = ba` for all elements `a` and `b`. Moving the brackets is allowed in every group, because the operation is associative.$$,
         'https://en.wikipedia.org/wiki/Abelian_group#Definition',
         ARRAY['groups', 'abelian']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Moving the brackets in a product never changes it$$, false),
  (1, $$Every element is a power of one single element$$, false),
  (2, $$Swapping the two elements of a product never changes it$$, true),
  (3, $$Every element of the group is its own inverse$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subgroup-of-the-integers', 'easy',
         $$Which of these is a subgroup of the integers under addition?$$,
         $$A subgroup must be closed under the operation and under inverses. Two odd numbers add up to an even one, `5 + 5` leaves the range, and the numbers `≥ 0` lack their negatives.$$,
         'https://en.wikipedia.org/wiki/Subgroup#Subgroup_tests',
         ARRAY['groups', 'subgroups']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The even numbers$$, true),
  (1, $$The odd numbers$$, false),
  (2, $$The numbers `≥ 0`$$, false),
  (3, $$The numbers from -5 to 5$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cyclic-group-meaning', 'easy',
         $$The remainders 0 to 11 with addition modulo 12 form a cyclic group. What does cyclic mean?$$,
         $$Here 1 generates the group, because adding 1 again and again reaches every remainder. A cyclic group can also be infinite, such as the integers under addition.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/cyclicgp.pdf#page=1',
         ARRAY['groups', 'cyclic']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All elements except 0 have the same order$$, false),
  (1, $$The group has a finite number of elements$$, false),
  (2, $$A single element generates all the others$$, true),
  (3, $$Every element is the inverse of itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'homomorphism-rule', 'easy',
         $$What must a function `f: G → H` between two groups satisfy to be a homomorphism?$$,
         $$A homomorphism respects the operation: combining first and then applying `f` gives the same as applying `f` first. It need not be one-to-one or onto.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=1',
         ARRAY['groups', 'homomorphisms']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`f(xy) = f(yx)` for all `x` and `y` in `G`$$, false),
  (1, $$`f(x) = f(y)` only when `x` and `y` are equal$$, false),
  (2, $$`f(x)` runs through every element of `H`$$, false),
  (3, $$`f(xy) = f(x)f(y)` for all `x` and `y` in `G`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'operation-on-permutations', 'easy',
         $$The permutations of a set form a group. What is the group operation?$$,
         $$A permutation is a one-to-one function from the set onto itself. Doing one after another gives a permutation again, and each can be undone.$$,
         'https://en.wikipedia.org/wiki/Symmetric_group#Definition',
         ARRAY['groups', 'permutations']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Swapping two elements of the set$$, false),
  (1, $$Doing one permutation after another$$, true),
  (2, $$Reversing the order of the elements$$, false),
  (3, $$Adding up the positions of the elements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'integers-not-a-field', 'easy',
         $$The integers with addition and multiplication form a commutative ring. Why are they not a field?$$,
         $$In a field, every element except 0 has a multiplicative inverse. The inverse of 2 would be `1/2`, which is not an integer.$$,
         'https://en.wikipedia.org/wiki/Group_(mathematics)#Integers',
         ARRAY['rings', 'fields']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Numbers such as 2 have no additive inverse there$$, false),
  (1, $$Two integers other than 0 can have the product 0$$, false),
  (2, $$There are infinitely many integers$$, false),
  (3, $$Numbers such as 2 have no multiplicative inverse there$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inverse-of-a-product', 'medium',
         $$What is the inverse of `ab` in any group?$$,
         $$In `(ab)(b⁻¹a⁻¹)` the `b` and `b⁻¹` meet and cancel, and then `a` and `a⁻¹` do. It is like shoes and socks: what went on last comes off first.$$,
         'https://www.jmilne.org/math/CourseNotes/GT.pdf#page=8',
         ARRAY['groups', 'inverses']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`b⁻¹a⁻¹`, whether or not `a` and `b` commute$$, true),
  (1, $$`a⁻¹b⁻¹`, whether or not `a` and `b` commute$$, false),
  (2, $$`ba`, because swapping undoes the product$$, false),
  (3, $$None, unless the elements `a` and `b` commute$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trivial-kernel', 'medium',
         $$The kernel of a group homomorphism `f` is the set of elements that `f` sends to the identity. The kernel holds only the identity. What follows?$$,
         $$If `f(x) = f(y)`, then `f` sends `xy⁻¹` to the identity, so `xy⁻¹` is the identity and `x = y`. The kernel says nothing about which elements are reached.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=8',
         ARRAY['groups', 'homomorphisms', 'kernels']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`f` is injective (one-to-one)$$, true),
  (1, $$`f` is surjective (onto)$$, false),
  (2, $$`f` is an isomorphism$$, false),
  (3, $$`f` sends everything to the identity$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coset-is-rarely-a-subgroup', 'medium',
         $$`H` is a subgroup of a group `G`, and the coset `gH` is the set of all products `gh` with `h` in `H`. When is `gH` itself a subgroup?$$,
         $$A subgroup must contain the identity, and the cosets of `H` do not overlap. So only one of them can be a subgroup, and that is `H` itself.$$,
         'https://en.wikipedia.org/wiki/Coset#Properties',
         ARRAY['groups', 'cosets', 'subgroups']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only when `g` commutes with all of `H`$$, false),
  (1, $$Only when the whole group `G` is abelian$$, false),
  (2, $$Only when `g` is an element of `H`$$, true),
  (3, $$Always, because `H` is a subgroup$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lagrange-reason', 'medium',
         $$Why can a group with 12 elements have no subgroup with 5 elements?$$,
         $$Every coset has as many elements as the subgroup, and every element of the group is in exactly one coset. So the size of the subgroup divides 12.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/coset.pdf#page=11',
         ARRAY['groups', 'cosets', 'lagrange']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A subgroup always holds an even number of elements$$, false),
  (1, $$A subgroup is either the whole group or exactly half of it$$, false),
  (2, $$The cosets of a subgroup split the group into equal parts$$, true),
  (3, $$No subgroup can have a prime number of elements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stabiliser-of-a-corner', 'medium',
         $$The symmetries of a square act on its four corners. What is the stabiliser of one corner?$$,
         $$The stabiliser of a point is the subgroup of elements that fix it. The set of places that the point can be moved to is called its orbit.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=10',
         ARRAY['groups', 'actions', 'symmetry']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The symmetries that leave all four corners in place$$, false),
  (1, $$The corners to which that corner can be moved$$, false),
  (2, $$The symmetry that swaps it with the opposite corner$$, false),
  (3, $$The symmetries that leave that corner in its place$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unit-modulo-ten', 'medium',
         $$A unit is an element with a multiplicative inverse. Which of these is a unit in the ring of integers modulo 10?$$,
         $$`3 · 7 = 21`, which leaves the remainder 1. The numbers 2, 5 and 6 share a factor with 10, so none of their multiples can leave the remainder 1.$$,
         'https://en.wikipedia.org/wiki/Unit_(ring_theory)#Integer_ring',
         ARRAY['rings', 'units', 'modular-arithmetic']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2$$, false),
  (1, $$5$$, false),
  (2, $$3$$, true),
  (3, $$6$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'extra-root-modulo-six', 'medium',
         $$In arithmetic modulo 6, the equation `(x - 2)(x - 3) = 0` has the solution `x = 0`, as well as 2 and 3. Why is this possible?$$,
         $$For `x = 0` the product is `(-2)(-3) = 6`, which is 0 modulo 6, although neither factor is 0. Such factors are called zero divisors, and an integral domain has none except 0.$$,
         'https://en.wikipedia.org/wiki/Integral_domain#Non-examples',
         ARRAY['rings', 'zero-divisors', 'modular-arithmetic']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Modulo 6, two non-zero numbers can multiply to 0$$, true),
  (1, $$Modulo 6, the numbers 2 and 3 are both equal to 0$$, false),
  (2, $$Modulo 6, a product depends on the order of its factors$$, false),
  (3, $$Modulo 6, every number solves every equation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'squaring-when-two-is-zero', 'medium',
         $$In a field where `1 + 1 = 0`, the rule `(a + b)² = a² + b²` holds for all `a` and `b`. Why?$$,
         $$Such a field has characteristic 2, so `2ab = (1 + 1)ab = 0`. In characteristic `p`, the same happens with `p`th powers.$$,
         'https://www.jmilne.org/math/CourseNotes/FT.pdf#page=9',
         ARRAY['fields', 'characteristic']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At least one of `a` and `b` is always 0$$, false),
  (1, $$The field has no elements except 0 and 1$$, false),
  (2, $$The middle term `2ab` is always 0$$, true),
  (3, $$Every element is equal to its own square$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ideal-absorbs-products', 'medium',
         $$`I` is a subgroup under addition of a commutative ring `R` with 1. What more must hold for `I` to be an ideal?$$,
         $$It is not enough that `I` is closed under its own products. An ideal absorbs products with all of `R`, which is what lets you treat every element of `I` as 0 in a quotient ring.$$,
         'https://kconrad.math.uconn.edu/blurbs/ringtheory/ideals.pdf#page=1',
         ARRAY['rings', 'ideals']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An element of `I` times any other element of `I` is in `I`$$, false),
  (1, $$The multiplicative identity 1 of the ring is in `I`$$, false),
  (2, $$Every non-zero element of `I` has its inverse in `I`$$, false),
  (3, $$An element of `I` times any element of `R` is in `I`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-normal-subgroups', 'hard',
         $$`N` is a subgroup of a group `G`. You want to multiply its cosets by the rule `(aN)(bN) = (ab)N`. Why must `N` be normal, meaning `gN = Ng` for every `g` in `G`?$$,
         $$One coset can be written as `aN` for many different `a`. Only when `N` is normal does every choice lead to the same product, and then the cosets form the quotient group.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/quotientgroups.pdf#page=5',
         ARRAY['groups', 'normal-subgroups', 'quotients']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Otherwise the cosets can have different numbers of elements$$, false),
  (1, $$Otherwise the product can depend on which `a` and `b` you pick$$, true),
  (2, $$Otherwise two cosets can overlap without being equal$$, false),
  (3, $$Otherwise some elements of the group `G` lie in no coset at all$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lagrange-converse', 'hard',
         $$The number `d` divides the number of elements of a finite group. Must the group have a subgroup with `d` elements?$$,
         $$Lagrange's theorem only rules sizes out. The group of even permutations of four objects has 12 elements but no subgroup with 6. For a prime `d`, Cauchy's theorem gives a subgroup.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/cauchypf.pdf#page=1',
         ARRAY['groups', 'lagrange', 'subgroups']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Not always, but it must if `d` is even$$, false),
  (1, $$Not always, but it must if `d` is prime$$, true),
  (2, $$Always, by Lagrange's theorem$$, false),
  (3, $$Never, unless the group is abelian$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prime-size-means-cyclic', 'hard',
         $$Why must a group with a prime number of elements be cyclic?$$,
         $$The powers of an element form a subgroup, and its size must divide the prime. So the size is 1, which happens only for the identity, or the whole prime.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/coset.pdf#page=16',
         ARRAY['groups', 'cyclic', 'lagrange']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any finite group is generated by one of its elements$$, false),
  (1, $$Its elements all commute, and abelian groups are cyclic$$, false),
  (2, $$Its elements cannot be split into pairs of inverses$$, false),
  (3, $$Any element except the identity generates the whole group$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'each-value-hit-equally', 'hard',
         $$A homomorphism maps a finite group `G` onto a group `H`. Exactly 3 elements of `G` go to the identity of `H`. How many go to each other element of `H`?$$,
         $$If `x` goes to `h`, then the elements that go to `h` are exactly the products `xk` with `k` in the kernel. They form a coset of the kernel, so there are 3 of them.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=9',
         ARRAY['groups', 'homomorphisms', 'kernels', 'cosets']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly 1$$, false),
  (1, $$Exactly 3$$, true),
  (2, $$At least 1, but the number can vary$$, false),
  (3, $$At most 3, but the number can vary$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'five-acting-on-three', 'hard',
         $$A group with 5 elements acts on a set of 3 points. What must be true?$$,
         $$The orbit of a point is the set of places it can be moved to, and its size divides the size of the group. The only divisors of 5 are 1 and 5, and an orbit of 5 does not fit into 3 points.$$,
         'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=14',
         ARRAY['groups', 'actions', 'orbits']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every point can be moved to every other point$$, false),
  (1, $$Every element of the group fixes every point$$, true),
  (2, $$Some element moves all three points at once$$, false),
  (3, $$There is no such action, as 3 does not divide 5$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'field-has-two-ideals', 'hard',
         $$Why does a field have no ideals except `{0}` and the whole field?$$,
         $$From `a` and its inverse you get 1, and from 1 every element of the field. Conversely, a commutative ring with 1 that has exactly two ideals is a field.$$,
         'https://www.jmilne.org/math/CourseNotes/FT.pdf#page=8',
         ARRAY['fields', 'ideals']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An ideal with some `a ≠ 0` also contains `a⁻¹a = 1`$$, true),
  (1, $$An ideal contains 1, and only the whole field does$$, false),
  (2, $$A field has no zero divisors, and an ideal needs some$$, false),
  (3, $$A field has no smaller fields inside it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'finite-domain-is-field', 'hard',
         $$In an integral domain, a commutative ring with `1 ≠ 0`, two non-zero elements never multiply to 0. Why is every finite integral domain a field?$$,
         $$If `ax = ay`, then `a(x - y) = 0`, so `x = y`. A one-to-one function from a finite set to itself reaches everything, so some `x` gives `ax = 1`.$$,
         'https://proofwiki.org/wiki/Finite_Integral_Domain_is_Galois_Field#Proof_1',
         ARRAY['fields', 'integral-domains', 'finite']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Multiplying by `a ≠ 0` is one-to-one, so on a finite set it reaches 1$$, true),
  (1, $$Adding 1 again and again must reach 0, and that inverts each `a ≠ 0`$$, false),
  (2, $$A finite ring has a prime number of elements, so each `a ≠ 0` is a unit$$, false),
  (3, $$A finite commutative ring is always a field, even with zero divisors$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-field-of-six', 'hard',
         $$Why is there no field with exactly 6 elements?$$,
         $$Adding 1 to itself in a finite field reaches 0 after a prime number `p` of steps, which gives a smaller field with `p` elements. Over it, the whole field has a basis of `n` elements, so its size is `p^n`.$$,
         'https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf#page=2',
         ARRAY['fields', 'finite', 'vector-spaces']
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A finite field always has a prime number of elements$$, false),
  (1, $$A finite field is a vector space over a field of prime size$$, true),
  (2, $$A finite field has an odd number of elements, because of 0$$, false),
  (3, $$A finite field needs a square number of elements$$, false)
) AS v(position, text, is_correct);
