INSERT INTO topics (slug, title, path, description) VALUES ('analysis-topology', $$Real analysis and topology$$, ARRAY['Mathematics', 'Analysis'], $$The precise ideas behind limits and shape: completeness, sequences and series, kinds of continuity and convergence, compactness, open and closed sets, metrics and topologies, connectedness, homeomorphisms, measure zero, fixed points and power series.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'supremum-not-in-set', 'easy',
         $$`S` is the set of all real numbers less than 1. What is its supremum, also called its least upper bound?$$,
         $$1 is at least as large as everything in `S`, and no smaller number is. The real numbers are complete: every non-empty set of them that has an upper bound has a least one.$$,
         'https://www.jirka.org/ra/html/sec_basicpropsrn.html#sec_basicpropsrn-7',
         ARRAY['supremum', 'completeness']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is 1, although 1 itself does not lie in `S`$$, true),
  (1, $$It is any number from 1 upwards, as all are bounds$$, false),
  (2, $$It is the largest number in `S`, just below 1$$, false),
  (3, $$It does not exist, as `S` has no largest number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'limit-in-words', 'easy',
         $$The sequence `x₁, x₂, x₃, …` of real numbers converges to `L`. What does this mean?$$,
         $$Infinitely many close terms are not enough: in `1, −1, 1, −1, …` infinitely many terms equal 1, but the sequence does not converge. Nor does each term have to be closer than the last.$$,
         'https://www.jirka.org/ra/html/sec_seqsandlims.html#sec_seqsandlims-2-7',
         ARRAY['limits', 'definitions']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For any tolerance, all terms from some point on are that close to `L`$$, true),
  (1, $$Each term is closer to `L` than the one before, without reaching it$$, false),
  (2, $$The terms get closer to `L`, and one of them is finally equal to it$$, false),
  (3, $$For any tolerance, infinitely many of the terms are that close to `L`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'increasing-and-bounded', 'easy',
         $$A sequence of real numbers never decreases, and no term is larger than 10. What can you conclude?$$,
         $$The limit is the supremum of the terms, which exists because the real numbers are complete. The number 10 is only a bound, so the limit might just as well be 3.$$,
         'https://www.jirka.org/ra/html/sec_seqsandlims.html#thm_monotoneconv',
         ARRAY['sequences', 'completeness']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays within the bound, but it need not converge$$, false),
  (1, $$It converges to some number, which is at most 10$$, true),
  (2, $$It reaches a largest term and stays there for good$$, false),
  (3, $$It converges to 10, which it cannot pass$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'terms-shrink-to-zero', 'easy',
         $$The terms of an infinite series of real numbers tend to 0. What does this alone tell you about the series?$$,
         $$`1 + 1/2 + 1/3 + …` grows without limit, although its terms tend to 0. Only the reverse is certain: if a series converges, its terms tend to 0.$$,
         'https://www.jirka.org/ra/html/sec_series.html#example_harmonicseries',
         ARRAY['series']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It converges to a finite sum$$, false),
  (1, $$It may converge, or it may diverge$$, true),
  (2, $$It converges if every term is positive$$, false),
  (3, $$It diverges, as it has no last term$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-open-so-closed', 'easy',
         $$A certain set of real numbers is not open. What does this tell you about whether it is closed?$$,
         $$Closed means that the complement is open, not that the set itself fails to be open. The numbers with `0 ≤ x < 1` form a set that is neither, and the whole line is both.$$,
         'https://www.jirka.org/ra/html/sec_mettop.html#sec_mettop-3-11',
         ARRAY['open-sets', 'closed-sets']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is closed, as long as it is bounded as well$$, false),
  (1, $$It is not closed, as every closed set is open$$, false),
  (2, $$Nothing: it may be closed, or it may not be$$, true),
  (3, $$It is closed, as every set is one or the other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dense-means-everywhere', 'easy',
         $$The rational numbers are dense in the real line. What does this mean?$$,
         $$So every real number can be approximated by rational numbers as closely as you like. They still leave gaps, such as the square root of 2, and the irrational numbers are dense as well.$$,
         'https://en.wikipedia.org/wiki/Dense_set',
         ARRAY['dense-sets']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every open interval, however short, contains a rational number$$, true),
  (1, $$Every open interval, however short, contains only rational numbers$$, false),
  (2, $$There are more of them than there are irrational numbers$$, false),
  (3, $$They fill the whole line without leaving any gaps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'choosing-a-topology', 'easy',
         $$You want to turn a set of points into a topological space. What do you have to choose?$$,
         $$The choice must follow a few rules: the empty set and the whole set are open, and so are all unions and all finite intersections of open sets. A distance between points gives such a choice, but you do not need one.$$,
         'https://en.wikipedia.org/wiki/Topological_space#Definition_via_open_sets',
         ARRAY['topology', 'open-sets']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many dimensions the points span$$, false),
  (1, $$How far apart every two points are$$, false),
  (2, $$Which of any two points comes first$$, false),
  (3, $$Which sets of points count as open$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'boundary-of-two-discs', 'easy',
         $$One disc in the plane consists of all points less than 1 from its centre. Another has the same centre and consists of all points at most 1 from it. How do their boundaries compare?$$,
         $$Every point of the circle has points inside and outside each disc as close as you like. A closed set contains its boundary and an open set contains none of it. Adding the boundary to a set gives its closure.$$,
         'https://en.wikipedia.org/wiki/Boundary_(topology)#Examples',
         ARRAY['boundary', 'closure']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The second has a larger boundary than the first$$, false),
  (1, $$Neither has a boundary, as both are solid$$, false),
  (2, $$Both have the same boundary, the circle$$, true),
  (3, $$Only the second has a boundary, the circle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'swapped-quantifiers', 'medium',
         $$`xₙ → L` means: for every `ε > 0` there is an `N` such that `|xₙ − L| < ε` for all `n ≥ N`. Suppose you demand instead: there is an `N` such that, for every `ε > 0`, `|xₙ − L| < ε` for all `n ≥ N`. Which sequences pass?$$,
         $$Now one `N` has to work for every `ε`. From `N` on, the distance to `L` is smaller than every positive number, so it is 0. In the true definition, `N` may depend on `ε`.$$,
         'https://iowabiostat.github.io/math-review/there-exists-and-for-all.html',
         ARRAY['limits', 'quantifiers']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$None at all, as no `N` can work for every `ε`$$, false),
  (1, $$Exactly those that converge to `L`, as before$$, false),
  (2, $$Only those that approach `L` from one side$$, false),
  (3, $$Only those that equal `L` from some point on$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-gaps-add-up', 'medium',
         $$In a sequence of real numbers, the gap between each term and the next tends to 0. Must it be a Cauchy sequence, in which all terms far enough along are close to each other?$$,
         $$The partial sums of `1 + 1/2 + 1/3 + …` have gaps that tend to 0, yet they grow without limit. A Cauchy sequence needs all later terms to be close, not only neighbours. For real numbers, being Cauchy is the same as converging.$$,
         'https://www.jirka.org/ra/html/sec_cauchy.html#sec_cauchy-13',
         ARRAY['cauchy-sequences', 'series']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No: in a Cauchy sequence the gaps must finally be exactly 0$$, false),
  (1, $$Yes: if all neighbours are close, then so are all later terms$$, false),
  (2, $$No: many tiny gaps can still add up to a large distance$$, true),
  (3, $$Yes: small gaps mean that the sequence must have a limit$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'steer-the-sum', 'medium',
         $$A series of real numbers converges, but the series of the absolute values of its terms does not. Which sums can you reach by adding the same terms in a different order?$$,
         $$The positive terms alone add up to infinity, and so do the negative ones to minus infinity. By choosing when to use which, you can steer towards any target. If the absolute values converge too, the order does not matter.$$,
         'https://en.wikipedia.org/wiki/Riemann_series_theorem#Statement_of_the_theorem',
         ARRAY['series', 'rearrangement']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the same sum, as with finitely many terms$$, false),
  (1, $$Only the same sum, though perhaps more slowly$$, false),
  (2, $$Only the same sum, or that sum with its sign changed$$, false),
  (3, $$Any real number that you choose in advance$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximum-needs-ends', 'medium',
         $$For `0 < x < 1`, the function `f(x) = x` is continuous but has no largest value. Why does this not contradict the extreme value theorem?$$,
         $$The values come as close to 1 as you like without reaching it. On a closed and bounded interval, every continuous real-valued function does have a largest and a smallest value.$$,
         'https://en.wikipedia.org/wiki/Extreme_value_theorem#Functions_to_which_the_theorem_does_not_apply',
         ARRAY['extreme-values', 'continuity']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The theorem needs an interval that includes both its ends$$, true),
  (1, $$The theorem needs a function whose graph is not straight$$, false),
  (2, $$The theorem needs a function with slope 0 at some point$$, false),
  (3, $$The theorem needs a function whose values are bounded$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preimages-not-images', 'medium',
         $$The function `f` sends every real number to 0, so it is continuous. Yet it sends the open interval from 1 to 2 to the set `{0}`, which is not open. How does this fit the definition of continuity by open sets?$$,
         $$The preimage of a set is everything that `f` sends into it. Here every preimage is the whole line or the empty set, and both are open.$$,
         'https://en.wikipedia.org/wiki/Continuous_function#Continuous_functions_between_topological_spaces',
         ARRAY['continuity', 'open-sets', 'preimages']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only one-to-one functions have to send open sets to open sets$$, false),
  (1, $$Only the images of the largest open sets have to be open$$, false),
  (2, $$Only the preimages of open sets have to be open$$, true),
  (3, $$The set `{0}` counts as open, since it is an image of an open set$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dense-but-length-zero', 'medium',
         $$There are rational numbers in every interval of the real line. Why does the set of all rational numbers still have measure zero, which means total length zero?$$,
         $$Give the first number an interval of length `ε/2`, the second `ε/4`, and so on. The total is at most `ε`, which can be as small as you like. In the same way, a countable union of sets of measure zero has measure zero.$$,
         'https://www.jirka.org/ra/html/sec_outermeasure.html#sec_outermeasure-4-2',
         ARRAY['measure-zero', 'countable']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are infinitely many, so their total length cannot be defined$$, false),
  (1, $$They are fewer than the whole numbers, so their length can be ignored$$, false),
  (2, $$They have gaps between them, so each one lies in an interval of its own$$, false),
  (3, $$They can be listed, so intervals of tiny total length can cover them all$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-finite-subcover', 'medium',
         $$The open intervals from `1/n` to 1, for `n = 2, 3, 4, …`, together cover the open interval from 0 to 1. What does this show about the interval from 0 to 1?$$,
         $$Finitely many of them have a largest `n`, and they miss every point up to `1/n`. Compact means that every cover by open sets has finitely many members that are already enough, so one cover that fails is a disproof.$$,
         'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-4-4',
         ARRAY['compactness']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is compact, as each point is in one of these intervals$$, false),
  (1, $$It is not compact, as no finite number of these cover it$$, true),
  (2, $$It is not compact, as it has a cover with infinitely many sets$$, false),
  (3, $$It is compact, as it can be covered completely by open sets$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'square-not-uniform', 'medium',
         $$On the whole real line, `f(x) = x²` is continuous but not uniformly continuous. What goes wrong?$$,
         $$Uniform continuity asks for one step size that keeps the change within a given tolerance everywhere. Far out, any fixed step breaks the tolerance. On a closed and bounded interval, every continuous function is uniformly continuous.$$,
         'https://www.jirka.org/ra/html/sec_unifcont.html#sec_unifcont-3-5',
         ARRAY['uniform-continuity', 'continuity']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph has jumps for large `x`, but they are too small to see$$, false),
  (1, $$The graph is so flat close to 0 that `f` hardly changes there$$, false),
  (2, $$The same small step in `x` changes `f` more and more as `x` grows$$, true),
  (3, $$The same value of `f` belongs to two different values of `x`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cantor-what-remains', 'medium',
         $$From the interval from 0 to 1 you remove the open middle third, then the open middle third of each piece that is left, and so on for ever. The removed lengths add up to 1. What remains?$$,
         $$A point survives if it lies in the left or the right third at every step, and there are uncountably many endless left-right choices. So an uncountable set can have length zero.$$,
         'https://en.wikipedia.org/wiki/Cantor_set#Composition',
         ARRAY['cantor-set', 'measure-zero', 'countable']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Uncountably many points, with total length 0$$, true),
  (1, $$Infinitely many tiny intervals, each longer than 0$$, false),
  (2, $$Only the ends of the removed intervals, a countable set$$, false),
  (3, $$Nothing at all, since the whole length is gone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'powers-near-one', 'hard',
         $$For every `x` with `0 ≤ x < 1`, `xⁿ` tends to 0 as `n` grows. Why is this convergence not uniform on that set?$$,
         $$Every `x` gets below a given tolerance in the end, but the nearer it is to 1, the longer this takes. Uniform convergence asks for one `n` from which the tolerance holds for all `x` at once.$$,
         'https://en.wikipedia.org/wiki/Uniform_convergence#Examples',
         ARRAY['uniform-convergence', 'pointwise-convergence']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The functions `xⁿ` are all 0 at `x = 0`, but nowhere else$$, false),
  (1, $$For every `n`, some `x` near 1 has `xⁿ` still close to 1$$, true),
  (2, $$For some `x` near 1, `xⁿ` does not come close to 0$$, false),
  (3, $$The limit function on this set jumps, so it is not continuous$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cut-the-line', 'hard',
         $$A homeomorphism matches the points of two spaces one to one and is continuous in both directions. Why is there none between the line and the plane?$$,
         $$A homeomorphism would still match what is left after you remove a point and its partner, so both remainders would be in one piece or neither would. Counting points does not help, as a line and a plane have equally many.$$,
         'https://arxiv.org/pdf/2308.10825#page=40',
         ARRAY['homeomorphism', 'connected', 'invariants']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Removing one point cuts the line in two, but not the plane$$, true),
  (1, $$The plane has more points than the line, so some stay unmatched$$, false),
  (2, $$The line has area 0, and a homeomorphism never changes areas$$, false),
  (3, $$The line is a closed set, while the plane is an open one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'complete-is-about-distance', 'hard',
         $$With the usual distance, the real line is complete, meaning that every Cauchy sequence in it converges in it. The open interval from 0 to 1 is not complete, yet the two are homeomorphic: a one-to-one matching is continuous in both directions. What does this show?$$,
         $$Homeomorphic spaces share every property that depends only on the open sets, such as being compact or connected. Stretching the interval onto the line changes distances: `1/2, 1/3, 1/4, …` is Cauchy in the interval, but its image in the line is not.$$,
         'https://en.wikipedia.org/wiki/Homeomorphism#Properties',
         ARRAY['completeness', 'homeomorphism', 'metrics']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The interval becomes complete if you remove its middle point$$, false),
  (1, $$The line is not complete, as it has the same open sets as the interval$$, false),
  (2, $$Completeness depends on the distance, not only on the open sets$$, true),
  (3, $$Completeness depends on the number of points, not on the distance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shrinks-but-no-factor', 'hard',
         $$For real `x ≥ 1`, the function `f(x) = x + 1/x` brings any two different points closer together. Yet no point stays where it is. Why does the contraction mapping theorem not apply?$$,
         $$The theorem needs one number `q < 1` such that `f` multiplies every distance by at most `q`. Here the factor creeps up to 1 for large `x`. With such a `q` on a complete space, repeating `f` from any start leads to its only fixed point.$$,
         'https://en.wikipedia.org/wiki/Banach_fixed-point_theorem#Statement',
         ARRAY['fixed-points', 'contraction']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function has to shrink all distances to at most a half$$, false),
  (1, $$The function is not continuous when `x` is very large$$, false),
  (2, $$There is a gap in the set, so a sequence may have no limit in it$$, false),
  (3, $$There is no single factor below 1 by which all distances shrink$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hidden-complex-poles', 'hard',
         $$The function `1 / (1 + x²)` is smooth on the whole real line. Why does its power series around 0 converge only for `|x| < 1`?$$,
         $$In the complex plane, a power series converges in a disc that reaches out to the nearest point where the function breaks down. The real line passes between `i` and `−i`, so you cannot see the obstacle there.$$,
         'https://en.wikipedia.org/wiki/Radius_of_convergence#Radius_of_convergence_in_complex_analysis',
         ARRAY['power-series', 'complex-numbers']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As a real function, it is no longer smooth at 1 and at −1$$, false),
  (1, $$As a complex function, it blows up at `i` and `−i`, at distance 1$$, true),
  (2, $$Its values for `|x| > 1` are too small for a series to reach$$, false),
  (3, $$No power series around 0 can converge further out than 1$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sine-curve-no-path', 'hard',
         $$Take the graph of `sin(1/x)` for `0 < x ≤ 1` and add the point `(0, 0)`. This set is connected, so it does not split into two separate open parts. Why is it still not path-connected?$$,
         $$Close to 0 the curve swings between −1 and 1 infinitely often, so a point moving along it never settles near `(0, 0)`. But the graph comes as close to `(0, 0)` as you like, which keeps the set connected. The reverse always holds: path-connected sets are connected.$$,
         'https://en.wikipedia.org/wiki/Topologist%27s_sine_curve#Properties',
         ARRAY['connected', 'path-connected']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The graph alone is made of infinitely many pieces$$, false),
  (1, $$No continuous path in the set joins the graph to `(0, 0)`$$, true),
  (2, $$The point `(0, 0)` lies at some distance from the graph$$, false),
  (3, $$The graph crosses itself again and again close to `(0, 0)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'crossing-needs-no-gaps', 'hard',
         $$On the rational numbers from 1 to 2, the function `x² − 2` is continuous. It is negative at 1 and positive at 2, but never 0. Which property of the real numbers, missing here, does the intermediate value theorem need?$$,
         $$The crossing point would be the square root of 2, which is not rational. The rational numbers are ordered and dense as well, so those two properties are not enough.$$,
         'https://en.wikipedia.org/wiki/Intermediate_value_theorem#Proof',
         ARRAY['intermediate-value', 'completeness']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Completeness: every bounded, non-empty set has a supremum$$, true),
  (1, $$Density: between any two numbers there is always another$$, false),
  (2, $$Countability: all the numbers can be put in one endless list$$, false),
  (3, $$Order: of any two different numbers, one is the larger$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'uniform-limit-loses-slopes', 'hard',
         $$Every function in a sequence is smooth on the whole real line, meaning that it has derivatives of every order, and the sequence converges uniformly. What is certain about the limit function?$$,
         $$Uniform convergence passes continuity on to the limit, but not differentiability. Adding up smaller and smaller waves that swing faster and faster can give a continuous curve that has no slope at any point.$$,
         'https://en.wikipedia.org/wiki/Weierstrass_function_(nowhere-differentiable_function)#Construction',
         ARRAY['uniform-convergence', 'nowhere-differentiable']
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is smooth as well, just like the functions in the sequence$$, false),
  (1, $$It is the limit at each point, but it may have jumps$$, false),
  (2, $$It is differentiable, except perhaps at a few separate points$$, false),
  (3, $$It is continuous, but it may have no derivative at any point$$, true)
) AS v(position, text, is_correct);
