INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'numerical-computing';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'floating-point-numbers', 0, $$Floating-point numbers$$, $note$There are endlessly many real numbers, but a computer gives each number the same small amount of space. So only some numbers can be stored, and every other number is replaced by a stored one nearby. It helps to know which numbers are stored and how far apart they are. [1]

### Binary fractions

Computers mostly write numbers in base 2. A binary digit is called a **bit**, and the places after the point stand for 1/2, 1/4, 1/8 and so on. So 101.11 in binary is $4 + 1 + 1/2 + 1/4 = 5.75$. [2]

A binary fraction that ends is a whole number divided by a power of 2. [1] Take 0.3, which is 3/10. No power of 2 is a multiple of 10, so 3/10 cannot be written in that way. Its binary digits repeat without end, and any fixed number of bits has to cut them off. More bits bring the stored value closer, but never make it exact.

### The format

A **floating-point number** has a sign, a significand and an exponent: $\pm\, s \times 2^n$. The **significand** $s$ has a fixed number of bits after the point. It is at least 1 and less than 2, except for 0 and the tiny numbers described below. The usual format is the **double**. It uses 64 bits, of which 52 are the bits after the point of $s$. That is worth about 16 decimal digits. [1]

Between $2^n$ and $2^{n+1}$, doubles are evenly spaced, with gaps of $2^{n-52}$. So the gap doubles at each power of 2. Compared with the numbers themselves, it stays about equally small. In absolute terms, large numbers lie much further apart than small ones. The gap just above 1 is $2^{-52} \approx 2.2 \times 10^{-16}$, called **machine epsilon**. [1]

A number that falls into a gap is **rounded**, normally to the nearest stored number. [3]

### Special values

- **Overflow.** The largest double is about $1.8 \times 10^{308}$. A result far beyond it becomes **infinity**. [2]
- **NaN**, "not a number", is the result of an operation without a sensible value, such as infinity minus infinity. Any test whether NaN equals something says no, even when NaN is compared with itself. It is the only value with this property. [4] [5]
- **Subnormals.** The smallest ordinary positive double is about $2.2 \times 10^{-308}$. Below it, the standard (IEEE 754) adds evenly spaced numbers down to about $4.9 \times 10^{-324}$. Their significand starts with 0, so they have fewer significant digits. [2]

Subnormals fill the space next to 0. All finite doubles are whole multiples of the smallest subnormal, and so is the difference of two of them. Therefore two different finite doubles never have a computed difference of 0. Without subnormals, a small difference could be rounded to 0. [6] Products get no such protection: the product of two tiny doubles can still be rounded to 0. And dividing 1 by the smallest subnormal overflows.

### Worked example

Take a small format: 3 bits after the point, and exponents from $-3$ to 5.

1. From 1 to 2 the gap is 1/8. From 32 to 64 it is $32/8 = 4$.
2. So 35 and 37 are not stored. The neighbours are 32, 36 and 40, and both numbers are rounded to 36. Two different whole numbers have become one.
3. The smallest ordinary positive number is $2^{-3} = 1/8$. Near it, the gap is $1/64$.
4. Both $9/64$ and $11/64$ are stored. Their difference is $2/64 = 1/32$, which is below $1/8$. As a subnormal it is stored exactly. Without subnormals, it would be rounded to 0.

### The usual mistake

The largest double is huge, so it is tempting to think that every whole number below it is stored. That holds only while the gap is at most 1. From $2^{53}$ on, the gap is 2 or more, and whole numbers that fall into a gap are silently rounded. Nothing overflows, and no warning appears. [1] [3]$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Fundamentals of Numerical Computation: Floating-point numbers$$, 'https://fncbook.com/floating-point/#definition-float'),
    (2, $$University of Illinois, CS 357: Floating Point Representation$$, 'https://cs357.cs.illinois.edu/textbook/notes/fp.html#number-systems-and-bases'),
    (3, $$University of Illinois, CS 357: Rounding$$, 'https://cs357.cs.illinois.edu/textbook/notes/rounding.html#round-off-errors'),
    (4, $$Goldberg, Floating-Point Arithmetic: NaNs$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#899'),
    (5, $$Goldberg, Floating-Point Arithmetic: The IEEE Standard in languages$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#1063'),
    (6, $$Goldberg, Floating-Point Arithmetic: Denormalized Numbers$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#929')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('floating-point-parts', $card$Which three parts make up a floating-point number?$card$, $card$A sign, a significand and an exponent.$card$, 'https://fncbook.com/floating-point/#definition-float'),
    ('machine-epsilon', $card$What is machine epsilon?$card$, $card$The gap between 1 and the next larger floating-point number. For doubles it is about $2.2 \times 10^{-16}$.$card$, 'https://fncbook.com/floating-point/#definition-macheps'),
    ('finite-binary-fraction', $card$Which fractions have binary digits that come to an end?$card$, $card$Those that can be written as a whole number divided by a power of 2.$card$, 'https://fncbook.com/floating-point/#definition-float'),
    ('double-decimal-digits', $card$About how many decimal digits can a double (64-bit floating-point number) hold?$card$, $card$About 16.$card$, 'https://fncbook.com/floating-point/#definition-float'),
    ('overflow-result', $card$In standard floating point, what does a result become if it is far larger than the largest number of the format?$card$, $card$Infinity. This is called overflow.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/fp.html#infinity')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('gaps-grow', 'tenth-in-binary', 'nan-not-itself', 'integers-past-the-limit', 'extra-numbers-near-zero');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'rounding-errors-and-comparisons', 1, $$Rounding errors and comparisons$$, $note$A floating-point number has a fixed number of digits, so almost every calculation rounds somewhere. Each single error is tiny. Two questions decide whether it matters: how large is it compared with the result, and can a later step enlarge it?

### Two ways to measure an error

The **absolute error** is the distance between the approximate value and the true value. It has the same unit as the value. The **relative error** is the absolute error divided by the size of the true value, if that is not 0. It has no unit. [1]

For the same absolute error, the relative error is larger when the true value is smaller. A relative error of about $10^{-k}$ means that about $k$ leading digits are right. [1] [2]

Rounding keeps the relative error small. A double is a 64-bit floating-point number. Rounding to the nearest double causes a relative error of at most $2^{-53}$, about $10^{-16}$, unless the result is too large or too close to 0 for the format. [2]

### Comparing two results

In the standard IEEE 754, adding, subtracting, multiplying and dividing each work as if they found the exact result and then rounded it. [3] Two formulas that are equal in algebra can round at different steps, so their last digits may differ. This is not chance: the same steps in the same format, with the same rounding rule, give the same digits. Still, testing whether two such results are exactly equal often says no when the answer should be yes.

Ask instead whether the difference is below a limit, called a **tolerance**. One fixed limit does not suit all sizes: [4]

- For numbers much smaller than the limit, every difference is below it. So all of them count as equal, even when one is many times another.
- For very large numbers, even neighbouring doubles differ by more than the limit. So only identical numbers count as equal.

The tolerance should therefore grow with the numbers compared, for example a small fraction of the larger one. Near 0 a fraction alone fails too. If one number is 0, the difference is 100% of the other, however tiny that is. An extra absolute limit, chosen for the problem, covers this case. [4]

### Cancellation

Take two nearly equal numbers and subtract them. Their leading digits agree and disappear. What remains comes from the last digits, and these hold the errors of earlier steps. This is **cancellation**. [5]

The subtraction is not to blame. If two doubles have the same sign and are within a factor of 2 of each other, their computed difference is exact. [6] So it is right for the numbers as they were stored, but those were already slightly wrong. The absolute error is at most the sum of the two old ones. But the result is now small, so the relative error can be large. The cure is a formula that never subtracts the two close numbers. [5]

### Worked example

Find $\sqrt{102} - \sqrt{101}$, keeping 5 significant digits at every step. The true value is $0.0496293\ldots$

1. The roots are rounded to 10.100 and 10.050. Each relative error is below 0.005%.
2. The subtraction gives 0.050 exactly. Compared with the true value, the relative error is now about 0.7%.
3. Multiply and divide by the sum of the roots. The difference becomes $(102 - 101) / (\sqrt{102} + \sqrt{101})$, which is 1 divided by the sum.
4. The sum is 20.150, and $1 / 20.150$ is rounded to 0.049628. The relative error is about 0.003%.

Both ways use the same rounded roots. Only the first lets their errors take over.

### The usual mistake

A computer shows as many digits after a cancellation as before. This is **precision**, the number of digits kept. It says nothing about **accuracy**, which is how many of those digits are right. [2]$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$University of Illinois, CS 357: Absolute and Relative Error$$, 'https://cs357.cs.illinois.edu/textbook/notes/error.html#absolute-and-relative-error'),
    (2, $$Fundamentals of Numerical Computation: Precision and accuracy$$, 'https://fncbook.com/floating-point/#precision-and-accuracy'),
    (3, $$Goldberg, Floating-Point Arithmetic: Operations$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#866'),
    (4, $$The Floating-Point Guide: Comparison$$, 'https://floating-point-gui.de/errors/comparison/#dont-use-absolute-error-margins'),
    (5, $$Goldberg, Floating-Point Arithmetic: Cancellation$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#700'),
    (6, $$Goldberg, Floating-Point Arithmetic: Theorem 11$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#1173')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('relative-error-definition', $card$How do you get the relative error from the absolute error?$card$, $card$Divide it by the size of the true value, which must not be 0.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/error.html#absolute-and-relative-error'),
    ('rounding-relative-error', $card$Roughly how large is the relative error of rounding an ordinary number to the nearest double (64-bit floating-point number)?$card$, $card$At most about $10^{-16}$.$card$, 'https://fncbook.com/floating-point/#precision-and-accuracy'),
    ('cancellation-definition', $card$In numerical computing, what is cancellation?$card$, $card$The loss of correct leading digits when two nearly equal numbers are subtracted.$card$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#700'),
    ('relative-tolerance-at-zero', $card$Why is a purely relative tolerance useless for comparing a number with 0?$card$, $card$The difference is always 100% of the other number, however tiny that number is.$card$, 'https://floating-point-gui.de/errors/comparison/#look-out-for-edge-cases'),
    ('precision-or-accuracy', $card$What is the difference between the precision and the accuracy of a computed number?$card$, $card$Precision is how many digits are kept. Accuracy is how many of them are right.$card$, 'https://fncbook.com/floating-point/#precision-and-accuracy')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('same-error-different-share', 'equal-in-maths-not-in-code', 'one-tolerance-for-all', 'error-exposed-not-made');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'long-sums-and-products', 2, $$Long sums and products$$, $note$Averages, totals and probabilities often combine thousands or millions of numbers. One rounding is harmless. In a long sum or product, the order and the method can decide whether the result is right.

### Small numbers added to a large total

Floating-point numbers have gaps between them, and the gaps are wider around large numbers. A computed sum is the exact sum, rounded to a stored number. [1] Suppose that you add a number that is smaller in size than half the gap next to the total, with rounding to nearest. Then the nearest stored number is the old total, and nothing changes. [1] [2]

If you repeat such an addition, each addend is lost in the same way. If the addends all have the same sign, the errors do not cancel, as each of them drops a whole addend. The cure is to total the small numbers on their own before the large one joins them. Their sum may be large enough to count.

### Grouping

The order of two numbers does not matter. For finite $a$ and $b$, $a + b$ and $b + a$ have the same exact sum, which is rounded in the same way. [4] The grouping of three numbers does matter. $(a + b) + c$ and $a + (b + c)$ round different sums on the way, so their results can differ. Floating-point addition is not **associative**. [1]

This shows when several processors share a sum. Each adds up a part, and the partial sums are then combined. If the part that is ready first is also added first, the grouping changes from run to run, and so can the last digits. Nothing random happens inside an addition. If you fix the order of all steps, the result can be repeated. [3]

### Carrying the error along

**Compensated summation** repairs a sum as it goes. Call the running total $S$ and the next number $Y$. [4]

1. Compute the new total $T$, which is $S + Y$ after rounding.
2. Compute $T - S$. This is the part of $Y$ that really arrived in the total.
3. Subtract $Y$ from that. What remains is the rounding error of step 1.
4. Subtract this error from the next number before you add it.

The method relies on $S$ being at least as large in size as $Y$. In algebra, $(S + Y) - S - Y$ is always 0. In floating point it is the error that you want to keep. So software that simplifies the formula by algebra destroys the method. With plain summation the error bound grows with the count of numbers. With compensated summation it stays almost the same. [4]

### Worked example

Keep 3 significant digits. Start at 500 and add 0.4 five times. The exact sum is 502.

With plain addition, 500.4 is rounded to 500 each time, so the total stays 500. Adding the five small numbers first gives 2.0, and then $500 + 2.0 = 502$. Compensated summation also gets there:

| Step | Number minus old error | Total | New error |
|---|---|---|---|
| 1 | 0.4 | 500 | −0.4 |
| 2 | 0.8 | 501 | 0.2 |
| 3 | 0.2 | 501 | −0.2 |
| 4 | 0.6 | 502 | 0.4 |
| 5 | 0 | 502 | 0 |

### Long products

Multiply enough numbers that are well below 1 in size, and the product gets far smaller than the smallest positive number of the format. It is rounded to 0. This is **underflow**. Changing the order cannot help, as the true product itself is too small to store.

If all factors are positive, add their **logarithms** instead, because $\log(ab) = \log a + \log b$. The sum is a number of ordinary size. A larger product also has a larger logarithm, so you can still compare. [5]

For example, 400 factors of 0.01 give $10^{-800}$, and 395 of them give $10^{-790}$. As 64-bit floating-point numbers, both products are stored as 0. Their base-10 logarithms, −800 and −790, show that the second is larger.

### The usual mistake

It is tempting to expect that rounding errors average out if there are enough of them. They do not when every step rounds in the same direction, as in the sum above. [2]$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$University of Illinois, CS 357: Floating Point Arithmetic$$, 'https://cs357.cs.illinois.edu/textbook/notes/rounding.html#example-floating-point-equality'),
    (2, $$The Floating-Point Guide: Error Propagation$$, 'https://floating-point-gui.de/errors/propagation/'),
    (3, $$Benmouhoub, Garoche and Martel, Summation for Parallel Numerical Methods, page 2$$, 'https://arxiv.org/pdf/2205.05339#page=2'),
    (4, $$Goldberg, Floating-Point Arithmetic: Optimizers and Kahan summation$$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#1070'),
    (5, $$University of Illinois, CS 440: Naive Bayes, underflow$$, 'https://courses.grainger.illinois.edu/cs440/fa2021/lectures/bayes4.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('underflow-definition', $card$In floating point, what is underflow?$card$, $card$A result is too close to 0 for the format, so it loses digits or becomes 0.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/fp.html#subnormal-numbers'),
    ('logarithm-of-product', $card$What is the logarithm of a product of positive numbers?$card$, $card$The sum of their logarithms.$card$, 'https://courses.grainger.illinois.edu/cs440/fa2021/lectures/bayes4.html'),
    ('compensated-summation-gain', $card$What is gained by compensated (Kahan) summation in floating point?$card$, $card$The error bound hardly grows with the count of numbers. With plain summation it grows in proportion to the count.$card$, 'https://docs.oracle.com/cd/E19957-01/806-3568/ncg_goldberg.html#1076')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('parallel-sum-changes', 'tiny-terms-vanish', 'correction-that-algebra-kills', 'many-small-probabilities');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'large-linear-systems', 3, $$Large systems of linear equations$$, $note$Many models end in a system of linear equations, often a large one. It is written $Ax = b$. The **matrix** $A$ is the table of coefficients, $x$ holds the unknowns and $b$ the right-hand sides. The method decides whether the answer is accurate, and whether it arrives at all.

### Elimination and pivots

**Gaussian elimination** subtracts multiples of one equation from the equations below it, so that one unknown disappears from them. It repeats this for the next unknown. At the end, the last equation has one unknown left, and the others follow from the bottom up. The number that you divide by to find the multiples is the **pivot**. [1]

A pivot of 0 stops the method, but a pivot close to 0 is dangerous too. Dividing by it gives huge multiples. When these are subtracted from ordinary entries in floating point, the results have room only for the leading digits. The ordinary entries are rounded away, and their information is lost. [1]

**Row pivoting** prevents this. Before each stage, swap rows so that the largest available entry of the column, ignoring signs, becomes the pivot. Then no multiple is larger than 1 in size. [1]

Swapping changes only the order of the equations, not the problem. A problem is **well conditioned** if small relative errors in its data cause only small relative errors in its solution. This depends on the problem, not on the method, so a swap does not change it. A swap improves the **stability** of the method: its own rounding errors are enlarged less. [1] [9]

### Worked example

Keep 3 significant digits. The system is $0.001x + 3y = 9$ and $2x + 4y = 14$. Its solution is close to $x = 1$, $y = 3$.

1. Without a swap, the multiple is $2 / 0.001 = 2000$.
2. The second equation becomes $(4 - 6000)y = 14 - 18000$. Both sides are rounded, to $-6000y = -18000$. The 4 and the 14 have vanished.
3. So $y = 3$. The first equation gives $0.001x = 9 - 9$, so $x = 0$, which is wrong.
4. After a swap, the multiple is $0.001 / 2 = 0.0005$. Then $3.00y = 8.99$, so $y = 3.00$, and $2x = 14 - 12$ gives $x = 1$.

### Use the zeros

A matrix is **sparse** if most of its entries are 0. Large systems are often sparse, because each equation involves only a few unknowns. If the non-zero entries stay within a fixed distance of the diagonal, where the row and column numbers are equal, and no row swaps are needed, then twice as many unknowns need only about twice as much work. [2]

The **inverse** $A^{-1}$, if it exists, undoes $A$, so $x = A^{-1}b$. But the inverse of a sparse matrix is usually full. The equations are linked, so each right-hand side affects almost every unknown. With $n$ unknowns, that makes about $n^2$ entries to compute and store. So solve the system directly instead. [3]

### Methods that only multiply

For less tidy patterns, elimination can put other numbers in many places that held a 0. This is **fill-in**. [4] A **Krylov method** avoids it. A **vector** is a list of numbers, such as $b$. From $b$ the method computes $Ab$, $A(Ab)$ and so on, and combines these vectors into approximations of $x$ that usually improve. It never changes $A$, so the zeros stay. Each multiplication needs only the non-zero entries, so it is cheap. [5] But you get only an approximation, and must decide when it is good enough. [6]

### The usual mistake

It is tempting to stop when the steps become small. Suppose that the results approach the limit from one side, and that each step multiplies the error by the same factor $r$, between 0 and 1. This is the simplest case of **linear convergence**. [7] If the error was $e$, it is now $re$, so the step covered $e - re$. Divide the two: [8]

$$
\frac{\text{error left}}{\text{last step}} = \frac{r}{1 - r}
$$

For $r = 0.5$ the error left equals the last step. For $r = 0.9$, each step removes only a tenth of the error, and the error left is 9 times the last step. The closer $r$ is to 1, the larger this ratio becomes. So a small step proves a small error only if the convergence is fast. If $r$ varies a little, the rule is only approximate. If the results jump from side to side of the limit, the last step is larger than the error left.$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Fundamentals of Numerical Computation: Row pivoting$$, 'https://fncbook.com/pivoting/#stability'),
    (2, $$Fundamentals of Numerical Computation: Banded matrices$$, 'https://fncbook.com/structure/#section-structure-banded'),
    (3, $$MIT 2.086, Unit 5: The inverse of a sparse matrix, pages 409 to 412$$, 'https://ocw.mit.edu/ans7870/2/2.086/F12/MIT2_086F12_notes_unit5.pdf#page=50'),
    (4, $$MIT 2.086, Unit 5: Fill-ins, page 403$$, 'https://ocw.mit.edu/ans7870/2/2.086/F12/MIT2_086F12_notes_unit5.pdf#page=44'),
    (5, $$Fundamentals of Numerical Computation: Krylov subspaces$$, 'https://fncbook.com/subspace/#definition-krylov'),
    (6, $$Templates for the Solution of Linear Systems: Stopping Criteria$$, 'https://netlib.org/utk/papers/templates/node83.html'),
    (7, $$Fundamentals of Numerical Computation: Linear convergence$$, 'https://fncbook.com/fixed-point/#linear-convergence'),
    (8, $$Rutgers, Math 373: Fixed Point Iteration, Corollary 2$$, 'https://ow3.math.rutgers.edu/~falk/math373/lecture3.pdf#page=2'),
    (9, $$Fundamentals of Numerical Computation: Condition numbers$$, 'https://fncbook.com/conditioning/#condition-numbers')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('pivot-definition', $card$What is the pivot in Gaussian elimination?$card$, $card$The entry that you divide by to find the multiples of its row.$card$, 'https://fncbook.com/pivoting/#choosing-a-pivot'),
    ('row-pivoting-choice', $card$Which entry does row pivoting choose as the pivot?$card$, $card$The largest entry, ignoring signs, among those still available in the column.$card$, 'https://fncbook.com/pivoting/#stability'),
    ('sparse-matrix-definition', $card$What is a sparse matrix?$card$, $card$A matrix in which most entries are 0.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/sparse.html#sparse-matrices'),
    ('fill-in-definition', $card$What is fill-in, when you solve a sparse system by elimination?$card$, $card$Entries that were 0 in the matrix and become non-zero during elimination.$card$, 'https://ocw.mit.edu/ans7870/2/2.086/F12/MIT2_086F12_notes_unit5.pdf#page=44'),
    ('linear-convergence-definition', $card$What does it mean that an iteration converges linearly?$card$, $card$In the long run, each step multiplies the error by about the same factor, which is below 1.$card$, 'https://fncbook.com/fixed-point/#linear-convergence')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('tiny-pivot-swamps', 'inverse-fills-in', 'only-multiply-by-the-matrix', 'tiny-steps-far-away');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'truncation-error-and-convergence', 4, $$Truncation error and speed of convergence$$, $note$Integrals, roots and many functions are defined by processes that never end. A computer has to stop somewhere. So each method raises two questions: how large is the error when you stop, and how fast does it shrink if you go on?

### Truncation error

**Truncation error** is what you lose by cutting an exact, often endless process down to a finite one. **Rounding error** is what you lose because each stored number has only so many digits. [1] They are separate. Take the endless sum $1 + 1/2 + 1/4 + \ldots$, which equals 2. Its first four terms add up to exactly $15/8$. No digit was rounded, but the error is $1/8$. Exact arithmetic does not remove truncation error. Only more terms or a better method does.

### Order

The **trapezoid rule** finds the area under a curve. It cuts the interval into steps of width $h$, joins neighbouring points of the curve by straight lines, and adds the areas below the lines. [2]

Such a method has **order** $p$ if its truncation error behaves like a constant times $h^p$ once $h$ is small. So if you divide the step by $k$, you divide the error by about $k^p$. The trapezoid rule has order 2 for **smooth** functions, which roughly means functions without jumps or corners. A step 3 times smaller gives an error about 9 times smaller. It also takes 3 times as many steps. [2] [3]

### Worked example

The area under $x^3$ from 0 to 1 is exactly $1/4$.

1. With one step, the area is $(0 + 1)/2 = 1/2$. The error is $1/4$.
2. With three steps, the heights are 0, $1/27$, $8/27$ and 1. The area is $\frac{1}{3}(0 + 1/27 + 8/27 + 1/2) = 5/18$.
3. The error is $5/18 - 1/4 = 1/36$, which is $1/4$ divided by 9.

### Finding a root by halving

A **root** of $f$ is a number where $f$ is 0. Suppose that $f$ is continuous, which means that its graph has no jumps, and that it has opposite signs at the two ends of an interval. Then there is at least one root in between. [4] The **bisection method** uses only this fact:

1. Compute the sign of $f$ at the midpoint. If $f$ is 0 there, you are done.
2. Keep the half whose two ends have opposite signs. That half is sure to hold a root.
3. Repeat.

There may be roots in the half that you drop too. But equal signs at its ends do not tell you so. Each step halves the interval, so the error bound shrinks by the same factor each time. This is called **linear convergence**. [4]

### Newton's method

Newton's method follows the tangent of the graph down to 0. From $x$, it goes to [5]

$$
x - \frac{f(x)}{f'(x)}
$$

where $f'(x)$ is the slope, which must not be 0. A root $r$ is **simple** if the slope there is not 0. Near a simple root of a smooth function, each new error is about a constant times the square of the old one. This is **quadratic convergence**: the number of correct digits roughly doubles at each step. [5]

### The usual mistake

The doubling is often taken for granted, but it needs a simple root. If $f(x)$ is $(x - r)^m$ times a factor that is not 0 at $r$, the root has **multiplicity** $m$. For $m$ above 1, the slope at the root is 0 too. Newton's method still converges from nearby, but only linearly: each step multiplies the error by about $1 - 1/m$. [6]

For $f(x) = x^3$, the root 0 has multiplicity 3. The step leads from $x$ to $x - x^3/(3x^2) = \frac{2}{3}x$. Starting at 3, you get 2, then $4/3$, then $8/9$. Each step removes only a third of the error.$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$University of Illinois, CS 357: Truncation Error vs. Rounding Error$$, 'https://cs357.cs.illinois.edu/textbook/notes/error.html#truncation-error-vs-rounding-error'),
    (2, $$Fundamentals of Numerical Computation: Numerical integration$$, 'https://fncbook.com/integration/#definition-truncationint'),
    (3, $$Fundamentals of Numerical Computation: Order of accuracy$$, 'https://fncbook.com/fd-converge/#order-of-accuracy'),
    (4, $$University of Illinois, CS 357: Solving Nonlinear Equations$$, 'https://cs357.cs.illinois.edu/textbook/notes/solve_nd.html#bisection-method'),
    (5, $$Fundamentals of Numerical Computation: Newton's method$$, 'https://fncbook.com/newton/#quadratic-convergence'),
    (6, $$Rutgers, Math 373: Newton's method at a multiple root$$, 'https://ow3.math.rutgers.edu/~falk/math373/lecture4.pdf#page=2')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('order-of-a-method', $card$What does it mean that a numerical method with step $h$ has order $p$?$card$, $card$For small $h$, its truncation error behaves like a constant times $h^p$.$card$, 'https://fncbook.com/fd-converge/#order-of-accuracy'),
    ('bisection-requirements', $card$What does the bisection method need before it can start?$card$, $card$A continuous function, and an interval at whose ends it has opposite signs.$card$, 'https://cs357.cs.illinois.edu/textbook/notes/solve_nd.html#bisection-method'),
    ('newton-step', $card$What is one step of Newton's method for finding a root of $f$?$card$, $card$Replace $x$ by $x - f(x)/f'(x)$.$card$, 'https://fncbook.com/newton/#quadratic-convergence'),
    ('simple-root-definition', $card$What is a simple root of a function?$card$, $card$A root where the slope of the function is not 0.$card$, 'https://fncbook.com/newton/#quadratic-convergence'),
    ('quadratic-convergence-meaning', $card$What is quadratic convergence?$card$, $card$Each new error is about a constant times the square of the old one.$card$, 'https://fncbook.com/newton/#definition-quadraticconvergence')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('series-cut-short', 'halve-the-trapezoid-step', 'bisection-keeps-a-sign-change', 'newton-at-a-double-root');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'limits-of-smaller-steps', 5, $$When smaller steps and more points fail$$, $note$Smaller steps and more points should give better answers. Often they do. In four common problems they can do harm, cost too much or be forced on you, each time for a different reason.

### Derivatives: rounding takes over

The slope $f'(x)$ can be approximated by the **forward difference** [1]

$$
\frac{f(x + h) - f(x)}{h}
$$

Two errors compete. The **truncation error** comes from using a step $h$ that is not 0, and for a smooth $f$ it shrinks in proportion to $h$. The **rounding error** sits in the two values of $f$. It does not shrink, but it is divided by $h$, so its effect grows like $1/h$. At the best $h$, the two are about equal. In 64-bit floating point, it is often near $10^{-8}$. [1]

Worked example: take $f(x) = \sqrt{x}$ at $x = 2$, with values rounded to 5 significant digits. The true slope is $0.35355\ldots$, and $f(2)$ is stored as 1.4142.

| $h$ | $f(2 + h)$ | Estimate | Error |
|---|---|---|---|
| 1 | 1.7321 | 0.3179 | 0.036 |
| 0.01 | 1.4177 | 0.35 | 0.004 |
| 0.001 | 1.4146 | 0.4 | 0.05 |
| 0.0001 | 1.4142 | 0 | 0.35 |

### Polynomials: the spacing matters

Through $n + 1$ points with different $x$ there is exactly one polynomial of degree at most $n$. [2] With equally spaced points, it can swing ever more wildly near the ends of the interval as $n$ grows, even for some smooth functions. This is **Runge's phenomenon**. It belongs to the polynomials themselves, so more digits do not help. [3] [7]

What helps is to move points from the middle towards the ends. **Chebyshev points** do this: space points equally on a half circle and drop each one straight down onto the diameter. The error then goes to 0 as you add points, if the function is smooth in a strong sense: near every point $c$ of the interval, it equals an endless sum of multiples of powers of $x - c$. [3]

### Differential equations: errors must not grow

A differential equation gives the slope of an unknown function, such as $y' = -50y$. Its solutions quickly settle near 0. The **forward Euler method** takes the slope at the current point and follows it for a step $h$. Here each step multiplies $y$, and any error in it, by $1 - 50h$. [4]

With $h = 0.05$ the factor is $-1.5$. An error of 0.001 grows to about 0.06 in ten steps, although the true solution is almost flat. Errors shrink only if the factor is between $-1$ and 1, which needs a step below 0.04. So stability, not accuracy, limits the step. Problems in which a fast process forces tiny steps on such a method, long after it has settled, are called **stiff**. [4] [5]

The **backward Euler method** uses the slope at the end of the step. Its factor is $1/(1 + 50h)$, which is between 0 and 1 for every step. Errors shrink. But the end point is not known yet, so each step has to solve an equation. Such methods are called **implicit**, and forward Euler is **explicit**. [4] [5]

### Integrals in many dimensions: grids explode

A grid with 5 points in each direction has $5^3 = 125$ points in 3 dimensions, but about 244 million in 12. In general, the number of points needed grows exponentially with the dimension. [6]

The **Monte Carlo method** averages the function at $N$ random points and multiplies by the volume of the region. For a function with bounded values, its typical error falls like $1/\sqrt{N}$. That is slow: half the error takes 4 times as many points. But this rate is the same in every dimension. So in one dimension a grid is usually better for smooth functions, and in many dimensions Monte Carlo is. Its error is only a typical size, not a guaranteed limit. [6]

### The usual mistake

When a result is poor, the reflex is to refine. First ask which error is in charge: truncation, rounding, instability or the number of points. A smaller step reduces the first and can cure instability. But it makes the effect of rounding larger, and in many dimensions it needs too many points. [1] [4] [6]$note$
  FROM topics WHERE slug = 'numerical-computing'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Fundamentals of Numerical Computation: Convergence of finite differences$$, 'https://fncbook.com/fd-converge/#stability'),
    (2, $$Fundamentals of Numerical Computation: Polynomial interpolation$$, 'https://fncbook.com/polynomial/'),
    (3, $$Fundamentals of Numerical Computation: Stability of polynomial interpolation$$, 'https://fncbook.com/stability-1/#section-stability-runge'),
    (4, $$Fundamentals of Numerical Computation: Absolute stability$$, 'https://fncbook.com/absstab-diffusion/#stability-regions'),
    (5, $$Fundamentals of Numerical Computation: Implicit methods and stiff problems$$, 'https://fncbook.com/implicit/#stiff-problems'),
    (6, $$Physically Based Rendering: Monte Carlo Basics$$, 'https://pbr-book.org/4ed/Monte_Carlo_Integration/Monte_Carlo_Basics'),
    (7, $$Virginia Tech, Math 5466: Optimal Interpolation Points$$, 'https://personal.math.vt.edu/embree/math5466/lecture15.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('runge-phenomenon', $card$What is Runge's phenomenon?$card$, $card$Polynomials through equally spaced points can swing more and more near the ends of the interval as their degree grows.$card$, 'https://fncbook.com/stability-1/#section-stability-runge'),
    ('forward-and-backward-euler', $card$How do the forward and the backward Euler method differ in the slope that they use?$card$, $card$Forward Euler uses the slope at the start of the step, backward Euler the slope at its end.$card$, 'https://fncbook.com/absstab-diffusion/#stability-regions'),
    ('implicit-method-cost', $card$What makes one step of an implicit method for differential equations expensive?$card$, $card$The new value appears on both sides, so an equation has to be solved.$card$, 'https://fncbook.com/implicit/#implicit-methods'),
    ('monte-carlo-estimate', $card$How does the Monte Carlo method estimate an integral?$card$, $card$It averages the function at random points and multiplies by the volume of the region.$card$, 'https://pbr-book.org/4ed/Monte_Carlo_Integration/Monte_Carlo_Basics'),
    ('monte-carlo-half-error', $card$How many times as many random points does a Monte Carlo integral need to halve its typical error?$card$, $card$Four times as many, as the error falls like $1/\sqrt{N}$.$card$, 'https://pbr-book.org/4ed/Monte_Carlo_Integration/Monte_Carlo_Basics')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('difference-step-too-small', 'wiggles-near-the-ends', 'stiff-but-almost-flat', 'random-points-many-dimensions');
