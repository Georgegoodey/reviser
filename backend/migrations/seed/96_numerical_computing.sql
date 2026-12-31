INSERT INTO topics (slug, title, path, description) VALUES ('numerical-computing', $$Numerical computing$$, ARRAY['Mathematics', 'Analysis'], $$How computers store and round real numbers, where errors come from, and how methods for equations, integrals and linear systems stay accurate.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gaps-grow', 'easy',
         $$Doubles are the usual 64-bit floating-point numbers. How does the gap between neighbouring doubles near one million compare with the gap near 1?$$,
         $$A double keeps a fixed number of significant binary digits, so the gap grows with the size of the number. Near 1 it is about `2 × 10⁻¹⁶`, and near a million about `10⁻¹⁰`.$$,
         'https://fncbook.com/floating-point/#fp-integer',
         ARRAY['floating-point', 'spacing']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the same, as all doubles have 64 bits$$, false),
  (1, $$It is much smaller near one million$$, false),
  (2, $$It is much larger near one million$$, true),
  (3, $$There is no gap, as doubles are continuous$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tenth-in-binary', 'easy',
         $$Why can a binary floating-point number not hold 0.1 exactly?$$,
         $$The same happens to `1/3` in base 10. A finite binary fraction is a whole number divided by a power of 2, and 1/10 cannot be written that way. More bits bring you closer, but never to exactly 0.1.$$,
         'https://docs.python.org/3/tutorial/floatingpoint.html#floating-point-arithmetic-issues-and-limitations',
         ARRAY['floating-point', 'binary']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has more binary digits than 64 bits, but 128 bits would do$$, false),
  (1, $$It is smaller than the smallest gap that the format allows$$, false),
  (2, $$It is held exactly, and only printing it adds an error$$, false),
  (3, $$Its binary digits go on for ever, so they must be cut off$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-error-different-share', 'easy',
         $$You measure a bridge of 100 m and a phone of 10 cm. Each result is wrong by 1 mm. How do the two errors compare?$$,
         $$The relative error is the absolute error divided by the size of the true value: 1 in 100,000 for the bridge and 1 in 100 for the phone. It tells you roughly how many leading digits you can trust.$$,
         'https://en.wikipedia.org/wiki/Approximation_error#Formal_definition',
         ARRAY['relative-error', 'absolute-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both the absolute errors and the relative errors are equal$$, false),
  (1, $$The absolute errors are equal, but the relative error is larger for the bridge$$, false),
  (2, $$The absolute errors are equal, but the relative error is larger for the phone$$, true),
  (3, $$The relative errors are equal, but the absolute error is larger for the bridge$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nan-not-itself', 'easy',
         $$In standard (IEEE) floating point, a program finds that `x` is not equal to `x`. What is `x`?$$,
         $$NaN means "not a number". By the standard, it is not equal to anything, not even to itself, so this test finds it. Infinity and negative zero both equal themselves.$$,
         'https://en.wikipedia.org/wiki/NaN#Comparison_with_NaN',
         ARRAY['nan', 'ieee-754']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$NaN, the result of an operation such as `0/0`$$, true),
  (1, $$Infinity, the result of an overflow$$, false),
  (2, $$Negative zero, the result of an underflow$$, false),
  (3, $$Any number that had to be rounded, such as 0.1$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bisection-keeps-a-sign-change', 'easy',
         $$`f` is continuous on an interval, negative at the left end and positive at the right end. At the midpoint, `f` is positive. Which half does the bisection method keep?$$,
         $$A continuous function that changes sign has a root in between. The other half may hold roots too, but its two ends have the same sign, so nothing is certain there. Each step halves the interval.$$,
         'https://en.wikipedia.org/wiki/Bisection_method#The_method',
         ARRAY['bisection', 'root-finding']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The right half, as `f` is positive at both its ends$$, false),
  (1, $$The left half, as `f` changes sign there$$, true),
  (2, $$Either half, as both are sure to hold a root$$, false),
  (3, $$The left half, as the right half has no root$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'series-cut-short', 'easy',
         $$You approximate the number `e` by adding only the first five terms of `1 + 1 + 1/2 + 1/6 + 1/24 + …`. You use exact fractions. What kind of error is left?$$,
         $$Truncation error comes from replacing an endless process by a finite one, so even exact arithmetic does not remove it. Rounding error comes from storing numbers with limited digits.$$,
         'https://en.wikipedia.org/wiki/Truncation_error#Examples',
         ARRAY['truncation-error', 'rounding-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Truncation error, from the terms left out$$, true),
  (1, $$Rounding error, from numbers with too few digits$$, false),
  (2, $$Cancellation, from subtracting close numbers$$, false),
  (3, $$None, as every step was exact$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equal-in-maths-not-in-code', 'easy',
         $$Two correct formulas give the same real number. A program computes both in floating point and gets `a` and `b`. Why is `a == b` a poor test of whether the results agree?$$,
         $$In doubles, `0.1 + 0.2` and `0.3` differ in the last digit. Test instead whether `a` and `b` are close, with a tolerance that suits their size.$$,
         'https://floating-point-gui.de/errors/comparison/',
         ARRAY['comparison', 'tolerance']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The test compares only the leading digits, so it says yes too often$$, false),
  (1, $$Different steps round differently, so `a` and `b` may differ slightly$$, true),
  (2, $$Rounding is random, so the same formula gives a new result each time$$, false),
  (3, $$The test is never true for numbers that are not whole$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-sum-changes', 'easy',
         $$A program adds the same million floating-point numbers on eight processors. Its last digits change from run to run. What is a likely reason?$$,
         $$Floating-point addition is not associative: `(a + b) + c` and `a + (b + c)` can round differently. If the partial sums are combined in the order in which they finish, the total can vary. A fixed order makes it repeatable.$$,
         'https://arxiv.org/pdf/2205.05339#page=2',
         ARRAY['associativity', 'reproducibility']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Adding eight partial sums needs more digits than one sum$$, false),
  (1, $$Floating-point `a + b` can differ from `b + a`$$, false),
  (2, $$The numbers are grouped differently in each run$$, true),
  (3, $$Each processor rounds in its own random way$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-tolerance-for-all', 'medium',
         $$A program treats two numbers as equal when they differ by less than `10⁻⁹`. What goes wrong when it compares lengths of about `10⁻¹²`?$$,
         $$One length could be a hundred times another, and the difference would still be under the limit. For numbers near `10¹²` the opposite happens: neighbouring doubles are about `10⁻⁴` apart. The tolerance has to fit the size of the numbers.$$,
         'https://floating-point-gui.de/errors/comparison/#dont-use-absolute-error-margins',
         ARRAY['tolerance', 'relative-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, as `10⁻⁹` is far above the rounding error$$, false),
  (1, $$It calls them all equal, even very different ones$$, true),
  (2, $$Such small lengths are stored as 0, so the test fails$$, false),
  (3, $$It calls them all different, even equal ones$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'many-small-probabilities', 'medium',
         $$A program multiplies a thousand probabilities, each about 0.1, in double precision. What happens, and how do you avoid it?$$,
         $$The true product is near `10⁻¹⁰⁰⁰`, but the smallest positive double is about `5 × 10⁻³²⁴`. This is underflow. The sum of the logarithms is only about −2300, and it still shows which of two products is larger.$$,
         'https://courses.grainger.illinois.edu/cs440/fa2021/lectures/bayes4.html',
         ARRAY['underflow', 'logarithms']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The product becomes 0, so multiply the largest ones first$$, false),
  (1, $$The product becomes infinite, so add the logarithms instead$$, false),
  (2, $$The product becomes 0, so add the logarithms instead$$, true),
  (3, $$The product loses a few digits, so multiply the smallest ones first$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'integers-past-the-limit', 'medium',
         $$Doubles hold every whole number up to `2⁵³`. A program reads the ID `2⁵³ + 1` into a double. What happens?$$,
         $$Between `2⁵³` and `2⁵⁴`, neighbouring doubles are 2 apart, so odd numbers have to be rounded. A double reaches far larger values, but with gaps between them. Long IDs are safer as integers or text.$$,
         'https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Number/isSafeInteger#description',
         ARRAY['integers', 'double-precision']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is rounded, so it can become equal to another ID$$, true),
  (1, $$It wraps round and turns into a negative number$$, false),
  (2, $$It overflows and turns into infinity$$, false),
  (3, $$It is held exactly, as doubles go far beyond `2⁵³`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tiny-terms-vanish', 'medium',
         $$The next double after 1 is about `1 + 2.2 × 10⁻¹⁶`. You start a total at 1 and add `10⁻¹⁶` a million times, one at a time, rounding to nearest. What is the total?$$,
         $$Each result is closer to 1 than to the next double, so it is rounded back to 1 every time. Add the small numbers to each other first, and their sum of about `10⁻¹⁰` survives when you add it to 1.$$,
         'https://floating-point-gui.de/errors/propagation/',
         ARRAY['summation', 'rounding-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly 1$$, true),
  (1, $$A little above or below 1, as the errors are random$$, false),
  (2, $$About `1 + 10⁻¹⁰`, which is the true sum$$, false),
  (3, $$About `1 + 2.2 × 10⁻¹⁰`, as each step rounds up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'difference-step-too-small', 'medium',
         $$You approximate `f′(x)` by `(f(x + h) − f(x)) / h` in floating point. A smaller `h` helps at first, but then the error grows again. Why?$$,
         $$The formula itself gets better as `h` shrinks. But the two values are nearly equal, so their difference consists more and more of rounding error, and dividing by `h` enlarges it. The best `h` balances the two errors.$$,
         'https://fncbook.com/fd-converge/#stability',
         ARRAY['finite-differences', 'rounding-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The slope of `f` changes faster over a shorter step$$, false),
  (1, $$Even in exact arithmetic, the formula is worst for a tiny `h`$$, false),
  (2, $$A tiny `h` is stored as 0, so you divide by 0$$, false),
  (3, $$Rounding errors in the values of `f` are divided by a tiny `h`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inverse-fills-in', 'medium',
         $$In a large invertible matrix `A`, only the main diagonal and the two diagonals beside it are non-zero. Why should you solve `Ax = b` by elimination rather than compute the inverse of `A` first?$$,
         $$Elimination can use the zeros, and its work here grows only in proportion to the number of unknowns. A full inverse has an entry for every pair of unknowns, and all of them must be computed and stored.$$,
         'https://ocw.mit.edu/ans7870/2/2.086/F12/MIT2_086F12_notes_unit5.pdf#page=52',
         ARRAY['sparse-matrices', 'linear-systems']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The inverse gives a rounded answer, while elimination is exact$$, false),
  (1, $$The inverse gives the answer for only one choice of `b`$$, false),
  (2, $$The inverse is just as sparse, but its pattern is hard to find$$, false),
  (3, $$The inverse is usually full, so it takes far more memory and work$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tiny-pivot-swamps', 'medium',
         $$Gaussian elimination in double precision reaches a pivot of `10⁻²⁰`, while the other entries are about 1. Why should you swap rows first, although the pivot is not 0?$$,
         $$Dividing by the pivot gives multiples of about `10²⁰`. Next to numbers of that size, an entry of about 1 is rounded away, and its information is lost. Swapping in the largest entry of the column keeps the multiples at most 1 in size.$$,
         'https://fncbook.com/pivoting/#stability',
         ARRAY['pivoting', 'stability']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Huge multiples of its row would drown the other entries$$, true),
  (1, $$Swapping rows makes the matrix better conditioned$$, false),
  (2, $$Such a small pivot is stored as 0 in double precision$$, false),
  (3, $$The matrix has no inverse unless the rows are swapped$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'halve-the-trapezoid-step', 'medium',
         $$The trapezoid rule for integrals has order 2. For a typical smooth function, you halve a step that is already small. What happens to the error, if rounding does not matter?$$,
         $$Order 2 means that the error behaves like a constant times the square of the step. Half the step gives a quarter of the error, for twice the work.$$,
         'https://fncbook.com/integration/#definition-truncationint',
         ARRAY['quadrature', 'order-of-accuracy']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It falls to about a half$$, false),
  (1, $$It falls to about an eighth$$, false),
  (2, $$It falls to about a quarter$$, true),
  (3, $$The number of correct digits doubles$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'only-multiply-by-the-matrix', 'medium',
         $$A system `Ax = b` has millions of unknowns, but each row of `A` has only a few non-zero entries. Why can an iterative (Krylov) method beat elimination here?$$,
         $$Multiplying by a sparse matrix is cheap, and the method never changes the matrix. Elimination can turn many zeros into non-zero entries, which is called fill-in. The price is that you stop at an approximate answer.$$,
         'https://en.wikipedia.org/wiki/Sparse_matrix#Use',
         ARRAY['iterative-methods', 'sparse-matrices']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It works on the inverse of `A`, which is sparse too$$, false),
  (1, $$It has no rounding errors, as it never divides$$, false),
  (2, $$It gives the exact answer after a few steps$$, false),
  (3, $$It only multiplies vectors by `A`, so the zeros stay zeros$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'error-exposed-not-made', 'hard',
         $$Two nearly equal doubles, `x` and `y`, are both results of earlier roundings. Their computed difference has only a few correct digits. Where does the error come from?$$,
         $$Subtracting two doubles that are this close gives the exact difference of the stored numbers. The leading digits cancel, so old errors in the last digits are now a large share of the result. The usual cure is a formula that avoids the subtraction.$$,
         'https://en.wikipedia.org/wiki/Catastrophic_cancellation',
         ARRAY['cancellation', 'rounding-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From an underflow, as the result is too close to 0$$, false),
  (1, $$From the subtraction, which rounds more when the result is small$$, false),
  (2, $$From the earlier roundings, as the subtraction itself is exact$$, true),
  (3, $$From storing the result, as small doubles have fewer digits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'extra-numbers-near-zero', 'hard',
         $$Between 0 and the smallest ordinary doubles, the IEEE standard adds even smaller ones, called subnormals, which have fewer digits. Take finite doubles `x` and `y`. What is true only because of subnormals?$$,
         $$Every difference of two finite doubles is a multiple of the smallest subnormal, so it cannot be rounded to 0 unless it is 0. A test that `x` and `y` differ therefore protects a division by `x − y`. Products can still become 0, and `1/x` can still overflow.$$,
         'https://en.wikipedia.org/wiki/Subnormal_number#Background',
         ARRAY['subnormals', 'underflow']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `x` is close to 0, then `x` has all its digits$$, false),
  (1, $$If `x` and `y` are not 0, then `x · y` is not 0$$, false),
  (2, $$If `x` is not 0, then `1/x` is not infinite$$, false),
  (3, $$If `x` and `y` differ, then `x − y` is not 0$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'correction-that-algebra-kills', 'hard',
         $$Compensated summation adds a small `y` to a large `sum`: it sets `t = sum + y` and then `c = (t − sum) − y`. In exact algebra, `c` is 0. What does `c` hold in floating point?$$,
         $$`t − sum` is the amount that was really added, so taking away `y` leaves the rounding error. The next step uses `c` to put the lost part back. A compiler that simplifies `c` to 0 by algebra destroys the method.$$,
         'https://en.wikipedia.org/wiki/Kahan_summation_algorithm#Possible_invalidation_by_compiler_optimization',
         ARRAY['compensated-summation', 'rounding-error']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Also 0, unless `t` has overflowed$$, false),
  (1, $$The error made by rounding `sum + y`$$, true),
  (2, $$The gap between `t` and the next double$$, false),
  (3, $$The whole of `y`, with its sign reversed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'wiggles-near-the-ends', 'hard',
         $$On the interval from −1 to 1, you draw one polynomial through equally spaced points of the smooth curve `1/(1 + 25x²)`. It swings wildly near the ends. Which change makes the fit improve as you add points?$$,
         $$With equal spacing, more points make the swings worse here, even in exact arithmetic: this is Runge's phenomenon. Points that crowd towards the ends in the right way, such as Chebyshev points, bring the error down to 0.$$,
         'https://en.wikipedia.org/wiki/Runge%27s_phenomenon#Change_of_interpolation_points',
         ARRAY['interpolation', 'runge-phenomenon']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep the spacing equal, but compute with more digits$$, false),
  (1, $$Place the points more densely in the middle$$, false),
  (2, $$Place the points more densely near the ends$$, true),
  (3, $$Keep the spacing equal, as the swings fade in the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stiff-but-almost-flat', 'hard',
         $$The solution of a stiff differential equation has settled down and is almost constant. An explicit method, such as the forward Euler method, still needs tiny steps. Why?$$,
         $$The limit is stability, not accuracy. An implicit method such as backward Euler damps such errors even with large steps, but it has to solve an equation at each step.$$,
         'https://en.wikipedia.org/wiki/Stiff_equation#Background',
         ARRAY['stiffness', 'stability']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$With larger steps, each step would have a larger rounding error$$, false),
  (1, $$With larger steps, it would miss fast changes in the solution$$, false),
  (2, $$With larger steps, it could not solve the equation in each step$$, false),
  (3, $$With larger steps, small errors would grow from step to step$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'random-points-many-dimensions', 'hard',
         $$With `N` random points, the typical error of a Monte Carlo integral falls only like `1/√N`. Why is the method still attractive for an integral over 20 dimensions?$$,
         $$A grid with only 10 points in each direction already needs `10²⁰` points here. Monte Carlo needs a hundred times as many points for one more digit, but that is true in 2 dimensions and in 200.$$,
         'https://en.wikipedia.org/wiki/Monte_Carlo_integration#Overview',
         ARRAY['monte-carlo', 'dimension']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Random points cover the space more evenly than a grid with as many points$$, false),
  (1, $$Its rate does not depend on the dimension, while a grid needs ever more points$$, true),
  (2, $$Its error falls faster as the dimension grows, since more random errors cancel$$, false),
  (3, $$It gives a guaranteed limit on the error, which no grid method can$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tiny-steps-far-away', 'hard',
         $$Each step of an iteration removes only 1% of the remaining error. The program stops when two results in a row are almost equal. How far is the last result from the limit?$$,
         $$The last step covered 1% of the error that was left, so that error was about 100 times the step. Small steps prove closeness only if the method converges fast. When it creeps, the stopping rule has to allow for that.$$,
         'https://en.wikipedia.org/wiki/Banach_fixed-point_theorem#Statement',
         ARRAY['convergence', 'stopping-rules']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$About as far as the last step moved it$$, false),
  (1, $$About 100 times as far as the last step moved it$$, true),
  (2, $$About a hundredth as far as the last step moved it$$, false),
  (3, $$No distance at all, as the results have settled$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'newton-at-a-double-root', 'hard',
         $$Near a root, Newton's method usually doubles the number of correct digits at each step. You use it on `f(x) = (x − 1)²`, starting at `x = 2`. How does the distance to the root change?$$,
         $$Newton subtracts `f/f′ = (x − 1)²/(2(x − 1))`, which is half the distance to the root. Digits double only at a simple root, where the slope is not 0. Here the convergence is merely linear.$$,
         'https://en.wikipedia.org/wiki/Newton%27s_method#Slow_convergence_for_roots_of_multiplicity_greater_than_1',
         ARRAY['newton-method', 'order-of-convergence']
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It halves at each step$$, true),
  (1, $$It is squared at each step$$, false),
  (2, $$It is 0 after the first step$$, false),
  (3, $$It grows, as the slope is close to 0$$, false)
) AS v(position, text, is_correct);
