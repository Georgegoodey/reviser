INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'analysis-topology';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'suprema-and-limits', 0, $$Suprema and limits$$, $note$A **rational number** is a fraction of whole numbers. None of them has the square 3. No whole number has it, because $1^2 = 1$ and $2^2 = 4$. And if a fraction in lowest terms is not a whole number, neither is its square, because squaring brings in no new common factor. [5] Yet some rational numbers have squares as close to 3 as you like. So the rational numbers have gaps. [2] Limits are only useful if they cannot fall into a gap, so analysis works with the **real numbers**, all the numbers of the number line.

### The supremum

An **upper bound** of a set of real numbers is a number that is at least as large as every number in the set. The smallest of all its upper bounds is the set's **supremum**, or least upper bound. [1]

Take all numbers $3 - 1/n$ for $n = 1, 2, 3, \dots$: they begin with $2$, $2.5$ and $2.666\dots$ Each of them is below 3, and every number below 3 is exceeded by some of them. So the supremum is 3, but 3 is not in the set. A supremum may belong to its set or not. If it does, it is the set's largest number. If it does not, the set has no largest number. [1] [2]

The real numbers are **complete**: every set of real numbers that is not empty and has an upper bound has a supremum among the real numbers. The rational numbers are not. The positive ones whose square is below 3 have upper bounds, but no smallest rational one. [1] [2]

### What a limit is

A **sequence** is an endless list of numbers $x_1, x_2, x_3, \dots$ The distance between $a$ and $b$ is written $|a - b|$. The sequence **converges** to $L$, its **limit**, if for every number $\varepsilon > 0$ there is a position $N$ such that $|x_n - L| < \varepsilon$ for all $n \geq N$. This is written $x_n \to L$. In words: whatever tolerance $\varepsilon$ you name, every term from some position on is that close to $L$. A sequence has at most one limit. If it has none, it **diverges**. [3]

"Every term from some position on" asks for more than "infinitely many terms". The sequence $0, 5, 0, 5, \dots$ is equal to 0 infinitely often. It does not converge to 0, because the fives never stop. [3]

### The order matters

The tolerance comes first, and $N$ may depend on it. A smaller tolerance usually needs a larger $N$. [3] [4]

Now turn the order round, so that one $N$ has to serve every $\varepsilon$ at once. From that $N$ on, the distance to $L$ would be smaller than every positive number. The only such distance is 0, so every term from $N$ on would be equal to $L$. [2]

### Rising sequences

Suppose that no term of a sequence of real numbers is smaller than the term before it, and that all terms have a common upper bound. Then the sequence converges, and its limit is the supremum of its terms. The supremum exists because the real numbers are complete. [3] The limit is never above a bound that you happen to know, but it may be below that bound. The terms need not reach the limit.

### Worked example

Let $x_n = 3 - 1/n$.

1. Each term is larger than the one before, and 4 is an upper bound. So the sequence converges.
2. The limit is the supremum of the terms. This is 3, not the bound 4.
3. Check with the definition: $|x_n - 3| = 1/n$. For $\varepsilon = 0.1$, $N = 11$ works, because $1/11 < 0.1$. For $\varepsilon = 0.01$, $N = 101$ works.

### The usual mistake

"The terms get closer and closer to $L$" is not what convergence means. The terms $3 - 1/n$ get closer to 4 at every step, but they always stay more than 1 away from it. And a sequence can converge without getting closer at every step. Take $1/n$ for odd $n$ and $1/n^2$ for even $n$, which gives $1, 1/4, 1/3, 1/16, \dots$ It converges to 0, although $1/3$ is further from 0 than $1/4$. [3]$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Analysis: Basic properties$$, 'https://www.jirka.org/ra/html/sec_basicpropsrn.html#sec_basicpropsrn-7'),
    (2, $$Basic Analysis: The set of real numbers$$, 'https://www.jirka.org/ra/html/sec_setofreals.html'),
    (3, $$Basic Analysis: Sequences and limits$$, 'https://www.jirka.org/ra/html/sec_seqsandlims.html#thm_monotoneconv'),
    (4, $$University of Iowa, Math Review: There exists and For all$$, 'https://iowabiostat.github.io/math-review/there-exists-and-for-all.html'),
    (5, $$Wikipedia: Quadratic irrational number, Square root of non-square is irrational$$, 'https://en.wikipedia.org/wiki/Quadratic_irrational_number#Square_root_of_non-square_is_irrational')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('supremum-definition', $card$What is the supremum of a set of real numbers?$card$, $card$The smallest of its upper bounds, if it has one.$card$, 'https://www.jirka.org/ra/html/sec_basicpropsrn.html#sec_basicpropsrn-7'),
    ('supremum-as-maximum', $card$When is the supremum of a set of numbers also its largest number?$card$, $card$When the supremum belongs to the set.$card$, 'https://www.jirka.org/ra/html/sec_setofreals.html#sec_setofreals-6'),
    ('completeness-by-suprema', $card$What does it mean that the real numbers are complete, in terms of suprema?$card$, $card$Every non-empty set of real numbers that has an upper bound has a supremum among the real numbers.$card$, 'https://www.jirka.org/ra/html/sec_basicpropsrn.html#sec_basicpropsrn-7'),
    ('number-of-limits', $card$How many limits can a sequence of real numbers have?$card$, $card$At most one.$card$, 'https://www.jirka.org/ra/html/sec_seqsandlims.html#thm_monotoneconv')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('supremum-not-in-set', 'limit-in-words', 'increasing-and-bounded', 'swapped-quantifiers');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'cauchy-sequences-and-series', 1, $$Cauchy sequences and series$$, $note$To check that a sequence converges, you seem to need its limit. Often the limit is the very number you are looking for. Cauchy's test uses only the terms themselves. [1]

### Cauchy sequences

A sequence of real numbers is a **Cauchy sequence** if for every $\varepsilon > 0$ there is a position $N$ such that $|x_n - x_k| < \varepsilon$ for all $n, k \geq N$. So from some position on, any two terms are close, however far apart they stand in the list. A sequence of real numbers converges if and only if it is a Cauchy sequence. [1]

Comparing each term only with the next is not enough. Even when the steps shrink towards 0, enough of them can add up to any distance. Start at 0 and take one step of length 1, two steps of length $1/2$, four of length $1/4$, eight of length $1/8$, and so on. The steps tend to 0, but each group carries you 1 further. The positions grow beyond every bound, and no Cauchy sequence does that. [1]

### Series

A **series** $x_1 + x_2 + x_3 + \dots$ is an endless sum. Its **partial sums** are $x_1$, then $x_1 + x_2$, then $x_1 + x_2 + x_3$, and so on. If they converge, the series converges, and their limit is its sum. For example, $1/2 + 1/4 + 1/8 + \dots$ has the sum 1. [2]

If a series converges, its terms tend to 0. The reverse fails. [2] The steps above form the series $1 + 1/2 + 1/2 + 1/4 + \dots$ Its terms are positive and tend to 0, but its partial sums have no limit. So terms that tend to 0 do not settle the matter: some such series converge, and others diverge.

### When the order matters

A series **converges absolutely** if it still converges after every term is replaced by its absolute value, its size without the sign. Then you can add the terms in any order, and the sum stays the same. [3]

If a series of real numbers converges, but not absolutely, the order decides. Its positive terms alone add up beyond every bound, and its negative terms alone go below every bound. Choose any real number as a target. Add positive terms until you pass it, then negative terms until you are below it, and repeat. The terms tend to 0, so you overshoot by less and less, and the new order has the target as its sum. [3] [7]

### Worked example

Follow each step above by the same step back: $1 - 1 + \frac{1}{2} - \frac{1}{2} + \frac{1}{2} - \frac{1}{2} + \frac{1}{4} - \frac{1}{4} + \dots$

1. Each partial sum is 0 or the last positive term, and these terms tend to 0. So the sum is 0. Without the signs, the series diverges.
2. Aim for 1.7 instead. Add $1 + \frac{1}{2} + \frac{1}{2} = 2$, which is past the target.
3. Subtract 1, which gives 1. Add $\frac{1}{4}$ three times, which gives 1.75.
4. Subtract $\frac{1}{2}$, which gives 1.25, and carry on. The partial sums close in on 1.7.

### Power series

A **power series** around 0 is $c_0 + c_1 x + c_2 x^2 + \dots$ with fixed numbers $c_0, c_1, \dots$ It has a **radius of convergence** $R$: it converges for $|x| < R$ and diverges for $|x| > R$. If it converges only at 0, $R$ is 0. If it converges everywhere, $R$ is infinite. [4]

The reason for the size of $R$ can lie outside the real line. **Complex numbers** are the points $a + bi$ of a plane, where $i^2 = -1$. The real numbers are one line in it, and $a + bi$ has distance $\sqrt{a^2 + b^2}$ from 0. [5] A **polynomial** is a power series with finitely many terms. Divide one by another that is not constant, is not 0 at 0, and is never 0 where the first one is. Near 0, the quotient is the sum of a power series. Its radius is the distance from 0 to the nearest complex number where the denominator is 0, because the quotient grows without bound there. [6]

Take $1/(x^2 - 2x + 5)$. On the real line it is **smooth**: it has derivatives of every order everywhere. Its denominator is $(x - 1)^2 + 4$, which is never 0 for real $x$. But it is 0 at $1 + 2i$ and $1 - 2i$. Both are $\sqrt{5}$ away from 0, so $R = \sqrt{5}$.

### The usual mistake

A series is not a finite sum. You can always reorder a finite sum, but a series can be reordered freely only if it converges absolutely. [3] [7]$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Analysis: Cauchy sequences$$, 'https://www.jirka.org/ra/html/sec_cauchy.html'),
    (2, $$Basic Analysis: Series$$, 'https://www.jirka.org/ra/html/sec_series.html'),
    (3, $$Basic Analysis: More on series, Rearrangements$$, 'https://www.jirka.org/ra/html/sec_moreonseries.html#sec_moreonseries-5'),
    (4, $$Basic Analysis: Power series and analytic functions$$, 'https://www.jirka.org/ra/html/sec_analfuncs.html'),
    (5, $$Basic Analysis: Complex numbers$$, 'https://www.jirka.org/ra/html/sec_complexnums.html'),
    (6, $$John Hunter, An Introduction to Real Analysis: Power Series, page 191$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch10.pdf#page=12'),
    (7, $$John Hunter, An Introduction to Real Analysis: Series, Theorem 4.36$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch4.pdf#page=18')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('cauchy-test-advantage', $card$What do you not need to know when you test a sequence of real numbers for convergence with Cauchy's condition?$card$, $card$Its limit. The condition compares the terms only with each other.$card$, 'https://www.jirka.org/ra/html/sec_cauchy.html'),
    ('series-sum-definition', $card$What is the sum of a convergent infinite series?$card$, $card$The limit of its partial sums.$card$, 'https://www.jirka.org/ra/html/sec_series.html'),
    ('absolute-convergence', $card$When does a series of real numbers converge absolutely?$card$, $card$When it still converges after every term is replaced by its absolute value.$card$, 'https://www.jirka.org/ra/html/sec_series.html'),
    ('radius-of-convergence', $card$A power series around 0 has radius of convergence $R$. What does this tell you about it?$card$, $card$It converges at all points closer to 0 than $R$ and diverges at all points further away.$card$, 'https://www.jirka.org/ra/html/sec_analfuncs.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('small-gaps-add-up', 'terms-shrink-to-zero', 'steer-the-sum', 'hidden-complex-poles');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'continuity-and-uniform-convergence', 2, $$Continuity and uniform convergence$$, $note$Small changes of the input of a continuous function make only small changes of the output. Two questions follow. How small must the input change be, and is the answer the same everywhere?

### Continuity

A function $f$ is **continuous** at a point $c$ if for every $\varepsilon > 0$ there is a $\delta > 0$ such that $|f(x) - f(c)| < \varepsilon$ whenever $|x - c| < \delta$. Here $x$ runs through the points where $f$ is defined. The function is called continuous if it is continuous at all of them. [1]

$[a, b]$ is the interval from $a$ to $b$ with both ends, and $(a, b)$ is the same interval without them.

### No value is skipped

The **intermediate value theorem**: a continuous function with real values on an interval $[a, b]$ of real numbers takes every value between $f(a)$ and $f(b)$. [2]

To find the point, halve the interval again and again, and keep a half in which the value is still crossed. The left ends never fall and stay below $b$, so they have a limit. That limit exists because the real numbers are **complete**: every set of them that is not empty and has an upper bound has a smallest upper bound. By continuity, the value is taken at the limit. [2]

Completeness is what the theorem needs. The rational numbers, the fractions of whole numbers, also have an order, and between any two of them lies another. [3] But they are not complete, so on them the crossing point can be missing. For instance, $x^2 - 7$ is continuous and goes from $-3$ at 2 to $2$ at 3, but it is never 0. A whole number that is not the square of a whole number, such as 7, is not the square of a rational number either. [4] [9]

### One step size for all points

In the definition above, $\delta$ may depend on the point $c$. If, for each $\varepsilon$, one $\delta$ works at all points, the function is **uniformly continuous**. [5]

The function $1/x^2$ for $0 < x \leq 1$ is continuous, but not uniformly. The points $1/n$ and $1/(2n)$ are only $1/(2n)$ apart, while their values $n^2$ and $4n^2$ differ by $3n^2$. However small a fixed step is, close to 0 it changes the value by as much as you like. [5] Nothing jumps, but the graph gets steeper without end. A graph that gets steeper without end far out can fail in the same way.

On an interval $[a, b]$, every continuous function with real values is uniformly continuous. [5] This includes $\sqrt{x}$ on $[0, 1]$, although it gets steeper without end towards 0. So steepness alone proves nothing.

### Sequences of functions

Functions $f_1, f_2, f_3, \dots$ **converge pointwise** to $f$ if $f_n(x) \to f(x)$ for each $x$. Then each $x$ may need its own position $N$ for a given tolerance. They **converge uniformly** if one $N$ works for all $x$ at once. [6]

On the whole real line, $f_n(x) = x^2/n$ converges pointwise to 0. But for every $n$, the value at $x = n$ is $n$, so the convergence is not uniform. No single point is to blame. At each one the values get below the tolerance in the end, but for every $n$ there are other points where they are not there yet. [6]

### What the limit inherits

If continuous functions converge uniformly, the limit is continuous. [7] Slopes are not passed on in this way. A function is **smooth** if it has derivatives of every order. The uniform limit of smooth functions may have a corner. It may even have no derivative at any point, although it is continuous. An example is an endless sum of waves that get ever smaller but ever steeper. [8]

### Worked example

Let $f_n(x) = \sqrt{(x - 1)^2 + 4/n^2}$, which is smooth for every $n$.

1. For large $n$, $f_n(x)$ is close to $\sqrt{(x - 1)^2} = |x - 1|$.
2. The gap between $f_n(x)$ and $|x - 1|$ is largest at $x = 1$, where it is $2/n$. For tolerance 0.01, $N = 201$ works for all $x$, so the convergence is uniform.
3. The limit $|x - 1|$ is continuous, but it has a corner at 1 and no derivative there.

### The usual mistake

Checking each $x$ separately shows only pointwise convergence. For uniform convergence, look at the largest gap over all $x$, or at the supremum of the gaps if none is largest: it must tend to 0. [6]$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Analysis: Continuous functions$$, 'https://www.jirka.org/ra/html/sec_cont.html#sec_cont-3-2'),
    (2, $$Basic Analysis: Extreme and intermediate value theorems$$, 'https://www.jirka.org/ra/html/sec_minmaxint.html#sec_minmaxint-4'),
    (3, $$Basic Analysis: The set of real numbers, density of the rational numbers$$, 'https://www.jirka.org/ra/html/sec_setofreals.html#thm_arch_ii-1'),
    (4, $$John Hunter, An Introduction to Real Analysis: Continuous Functions, Example 7.47$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch7.pdf#page=16'),
    (5, $$Basic Analysis: Uniform continuity$$, 'https://www.jirka.org/ra/html/sec_unifcont.html'),
    (6, $$Basic Analysis: Pointwise and uniform convergence$$, 'https://www.jirka.org/ra/html/sec_puconv.html'),
    (7, $$Basic Analysis: Interchange of limits$$, 'https://www.jirka.org/ra/html/sec_liminter.html'),
    (8, $$John Hunter, An Introduction to Real Analysis: Sequences and Series of Functions, Example 9.24$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch9.pdf#page=12'),
    (9, $$Wikipedia: Quadratic irrational number, Square root of non-square is irrational$$, 'https://en.wikipedia.org/wiki/Quadratic_irrational_number#Square_root_of_non-square_is_irrational')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('intermediate-value-theorem', $card$What does the intermediate value theorem say about a continuous function $f$ on a closed interval from $a$ to $b$ of real numbers?$card$, $card$It takes every value between $f(a)$ and $f(b)$.$card$, 'https://www.jirka.org/ra/html/sec_minmaxint.html#sec_minmaxint-4'),
    ('automatic-uniform-continuity', $card$On which intervals is every continuous real-valued function uniformly continuous?$card$, $card$On those that are bounded and contain both their ends.$card$, 'https://www.jirka.org/ra/html/sec_unifcont.html'),
    ('pointwise-position', $card$Functions converge pointwise. On what may the position $N$ depend, from which the tolerance holds?$card$, $card$On the tolerance and on the point $x$.$card$, 'https://www.jirka.org/ra/html/sec_puconv.html'),
    ('uniform-by-largest-gap', $card$How can you test for uniform convergence by looking at the gaps between $f_n(x)$ and $f(x)$?$card$, $card$Take the largest gap (the supremum) over all $x$. It must tend to 0 as $n$ grows.$card$, 'https://www.jirka.org/ra/html/sec_puconv.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('crossing-needs-no-gaps', 'square-not-uniform', 'powers-near-one', 'uniform-limit-loses-slopes');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'open-dense-and-small-sets', 3, $$Open, dense and small sets$$, $note$Is a set of numbers large or small? That depends on what you look at: whether it has room around its points, whether it comes close to every number, how long it is, or how many points it has. The answers can disagree.

### Open and closed

A square bracket includes the end of an interval, and a round bracket leaves it out. So $(2, 5]$ is the set of all $x$ with $2 < x \leq 5$.

A set of real numbers is **open** if around each of its points there is an open interval, one without its ends, that lies completely inside the set. A set is **closed** if its **complement**, everything outside it, is open. In the plane, use a small disc around the point instead of an interval. [1]

These words are not opposites. $(2, 5)$ is open and $[2, 5]$ is closed. $(2, 5]$ is neither: 5 has no room on its right, and the outside point 2 has no room on its right either. The empty set and the whole line are both open and closed. So whether a set is open does not tell you whether it is closed. [1]

### Boundary and closure

A point is on the **boundary** of a set if every interval (or disc) around it, however small, contains points of the set and points outside it. So $(2, 5)$, $(2, 5]$ and $[2, 5]$ all have the same boundary, the points 2 and 5. In the plane, a square has its four edges as its boundary, whether or not you count the edges as part of the square. An open set contains none of its boundary, and a closed set contains all of it. Adding the boundary to a set gives its **closure**. [2]

### Dense sets

A set is **dense** in the real line if every open interval, however short, contains at least one of its points. The rational numbers, the fractions of whole numbers, are dense. So are the other real numbers, the irrational ones. So a dense set can leave out points in every interval. [3]

### Measure zero

A set of real numbers has **measure zero** if, for every $\varepsilon > 0$, you can cover it by a list of open intervals, possibly endless, with total length less than $\varepsilon$. [4]

A set is **countable** if its elements can be put in a list, first, second, third and so on, even an endless one. Every countable set of real numbers has measure zero. To stay below a total of 0.01, give the first number an interval of length 0.004, the second 0.002, the third 0.001, always halving. The total is at most 0.008. The same works for every other $\varepsilon$. The rational numbers can be listed, so this applies to them, although they are dense. [4]

### Worked example: a set made of dust

Start with $[0, 1]$. Remove the open middle half of it, then the open middle half of each piece that is left, and so on for ever. Removing middle thirds instead gives the **Cantor set**. [5]

1. After one step, $[0, 1/4]$ and $[3/4, 1]$ are left, with total length $1/2$.
2. After $n$ steps there are $2^n$ pieces, each of length $1/4^n$. The total length is $1/2^n$.
3. This tends to 0, so what remains in the end has measure zero. It contains no interval, because the pieces become shorter than any given length. [5]
4. Points do remain. At each step choose the left or the right piece. Every endless sequence of choices leads to exactly one point that is never removed, and different sequences lead to different points. [6]
5. These endless sequences of choices cannot be put in a list, so the remaining set is **uncountable**. The ends of the removed intervals are only a countable part of it. [6]

### The usual mistake

Measure zero does not mean countable. Every countable set has measure zero, but an uncountable set may have it as well. [4] [6]$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Analysis: Open and closed sets$$, 'https://www.jirka.org/ra/html/sec_mettop.html#sec_mettop-3'),
    (2, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Interior, Closure, and Boundary$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=6'),
    (3, $$University of Toronto, MAT327: Closed sets, closures, and density, page 7$$, 'https://www.math.utoronto.ca/ivan/mat327/docs/notes/03-closed.pdf#page=7'),
    (4, $$Basic Analysis: Outer measure and null sets$$, 'https://www.jirka.org/ra/html/sec_outermeasure.html'),
    (5, $$Allen Hatcher, Notes on Introductory Point-Set Topology: The Cantor Set$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=23'),
    (6, $$John Hunter, An Introduction to Real Analysis: Topology of the Real Numbers, The Cantor set$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch5.pdf#page=17')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('open-set-of-reals', $card$When is a set of real numbers open?$card$, $card$When around each of its points there is an open interval that lies completely inside the set.$card$, 'https://www.jirka.org/ra/html/sec_mettop.html#sec_mettop-3'),
    ('closed-set-definition', $card$When is a set of real numbers closed?$card$, $card$When its complement is open.$card$, 'https://www.jirka.org/ra/html/sec_mettop.html#sec_mettop-3'),
    ('closure-from-boundary', $card$How do you get the closure of a set from the set and its boundary?$card$, $card$Add all boundary points to the set.$card$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=6'),
    ('measure-zero-definition', $card$When does a set of real numbers have measure zero?$card$, $card$When, for every $\varepsilon > 0$, a list of open intervals with total length below $\varepsilon$ covers it.$card$, 'https://www.jirka.org/ra/html/sec_outermeasure.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('not-open-so-closed', 'boundary-of-two-discs', 'dense-means-everywhere', 'dense-but-length-zero', 'cantor-what-remains');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'topological-spaces', 4, $$Topological spaces$$, $note$Stretch a shape without tearing or gluing it. Distances change, but whether it is in one piece does not. Topology studies what stays, so it has to work without distances.

### A space is a choice of open sets

A **topology** on a set $X$ is a choice of which subsets of $X$ count as **open**. The choice has to follow three rules: [1]

- The empty set and $X$ itself are open.
- Every union of open sets is open. The union holds everything that is in at least one of them.
- Every intersection of finitely many open sets is open. The intersection holds what is in all of them.

With this choice, $X$ is a **topological space**. Nothing else has to be chosen: no distance, no order and no number of dimensions. If there is a distance, it gives a topology: call a set open if, around each of its points, it contains all points within some small distance. [7] On the real line, the interval $(a, b)$, which leaves out its ends $a$ and $b$, is open.

### Continuity without distance

The **preimage** of a set $B$ under a function $f$ consists of all points that $f$ sends into $B$. A function between topological spaces is **continuous** if the preimage of every open set is open. [1] [2]

The condition says nothing about the **image** of an open set, the set of the values that $f$ takes on it. For example, $f(x) = |x|$ is continuous on the real line. The preimage of $(1, 4)$ is open: it consists of $(-4, -1)$ and $(1, 4)$. But the image of $(-3, 3)$ is the set of all $y$ with $0 \leq y < 3$, which is not open. [3]

### When two spaces are the same

A **homeomorphism** matches the points of two spaces one to one, leaves none out, and is continuous in both directions. [2] So it also matches the open sets, and the spaces share every property that depends on open sets alone.

One such property is being **connected**: the space is not the union of two open parts that have no point in common, neither of them empty. [4]

This gives a test. If a homeomorphism matches $X$ with $Y$, remove a point from $X$ and its partner from $Y$. What is left is still matched, so either both remainders are connected or neither is. [5] Take a line segment and a circle. Without its midpoint, the segment falls into two pieces. A circle without one point, whichever you take, is still in one piece. So the two are not homeomorphic.

### Connected or joined by a path

A space is **path-connected** if any two of its points are the start and end of a path in it. A path is a continuous map from the interval from 0 to 1 into the space. Every path-connected space is connected. [5]

The reverse fails. Take a circle and a spiral around it that winds inwards for ever, closer and closer to the circle. Together they are connected, because the spiral comes as close to the circle as you like, so no open part can separate them. But no path in this set leads from the spiral to the circle. A point that moves along the spiral has to go round endlessly often, so it never settles near any one point of the circle. [6]

### Worked example

Let $X$ have the points $a$, $b$ and $c$. Call these sets open: the empty set, $\{a\}$, $\{a, b\}$ and $X$.

1. Each of the four sets contains the ones before it. So a union of some of them is the largest one, and an intersection is the smallest one. All rules hold.
2. Let $f$ swap $a$ and $b$ and keep $c$. The preimage of the open set $\{a\}$ is $\{b\}$, which is not open. So $f$ is not continuous.

### The usual mistake

Step 2 shows that matching points one to one is not enough for a homeomorphism. The open sets must match as well. [2] Nor does it help to count points: even an interval and the whole of space can be matched one to one. [8]$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Topological Spaces$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=4'),
    (2, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Continuity and Homeomorphisms$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=12'),
    (3, $$John Hunter, An Introduction to Real Analysis: Continuous functions and open sets$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch7.pdf#page=10'),
    (4, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Connectedness$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=17'),
    (5, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Path-connected Spaces, Cut Points$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=18'),
    (6, $$Allen Hatcher, Notes on Introductory Point-Set Topology: connected but not path-connected$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=21'),
    (7, $$Allen Hatcher, Notes on Introductory Point-Set Topology: Metric Spaces$$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=9'),
    (8, $$Wikipedia: Cardinality of the continuum$$, 'https://en.wikipedia.org/wiki/Cardinality_of_the_continuum')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('topology-combination-rules', $card$Which unions and which intersections of open sets must be open in every topological space?$card$, $card$All unions, and the intersections of finitely many open sets.$card$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=4'),
    ('preimage-definition', $card$What is the preimage of a set $B$ under a function $f$?$card$, $card$The set of all points that $f$ sends into $B$.$card$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=3'),
    ('connected-space', $card$When is a topological space connected?$card$, $card$When it is not the union of two non-empty open sets that have no point in common.$card$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=17'),
    ('path-connected-space', $card$When is a topological space path-connected?$card$, $card$When any two of its points can be joined by a continuous path inside the space.$card$, 'https://pi.math.cornell.edu/~hatcher/Top/TopNotes.pdf#page=18')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('choosing-a-topology', 'preimages-not-images', 'cut-the-line', 'sine-curve-no-path');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'compact-and-complete-spaces', 5, $$Compact and complete spaces$$, $note$Many proofs need a point that a search is closing in on. Two properties of a space help to make sure that the point exists: compactness and completeness.

### Compact sets

Some open sets **cover** a set if each of its points lies in at least one of them. A set is **compact** if every cover of it by open sets, however many, contains finitely many members that already cover it. [1]

The word "every" matters. One cover that cannot be cut down to finitely many members proves that a set is not compact. A cover that can be cut down proves nothing, and neither does an infinite cover as such. For $n = 1, 2, 3, \dots$ take the open set of all real numbers below $n$. Together these sets cover the real line. Any finitely many of them lie inside the largest one, which misses every number from its own $n$ upwards. So the line is not compact. [1]

On the real line and in the plane, the compact sets are exactly those that are closed and bounded. **Closed** means that the set contains every point that it comes as close to as you like, and **bounded** that it fits into some disc or interval of finite size. An interval is compact if it has finite length and contains both its ends. In other spaces, a closed and bounded set need not be compact. [1]

### Largest values

The **extreme value theorem**: on a compact set of real numbers that is not empty, every continuous function with real values has a largest and a smallest value. For an interval of finite length, both ends have to be included. [2]

Without this, the largest value can be missing. For $0 < x \leq 2$, $1/x$ grows beyond every bound near the missing end 0. For $x \geq 0$, $x/(1 + x)$ comes as close to 1 as you like, but never reaches it. So even a function with bounded values need not have a largest one. [2]

### Complete spaces

Take a set with a distance between its points. In a **Cauchy sequence**, all terms from some position on are within any given tolerance of each other. The space is **complete** if every Cauchy sequence in it converges to a point of the space. The real line is complete, although it is not compact. Every closed set of real numbers is complete too. [3] The positive numbers are not complete: $1/2, 1/4, 1/8, \dots$ is a Cauchy sequence, but 0 is missing. [3]

A **homeomorphism** matches all points of two spaces one to one and is continuous in both directions. So it also matches their open sets. The function $2^x$ does this between the real line and the positive numbers. It sends $-1, -2, -3, \dots$, which is not a Cauchy sequence, to $1/2, 1/4, 1/8, \dots$, which is one. The open sets match, but only the line is complete. So open sets alone do not decide completeness: it depends on the distance. [4]

### Contractions

A map $f$ from a space to itself is a **contraction** if there is one fixed number $q < 1$ such that the distance between $f(x)$ and $f(y)$ is always at most $q$ times the distance between $x$ and $y$. Every contraction of a complete, non-empty space has exactly one **fixed point**, a point with $f(x) = x$. Repeating $f$ from any start leads to it. [5]

### Worked example

Let $f(x) = x/2 + 3$ on the real line. Here $q = 1/2$.

1. Start at 0. Repeating $f$ gives $3$, $4.5$, $5.25$, $5.625$ and so on.
2. The distances to 6 are $3$, $1.5$, $0.75$, $0.375$: each is half of the one before.
3. The fixed point is 6, because $6/2 + 3 = 6$.

### The usual mistake

It is not enough that $f$ brings any two different points closer together. The function $\sqrt{x^2 + 1}$ does that on the real line, but it has no fixed point, as its value is always larger than $x$. [6] It multiplies the distance between $x$ and $y$ by the size of

$$
\frac{x + y}{\sqrt{x^2 + 1} + \sqrt{y^2 + 1}}
$$

This is below 1, as each root is larger than the size of $x$ or $y$. From 10 to 11 it is about 0.995, and further out it comes as close to 1 as you like. No fixed $q$ below 1 covers all pairs, so the theorem does not apply.$note$
  FROM topics WHERE slug = 'analysis-topology'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Analysis: Completeness and compactness, Compactness$$, 'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-4'),
    (2, $$John Hunter, An Introduction to Real Analysis: Continuous Functions, The extreme value theorem$$, 'https://www.math.ucdavis.edu/~hunter/intro_analysis_pdf/ch7.pdf#page=13'),
    (3, $$Basic Analysis: Completeness and compactness, Cauchy sequences and completeness$$, 'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-3'),
    (4, $$Ron Freiwald, Washington University: Completeness and Compactness, page 2 of the file$$, 'https://www.math.wustl.edu/~freiwald/ch4.pdf#page=2'),
    (5, $$Keith Conrad, The Contraction Mapping Theorem$$, 'https://kconrad.math.uconn.edu/blurbs/analysis/contraction.pdf'),
    (6, $$Keith Conrad, The Contraction Mapping Theorem, Example 3.4$$, 'https://kconrad.math.uconn.edu/blurbs/analysis/contraction.pdf#page=8')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('compact-definition', $card$When is a set compact, in terms of open sets?$card$, $card$When every cover of it by open sets contains finitely many members that already cover it.$card$, 'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-4'),
    ('compact-in-the-plane', $card$Which subsets of the plane are compact?$card$, $card$Exactly those that are closed and bounded.$card$, 'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-4'),
    ('complete-metric-space', $card$When is a space with a distance complete?$card$, $card$When every Cauchy sequence in it converges to a point of the space.$card$, 'https://www.jirka.org/ra/html/sec_metcompact.html#sec_metcompact-3'),
    ('contraction-fixed-point', $card$How many fixed points does a contraction of a complete, non-empty space have?$card$, $card$Exactly one.$card$, 'https://kconrad.math.uconn.edu/blurbs/analysis/contraction.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('no-finite-subcover', 'maximum-needs-ends', 'complete-is-about-distance', 'shrinks-but-no-factor');
