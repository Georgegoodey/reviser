INSERT INTO topics (slug, title, path, description) VALUES ('calculus-optimisation', $$Calculus and optimisation$$, ARRAY['Mathematics', 'Linear algebra and calculus'], $$Change, accumulation and finding the best value: limits and continuity, derivatives as linear approximation, the chain rule, gradients, Jacobians and Hessians, Taylor approximation, integrals, minima and saddle points, convexity and Lagrange multipliers.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'derivative-rate-of-change', 'easy',
         $$What does the derivative of a function at a point measure?$$,
         $$The derivative is the instantaneous rate of change, which is also the slope of the tangent line. Close to the point, the function behaves almost like that line.$$,
         'https://openstax.org/books/calculus-volume-1/pages/3-1-defining-the-derivative#fs-id1169739269977',
         ARRAY['derivatives']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How large the function is at that point$$, false),
  (1, $$The area under the graph up to that point$$, false),
  (2, $$How fast the function is changing at that point$$, true),
  (3, $$The average value of the function up to that point$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'limit-ignores-the-point', 'easy',
         $$As `x` approaches 2, `f(x)` approaches 5. What does this alone tell you about `f(2)`?$$,
         $$A limit describes the values of `f` near the point, not at the point itself. Only if `f` is continuous at 2 must `f(2)` equal the limit.$$,
         'https://openstax.org/books/calculus-volume-1/pages/2-2-the-limit-of-a-function#fs-id1170572479385',
         ARRAY['limits']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing: `f(2)` may be 5, another number or undefined$$, true),
  (1, $$`f(2)` must be 5, since the limit is reached at 2$$, false),
  (2, $$`f(2)` must be defined, but it may differ from 5$$, false),
  (3, $$`f(2)` must be undefined, since `x` never reaches 2$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'continuity-at-a-point', 'easy',
         $$`f` is defined at `a` and all around it. Which condition is the definition of "`f` is continuous at `a`"?$$,
         $$The limit must exist, and it must match the value at the point. If it exists but differs from `f(a)`, the graph has a single point out of place.$$,
         'https://openstax.org/books/calculus-volume-1/pages/2-4-continuity#fs-id1170571048312',
         ARRAY['continuity', 'limits']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The limit of `f(x)` as `x` approaches `a` exists$$, false),
  (1, $$The derivative of `f` at `a` exists and is not zero$$, false),
  (2, $$The values of `f` on both sides of `a` are positive$$, false),
  (3, $$The limit of `f(x)` as `x` approaches `a` equals `f(a)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-derivative-holds-fixed', 'easy',
         $$What does the partial derivative of `f(x, y)` with respect to `x` measure?$$,
         $$All variables except one are treated as constants. The result is an ordinary rate of change along the `x` direction.$$,
         'https://openstax.org/books/calculus-volume-3/pages/4-3-partial-derivatives#fs-id1167793367079',
         ARRAY['partial-derivatives']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How fast `f` changes as `y` changes and `x` stays fixed$$, false),
  (1, $$How fast `f` changes as `x` changes and `y` stays fixed$$, true),
  (2, $$How fast `f` changes as `x` and `y` change by equal amounts$$, false),
  (3, $$How fast `x` changes as `y` changes and `f` stays fixed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gradient-vector', 'easy',
         $$A differentiable function `f(x, y, z)` returns a single number. In the usual `x`, `y`, `z` coordinates, what is its gradient at a point?$$,
         $$The gradient collects the rates of change in all coordinate directions into one vector. Its dot product with a direction of length 1 gives the slope in that direction.$$,
         'https://en.wikipedia.org/wiki/Gradient#Cartesian_coordinates',
         ARRAY['gradient', 'partial-derivatives']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The sum of its three partial derivatives there$$, false),
  (1, $$The vector of its three partial derivatives there$$, true),
  (2, $$The largest of its three partial derivatives there$$, false),
  (3, $$The table of all its second partial derivatives there$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'integral-signed-area', 'easy',
         $$A continuous curve lies partly above and partly below the `x` axis. What does its definite integral from left to right give?$$,
         $$Parts below the axis have negative height, so they count as negative area. The integral can be zero even if the curve is far from the axis.$$,
         'https://openstax.org/books/calculus-volume-1/pages/5-2-the-definite-integral#fs-id1170571600645',
         ARRAY['integrals']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The area above the axis plus the area below it$$, false),
  (1, $$The area above the axis, ignoring the rest$$, false),
  (2, $$The area above the axis minus the area below it$$, true),
  (3, $$The length of the curve between its two ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chain-rule-rates-multiply', 'easy',
         $$Near a point, `u` changes twice as fast as `x`, and `y` changes three times as fast as `u`. How fast does `y` change compared with `x`?$$,
         $$This is the chain rule: rates of change along a chain are multiplied. If `x` moves by a tiny step, `u` moves by two such steps and `y` by three times that.$$,
         'https://en.wikipedia.org/wiki/Chain_rule#Intuitive_explanation',
         ARRAY['chain-rule']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Six times as fast$$, true),
  (1, $$Five times as fast$$, false),
  (2, $$Three times as fast$$, false),
  (3, $$One and a half times as fast$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'convex-chord', 'easy',
         $$You join two points on the graph of a convex function of one variable with a straight segment. Where is the graph between those two points?$$,
         $$This is the definition of convex: the graph never rises above any of its chords. A bowl shape is typical, and a straight line also counts.$$,
         'https://en.wikipedia.org/wiki/Convex_function#Definition',
         ARRAY['convexity', 'definitions']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On or above the segment$$, false),
  (1, $$Exactly on the segment$$, false),
  (2, $$Above it at first, then below it$$, false),
  (3, $$On or below the segment$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'corner-has-no-derivative', 'medium',
         $$The function `|x|`, the absolute value of `x`, is continuous everywhere. Why does it have no derivative at 0?$$,
         $$A derivative needs one slope that fits from both sides. At a corner the two sides disagree, so continuity does not guarantee a derivative.$$,
         'https://openstax.org/books/calculus-volume-1/pages/3-2-the-derivative-as-a-function#fs-id1169737978576',
         ARRAY['derivatives', 'continuity']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The slope becomes steeper and steeper as `x` gets close to 0$$, false),
  (1, $$The slope is -1 just to the left of 0 and 1 just to the right$$, true),
  (2, $$The function has a gap in its graph at the point where `x` is 0$$, false),
  (3, $$The function has its lowest value there, so it cannot have a slope$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ftc-rate-of-area', 'medium',
         $$`f` is continuous, and `F(x)` is the integral of `f` from a fixed starting point up to `x`. How fast does `F` change as `x` moves to the right?$$,
         $$A tiny step to the right adds a thin strip whose height is `f(x)`. This is one part of the fundamental theorem of calculus: `F'(x) = f(x)`.$$,
         'https://openstax.org/books/calculus-volume-1/pages/5-3-the-fundamental-theorem-of-calculus#fs-id1170571704350',
         ARRAY['integrals', 'fundamental-theorem']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At the rate `f'(x)`, the slope of the curve at `x`$$, false),
  (1, $$At the rate `F(x)`, the area collected up to `x`$$, false),
  (2, $$At a constant rate, the average height of the curve$$, false),
  (3, $$At the rate `f(x)`, the height of the curve at `x`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'any-antiderivative-works', 'medium',
         $$To integrate a continuous `f` from `a` to `b`, you find a function `F` whose derivative is `f` and take `F(b) - F(a)`. Why does it not matter which such `F` you use?$$,
         $$Adding a constant does not change a derivative. The same constant appears in `F(b)` and in `F(a)`, so it vanishes when you subtract.$$,
         'https://openstax.org/books/calculus-volume-1/pages/5-3-the-fundamental-theorem-of-calculus#fs-id1170572135837',
         ARRAY['integrals', 'fundamental-theorem']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any two of them differ by a constant, which cancels$$, true),
  (1, $$Only one function can have `f` as its derivative$$, false),
  (2, $$Any two of them have equal values at `a` and at `b`$$, false),
  (3, $$The error from choosing a wrong one is too small to see$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gradient-and-level-curve', 'medium',
         $$A smooth function `f(x, y)` has a gradient that is not zero at a point. How does the gradient lie relative to the level curve there, the curve along which `f` keeps the same value?$$,
         $$Along the level curve `f` does not change, so the slope in that direction is zero. The gradient must therefore be perpendicular to it.$$,
         'https://openstax.org/books/calculus-volume-3/pages/4-6-directional-derivatives-and-the-gradient#fs-id1167793628079',
         ARRAY['gradient', 'level-sets']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Along the curve, touching it at that point$$, false),
  (1, $$At right angles only if the curve is a circle$$, false),
  (2, $$At right angles to the curve$$, true),
  (3, $$At an angle that depends on the values of `f`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'jacobian-best-linear-map', 'medium',
         $$A differentiable map takes `n` real numbers to `m` real numbers. What does its Jacobian matrix at a point describe?$$,
         $$The Jacobian holds the first partial derivatives of every output. It does for such maps what the slope of the tangent line does for a function of one variable.$$,
         'https://en.wikipedia.org/wiki/Jacobian_matrix_and_determinant#Jacobian_matrix',
         ARRAY['jacobian', 'linear-approximation']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The second derivatives, which show how sharply the map bends there$$, false),
  (1, $$The distance between the point and the place that it is mapped to$$, false),
  (2, $$The set of nearby points that are all mapped to the same output$$, false),
  (3, $$The linear map that best approximates how outputs change nearby$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'second-order-taylor-term', 'medium',
         $$Near `a`, a smooth function is approximated by its tangent line at `a`. What does the next Taylor term, the one with `(x - a)^2`, take into account?$$,
         $$The tangent line matches the value and the slope at `a`. The quadratic term also matches the second derivative, so the approximation can bend with the curve.$$,
         'https://en.wikipedia.org/wiki/Taylor%27s_theorem#Motivation',
         ARRAY['taylor', 'linear-approximation']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How far the function is from zero at `a`$$, false),
  (1, $$How the slope of the function is changing at `a`$$, true),
  (2, $$How steep the function is on average$$, false),
  (3, $$How long the function takes to return to `a`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-over-zero', 'medium',
         $$As `x` approaches `a`, both `f(x)` and `g(x)` approach 0, and `g(x)` is not 0 for `x` near `a`. What does this tell you about the limit of `f(x) / g(x)`?$$,
         $$The result depends on how fast each part shrinks. Near 0, `x^2 / x` tends to 0, `5x / x` tends to 5, and `x / x^3` grows without limit.$$,
         'https://en.wikipedia.org/wiki/Indeterminate_form#Indeterminate_form_0/0',
         ARRAY['limits', 'indeterminate-forms']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is 1, since both parts shrink to the same value$$, false),
  (1, $$It is 0, since the top part shrinks to 0$$, false),
  (2, $$Too little: it could be any number, or not exist$$, true),
  (3, $$It does not exist, since you cannot divide by 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'second-derivative-zero', 'medium',
         $$For a smooth function of one variable, `f'(a) = 0` and `f''(a) = 0`. What kind of point is `a`?$$,
         $$The second derivative test gives no answer here. At 0, `x^4` has a minimum, `-x^4` has a maximum and `x^3` has neither.$$,
         'https://openstax.org/books/calculus-volume-1/pages/4-5-derivatives-and-the-shape-of-a-graph#fs-id1165043254223',
         ARRAY['critical-points', 'second-derivative']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It could be a minimum, a maximum or neither$$, true),
  (1, $$It must be neither a minimum nor a maximum$$, false),
  (2, $$It must be a minimum, but a very flat one$$, false),
  (3, $$It must lie on a stretch where `f` is constant$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'saddle-point-hessian', 'medium',
         $$The gradient of a smooth `f(x, y)` is zero at a point. The Hessian there, the matrix of second partial derivatives, has one positive and one negative eigenvalue. What is the point?$$,
         $$The eigenvalues give the curvature along two perpendicular directions. One curves up and the other curves down, as on a horse's saddle or a mountain pass.$$,
         'https://en.wikipedia.org/wiki/Hessian_matrix#Second-derivative_test',
         ARRAY['hessian', 'saddle-points']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A local minimum, because one of the two eigenvalues is above zero$$, false),
  (1, $$A local maximum, because one of the two eigenvalues is below zero$$, false),
  (2, $$A saddle point, where `f` rises in some directions and falls in others$$, true),
  (3, $$It cannot be decided, because the signs of the eigenvalues differ$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-negative-gradient-is-steepest', 'hard',
         $$At a point, a differentiable function has a gradient that is not zero. Why does the function fall fastest in the direction exactly opposite to the gradient?$$,
         $$For a direction of length 1, that dot product is the gradient's length times the cosine of the angle between them. It is lowest when the two point in opposite directions. This describes only the point itself, not where the minimum is.$$,
         'https://openstax.org/books/calculus-volume-3/pages/4-6-directional-derivatives-and-the-gradient#fs-id1167794067004',
         ARRAY['gradient', 'steepest-descent']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The slope in a direction is its dot product with the gradient$$, true),
  (1, $$The nearest minimum always lies exactly in that direction$$, false),
  (2, $$The function curves more in that direction than in any other$$, false),
  (3, $$The function rises in every direction except that one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'convex-local-is-global', 'hard',
         $$Why is every local minimum of a convex function also a global minimum?$$,
         $$Suppose some distant point were lower. The segment from the local minimum to it slopes down from the start, and a convex graph lies on or below that segment. So points right next to the minimum would be lower too, a contradiction.$$,
         'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=152',
         ARRAY['convexity', 'minima']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A convex function has exactly one point where its slope is zero$$, false),
  (1, $$A convex function rises without limit in every direction$$, false),
  (2, $$A lower point elsewhere would make the function discontinuous$$, false),
  (3, $$A lower point elsewhere would force lower values right beside it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strictly-convex-at-most-one', 'hard',
         $$A function on the whole real line is strictly convex, so its graph lies strictly below every chord between the two ends. At how many points does it reach its minimum?$$,
         $$Two lowest points are impossible, because the graph between them would dip even lower. But there may be none: `e^x` is strictly convex and keeps falling towards 0 without reaching it.$$,
         'https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf#page=151',
         ARRAY['convexity', 'minima']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At exactly one point$$, false),
  (1, $$At one point or at none$$, true),
  (2, $$At one point or at many$$, false),
  (3, $$At exactly two points$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-derivatives-not-enough', 'hard',
         $$Both partial derivatives of `f(x, y)` exist at a point. What does this guarantee about `f` there?$$,
         $$Partial derivatives look only along two lines through the point, so `f` can jump on other paths. If they also exist and are continuous all around the point, `f` is differentiable there.$$,
         'https://en.wikipedia.org/wiki/Partial_derivative#Definition',
         ARRAY['partial-derivatives', 'continuity']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That it is differentiable$$, false),
  (1, $$That it is continuous, but no more$$, false),
  (2, $$Not even that it is continuous$$, true),
  (3, $$That it has a slope in every direction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lagrange-parallel-gradients', 'hard',
         $$You minimise a smooth `f(x, y)` along the smooth curve `g(x, y) = 0`, on which the gradient of `g` is never zero. Why must the gradient of `f` at the best point be a multiple of the gradient of `g`?$$,
         $$The gradient of `g` is perpendicular to the curve. If the gradient of `f` had any part along the curve, you could walk the opposite way and do better.$$,
         'https://openstax.org/books/calculus-volume-3/pages/4-8-lagrange-multipliers#fs-id1167794055797',
         ARRAY['lagrange-multipliers', 'gradient']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Otherwise a small move along the curve would make `f` lower$$, true),
  (1, $$Otherwise the best point would not lie on the curve at all$$, false),
  (2, $$The gradient of `f` is always zero at the best point on a curve$$, false),
  (3, $$The two functions must have equal values at the best point$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multiplier-as-sensitivity', 'hard',
         $$You minimise a cost `f(x)` subject to `g(x) = c`, using `L = f(x) + λ(c - g(x))`. The problem is smooth, and the best point changes smoothly with `c`. What does the multiplier `λ` tell you at the best point?$$,
         $$The multiplier is the rate of change of the best value with respect to the constraint level. Economists call it a shadow price: what one more unit of `c` is worth, for a small change.$$,
         'https://en.wikipedia.org/wiki/Lagrange_multiplier#Interpretation_of_the_Lagrange_multipliers',
         ARRAY['lagrange-multipliers']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How far the best point is from meeting the constraint$$, false),
  (1, $$How fast the lowest cost changes as `c` is changed$$, true),
  (2, $$How many other points have the same lowest cost$$, false),
  (3, $$How much lower the cost would be with no constraint$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'minimum-at-an-endpoint', 'hard',
         $$A differentiable function on the closed interval from 0 to 1 has its lowest value at `x = 0`. Must its (one-sided) derivative at 0 be zero?$$,
         $$The rule "derivative zero at a minimum" holds only inside an interval, where you can step both ways. At the left end the function just must not fall as you step in, as with `f(x) = x`.$$,
         'https://en.wikipedia.org/wiki/Variational_inequality#The_problem_of_finding_the_minimal_value_of_a_real-valued_function_of_real_variable',
         ARRAY['minima', 'derivatives']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, it can be positive or negative$$, false),
  (1, $$No, it must be greater than zero$$, false),
  (2, $$Yes, as at every minimum of a function$$, false),
  (3, $$No, it can also be positive, but not negative$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'taylor-series-of-flat-function', 'hard',
         $$At 0, a function has the value 0, and its derivatives of every order exist and are all 0. Must the function be zero close to 0?$$,
         $$Its Taylor series is 0 everywhere, but the function `e^(-1/x^2)`, with value 0 at 0, fits the description and is positive for every other `x`. It is just extremely flat at 0.$$,
         'https://en.wikipedia.org/wiki/Taylor_series#Convergence_and_analyticity',
         ARRAY['taylor', 'convergence']
  FROM topics WHERE slug = 'calculus-optimisation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because the Taylor series does not converge nearby$$, false),
  (1, $$No, a function need not equal its Taylor series nearby$$, true),
  (2, $$Yes, because the derivatives at one point fix a function$$, false),
  (3, $$Yes, because its slope can never move away from zero$$, false)
) AS v(position, text, is_correct);
