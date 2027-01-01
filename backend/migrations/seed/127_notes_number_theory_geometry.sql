INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'number-theory-geometry';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'divisors-and-remainders', 0, $$Divisors and remainders$$, $note$Dividing one whole number by another often leaves something over. Which divisions come out exactly, and what remains when they do not, decides which equations have solutions and which steps in a calculation are allowed.

### Dividing exactly

An **integer** is a whole number: positive, negative or 0. An integer $a$ **divides** $b$ if $b = ka$ for some integer $k$. Then $b$ is a **multiple** of $a$, and $a$ is a **divisor** or **factor** of $b$. [1]

Sharing a factor is much weaker than dividing. Both 12 and 18 are multiples of 6, but 12 does not divide 18.

A set of integers greater than 1 is **primitive** if none of them divides another one. [2] So its members may share factors. To test a set, take each pair and ask whether the larger number is a multiple of the smaller one. One such pair is enough to fail.

A **prime** is an integer greater than 1 whose only positive divisors are 1 and itself. [3]

### The greatest common divisor

The **greatest common divisor** of two positive integers $a$ and $b$, written $\gcd(a, b)$, is the largest number that divides both. If it is 1, they have no common factor above 1, and are called **coprime**. [4]

Which numbers can be written as $ax + by$, where $x$ and $y$ may be any integers, negative ones included? Let $g = \gcd(a, b)$. Since $g$ divides $ax$ and $by$, it divides their sum. So nothing but multiples of $g$ can appear. In fact $g$ itself can always be reached, and by scaling $x$ and $y$ so can every multiple of $g$. [4]

Take 15 and 21, with $g = 3$:

1. $3 \cdot 15 - 2 \cdot 21 = 45 - 42 = 3$, so 3 is reached.
2. Multiply by 4: $12 \cdot 15 - 8 \cdot 21 = 12$, so 12 is reached.
3. 10 is not a multiple of 3, so no integers $x$ and $y$ give 10.

### Calculating with remainders

Let $n$ be an integer greater than 1. The **remainder** of an integer on division by $n$ is what is left, from 0 to $n - 1$, after taking away a multiple of $n$. So $-3$ leaves 7 on division by 10, because $-3 = -1 \cdot 10 + 7$. Two integers are **congruent modulo** $n$ if they leave the same remainder on division by $n$. The same condition in other words: $n$ divides their difference. It is written $a \equiv b \pmod n$. [5] Sums and products keep congruence, so you may replace a number by its remainder at every step. [6]

Cancelling a factor is different. Suppose that $ab \equiv ac \pmod n$. Then $n$ divides $a(b - c)$. If $a$ and $n$ are coprime, 1 can be written as $sa + yn$ with integers $s$ and $y$. So $sa \equiv 1$, and multiplying both sides by $s$ leaves $b \equiv c$. If they share a factor, $a$ may supply part of $n$, and $b - c$ need not be a multiple of $n$. So cancelling $a$ is always safe exactly when $a$ and $n$ are coprime. [7]

- Modulo 10, 3 can be cancelled: $7 \cdot 3 = 21 \equiv 1$, so multiplying by 7 undoes the 3.
- Modulo 10, 4 cannot: $4 \cdot 2 = 8$ and $4 \cdot 7 = 28$ both leave 8, but 2 and 7 are not congruent.

### Large powers

**Fermat's little theorem:** if $p$ is prime and does not divide $a$, then $a^{p-1} \equiv 1 \pmod p$. [8] Multiplying by $a^{p-1}$ therefore changes no remainder. The remainders of $a, a^2, a^3, \dots$ repeat after every $p - 1$ steps, and you may replace the exponent by its own remainder on division by $p - 1$.

Take $3^{100}$ modulo 7. The prime 7 does not divide 3, so the powers repeat every 6 steps. As $100 = 16 \cdot 6 + 4$, the answer is that of $3^4 = 81 = 11 \cdot 7 + 4$, which is 4.

### The usual mistake

It is tempting to cancel $a$ as long as it is not 0 modulo $n$. The number 4 above is not a multiple of 10, and is smaller than 10, yet cancelling it gives a false result. What counts is whether $a$ and $n$ share a factor. Only when $n$ is prime does "not a multiple of $n$" guarantee that they do not. [7]$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Divisibility$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=252'),
    (2, $$Lichtman: A proof of the Erdős primitive set conjecture, introduction$$, 'https://arxiv.org/html/2202.02384v4'),
    (3, $$Mathematics for Computer Science: Prime Mysteries$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=263'),
    (4, $$Number Theory (Lynn): Euclid's Algorithm$$, 'https://crypto.stanford.edu/pbc/notes/numbertheory/euclid.html'),
    (5, $$Mathematics for Computer Science: Modular Arithmetic$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=272'),
    (6, $$Mathematics for Computer Science: Remainder Arithmetic$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=274'),
    (7, $$Mathematics for Computer Science: Relative Primality and Cancellation$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=280'),
    (8, $$PrimePages: Proof of Fermat's Little Theorem$$, 'https://t5k.org/notes/proofs/FermatsLittleTheorem.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('divides-definition', $card$For integers, what does "$a$ divides $b$" mean?$card$, $card$That $b$ is $a$ times some integer.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=252'),
    ('coprime-definition', $card$When are two positive integers coprime?$card$, $card$When their greatest common divisor is 1.$card$, 'https://crypto.stanford.edu/pbc/notes/numbertheory/euclid.html'),
    ('congruent-by-difference', $card$Two integers leave the same remainder on division by $n$. What does that say about their difference?$card$, $card$It is a multiple of $n$.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=272'),
    ('fermat-conditions', $card$Fermat's little theorem says that $a^{p-1}$ leaves remainder 1 on division by $p$. What must be true of $p$ and $a$?$card$, $card$$p$ is prime, and $p$ does not divide $a$.$card$, 'https://t5k.org/notes/proofs/FermatsLittleTheorem.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('primitive-set-example', 'when-integer-solution-exists', 'when-cancelling-is-safe', 'fermat-little-use');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'counting-primes', 1, $$Counting primes$$, $note$The **primes** 2, 3, 5, 7, 11, 13 and so on are the integers above 1 whose only positive divisors are 1 and themselves. [1] They turn up at irregular places. Yet how many there are up to a large number follows a simple rule. How exact is it?

### Removing multiples

One way to close in on the primes is to remove numbers that cannot be prime. Every multiple of 2 or 5 can go, except 2 and 5 themselves. How many numbers up to 100 are multiples of 2 or 5?

1. There are $100 / 2 = 50$ multiples of 2 and $100 / 5 = 20$ multiples of 5.
2. A number divisible by two different primes is divisible by their product, so the multiples of both are the $100 / 10 = 10$ multiples of 10. [2]
3. Those 10 are in both lists, so $50 + 20$ counts each of them twice. Subtract them once: $50 + 20 - 10 = 60$.

This is **inclusion-exclusion** for two sets: add the sizes, then take away the size of the overlap, so that everything is counted once. [3] The other 40 numbers, together with 2 and 5 themselves, include every prime up to 100. So there are at most 42. In fact there are 25. [4]

### How primes thin out

The **natural logarithm** $\ln x$ is the power to which $e \approx 2.718$ must be raised to give $x$. Many texts on primes write it $\log x$. It grows without end, but slowly: each time $x$ becomes 10 times as large, $\ln x$ rises by only about 2.3.

Near a large number $x$, about one integer in $\ln x$ is prime on average. [5] That is about 1 in 14 near a million, and 1 in 28 near a million million. So this share gets as close to 0 as you like when $x$ grows, but very slowly. The primes never stop, because there are infinitely many primes. [4]

### The prime number theorem

Write $\pi(x)$ for the number of primes up to $x$. Here $\pi$ is only a name, not the number 3.14. The **prime number theorem** says that the ratio of $\pi(x)$ to $x / \ln x$ approaches 1 as $x$ grows. [5] However small a margin you name, even a thousandth, the ratio stays within that margin of 1 once $x$ is large enough. [6]

| $x$ | $\pi(x)$ | $x / \ln x$ | ratio | difference |
| --- | --- | --- | --- | --- |
| 1,000 | 168 | 145 | 1.161 | 23 |
| 1,000,000 | 78,498 | 72,382 | 1.084 | 6,116 |
| 100,000,000 | 5,761,455 | 5,428,681 | 1.061 | 332,774 |

Down the table, the ratio creeps towards 1 while the difference grows. [6]

### What controls the error

There are smooth estimates finer than $x / \ln x$. [6] How far the primes stray from a good one depends on the **Riemann zeta function**. It starts from the sum $1 + 1/2^s + 1/3^s + \dots$ and is extended to all complex numbers $s$ except 1. [7] A **complex number** has the form $a + bi$ with $i^2 = -1$, and $a$ is its **real part**. A **zero** of the function is an input for which the result is 0.

Each zero adds its own share to the error, and the real part sets how fast that share grows with $x$. If no zero has a real part above $r$, where $r$ is at least $1/2$ and below 1, then the error grows roughly like $x^r$ at most. The reverse holds too: if the error grows no faster than that, no zero has a real part above $r$. So a zero with a larger real part means a larger error. [8] The precise statement uses a weighted count, in which larger primes weigh more and powers of primes count as well.

This is a big effect: for $x$ of one million, $x^{1/2}$ is 1,000, but $x^{3/4}$ is about 31,600. The **Riemann hypothesis** says that no zero has a real part above $1/2$. [8] Older texts still call it unproven. [7] In November 2026 a proof was published in a form that a computer can check, and the groups behind the checking program confirmed it. [9] At that time, mathematicians did not yet fully understand the proof. [10]

### The usual mistake

A ratio close to 1 is easily read as "almost equal". It only says that the difference is small **compared with** the numbers themselves. It puts no fixed limit on the difference. [6]$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Prime Mysteries$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=263'),
    (2, $$Mathematics for Computer Science: Computing Euler's Function$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=595'),
    (3, $$Mathematics for Computer Science: Inclusion-Exclusion$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=591'),
    (4, $$PrimePages: How many primes are there?$$, 'https://t5k.org/howmany.html#table'),
    (5, $$Mathematics for Computer Science: The Prime Number Theorem$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=264'),
    (6, $$PrimePages: The Prime Number Theorem$$, 'https://t5k.org/howmany.html#pnt'),
    (7, $$PrimePages: The Riemann Hypothesis$$, 'https://t5k.org/notes/rh.html'),
    (8, $$Tao: Complex-analytic multiplicative number theory, Proposition 24$$, 'https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/'),
    (9, $$Lean community: Lean verification of the Riemann Hypothesis$$, 'https://leanprover-community.github.io/blog/posts/riemann-hypothesis/'),
    (10, $$Wikipedia: Riemann hypothesis$$, 'https://en.wikipedia.org/wiki/Riemann_hypothesis')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('prime-number-theorem', $card$Which simple formula does the prime number theorem compare with the number of primes up to $x$?$card$, $card$$x / \ln x$, where $\ln$ is the natural logarithm.$card$, 'https://t5k.org/howmany.html#pnt'),
    ('primes-near-a-number', $card$Near a large number $x$, about one integer in how many is prime on average?$card$, $card$One in $\ln x$, the natural logarithm of $x$.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=264'),
    ('zero-of-a-function', $card$What is a zero of a function?$card$, $card$An input for which the result is 0.$card$, 'https://t5k.org/notes/rh.html'),
    ('riemann-hypothesis', $card$What does the Riemann hypothesis say about the zeros of the Riemann zeta function?$card$, $card$None of them has a real part above $1/2$.$card$, 'https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('inclusion-exclusion-reason', 'primes-thin-out', 'ratio-is-not-difference', 'zeros-control-prime-error');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'forced-patterns', 2, $$Patterns that must or cannot occur$$, $note$Some questions sound as if you had to check endless cases. How many of the numbers from 1 to 100 can you pick before one of them must divide another? Can six points in the plane each be at distance 1 from exactly four of the others? Simple counting answers both.

### Pigeonholes

If you put more objects than boxes into the boxes, at least two objects share a box. This is the **pigeonhole principle**. The skill lies in choosing boxes so that two objects in one box have the property you want. [1]

Here is a choice that works for dividing. Every positive integer is an odd number times a **power of 2**, one of 1, 2, 4, 8 and so on. Call the odd number its **odd part**. For example, $12 = 3 \cdot 4$ and $48 = 3 \cdot 16$ both have odd part 3. Two different numbers with the same odd part differ only by a power of 2, so the smaller divides the larger. [2]

So let each odd part be a box. The number of boxes is the number of odd numbers in the range. Once you pick more numbers than that, two must share an odd part, and one of them divides the other. [2]

From 1 to 9 there are five odd numbers, so any six numbers in that range contain such a pair. Five are not enough: none of 5, 6, 7, 8 and 9 divides another.

### Points at distance 1

Mark some points in the plane and join two whenever their distance is exactly 1. Call joined points **neighbours**.

To count the joined pairs, add up the number of neighbours of every point. Each pair is counted twice, once from either end, so halve the total. [3]

Take three points in a row, 1 apart, and two more above them that complete three triangles with sides of length 1. Going along the lower row, the points have 2, 4 and 2 neighbours. The upper two have 3 each. The total is 14, so there are 7 joined pairs.

### Two circles

The neighbours of a point $P$ lie on the circle of radius 1 around $P$. Let $Q$ be a different point. A common neighbour of $P$ and $Q$ lies on both of their circles. Two different circles meet in at most two points, so two different points never have more than two common neighbours. [4]

This rules out every drawing in which two points share three or more neighbours. It rules out nothing else by itself. One point can have any number of neighbours, as its circle has room for all of them. Two points with exactly two common neighbours are possible as well: take the opposite corners of a four-sided figure with all sides 1.

### Worked example

Can six points each have exactly four neighbours? Count the cases of two points with a common neighbour, in two ways: [5]

1. Start from the common neighbour. Its four neighbours form $4 \cdot 3 / 2 = 6$ pairs. Over all six points that makes $6 \cdot 6 = 36$.
2. Start from the pair. Six points form $6 \cdot 5 / 2 = 15$ pairs, and each has at most two common neighbours. That makes at most $15 \cdot 2 = 30$.

The same cases cannot number 36 and at most 30. So no such six points exist. In this way the circles put a limit on how many pairs can be at distance 1. [4]

### The usual mistake

The pigeonhole principle promises that some box holds at least two objects. It does not say which box, or that the other boxes are filled evenly. [2] Nor is it enough that two numbers look alike. Two even numbers need not divide each other, as 6 and 8 show. The box must force the property, as an equal odd part does.$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: The Pigeonhole Principle$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=582'),
    (2, $$CS 173 (University of Illinois): The pigeonhole principle$$, 'https://courses.grainger.illinois.edu/cs173/su2024/ALL-lectures/Lectures/functions4.html'),
    (3, $$Mathematics for Computer Science: Handshaking Lemma$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=406'),
    (4, $$Graph Theory and Additive Combinatorics: Upper bound on the unit distance problem$$, 'https://yufeizhao.com/gtacbook/1.pdf#page=15'),
    (5, $$Graph Theory and Additive Combinatorics: Counting common neighbours in two ways$$, 'https://yufeizhao.com/gtacbook/1.pdf#page=13')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('odd-part-meaning', $card$What is the odd part of a positive integer?$card$, $card$The odd number you are left with after taking out every factor of 2.$card$, 'https://courses.grainger.illinois.edu/cs173/su2024/ALL-lectures/Lectures/functions4.html'),
    ('choosing-pigeonholes', $card$In a proof with the pigeonhole principle, how should you choose the boxes?$card$, $card$So that any two objects in the same box have the property you want.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=582'),
    ('points-at-distance-one', $card$Where in the plane are all the points at distance exactly 1 from a given point?$card$, $card$On the circle of radius 1 around it.$card$, 'https://yufeizhao.com/gtacbook/1.pdf#page=15')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('odd-part-pigeonhole', 'unit-pairs-double-count', 'two-circles-limit', 'unit-distance-forbidden-pattern');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'sums-and-differences', 3, $$Sets of sums and differences$$, $note$Add every number of a set to every number of the set, and count the different results. A few numbers can give many results or surprisingly few. The count reveals how regular the set is.

### Sumsets

For finite, non-empty sets $A$ and $B$, the **sumset** $A + B$ is the set of all $a + b$ with $a$ in $A$ and $b$ in $B$. The **difference set** $A - B$ is the set of all $a - b$. Each result counts once, however many pairs give it. In $A + A$, a number may also be added to itself. [1] The size of a set $A$ is written $|A|$.

Let $A$ be a set of $n$ integers, with $n$ at least 1. Then $A + A$ has at least $2n - 1$ members, and at most $n(n + 1)/2$, one for each pair when order is ignored and a number may be paired with itself. [2]

### What a small sumset means

Compare two sets of four numbers:

- $\{2, 5, 8, 11\}$ has equal steps. The sums are 4, 7, 10, 13, 16, 19 and 22. That is 7, the fewest possible, because many pairs share a sum: $2 + 11 = 5 + 8$.
- $\{1, 3, 4, 8\}$ has uneven steps. All 10 pairs give different sums, the most possible.

Numbers with equal steps between them form an **arithmetic progression**. Its sumset is just under twice as large as the set itself. [2] For integers the reverse is nearly true as well. If $|A + A|$ is at most $3|A| - 4$, then $A$ fits into an arithmetic progression with at most $|A + A| - |A| + 1$ members. [3] So a large set whose sumset is only about twice its size is an arithmetic progression with few members missing. Numbers without such a pattern tend to give far more sums. [4]

### Sums against differences

Swapping two numbers leaves their sum unchanged, but turns their difference into its negative. So two different numbers give one sum and two differences. In the uneven set above there are 10 sums and 13 differences. This is why differences usually outnumber sums. Over all subsets of a long arithmetic progression, there are about 4 more differences on average. It is a tendency, not a law. The evenly spaced set has 7 of each. Some sets even have more sums than differences, and their share does not shrink to 0 as the progression gets longer. [5]

### Passing through a third set

The **Ruzsa triangle inequality** compares difference sets. For finite, non-empty sets $A$, $B$ and $C$ of integers: [6]

$$
|B - C| \le \frac{|A - B| \cdot |A - C|}{|A|}
$$

To see why, take a member of $B - C$ and fix one way to write it as $b - c$. For every $a$ in $A$ it equals $(a - c) - (a - b)$. So each member of $B - C$ uses up $|A|$ of the pairs made from $A - B$ and $A - C$. Different members use different pairs, because a pair gives back its $b - c$. [6]

Read it like a journey: if $B$ and $C$ are both near $A$, they are near each other. Here two sets are "near" when their difference set is small. With $|A| = 10$ and two difference sets of size 20, $B - C$ has at most $20 \cdot 20 / 10 = 40$ members. The inequality limits only how large $B - C$ can be. A small $A - B$ does not by itself make $A - C$ large.

### When a set is too large to miss anything

Now let the numbers be the $n$ remainders modulo $n$: after adding or subtracting, keep only the remainder on division by $n$. Suppose that $A$ holds more than half of them, and pick any target $t$.

1. As $a$ runs through $A$, the remainders $t - a$ are all different. So they too are more than half.
2. Two sets that each hold more than half must have a member in common. Otherwise they would hold more than $n$ remainders together.
3. So some $b$ in $A$ equals $t - a$, and then $a + b = t$. Here $a$ and $b$ may be the same.

So every remainder is a sum of two members of $A$. [7] For $n = 7$ and $A = \{1, 2, 4, 6\}$, take $t = 0$. The remainders $0 - a$ are 6, 5, 3 and 1. Both sets contain 6, and indeed $1 + 6 = 7$ leaves 0.

### The usual mistake

"More than half" cannot be weakened to "half". Modulo 10, the even remainders are exactly half, and their sums are all even. So no odd remainder is reached. [2]$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Graph Theory and Additive Combinatorics: Structure of Set Addition$$, 'https://yufeizhao.com/gtacbook/7.pdf#page=1'),
    (2, $$Graph Theory and Additive Combinatorics: Sets of Small Doubling$$, 'https://yufeizhao.com/gtacbook/7.pdf#page=2'),
    (3, $$Péringuey and de Roton: Freiman's 3k − 4 theorem$$, 'https://arxiv.org/pdf/2311.13891#page=2'),
    (4, $$Arithmetic Combinatorics (Kopparty): How small can a sumset be?$$, 'https://sites.math.rutgers.edu/~sk1233/courses/additive-F16/lec1.pdf#page=1'),
    (5, $$Martin and O'Bryant: Many sets have more sums than differences$$, 'https://arxiv.org/pdf/math/0608131#page=2'),
    (6, $$Graph Theory and Additive Combinatorics: Ruzsa Triangle Inequality$$, 'https://yufeizhao.com/gtacbook/7.pdf#page=4'),
    (7, $$Notes on sumsets (DeVos, Simon Fraser University): Sumsets modulo a prime$$, 'https://www.sfu.ca/~mdevos/notes/comb_numb/notes1.pdf#page=3')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('sumset-definition', $card$What is the sumset $A + B$ of two sets of numbers?$card$, $card$The set of all sums of a member of $A$ and a member of $B$, each result counted once.$card$, 'https://yufeizhao.com/gtacbook/7.pdf#page=1'),
    ('arithmetic-progression', $card$What is an arithmetic progression?$card$, $card$Numbers with equal steps between them, such as 2, 5, 8, 11.$card$, 'https://yufeizhao.com/gtacbook/7.pdf#page=2'),
    ('smallest-sumset', $card$$A$ is a set of $n$ integers. What is the smallest possible size of $A + A$?$card$, $card$$2n - 1$.$card$, 'https://yufeizhao.com/gtacbook/7.pdf#page=2'),
    ('exactly-half-of-remainders', $card$A set holds exactly half of the remainders modulo an even number. Must its sums reach every remainder?$card$, $card$No. The even remainders only give even sums.$card$, 'https://yufeizhao.com/gtacbook/7.pdf#page=2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('small-sumset-structure', 'more-differences-than-sums', 'ruzsa-triangle-meaning', 'more-than-half-overlap');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'sets-closed-under-addition', 4, $$Sets closed under addition$$, $note$Add a finite set of two or more integers to itself and you always get a larger set. [4] With remainders, or with lists of bits, the size can stay the same.

### Remainders

To add **modulo** $n$, keep only the remainder on division by $n$. The **sumset** $A + A$ is the set of all sums of two members of $A$, a member with itself included. The size of a set $A$ is written $|A|$.

A set is **closed under addition** if the sum of any two members, or of a member with itself, is a member again. Modulo 15, the multiples of 5 are closed: adding any of 0, 5 and 10 gives one of these three. In the same way, whenever $n$ has a divisor other than 1 and $n$, the multiples of that divisor form a set that does not grow. [4]

A prime $p$ has no such divisor. For a non-empty set $A$ of remainders modulo a prime $p$: [1]

$$
|A + A| \ge \text{the smaller of } 2|A| - 1 \text{ and } p
$$

If $A$ has at least two members, $2|A| - 1$ is more than $|A|$. So $A$ must grow, unless it already holds all $p$ remainders.

### Bit vectors and spans

A **bit vector** is a list of zeros and ones, such as 1100. Add two of the same length with **XOR**: in each place, equal bits give 0 and different bits give 1. So $1100 + 0110 = 1010$. Any vector added to itself gives the **zero vector**, which has only zeros.

The **span** of some bit vectors is everything you can make by adding them, the zero vector included. A set that contains the zero vector and is closed under addition is a **subspace**. [2]

What happens if you add one more vector $v$ to the collection?

- If $v$ is already in the span, nothing changes. Whatever you make with $v$ can be made without it.
- If $v$ is outside, the span doubles. It keeps each old vector $x$ and gains $x + v$, which is new. So the size of a span is always a power of 2. [3]

The span of 1100, 0110 and 0011 has 8 members. As 1001 is the sum of all three, adding it changes nothing.

### Sets that do not grow

Let $A$ be a non-empty set of bit vectors with $|A + A| = |A|$. Pick $a$ in $A$ and add it to every member. This **shifted copy** $H$ has the same size and contains $a + a$, the zero vector.

Every sum of two members of $H$ is $(a + x) + (a + y) = x + y$, so $H + H$ is $A + A$, no larger than $H$. It also contains $H$, because $H$ contains the zero vector. Hence $H + H = H$, and $H$ is a subspace. Adding $a$ to every member of $H$ gives $A$ back, because $a + a$ is the zero vector. So $A$ is a subspace or a shifted copy of one. [4]

### Lines and cap sets

Now let every point be a list of the same number of coordinates, each 0, 1 or 2. Add points coordinate by coordinate modulo 3. Three different points form a **line** if they add up to 0 in every coordinate. A **cap set** is a set of points with no line in it. [5]

If two of three points are equal and the sum is 0, the third is equal too: $x + x + z = 0$ gives $z = -2x = x$ modulo 3. So three points with sum 0 are all equal or form a line.

Make longer points by writing a point of one cap set in front of a point of another. Suppose that three of these long points form a line. Then their front parts add up to 0, and so do their back parts. In each part, the three are all equal or form a line. Different long points cannot agree in both parts, so one part holds a line, which its cap set forbids. So the long points form a cap set too. [6]

### The usual mistake

A set that does not grow need not contain the zero vector. The sums of $A = \{100, 111\}$ are 000 and 011, so $|A + A| = |A|$. But $A$ is only a shifted copy of the subspace $\{000, 011\}$.$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Arithmetic Combinatorics (Kopparty): The Cauchy-Davenport Theorem$$, 'https://sites.math.rutgers.edu/~sk1233/courses/additive-F16/lec1.pdf#page=2'),
    (2, $$Essential Coding Theory: Vector Spaces and Linear Subspaces$$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=49'),
    (3, $$Essential Coding Theory: The size of a linear subspace$$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=50'),
    (4, $$Graph Theory and Additive Combinatorics: Sumsets in abelian groups$$, 'https://yufeizhao.com/gtacbook/7.pdf#page=2'),
    (5, $$Tyrrell: New Lower Bounds for Cap Sets, introduction$$, 'https://arxiv.org/pdf/2209.10045#page=1'),
    (6, $$Tyrrell: New Lower Bounds for Cap Sets, product caps$$, 'https://arxiv.org/pdf/2209.10045#page=2')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('closed-under-addition', $card$What does it mean that a set is closed under addition?$card$, $card$The sum of any two of its members, or of a member with itself, is a member too.$card$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=49'),
    ('bit-vector-plus-itself', $card$Bit vectors are added with XOR. What is a vector added to itself?$card$, $card$The zero vector, because equal bits give 0.$card$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=47'),
    ('subspace-of-bit-vectors', $card$Which two conditions make a set of bit vectors a subspace, when they are added with XOR?$card$, $card$It contains the zero vector, and it is closed under addition.$card$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=49'),
    ('span-size-power-of-two', $card$Why is the size of a span of bit vectors always a power of 2?$card$, $card$Each vector from outside the span so far doubles it.$card$, 'https://cse.buffalo.edu/faculty/atri/courses/coding-theory/book/web-coding-book.pdf#page=50'),
    ('cap-set-definition', $card$Points have coordinates 0, 1 or 2, added modulo 3. What is a cap set?$card$, $card$A set in which no three different points add up to 0 in every coordinate.$card$, 'https://arxiv.org/pdf/2209.10045#page=1')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('why-prime-modulus-matters', 'xor-dependent-vector', 'doubling-one-coset', 'cap-set-glue');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'packing-balls', 5, $$Packing balls$$, $note$How much of space can equal balls fill without overlapping? The question makes sense in every dimension. In the plane a "ball" is a disc, and with $n$ coordinates it is all points within a fixed distance of a centre. Balls in a packing may touch, but not overlap. The **density** is the share of space they fill. [1]

### Lattices

The simplest way to place the centres is a **lattice**. In the plane, choose two arrows $v$ and $w$ that are not on one line. The lattice is all points $av + bw$ with integers $a$ and $b$. In $n$ dimensions you need $n$ arrows, none of which can be made by stretching and adding the others. The arrows span a **cell**, in the plane a parallelogram. Copies of the cell fill the plane without gaps or overlaps, and there is one lattice point for each cell. [2]

Two equal balls touch when their centres are two radii apart. So the closest two centres decide everything. The largest possible radius is half the shortest distance between two lattice points. [2]

With one ball for each cell: [2]

$$
\text{density} = \frac{\text{volume of one ball}}{\text{volume of one cell}}
$$

In the plane, read "area" for "volume". The shortest distance gives the ball and the arrows give the cell, so nothing else is needed.

### Worked example

Let $v = (3, 0)$ and $w = (2, 2)$.

1. The arrows have lengths 3 and $\sqrt{4 + 4} \approx 2.83$. But $w - v = (-1, 2)$ leads to a lattice point too, with length $\sqrt{1 + 4} = \sqrt{5} \approx 2.24$. No two points are closer: in one row they are at least 3 apart, in neighbouring rows they are 2 apart in height and at least 1 sideways, and other rows are at least 4 apart.
2. The radius is $\sqrt{5}/2$, so a disc has area $\pi$ times the radius squared, $\pi \cdot 5/4 \approx 3.93$.
3. The cell has base 3 and height 2, so its area is 6.
4. The density is $3.93 / 6 \approx 0.65$.

### Packings that cannot take another ball

A packing is **saturated** if no further ball of the same size fits anywhere. Let the radius be $r$. If some point were at least $2r$ away from every centre, a new ball centred there would fit. So in a saturated packing every point is less than $2r$ from some centre. In other words, balls of radius $2r$ around the same centres leave no point of space uncovered. [3]

Doubling the radius multiplies the volume of a ball by $2^n$ in $n$ dimensions. The large balls fill everything, overlaps included, so the small ones fill at least $1/2^n$. In three dimensions, a saturated packing has a density of at least $1/8$. [3]

### Proving that a packing is best

Trying out packings can only show that a density is possible. To show that nothing does better, you need an **upper bound**: a proof that no packing at all exceeds some density. If the bound and the density of a known packing are equal, the question is settled. That packing is as dense as any can be, and no proof can push the bound lower. This has been done in the plane, where the best packing has six discs around each disc. [1]

If the two numbers differ, the best density lies somewhere from one to the other. At the end of 2026 this was still so in most of the first 48 dimensions. In dimension 36, the proven bound was more than 26 times the best known density. [4]

Equal numbers still do not show that only one packing reaches the best density. In three dimensions there are endlessly many different ones that do. They are built from the same flat layers, stacked in different orders. [5] Nor does the result say anything about other lattices, which may be much less dense.

### The usual mistake

Two errors are common with lattices:

- **Taking the shorter arrow as the shortest distance.** In the example, a combination of the arrows was shorter than both.
- **Working out the cell from the lengths of the arrows alone.** Push a rectangle over into a slanted parallelogram with the same sides. Its height drops, and so does its area. The angle matters as well as the lengths.$note$
  FROM topics WHERE slug = 'number-theory-geometry'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Packing, coding, and ground states (Cohn): Sphere packing$$, 'https://arxiv.org/pdf/1603.05202#page=7'),
    (2, $$Packing, coding, and ground states (Cohn): Constructions$$, 'https://arxiv.org/pdf/1603.05202#page=12'),
    (3, $$Packing, coding, and ground states (Cohn): Saturated packings$$, 'https://arxiv.org/pdf/1603.05202#page=11'),
    (4, $$Cohn: Table of sphere packing densities and upper bounds$$, 'https://cohn.mit.edu/sphere-packing'),
    (5, $$Packing, coding, and ground states (Cohn): Three dimensions$$, 'https://arxiv.org/pdf/1603.05202#page=8')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('packing-density', $card$What is the density of a packing of balls?$card$, $card$The share of space that the balls fill.$card$, 'https://arxiv.org/pdf/1603.05202#page=7'),
    ('lattice-definition', $card$Two arrows $v$ and $w$ in the plane are not on one line. Which points make up their lattice?$card$, $card$All points $av + bw$ with integers $a$ and $b$.$card$, 'https://arxiv.org/pdf/1603.05202#page=12'),
    ('saturated-definition', $card$When is a packing of equal balls saturated?$card$, $card$When no further ball of the same size fits anywhere.$card$, 'https://arxiv.org/pdf/1603.05202#page=10'),
    ('ball-volume-doubling', $card$The radius of a ball in $n$ dimensions is doubled. What happens to its volume?$card$, $card$It is multiplied by $2^n$.$card$, 'https://arxiv.org/pdf/1603.05202#page=11')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('square-lattice-density', 'lattice-packing-radius', 'lattice-density-ingredients', 'saturated-packing-doubling', 'bound-meets-example');
