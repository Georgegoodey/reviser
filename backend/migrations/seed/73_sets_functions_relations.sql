INSERT INTO topics (slug, title, path, description) VALUES ('sets-functions-relations', $$Sets, functions and relations$$, ARRAY['Mathematics', 'Sets, algebra and categories'], $$How sets, functions and relations work: membership and subsets, unions, power sets and products, one-to-one and onto functions, inverses and preimages, composition, equivalence relations and partitions, partial and total orders, countable and uncountable sets, the diagonal argument, Russell's paradox and the axiom of choice.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'element-versus-subset', 'easy',
         $$`A = {1, {2}}`, where 1 and 2 are numbers. Which statement is true?$$,
         $$`A` has two elements: the number 1 and the set `{2}`. The number 2 is not itself an element of `A`, so no set that contains 2 is a subset of `A`.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=16',
         ARRAY['sets', 'membership']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`2 ∈ A`$$, false),
  (1, $$`{2} ⊆ A`$$, false),
  (2, $$`{2} ∈ A`$$, true),
  (3, $$`{1, 2} ⊆ A`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-more-element-doubles', 'easy',
         $$Why does adding one new element to a finite set double its number of subsets?$$,
         $$For each new element there are two options, in or out. So a set with `n` elements has `2^n` subsets.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=25',
         ARRAY['sets', 'power-sets']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each old subset can be kept as it is or have the new element added$$, true),
  (1, $$The new element makes one new subset with each of the old elements$$, false),
  (2, $$The new element can appear either once or twice in every subset$$, false),
  (3, $$Each old subset can now be written down in two different orders$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'union-changes-nothing', 'easy',
         $$For two sets, `A ∪ B = B`. What does this say about `A` and `B`?$$,
         $$The union adds to `B` whatever `A` has that `B` lacks. If nothing changes, everything in `A` was already in `B`.$$,
         'https://en.wikipedia.org/wiki/Subset#Other_properties_of_inclusion',
         ARRAY['sets', 'union']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`B` is a subset of `A`$$, false),
  (1, $$`A` is a subset of `B`$$, true),
  (2, $$`A` has to be the empty set$$, false),
  (3, $$`A` and `B` have no element in common$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pair-versus-set', 'easy',
         $$How does the ordered pair `(a, b)` differ from the set `{a, b}`?$$,
         $$`(2, 4)` and `(4, 2)` are different pairs, but `{2, 4}` and `{4, 2}` are the same set. `A × B` is the set of all pairs with the first entry from `A` and the second from `B`.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=20',
         ARRAY['sets', 'products']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The pair can hold only numbers, and the set can hold anything$$, false),
  (1, $$In the pair, it matters which of the two comes first$$, true),
  (2, $$The pair needs `a` and `b` to be different, and the set does not$$, false),
  (3, $$The set can be an element of another set, and the pair cannot$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-makes-a-function', 'easy',
         $$What must hold for `f` to be a function from the set `A` to the set `B`?$$,
         $$Every input has one output, no more and no fewer. Outputs may repeat, and some elements of `B` may never be reached.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=236',
         ARRAY['functions', 'definitions']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each element of `B` comes from exactly one element of `A`$$, false),
  (1, $$Each element of `B` comes from at least one element of `A`$$, false),
  (2, $$Different elements of `A` are sent to different elements of `B`$$, false),
  (3, $$Each element of `A` is sent to exactly one element of `B`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'injective-meaning', 'easy',
         $$What does it mean that a function `f: A → B` is injective (one-to-one)?$$,
         $$Injective means that `a ≠ b` always gives `f(a) ≠ f(b)`. Reaching every element of `B` is a separate property, called surjective or onto.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=240',
         ARRAY['functions', 'injective']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every element of `B` is the output of some input$$, false),
  (1, $$Two different inputs never give the same output$$, true),
  (2, $$One input never gives two different outputs$$, false),
  (3, $$The sets `A` and `B` have the same number of elements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spot-the-equivalence-relation', 'easy',
         $$An equivalence relation is reflexive, symmetric and transitive. Which of these relations between people is one?$$,
         $$Sharing a value, such as a birth year, always gives an equivalence relation. Being at least as old is not symmetric, living nearby is not transitive, and nobody is their own sibling.$$,
         'https://en.wikipedia.org/wiki/Equivalence_relation#Equivalence_relations',
         ARRAY['relations', 'equivalence']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Is at least as old as$$, false),
  (1, $$Lives within 1 km of$$, false),
  (2, $$Was born in the same year as$$, true),
  (3, $$Is a brother or sister of$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'composition-order', 'easy',
         $$`f: A → B` and `g: B → C` are functions. What does `g ∘ f` do to an element `a` of `A`?$$,
         $$`(g ∘ f)(a) = g(f(a))`, so the function written on the right acts first. The outputs of `f` lie in `B`, which is where `g` takes its inputs.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=247',
         ARRAY['functions', 'composition']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It applies `g` to `a`, then `f` to the result$$, false),
  (1, $$It applies `f` to `a`, then `g` to the result$$, true),
  (2, $$It multiplies the two numbers `f(a)` and `g(a)`$$, false),
  (3, $$It applies both to `a` and returns the pair of results$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'make-squaring-surjective', 'medium',
         $$`f: ℝ → ℝ` with `f(x) = x²` is not surjective (onto). The codomain is the set that a function maps into. Which change alone makes `f` surjective?$$,
         $$No square is negative, and every number `≥ 0` is a square. Shrinking the domain would not help, because negative numbers in the codomain would still be missed.$$,
         'https://en.wikipedia.org/wiki/Surjective_function#Examples',
         ARRAY['functions', 'surjective']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Shrink the codomain to the numbers `≥ 0`$$, true),
  (1, $$Shrink the domain to the numbers `≥ 0`$$, false),
  (2, $$Shrink the domain to the whole numbers$$, false),
  (3, $$Change the rule to `f(x) = x² + 1`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'power-set-of-empty', 'medium',
         $$The power set of a set `A` is the set of all its subsets. What is the power set of the empty set `∅`?$$,
         $$The empty set has exactly one subset, namely itself. A set that contains the empty set is not empty.$$,
         'https://en.wikipedia.org/wiki/Power_set#Recursive_definition',
         ARRAY['sets', 'power-sets', 'empty-set']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∅`, a set with no elements$$, false),
  (1, $$`{∅}`, a set with one element$$, true),
  (2, $$`{∅, {∅}}`, a set with two elements$$, false),
  (3, $$Nothing, because `∅` has no subsets$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-product', 'medium',
         $$`A × B` is the set of all pairs `(a, b)` with `a` in `A` and `b` in `B`. You know that `A × B` is empty. What must be true?$$,
         $$If both sets had an element, those two elements would form a pair. One empty set is enough to leave no pairs at all.$$,
         'https://proofwiki.org/wiki/Cartesian_Product_is_Empty_iff_Factor_is_Empty#Theorem',
         ARRAY['sets', 'products', 'empty-set']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both `A` and `B` must be empty$$, false),
  (1, $$`A` and `B` have no element in common$$, false),
  (2, $$`A` and `B` are one and the same set$$, false),
  (3, $$At least one of `A` and `B` is empty$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preimage-without-inverse', 'medium',
         $$The function `f: A → B` has no inverse, and `S` is a subset of `B`. What does `f⁻¹(S)` mean?$$,
         $$This is the preimage of `S`. It exists for every function, and it may hold many elements or none.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=254',
         ARRAY['functions', 'preimages']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The set of all `1 / f(a)` with `f(a)` in `S`$$, false),
  (1, $$The set of all `a` in `A` with `f(a)` in `S`$$, true),
  (2, $$One chosen element of `A` for each element of `S`$$, false),
  (3, $$Nothing, because `f` would need an inverse function$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'overlapping-classes', 'medium',
         $$For an equivalence relation, the class of `x` is the set of everything related to `x`. The classes of `x` and `y` share an element. What follows?$$,
         $$If `z` is related to both, then `x` and `y` are related through `z`, so they have the same class. Two classes are either equal or have nothing in common.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=229',
         ARRAY['relations', 'equivalence', 'partitions']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two classes are the same set$$, true),
  (1, $$The two classes share only that element$$, false),
  (2, $$`x` and `y` are the same element$$, false),
  (3, $$All elements are related to each other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partition-gives-relation', 'medium',
         $$A set is split into non-empty parts, and every element is in exactly one part. Which relation always has these parts as its equivalence classes?$$,
         $$Being in the same part is reflexive, symmetric and transitive. Partitions and equivalence relations are two views of the same thing.$$,
         'https://en.wikipedia.org/wiki/Partition_of_a_set#Partitions_and_equivalence_relations',
         ARRAY['relations', 'equivalence', 'partitions']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`x ~ y` if `x` and `y` are in different parts$$, false),
  (1, $$`x ~ y` if `x` and `y` are the same element$$, false),
  (2, $$`x ~ y` if the parts of `x` and `y` have equal sizes$$, false),
  (3, $$`x ~ y` if `x` and `y` are in the same part$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subset-order-not-total', 'medium',
         $$In a total order, any two elements can be compared. Why is `⊆` not a total order on the subsets of `{1, 2, 3}`?$$,
         $$`⊆` is only a partial order: it is reflexive, transitive and antisymmetric, but some pairs of sets cannot be compared.$$,
         'https://en.wikipedia.org/wiki/Partially_ordered_set',
         ARRAY['relations', 'partial-orders']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The empty set is a subset of all the other subsets$$, false),
  (1, $$Neither of `{1}` and `{2}` is a subset of the other$$, true),
  (2, $$Every one of the subsets is a subset of itself$$, false),
  (3, $$The sets `{1}` and `{2}` have equally many elements$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evens-same-size', 'medium',
         $$Two sets have the same size if some bijection pairs off their elements. How do the natural numbers compare in size with the even natural numbers?$$,
         $$Every natural number `n` is paired with the even number `2n`, and nothing is left over. An infinite set can be the same size as a part of itself.$$,
         'https://en.wikipedia.org/wiki/Countable_set#Introduction',
         ARRAY['countable', 'bijections']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There are more of them, because the odd numbers are left over$$, false),
  (1, $$There are twice as many, because every second one is even$$, false),
  (2, $$They have the same size, because `n ↦ 2n` is such a pairing$$, true),
  (3, $$They have no size to compare, because both sets are infinite$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rationals-can-be-listed', 'medium',
         $$Between any two rational numbers there is another one. Why can all of them still be put in one endless list: first, second, third and so on?$$,
         $$Countable means only that some list reaches each element after finitely many steps. One such list follows a winding path through a table of all the fractions.$$,
         'https://richardhammack.github.io/BookOfProof/Main.pdf#page=289',
         ARRAY['countable', 'rationals']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The list does not have to go from smaller to larger$$, true),
  (1, $$The list may leave out the fractions that are hard to reach$$, false),
  (2, $$There are fewer rational numbers than whole numbers$$, false),
  (3, $$There are finitely many between any two whole numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'image-of-intersection', 'hard',
         $$`f(A)` is the set of all outputs of `f` on inputs from `A`. For which functions does `f(A ∩ B) = f(A) ∩ f(B)` hold for all subsets `A` and `B` of the domain?$$,
         $$If two different inputs give the same output `y`, put one in `A` and the other in `B`. Then `y` is in both images, although `A` and `B` need not overlap. If `f` is injective, this cannot happen.$$,
         'https://proofwiki.org/wiki/Image_of_Intersection_under_Injection#Theorem',
         ARRAY['functions', 'images', 'injective']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly the surjective ones$$, false),
  (1, $$Exactly the bijective ones$$, false),
  (2, $$All functions, without exception$$, false),
  (3, $$Exactly the injective ones$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'composite-injective', 'hard',
         $$`f: A → B` and `g: B → C` are functions, and `g ∘ f` is injective. What must be true of `f` and `g`?$$,
         $$If `f` merged two inputs, `g` could never separate them again. But `g` may merge elements of `B` that `f` never reaches.$$,
         'https://en.wikipedia.org/wiki/Injective_function#Other_properties',
         ARRAY['functions', 'composition', 'injective']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`g` is injective, but `f` need not be$$, false),
  (1, $$Both of them have to be injective$$, false),
  (2, $$`f` is injective, but `g` need not be$$, true),
  (3, $$Neither of them has to be injective$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximal-not-greatest', 'hard',
         $$In a partially ordered set, `m` is maximal: no element is strictly above it. What follows for any other element `x`?$$,
         $$Maximal means that nothing beats `m`, not that `m` beats everything. There can be several maximal elements, none of them comparable with each other.$$,
         'https://en.wikipedia.org/wiki/Maximal_and_minimal_elements#Greatest_and_least_elements',
         ARRAY['relations', 'partial-orders']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`x` is below `m`, because `m` has nothing above it$$, false),
  (1, $$`x` cannot be maximal, because `m` already is$$, false),
  (2, $$`x` is below `m`, provided that the set is finite$$, false),
  (3, $$`x` is below `m`, or the two cannot be compared$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'add-the-diagonal-sequence', 'hard',
         $$Cantor's argument takes a list of infinite sequences of 0s and 1s and builds a sequence that differs from the `n`th one in place `n`. So it is not on the list. Why not just add it to the list?$$,
         $$The argument works for every list, including the longer one. So no list contains all such sequences, which means that the set of them is uncountable.$$,
         'https://en.wikipedia.org/wiki/Cantor%27s_diagonal_argument#Uncountable_set',
         ARRAY['countable', 'diagonal-argument']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new sequence is infinite, and a list holds only finite ones$$, false),
  (1, $$The new sequence is already there, but much further down$$, false),
  (2, $$The list is infinite, so there is no place left to put it$$, false),
  (3, $$The longer list also misses a sequence, by the same argument$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'diagonal-on-rationals', 'hard',
         $$You apply Cantor's diagonal argument to a list of all rational numbers between 0 and 1, written as decimals. Using only the digits 1 and 2, it gives a number that is not on the list. Why does this not show that the rationals are uncountable?$$,
         $$The list holds every rational number between 0 and 1, so a number between 0 and 1 that is not on it must be irrational. Using only 1 and 2 avoids a trap: some numbers can be written in two ways, such as `0.5000...` and `0.4999...`.$$,
         'https://arxiv.org/pdf/1501.01207#page=2',
         ARRAY['countable', 'diagonal-argument', 'rationals']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new number is irrational, so no rational is missing$$, true),
  (1, $$The new number is on the list after all, further down$$, false),
  (2, $$The argument works only for lists of whole numbers$$, false),
  (3, $$The rationals cannot be put in a list to begin with$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-map-onto-power-set', 'hard',
         $$`f` sends each element of a set `A` to a subset of `A`. Let `D` be the set of all `x` in `A` with `x ∉ f(x)`. What does `D` show?$$,
         $$If `f(x) = D` for some `x`, then `x` would be in `D` exactly when it is not in `D`. So `f` never reaches `D`, and no set can be matched with all of its subsets, even an infinite one.$$,
         'https://en.wikipedia.org/wiki/Cantor%27s_theorem#Proof',
         ARRAY['power-sets', 'diagonal-argument']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`f` reaches every subset of `A`, even `D`$$, false),
  (1, $$`f` cannot exist, because `D` is not a set$$, false),
  (2, $$`f` misses the subset `D`, whatever `f` is$$, true),
  (3, $$`f` misses `D` only if the set `A` is infinite$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'russell-inside-a-set', 'hard',
         $$Standard set theory lets you form `R = {x ∈ S : x ∉ x}` only inside a set `S` that you already have. What does Russell's argument show about `R`?$$,
         $$If `R` were in `S`, then `R ∈ R` would hold exactly when `R ∉ R`. So `R` lies outside `S`. Since this works for every `S`, no set contains all sets.$$,
         'https://en.wikipedia.org/wiki/Universal_set#Comprehension',
         ARRAY['paradoxes', 'russell']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`R` is an element of itself$$, false),
  (1, $$`R` is always the empty set$$, false),
  (2, $$`R` is not an element of `S`$$, true),
  (3, $$`R` contradicts the axioms$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'surjection-right-inverse', 'hard',
         $$`f: A → B` is surjective. You want a function `g: B → A` with `f(g(b)) = b` for every `b`. Why may this need the axiom of choice?$$,
         $$Each `b` has at least one input that gives it, and `g` must pick one. If there are infinitely many `b` and no rule for picking, you need the axiom of choice to know that such a `g` exists.$$,
         'https://en.wikipedia.org/wiki/Surjective_function#Surjections_as_right_invertible_functions',
         ARRAY['functions', 'axiom-of-choice']
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Many inputs may give the same `b`, with no rule for picking one$$, true),
  (1, $$Some `b` may come from no input, so an input must be invented$$, false),
  (2, $$One input may give several values `b`, so one must be dropped$$, false),
  (3, $$The function `g` must also satisfy `g(f(a)) = a` for every `a`$$, false)
) AS v(position, text, is_correct);
