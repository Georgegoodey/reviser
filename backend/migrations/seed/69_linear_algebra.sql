INSERT INTO topics (slug, title, path, description) VALUES ('linear-algebra', $$Linear algebra$$, ARRAY['Mathematics', 'Linear algebra and calculus'], $$Vectors and the maps between them: span, independence, basis and dimension, matrices as linear maps, rank and null space, determinants as volume, inverses, the dot product and projection, eigenvectors, symmetric matrices, singular values, norms and conditioning.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'span-definition', 'easy',
         $$What is the span of a set of vectors?$$,
         $$Scaling vectors and adding the results gives a linear combination. The span is the set of all linear combinations. For one non-zero vector it is a line through the origin.$$,
         'https://textbooks.math.gatech.edu/ila/spans.html#vectors-defn-span',
         ARRAY['span', 'linear-combinations']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every vector that is perpendicular to all the vectors in the set$$, false),
  (1, $$Every vector you can make by scaling them and adding the results$$, true),
  (2, $$The smallest group of them that are independent of each other$$, false),
  (3, $$Only the vectors you get by adding two of them together$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linear-independence-meaning', 'easy',
         $$Two or more vectors are linearly independent. What does this mean?$$,
         $$If one vector were a combination of the others, it would add nothing to their span. Independent vectors need not be at right angles, and there may be too few of them to reach the whole space.$$,
         'https://textbooks.math.gatech.edu/ila/linear-independence.html#linindep-criterion-inspan',
         ARRAY['independence', 'definitions']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each of them is perpendicular to all of the others$$, false),
  (1, $$Together they can be used to make every vector in the space$$, false),
  (2, $$No two of them have the same length or the same direction$$, false),
  (3, $$None of them can be made by scaling and adding the others$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dimension-counts-basis', 'easy',
         $$What is the dimension of a subspace, such as a plane through the origin?$$,
         $$A basis is a linearly independent set that spans the subspace, and every basis of it has the same size. A plane through the origin in three-dimensional space has dimension 2, although its vectors have three entries.$$,
         'https://textbooks.math.gatech.edu/ila/dimension.html#dimension-defn-dimension',
         ARRAY['dimension', 'basis']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of vectors in any basis of it$$, true),
  (1, $$The number of entries in each of its vectors$$, false),
  (2, $$The number of vectors that it contains$$, false),
  (3, $$The length of the longest vector in it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'columns-are-images', 'easy',
         $$A matrix `A` represents the linear map that sends `x` to `Ax`. What does the first column of `A` show?$$,
         $$Each column is the image of one standard basis vector. Every other vector is a combination of these, so the columns fix the whole map.$$,
         'https://textbooks.math.gatech.edu/ila/linear-transformations.html#matrix-of-transformation',
         ARRAY['matrices', 'linear-maps']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Which vector the map sends to the first standard basis vector$$, false),
  (1, $$The direction in which the map stretches vectors the most$$, false),
  (2, $$Where the map sends the first standard basis vector, `(1, 0, ..., 0)`$$, true),
  (3, $$The first entry of `Ax`, whatever the vector `x` is$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-determinant-flattens', 'easy',
         $$A real 2 by 2 matrix has determinant 0. What does its map do to the unit square?$$,
         $$The absolute value of the determinant is the factor by which the map scales area. A factor of 0 leaves no area at all.$$,
         'https://textbooks.math.gatech.edu/ila/determinants-volumes.html#det-vol-regions',
         ARRAY['determinant', 'area']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It squashes the square onto a line segment or a single point$$, true),
  (1, $$It leaves the square exactly as it was$$, false),
  (2, $$It turns the square without changing its area$$, false),
  (3, $$It stretches the square to twice its original area$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-dot-product', 'easy',
         $$Two non-zero real vectors have dot product 0. How do they point relative to each other?$$,
         $$The dot product is the product of the two lengths and the cosine of the angle between the vectors. The lengths are not zero, so the cosine must be, which means 90 degrees.$$,
         'https://textbooks.math.gatech.edu/ila/dot-product.html#definition-61',
         ARRAY['dot-product', 'orthogonality']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In the same direction$$, false),
  (1, $$In exactly opposite directions$$, false),
  (2, $$At an angle of 45 degrees$$, false),
  (3, $$At an angle of 90 degrees$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eigenvector-meaning', 'easy',
         $$What makes a non-zero vector `v` an eigenvector of a square matrix `A`?$$,
         $$`Av = λv` for some number `λ`, the eigenvalue. The map keeps `v` on its own line and only scales it by `λ`, which may be negative or zero.$$,
         'https://textbooks.math.gatech.edu/ila/eigenvectors.html#essential-6',
         ARRAY['eigenvectors', 'definitions']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Av` is perpendicular to `v`$$, false),
  (1, $$`Av` is a multiple of `v`$$, true),
  (2, $$`Av` has the same length as `v`$$, false),
  (3, $$`Av` is a different vector from `v`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'triangle-inequality', 'easy',
         $$A norm, written `‖v‖`, measures the size of a vector `v`. What does the triangle inequality say about every norm?$$,
         $$Going along `u` and then along `v` cannot be shorter than going straight to `u + v`. This is one of the rules that any measure of size must obey to be called a norm.$$,
         'https://en.wikipedia.org/wiki/Norm_(mathematics)#Definition',
         ARRAY['norms']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`‖u + v‖` is never less than `‖u‖ + ‖v‖`$$, false),
  (1, $$`‖u + v‖` is always equal to `‖u‖ + ‖v‖`$$, false),
  (2, $$`‖u + v‖` is never more than `‖u‖ + ‖v‖`$$, true),
  (3, $$`‖u + v‖` is never more than `‖u‖` alone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inverse-of-product', 'medium',
         $$`A` and `B` are invertible matrices of the same size. Why is the inverse of `AB` equal to `B^-1 A^-1`, with the order reversed?$$,
         $$`(AB)x` means `A(Bx)`. To get back to `x`, first undo `A` and then undo `B`, as you take off shoes before socks.$$,
         'https://textbooks.math.gatech.edu/ila/matrix-inverses.html#li-321',
         ARRAY['inverses', 'composition']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Matrices multiply in any order, so it is only a habit$$, false),
  (1, $$Taking an inverse swaps rows and columns, as a transpose does$$, false),
  (2, $$The determinant changes sign when the order of a product changes$$, false),
  (3, $$`AB` applies `B` first, so undoing it has to start with `A`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rank-plus-nullity', 'medium',
         $$A matrix with 5 columns has rank 3. What is the dimension of its null space, the set of solutions of `Ax = 0`?$$,
         $$The rank and the dimension of the null space add up to the number of columns. Of 5 input dimensions, 3 survive in the output and 2 are sent to zero.$$,
         'https://textbooks.math.gatech.edu/ila/rank-thm.html#rank-theorem',
         ARRAY['rank', 'null-space']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$2$$, true),
  (1, $$3$$, false),
  (2, $$5$$, false),
  (3, $$It also depends on the number of rows$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pairwise-not-enough', 'medium',
         $$Three non-zero vectors lie in three-dimensional space, and no two of them are on the same line through the origin. Must they be linearly independent?$$,
         $$Two of them already span a plane. If the third lies in that plane, it is a combination of the first two. Checking the vectors in pairs is not enough.$$,
         'https://textbooks.math.gatech.edu/ila/linear-independence.html#subsection-21',
         ARRAY['independence']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, that needs all of them to be at right angles$$, false),
  (1, $$Yes, because no two of them are multiples of each other$$, false),
  (2, $$No, all three may lie in one plane through the origin$$, true),
  (3, $$Yes, because there are as many vectors as dimensions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'null-space-many-solutions', 'medium',
         $$`A` is a real matrix. The equation `Ax = b` has a solution, and `Ax = 0` has a solution other than the zero vector. How many solutions does `Ax = b` have?$$,
         $$Add any solution of `Ax = 0` to a solution of `Ax = b` and you get another one. Every multiple of the non-zero solution works, so there are infinitely many.$$,
         'https://textbooks.math.gatech.edu/ila/solution-sets.html#solnsets-translate-span',
         ARRAY['null-space', 'linear-systems']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly one$$, false),
  (1, $$Infinitely many$$, true),
  (2, $$Exactly two$$, false),
  (3, $$One or infinitely many, depending on `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negative-determinant', 'medium',
         $$A real 3 by 3 matrix has determinant -2. What does its map do to the volume and the handedness (left or right) of a solid shape?$$,
         $$The size of the determinant is the factor by which volume is scaled. A negative sign means that the map reverses handedness, as a mirror does.$$,
         'https://www.3blue1brown.com/lessons/determinant/#negative-determinant',
         ARRAY['determinant', 'volume']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It halves the volume and reverses the handedness$$, false),
  (1, $$It doubles the volume and reverses the handedness$$, true),
  (2, $$It doubles the volume and keeps the handedness$$, false),
  (3, $$It halves the volume and keeps the handedness$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'projection-is-closest', 'medium',
         $$`p` is the orthogonal projection of a real vector `b` onto a plane through the origin. What is always true of `p`?$$,
         $$The difference `b - p` is perpendicular to the plane. Moving to any other point of the plane adds a sideways step, which only makes the distance longer.$$,
         'https://textbooks.math.gatech.edu/ila/projections.html#projections-closest-notn',
         ARRAY['projection', 'orthogonality']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the point of the plane that is closest to `b`$$, true),
  (1, $$It is at right angles to every vector in the plane$$, false),
  (2, $$It is a vector of the same length as `b`$$, false),
  (3, $$It is the point of the plane that is furthest from `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dot-product-and-length', 'medium',
         $$For non-zero real vectors, `u · v` is larger than `u · w`. Must `v` be closer in direction to `u` than `w` is?$$,
         $$The dot product is the product of both lengths and the cosine of the angle. To compare directions alone, divide by the lengths first.$$,
         'https://textbooks.math.gatech.edu/ila/dot-product.html#remark-30',
         ARRAY['dot-product', 'angles']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, the dot product takes no account of direction$$, false),
  (1, $$Yes, a larger dot product always means a smaller angle$$, false),
  (2, $$Yes, as long as both dot products are positive$$, false),
  (3, $$No, `v` may be longer but point further away from `u`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'zero-eigenvalue', 'medium',
         $$The number 0 is an eigenvalue of a square matrix `A`. What follows?$$,
         $$An eigenvector `v` for 0 is not zero but satisfies `Av = 0`. The zero vector is also sent to 0, so nothing could tell the two apart and undo the map.$$,
         'https://textbooks.math.gatech.edu/ila/eigenvectors.html#imt-2',
         ARRAY['eigenvalues', 'inverses']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`A` is the zero matrix, because it sends every vector to zero$$, false),
  (1, $$`A` has an inverse, because all of its eigenvalues are known$$, false),
  (2, $$`A` has no inverse, because it sends a non-zero vector to zero$$, true),
  (3, $$Nothing, because 0 is an eigenvalue of every square matrix$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'orthonormal-columns-preserve', 'medium',
         $$The columns of a real square matrix `Q` have length 1 and are at right angles to each other. What does multiplying by `Q` do to vectors?$$,
         $$Such a matrix is called orthogonal. It preserves dot products, and these determine lengths and angles. Rotations and reflections are examples.$$,
         'https://en.wikipedia.org/wiki/Orthogonal_matrix#Overview',
         ARRAY['orthogonal-matrices', 'geometry']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It keeps all lengths and all angles between vectors$$, true),
  (1, $$It keeps all lengths but can change angles between vectors$$, false),
  (2, $$It keeps the direction of every vector but can change its length$$, false),
  (3, $$It flattens all vectors onto one line or plane$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spectral-theorem', 'hard',
         $$What does every real symmetric matrix have that some other real square matrices do not?$$,
         $$A real symmetric matrix always has real eigenvalues and perpendicular eigenvectors that span the space. So it only scales along a set of perpendicular axes. A quarter turn of the plane, in contrast, has no real eigenvector.$$,
         'https://mathbooks.unl.edu/LinearAlgebra/Section-Orthogonal-Matrices-and-Symmetric-Matrices.html#th-PrinAxes',
         ARRAY['symmetric-matrices', 'eigenvectors']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An inverse matrix that is real and symmetric as well$$, false),
  (1, $$A determinant that is different from zero$$, false),
  (2, $$A basis of eigenvectors at right angles to each other$$, true),
  (3, $$Eigenvalues that are all greater than zero$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'largest-singular-value', 'hard',
         $$What does the largest singular value of a real matrix `A` always tell you?$$,
         $$`A` turns the unit sphere into an ellipsoid, possibly a flat one, and the longest half-axis is the largest singular value. For a symmetric matrix this equals the largest absolute eigenvalue, but in general the two differ. Length here means the ordinary (Euclidean) length.$$,
         'https://en.wikipedia.org/wiki/Matrix_norm#Spectral_norm',
         ARRAY['singular-values', 'norms']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The largest absolute value among all of the eigenvalues of `A`$$, false),
  (1, $$The largest factor by which `A` can stretch a vector$$, true),
  (2, $$The largest factor by which `A` can multiply the volume of a shape$$, false),
  (3, $$The largest absolute value of any entry of `A`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tiny-determinant-well-conditioned', 'hard',
         $$`I` is the 10 by 10 identity matrix. The matrix `0.1 I` has determinant `10^-10`. Does this mean that small relative errors in `b` cause large relative errors in the solution of `0.1 I x = b`?$$,
         $$Sensitivity depends on the ratio between the largest and the smallest stretch, called the condition number. Here it is 1, the best possible. A determinant can be tiny just because every entry was scaled down.$$,
         'https://cs357.cs.illinois.edu/textbook/notes/condition.html#things-to-remember-about-condition-numbers',
         ARRAY['conditioning', 'determinant']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because the determinant is positive and not negative$$, false),
  (1, $$Yes, because a matrix with a tiny determinant is nearly singular$$, false),
  (2, $$Yes, because each error is multiplied by a factor of `10^10`$$, false),
  (3, $$No, because `0.1 I` scales every direction by the same factor$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-residual-large-error', 'hard',
         $$You solve `Ax = b` on a computer and get `y`. `Ay` is very close to `b`. `A` is invertible, but its condition number is huge. What can you conclude about `y`?$$,
         $$The condition number limits how much a relative error can grow between `b` and the solution. When it is huge, two very different vectors can give almost the same result, so a good fit proves little.$$,
         'https://cs357.cs.illinois.edu/textbook/notes/condition.html#residual-vs-error',
         ARRAY['conditioning', 'linear-systems']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may still be far from the true solution$$, true),
  (1, $$It must be very close to the true solution$$, false),
  (2, $$It must be very far from the true solution$$, false),
  (3, $$It is one of several true solutions$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'repeated-eigenvalues', 'hard',
         $$An `n` by `n` matrix with `n` different eigenvalues has a basis of eigenvectors. What if it has fewer than `n` different eigenvalues?$$,
         $$The identity has the single eigenvalue 1, and every non-zero vector is an eigenvector. A shear of the plane also has only the eigenvalue 1, but its eigenvectors all lie on one line, so they cannot form a basis.$$,
         'https://textbooks.math.gatech.edu/ila/diagonalization.html#ol-109',
         ARRAY['eigenvectors', 'diagonalisation']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It never has such a basis$$, false),
  (1, $$It always has such a basis as well$$, false),
  (2, $$It may or may not have such a basis$$, true),
  (3, $$It has such a basis only if it is invertible$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'least-squares-residual', 'hard',
         $$A real system `Ax = b` has no solution, so you choose an `x` that makes the length of `b - Ax` as small as possible. Why is `b - Ax` then perpendicular to every column of `A`?$$,
         $$The vectors `Ax` fill a subspace, and the closest one to `b` is the projection of `b` onto it. Any part of the error lying along a column could be removed by adjusting `x`.$$,
         'https://textbooks.math.gatech.edu/ila/least-squares.html#subsection-78',
         ARRAY['least-squares', 'projection']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The columns of `A` are always perpendicular to each other$$, false),
  (1, $$The vector `b` is perpendicular to every column of `A`$$, false),
  (2, $$Its length is zero, and a zero vector is perpendicular to all$$, false),
  (3, $$If it were not, a small change in `x` could make it shorter$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'similar-matrices', 'hard',
         $$Two matrices are related by `B = P^-1 A P`, where `P` is invertible. How are the maps that they represent related?$$,
         $$`P` translates coordinates from one basis to the other, `A` acts, and `P^-1` translates back. So `A` and `B` share everything that does not depend on the basis, such as eigenvalues, rank and determinant.$$,
         'https://textbooks.math.gatech.edu/ila/similarity.html#subsection-56',
         ARRAY['change-of-basis', 'similarity']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are inverse maps, so each of them undoes the other$$, false),
  (1, $$They are the same map, described in two different bases$$, true),
  (2, $$They are different maps that agree on the eigenvectors of `A`$$, false),
  (3, $$They are different maps with the same null space$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-sided-inverse', 'hard',
         $$`A` is a real matrix with 3 rows and 2 columns, and `BA` is the 2 by 2 identity matrix. Can `AB` be the 3 by 3 identity matrix?$$,
         $$`AB` first maps three dimensions into two, so it loses information that `A` cannot restore. Only for square matrices does an inverse on one side always work on the other.$$,
         'https://en.wikipedia.org/wiki/Inverse_element#Matrices',
         ARRAY['inverses', 'rank']
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because the outputs of `AB` fill at most two dimensions$$, true),
  (1, $$No, because the product `AB` does not exist for these sizes$$, false),
  (2, $$Yes, because a left inverse is always a right inverse too$$, false),
  (3, $$Yes, but only if the columns of `A` are perpendicular$$, false)
) AS v(position, text, is_correct);
