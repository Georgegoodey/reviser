INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'linear-algebra';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'span-independence-dimension', 0, $$Span, independence and dimension$$, $note$A vector can stand for a point, a step or a velocity. [1] Given a few vectors, two questions come up again and again. What can be built from them? Is any of them unnecessary?

### Vectors

A **vector** is a list of numbers written in a column. The numbers are its **entries**. Here they are always **real numbers**, the ordinary numbers of the number line. For example,

$$
\begin{pmatrix} 3 \\ 1 \end{pmatrix}
$$

is an arrow that goes 3 to the right and 1 up. To save space, it is also written $(3, 1)$. Arrows start at the **origin**, the point where every entry is 0, unless something else is said. The vector with only zeros is the **zero vector**, also written 0. [1]

Two things can be done with vectors: [1]

- **Add** them, entry by entry: $(3, 1) + (1, 2) = (4, 3)$. As arrows, follow the first and then the second.
- **Scale** them, by multiplying every entry by the same number: $2(3, 1) = (6, 2)$. The arrow stays on its line and gets longer or shorter. A negative number turns it round.

### Span

Scale each of your vectors by any number you like, then add the results. What you get is a **linear combination** of them. [1] The **span** of the vectors is the set of all their linear combinations. One non-zero vector spans a line through the origin. Two vectors that are not on the same line span a plane. [2]

### Linear independence

Sometimes one vector is already a linear combination of the others. Then it adds nothing: remove it and the span stays the same. Such a set of vectors is **linearly dependent**. If no vector in the set is a combination of the others, the set is **linearly independent**. [3]

Independence asks for less than it may seem to. Two vectors are independent as soon as they are on different lines, so they need not be at right angles. Independent vectors need not reach everything either. A single non-zero vector is independent, but spans only a line. [3]

### Basis and dimension

A line or a plane through the origin is a **subspace**: a set that contains the origin, and that you cannot leave by adding or scaling its vectors. The origin alone is a subspace too. Every subspace is the span of some vectors. [4]

A **basis** of a subspace is a set of independent vectors that spans it. Nothing is missing and nothing is unnecessary. Apart from the origin alone, every subspace has endlessly many bases. Whichever one you pick, you count the same number of vectors. This number is its **dimension**. In a subspace of dimension $n$, any $n$ independent vectors are a basis. [5]

So dimension counts the vectors needed to build the subspace, not the entries in each vector. A line through the origin has dimension 1, even when it is a line in space and its vectors have three entries.

### Worked example

Take $u = (1, 2)$, $v = (3, 1)$ and $w = (5, 5)$.

1. Is $v$ a multiple of $u$? Turning the entry 1 into 3 takes a factor of 3, but $3 \cdot 2 = 6$, not 1. So it is not, and $u$ and $v$ are independent.
2. Is $w$ a combination $au + bv$? That needs $a + 3b = 5$ and $2a + b = 5$.
3. The first equation gives $a = 5 - 3b$. The second becomes $10 - 6b + b = 5$, so $b = 1$ and $a = 2$.
4. Check: $2(1, 2) + 1(3, 1) = (5, 5)$.

So $w$ is unnecessary, and the three vectors together are dependent. Their span is the whole plane, of dimension 2. Both $u, v$ and $u, w$ are bases of it. [3] [5]

### The usual mistake

It is tempting to test vectors in pairs. In the example, no two of the three are on the same line, so every pair is independent. All three together are not. The question for each vector is whether it lies in the span of **all** the others. Once two vectors span a plane, a third one adds something only if it points out of that plane. [3]$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Vectors$$, 'https://textbooks.math.gatech.edu/ila/vectors.html'),
    (2, $$Interactive Linear Algebra: Vector Equations and Spans$$, 'https://textbooks.math.gatech.edu/ila/spans.html#subsection-13'),
    (3, $$Interactive Linear Algebra: Linear Independence$$, 'https://textbooks.math.gatech.edu/ila/linear-independence.html'),
    (4, $$Interactive Linear Algebra: Subspaces$$, 'https://textbooks.math.gatech.edu/ila/subspaces.html'),
    (5, $$Interactive Linear Algebra: Basis and Dimension$$, 'https://textbooks.math.gatech.edu/ila/dimension.html#subsection-25')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('linear-combination', $card$What is a linear combination of some vectors?$card$, $card$What you get by scaling each of them by a number and adding the results.$card$, 'https://textbooks.math.gatech.edu/ila/vectors.html'),
    ('removing-redundant-vector', $card$One vector of a set is a combination of the others. What happens to the span if you remove it?$card$, $card$Nothing. The span stays the same.$card$, 'https://textbooks.math.gatech.edu/ila/linear-independence.html'),
    ('two-vectors-dependent', $card$When are two vectors linearly dependent?$card$, $card$When one of them is a multiple of the other, so that they are on the same line.$card$, 'https://textbooks.math.gatech.edu/ila/linear-independence.html'),
    ('basis-conditions', $card$Which two conditions make some vectors a basis of a subspace?$card$, $card$They are linearly independent, and they span the subspace.$card$, 'https://textbooks.math.gatech.edu/ila/dimension.html#subsection-25')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('span-definition', 'linear-independence-meaning', 'pairwise-not-enough', 'dimension-counts-basis');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'matrices-as-maps', 1, $$Matrices as maps$$, $note$A **matrix** is a table of numbers. The useful way to see it is as a **map**, a rule that takes a vector in and gives a vector out. [2] Then three questions make sense. Where does each vector go? Can the map be undone? What is lost on the way?

### A matrix times a vector

To find $Ax$, scale each column of $A$ by the matching entry of $x$, and add the results: [1]

$$
\begin{pmatrix} 2 & 1 \\ 0 & 3 \end{pmatrix} \begin{pmatrix} 4 \\ 5 \end{pmatrix} = 4 \begin{pmatrix} 2 \\ 0 \end{pmatrix} + 5 \begin{pmatrix} 1 \\ 3 \end{pmatrix} = \begin{pmatrix} 13 \\ 15 \end{pmatrix}
$$

So $x$ needs one entry for each column, and $Ax$ has one entry for each row. Sums and factors pass straight through: $A(x + y) = Ax + Ay$, and $A(cx) = c\,Ax$ for any number $c$. [1] A map that does this is called **linear**. [2]

The **standard basis vectors** have a single 1 and otherwise zeros. In the plane they are $e_1 = (1, 0)$ and $e_2 = (0, 1)$. Multiplying by $e_2$ takes none of the first column and exactly one of the second. So each column shows where one standard basis vector lands. Any vector can be built from the standard basis vectors, so once you know the columns, you know what happens to every vector. [2]

### Products and inverses

$(AB)x$ means $A(Bx)$: the matrix on the right acts first. So each column of $AB$ is $A$ times the matching column of $B$. The order matters, as $AB$ and $BA$ are usually different. [3]

The **identity matrix** $I$ has ones on the diagonal from top left to bottom right, and zeros elsewhere. It leaves every vector as it was. [2] A matrix with 3 rows and 2 columns is a "3 by 2" matrix. It is **square** if it has as many rows as columns. A square matrix $A$ is **invertible** if there is a matrix $A^{-1}$, its **inverse**, with $A^{-1}A = I$ and $AA^{-1} = I$. The inverse undoes $A$. [4]

To undo two steps, undo the last one first. Let $A$ and $B$ be invertible and of the same size. In $AB$ the last step is $A$, so the inverse of $AB$ is $B^{-1}A^{-1}$. The inner pair cancels, then the outer pair: $B^{-1}(A^{-1}A)B = B^{-1}B = I$. [4]

### What gets lost

The **null space** of $A$ is the set of all solutions of $Ax = 0$, the inputs that are sent to the zero vector. The span of the columns of $A$ is the set of all outputs. Its dimension is the **rank** of $A$. These two always balance: [5]

$$
\text{rank} + \text{dimension of the null space} = \text{number of columns}
$$

The null space also decides how many solutions $Ax = b$ has. Suppose that $Ap = b$ and $Az = 0$. Then $A(p + z) = Ap + Az = b + 0 = b$, so $p + z$ is a solution too. All solutions have this form: if $Aq = b$ as well, then $A(q - p) = 0$, so $q$ is $p$ plus a vector of the null space. [6] If the null space contains a vector $z$ other than zero, it contains all multiples of $z$, and different multiples give different solutions. If it contains only the zero vector, there is at most one solution. [7]

### Worked example

$$
A = \begin{pmatrix} 1 & 3 & 2 \\ 2 & 6 & 5 \end{pmatrix}
$$

1. The second column is 3 times the first, so it adds nothing. The first and third are on different lines. The rank is 2.
2. There are 3 columns, so the null space has dimension $3 - 2 = 1$. It is the line through $z = (-3, 1, 0)$, because $-3(1, 2) + 1(3, 6) + 0(2, 5) = (0, 0)$.
3. One solution of $Ax = (3, 7)$ is $p = (1, 0, 1)$. Then $p + z = (-2, 1, 1)$ is another, and so is $p + 2z = (-5, 2, 1)$. There is no end to them.

### The usual mistake

For square matrices, $BA = I$ is enough to make $B$ the inverse of $A$. [8] For other shapes it is not. Take

$$
A = \begin{pmatrix} 1 \\ 2 \end{pmatrix}, \quad B = \begin{pmatrix} 1 & 0 \end{pmatrix}, \quad BA = \begin{pmatrix} 1 \end{pmatrix}, \quad AB = \begin{pmatrix} 1 & 0 \\ 2 & 0 \end{pmatrix}
$$

For $AB$, the columns of $B$ are the single numbers 1 and 0, so the columns of $AB$ are $1 \cdot (1, 2)$ and $0 \cdot (1, 2)$. $BA$ is the identity of size 1, but $AB$ is not an identity. $B$ squeezes the plane into a single number, and $A$ can only turn that number into a point on one line. The same happens whenever $A$ has more rows than columns. Its rank is at most its number of columns, so its outputs cannot fill the whole output space. [7] Every output of $AB$ is an output of $A$, so $AB$ cannot be the identity.$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Matrix Equations$$, 'https://textbooks.math.gatech.edu/ila/matrix-equations.html'),
    (2, $$Interactive Linear Algebra: Linear Transformations$$, 'https://textbooks.math.gatech.edu/ila/linear-transformations.html'),
    (3, $$Interactive Linear Algebra: Matrix Multiplication$$, 'https://textbooks.math.gatech.edu/ila/matrix-multiplication.html'),
    (4, $$Interactive Linear Algebra: Matrix Inverses$$, 'https://textbooks.math.gatech.edu/ila/matrix-inverses.html#subsection-41'),
    (5, $$Interactive Linear Algebra: The Rank Theorem$$, 'https://textbooks.math.gatech.edu/ila/rank-thm.html#rank-theorem'),
    (6, $$Interactive Linear Algebra: Solution Sets$$, 'https://textbooks.math.gatech.edu/ila/solution-sets.html#solnsets-translate-span'),
    (7, $$Interactive Linear Algebra: One-to-one and Onto Transformations$$, 'https://textbooks.math.gatech.edu/ila/one-to-one-onto.html'),
    (8, $$Interactive Linear Algebra: The Invertible Matrix Theorem$$, 'https://textbooks.math.gatech.edu/ila/invertible-matrix-thm.html#matrix-inv-left-right')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('matrix-times-vector', $card$How do you find $Ax$ from the columns of $A$?$card$, $card$Scale each column by the matching entry of $x$ and add the results.$card$, 'https://textbooks.math.gatech.edu/ila/matrix-equations.html'),
    ('product-order', $card$In the product $AB$, which matrix acts on a vector first?$card$, $card$$B$, because $(AB)x = A(Bx)$.$card$, 'https://textbooks.math.gatech.edu/ila/matrix-multiplication.html'),
    ('null-space-definition', $card$What is the null space of a matrix $A$?$card$, $card$The set of all solutions of $Ax = 0$.$card$, 'https://textbooks.math.gatech.edu/ila/rank-thm.html#rank-theorem'),
    ('rank-definition', $card$What is the rank of a matrix?$card$, $card$The dimension of the span of its columns, which is the set of all its outputs.$card$, 'https://textbooks.math.gatech.edu/ila/rank-thm.html#rank-theorem'),
    ('single-solution', $card$$Ax = b$ has a solution. When is it the only one?$card$, $card$When the null space of $A$ contains only the zero vector.$card$, 'https://textbooks.math.gatech.edu/ila/one-to-one-onto.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('columns-are-images', 'inverse-of-product', 'rank-plus-nullity', 'null-space-many-solutions', 'one-sided-inverse');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'lengths-angles-projections', 2, $$Lengths, angles and projections$$, $note$Spans and maps say what can be reached. They do not say how long a vector is, or how close you can get to something out of reach. One simple operation answers both.

### The dot product

Multiply matching entries and add: $(3, 1) \cdot (2, 4) = 6 + 4 = 10$. This is the **dot product**. It is a number, not a vector. [1]

It gives the length of a vector, by the theorem of Pythagoras: [1]

$$
\lVert x \rVert = \sqrt{x \cdot x}, \quad \text{for example} \quad \lVert (2, 3, 6) \rVert = \sqrt{4 + 9 + 36} = 7
$$

It also gives the angle $\alpha$ between two non-zero vectors: [1]

$$
x \cdot y = \lVert x \rVert \, \lVert y \rVert \cos \alpha
$$

The cosine is 1 for the same direction, 0 for a right angle and −1 for opposite directions. So two non-zero vectors are perpendicular exactly when their dot product is 0. The zero vector counts as perpendicular to every vector. [1]

The dot product mixes length and direction. Compare two vectors with $x = (1, 0)$. The vector $(2, 0)$ points the same way as $x$, and the dot product is 2. The vector $(4, 4)$ is 45 degrees away, yet its dot product is 4. To compare directions only, divide by both lengths.

### Norms

Length is one example of a **norm**, a measure of the size of a vector. Every norm obeys these rules: [2]

- No size is negative, and only the zero vector has size 0.
- Scaling a vector by a number multiplies its size by that number without its sign. Both 3 and −3 make it 3 times as large.
- **Triangle inequality:** $\lVert x + y \rVert \le \lVert x \rVert + \lVert y \rVert$. The arrows $x$, $y$ and $x + y$ form a triangle, and no side is longer than the other two together.

### Projection

Let $W$ be a line or plane through the origin, or any other subspace. The **orthogonal projection** of $b$ onto $W$ is the vector $p$ in $W$ for which $b - p$ is perpendicular to everything in $W$. It is also the closest vector to $b$ in $W$. [3] To see why, take a step $s$ from $p$ to another point of $W$. The step is at right angles to $b - p$, so by Pythagoras the new distance is the longest side of a right-angled triangle.

Onto the line through $u$, the projection is [3]

$$
p = \frac{b \cdot u}{u \cdot u} \, u
$$

### Worked example

Project $b = (4, 7)$ onto the line through $u = (2, 1)$.

1. $b \cdot u = 8 + 7 = 15$ and $u \cdot u = 4 + 1 = 5$, so $p = 3u = (6, 3)$.
2. What is left is $b - p = (-2, 4)$. Check: $(-2, 4) \cdot (2, 1) = -4 + 4 = 0$.
3. The distance is $\sqrt{4 + 16} \approx 4.47$. Another point of the line, $2u = (4, 2)$, is 5 away.

### Equations without a solution

If $Ax = b$ has no solution, $b$ is outside the span of the columns of $A$. A **least-squares solution** is an $x$ that brings $Ax$ as close to $b$ as possible. Then $Ax$ is the projection of $b$ onto that span, so $b - Ax$ is perpendicular to every column. [4] As long as $b - Ax$ leans towards some column, taking a little more of that column brings $Ax$ closer. If it leans away, take a little less.

### Matrices that keep lengths and angles

Vectors are **orthonormal** when each has length 1 and any two are perpendicular. A square matrix $Q$ with orthonormal columns is called **orthogonal**. [5] It keeps every dot product: $(Qx) \cdot (Qy) = x \cdot y$. Rotations and reflections are of this kind. [6] To see why, write $x_1, x_2, \dots$ for the entries of $x$. Then $Qx$ is $x_1$ times the first column plus $x_2$ times the second, and so on, and $Qy$ is built in the same way. In their dot product, every pair of different columns gives 0 and every column with itself gives 1, so only $x_1y_1 + x_2y_2 + \dots$ is left. Since lengths and angles come from dot products, $Q$ keeps those as well.

### The usual mistake

Perpendicular columns are not enough, despite the name. The columns of an orthogonal matrix must also have length 1. [5] The matrix

$$
\begin{pmatrix} 2 & 0 \\ 0 & 5 \end{pmatrix}
$$

has perpendicular columns, but it doubles the length of $(1, 0)$.$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Dot Products and Orthogonality$$, 'https://textbooks.math.gatech.edu/ila/dot-product.html'),
    (2, $$CS 357 Textbook, University of Illinois: Vectors, Matrices, and Norms$$, 'https://cs357.cs.illinois.edu/textbook/notes/vec-mat.html#vector-norm'),
    (3, $$Interactive Linear Algebra: Orthogonal Projection$$, 'https://textbooks.math.gatech.edu/ila/projections.html#subsection-73'),
    (4, $$Interactive Linear Algebra: The Method of Least Squares$$, 'https://textbooks.math.gatech.edu/ila/least-squares.html#subsection-78'),
    (5, $$Coordinated Linear Algebra: Orthogonal Matrices$$, 'https://mathbooks.unl.edu/LinearAlgebra/Section-Orthogonal-Matrices-and-Symmetric-Matrices.html#Subsection-Orthogonal-Matrices'),
    (6, $$Wikipedia: Orthogonal matrix$$, 'https://en.wikipedia.org/wiki/Orthogonal_matrix#Overview')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('length-from-dot-product', $card$How do you get the length of a vector from a dot product?$card$, $card$Take the square root of its dot product with itself.$card$, 'https://textbooks.math.gatech.edu/ila/dot-product.html'),
    ('compare-directions', $card$How do you use the dot product to compare directions only?$card$, $card$Divide it by both lengths. The result is the cosine of the angle.$card$, 'https://textbooks.math.gatech.edu/ila/dot-product.html'),
    ('projection-remainder', $card$$p$ is the orthogonal projection of $b$ onto a subspace. Which way does $b - p$ point?$card$, $card$At right angles to every vector in the subspace.$card$, 'https://textbooks.math.gatech.edu/ila/projections.html#subsection-73'),
    ('least-squares-solution', $card$What does a least-squares solution of $Ax = b$ make as small as possible?$card$, $card$The length of $b - Ax$.$card$, 'https://textbooks.math.gatech.edu/ila/least-squares.html#subsection-78'),
    ('orthogonal-matrix', $card$What makes a square matrix orthogonal?$card$, $card$Its columns have length 1 and are at right angles to each other.$card$, 'https://mathbooks.unl.edu/LinearAlgebra/Section-Orthogonal-Matrices-and-Symmetric-Matrices.html#Subsection-Orthogonal-Matrices')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('zero-dot-product', 'dot-product-and-length', 'triangle-inequality', 'projection-is-closest', 'orthonormal-columns-preserve', 'least-squares-residual');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'determinants-conditioning', 3, $$Determinants and condition numbers$$, $note$A map can enlarge shapes, shrink them, flatten them or flip them over. The determinant measures the effect on area or volume. Singular values measure the effect on lengths. The second is what you need to know how far a computed answer can be trusted.

### The determinant

The determinant of a square matrix is a single number. For two rows and columns it is [1]

$$
\det \begin{pmatrix} a & b \\ c & d \end{pmatrix} = ad - bc
$$

Its size and its sign mean different things.

- **Size.** Without its sign, the determinant is the factor by which the map scales every area in the plane, or every volume in space. [2]
- **Sign.** A negative determinant means that the map also flips shapes over. In the plane, a clockwise turn becomes an anticlockwise one. In space, a right hand becomes a left hand. [2] [3]
- **Zero.** All area or volume is lost. The plane is squashed onto a line or a single point, and space onto a plane, a line or a point. [3] A square matrix has an inverse exactly when its determinant is not 0. [1]

For example, the columns $(1, 3)$ and $(2, 1)$ give $1 \cdot 1 - 2 \cdot 3 = -5$. Every area becomes 5 times as large, and every shape is flipped over. The columns $(1, 2)$ and $(3, 6)$ give $1 \cdot 6 - 3 \cdot 2 = 0$, because they are on the same line and so are all outputs.

### Singular values

Take all vectors of length 1 in the plane. Their tips form a circle. A matrix with two rows and two columns turns this circle into an ellipse, which is a stretched circle, possibly a flat one. The lengths from its centre to its furthest and nearest points are the **singular values** of the matrix. In more dimensions, a sphere becomes an ellipsoid in the same way. [4]

So the largest singular value is the largest factor by which the matrix stretches any vector. [5] You cannot read it off as the largest entry. If all four entries are 1, then $(1, 1)$ goes to $(2, 2)$, which is twice as long.

### The condition number

Suppose that you solve $Ax = b$, but $b$ was measured or rounded and is slightly wrong. How wrong can $x$ be? For a square matrix, the **condition number** is the largest singular value divided by the smallest. If the smallest is 0, the matrix has no inverse and the condition number counts as infinite. [5] It limits the damage: [6]

$$
\text{relative error in } x \;\le\; \text{condition number} \times \text{relative error in } b
$$

A **relative error** is the length of the error divided by the length of the correct vector. The best possible condition number is 1. Multiplying a whole matrix by a non-zero number does not change it, however tiny that makes the determinant. In a diagonal matrix, where everything off the diagonal is 0, it is the largest diagonal entry divided by the smallest, ignoring signs. [6]

| Diagonal entries | Determinant | Condition number |
| --- | --- | --- |
| 0.001 and 0.002 | 0.000002 | 2 |
| 1000 and 0.001 | 1 | 1,000,000 |

The first matrix has a tiny determinant, yet it is safe to use: it shrinks all directions by similar factors. The second has a perfectly ordinary determinant, but it is dangerous.

### Worked example

Let $A$ be diagonal with entries 1 and 0.001, and let $b = (1, 0)$. The true solution of $Ax = b$ is $(1, 0)$. Someone offers $y = (1, 3)$.

1. $Ay = (1, 0.003)$. The **residual**, $b - Ay = (0, -0.003)$, is tiny.
2. The error, $y - x = (0, 3)$, is 3 times as long as the true solution.
3. $y$ solves the equation exactly for the right side $Ay$ instead of $b$. So the residual plays the part of the error in $b$. [6]
4. Both $b$ and the true solution have length 1, so these lengths are also the relative errors: 0.003 and 3.
5. The condition number is $1 \div 0.001 = 1000$, and $1000 \times 0.003 = 3$. The error is as large as the limit allows.

The guess $(1.003, 0)$ has a residual of the same length, 0.003, but its error is only 0.003 too. So the residual alone does not show which guess is the good one. It is reliable evidence only when the condition number is small. [6]

### The usual mistake

People read a tiny determinant as "almost no inverse". The determinant is not a good sign of that; the condition number is. [6]$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Determinants: Definition$$, 'https://textbooks.math.gatech.edu/ila/determinants-definitions-properties.html'),
    (2, $$Interactive Linear Algebra: Determinants and Volumes$$, 'https://textbooks.math.gatech.edu/ila/determinants-volumes.html'),
    (3, $$3Blue1Brown: The determinant$$, 'https://www.3blue1brown.com/lessons/determinant/'),
    (4, $$Wikipedia: Singular value decomposition$$, 'https://en.wikipedia.org/wiki/Singular_value_decomposition#Geometric_meaning'),
    (5, $$CS 357 Textbook, University of Illinois: Singular Value Decomposition$$, 'https://cs357.cs.illinois.edu/textbook/notes/svd.html#euclidean-norm-of-matrices'),
    (6, $$CS 357 Textbook, University of Illinois: Condition Numbers$$, 'https://cs357.cs.illinois.edu/textbook/notes/condition.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('determinant-size', $card$What does the size of a determinant tell you, ignoring its sign?$card$, $card$The factor by which the map scales areas, or volumes in space.$card$, 'https://textbooks.math.gatech.edu/ila/determinants-volumes.html'),
    ('determinant-and-inverse', $card$How does the determinant show whether a square matrix has an inverse?$card$, $card$It has one exactly when its determinant is not 0.$card$, 'https://textbooks.math.gatech.edu/ila/determinants-definitions-properties.html'),
    ('condition-number-definition', $card$How is the condition number of an invertible matrix found from its singular values?$card$, $card$Divide the largest by the smallest.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/svd.html#2-norm-condition-number'),
    ('condition-number-use', $card$What does the condition number of $A$ limit when you solve $Ax = b$?$card$, $card$How much a relative error in $b$ can grow in the solution.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/condition.html'),
    ('residual-meaning', $card$What does the residual $b - Ay$ tell you about an approximate solution $y$ of $Ax = b$?$card$, $card$How well $y$ fits the equation, not how close it is to the true solution.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/condition.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('zero-determinant-flattens', 'negative-determinant', 'largest-singular-value', 'tiny-determinant-well-conditioned', 'small-residual-large-error');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'eigenvectors', 4, $$Eigenvectors$$, $note$A matrix usually turns a vector off its own line. Some matrices have special lines that they only stretch, shrink or reverse. Along these lines, a complicated map is as simple as multiplying by a number.

### The idea

A non-zero vector $v$ is an **eigenvector** of a square matrix $A$ when $Av = \lambda v$ for some real number $\lambda$ (the Greek letter lambda). The number $\lambda$ is its **eigenvalue**. So $v$ and $Av$ are on the same line, and $\lambda$ is the scale: 2 doubles $v$, 1 leaves it as it was, and −1 reverses it. [1]

Take

$$
A = \begin{pmatrix} 2 & 1 \\ 1 & 2 \end{pmatrix}
$$

| $v$ | $Av$ | Eigenvector? |
| --- | --- | --- |
| $(1, 1)$ | $(3, 3)$ | Yes, $\lambda = 3$ |
| $(1, -1)$ | $(1, -1)$ | Yes, $\lambda = 1$ |
| $(1, 0)$ | $(2, 1)$ | No, it left its line |

To check a vector: [1]

1. Multiply it by $A$.
2. Look for one number that gives $Av$ when every entry of $v$ is multiplied by it.
3. If there is one, it is the eigenvalue. If not, $v$ is not an eigenvector.

To find the eigenvalues themselves, subtract $\lambda$ from each diagonal entry of $A$ and find where the determinant is 0. [2] Here $(2 - \lambda)^2 - 1 = 0$, so $\lambda$ is 3 or 1.

### Eigenvalue zero

If 0 is an eigenvalue, some non-zero $v$ has $Av = 0$. So $v$ is in the null space, and $A$ has no inverse. The reverse is true as well: a square matrix without an inverse has the eigenvalue 0. [1]

### A basis of eigenvectors

If a matrix with $n$ rows and columns has $n$ independent eigenvectors, they are a basis, and the map only scales along these directions. Eigenvectors for different eigenvalues are always independent, so $n$ different eigenvalues are enough to give such a basis. [3]

They are not necessary, though. With fewer eigenvalues, count the independent eigenvectors: [3]

$$
B = \begin{pmatrix} 3 & 0 & 0 \\ 0 & 3 & 0 \\ 0 & 0 & 1 \end{pmatrix}, \quad C = \begin{pmatrix} 3 & 1 \\ -1 & 1 \end{pmatrix}
$$

- $B$ multiplies the first two entries by 3 and leaves the third, so its only eigenvalues are 3 and 1. Yet $(1, 0, 0)$ and $(0, 1, 0)$ belong to 3, and $(0, 0, 1)$ belongs to 1. These three form a basis.
- $C$ has only the eigenvalue 2, because $(3 - \lambda)(1 - \lambda) + 1 = (\lambda - 2)^2$. Write $v = (x, y)$. Then $Cv = 2v$ needs $3x + y = 2x$, so $y = -x$. All its eigenvectors are on one line, so there is no basis.

### Symmetric matrices

A matrix is **symmetric** when it is its own mirror image across the diagonal from top left to bottom right, as $A$ and $B$ are. For every symmetric matrix of real numbers, you can choose a basis of real eigenvectors in which any two are perpendicular. No other real matrix allows this. [4] For $A$, check that $(1, 1) \cdot (1, -1) = 0$.

### The same map in another basis

The entries of a vector say how much to take of each standard basis vector. In another basis, the same arrow gets other numbers. Put the new basis vectors in the columns of a matrix $P$. Then $P$ turns new numbers into the usual ones, and $P^{-1}$ turns them back. [5]

Take $A$ from above and the basis $(1, 1)$ and $(1, -1)$. The arrow $(3, 1)$ is $2(1, 1) + 1(1, -1)$, so its new numbers are $(2, 1)$. $A$ multiplies the first by 3 and leaves the second, which gives $(6, 1)$. In the usual numbers that is $6(1, 1) + 1(1, -1) = (7, 5)$, the same as $A(3, 1)$.

So $P^{-1}AP$ translates, applies $A$, and translates back. It does to every arrow exactly what $A$ does. The matrices $A$ and $P^{-1}AP$ are called **similar**, and have the same eigenvalues and determinant. [5] For this basis:

$$
P = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix}, \quad P^{-1}AP = \begin{pmatrix} 3 & 0 \\ 0 & 1 \end{pmatrix}
$$

The eigenvalues are now on the diagonal. [3]

### The usual mistake

The zero vector never counts as an eigenvector. $A0 = \lambda 0$ holds for every $\lambda$, so it would have no particular eigenvalue. The eigenvalue, on the other hand, may be zero. [1]$note$
  FROM topics WHERE slug = 'linear-algebra'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Interactive Linear Algebra: Eigenvalues and Eigenvectors$$, 'https://textbooks.math.gatech.edu/ila/eigenvectors.html'),
    (2, $$Interactive Linear Algebra: The Characteristic Polynomial$$, 'https://textbooks.math.gatech.edu/ila/characteristic-polynomial.html'),
    (3, $$Interactive Linear Algebra: Diagonalization$$, 'https://textbooks.math.gatech.edu/ila/diagonalization.html'),
    (4, $$Coordinated Linear Algebra: Real Spectral Theorem$$, 'https://mathbooks.unl.edu/LinearAlgebra/Section-Orthogonal-Matrices-and-Symmetric-Matrices.html#th-PrinAxes'),
    (5, $$Interactive Linear Algebra: Similarity$$, 'https://textbooks.math.gatech.edu/ila/similarity.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('eigenvalue-meaning', $card$What does an eigenvalue tell you?$card$, $card$The number by which the matrix scales its eigenvector.$card$, 'https://textbooks.math.gatech.edu/ila/eigenvectors.html'),
    ('finding-eigenvalues', $card$How do you find the eigenvalues of a square matrix $A$?$card$, $card$Subtract $\lambda$ from each diagonal entry and find where the determinant is 0.$card$, 'https://textbooks.math.gatech.edu/ila/characteristic-polynomial.html'),
    ('zero-vector-excluded', $card$Why does the zero vector not count as an eigenvector?$card$, $card$$A0 = \lambda 0$ holds for every $\lambda$, so it would have no particular eigenvalue.$card$, 'https://textbooks.math.gatech.edu/ila/eigenvectors.html'),
    ('different-eigenvalues', $card$What is always true of eigenvectors that belong to different eigenvalues?$card$, $card$They are linearly independent.$card$, 'https://textbooks.math.gatech.edu/ila/diagonalization.html'),
    ('diagonal-in-eigenbasis', $card$The columns of $P$ are a basis of eigenvectors of $A$. What does $P^{-1}AP$ look like?$card$, $card$It is diagonal, with the eigenvalues on the diagonal.$card$, 'https://textbooks.math.gatech.edu/ila/diagonalization.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('eigenvector-meaning', 'zero-eigenvalue', 'spectral-theorem', 'repeated-eigenvalues', 'similar-matrices');
