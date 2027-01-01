INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'combinatorics';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'adding-multiplying-dividing', 0, $$Adding, multiplying and dividing$$, $note$Counting means finding the size of a **set**, a collection of different things. The things in it are its **elements**. Listing them soon takes too long. A few rules give the size without a list.

### Add or multiply

**Add** when a result comes from one group or from another, and nothing is in both groups. With 5 trains and 3 buses to a town, there are $5 + 3 = 8$ ways to get there. **Multiply** when a result needs a choice from the first group and also a choice from the second. Going by train and coming back by bus can be done in $5 \cdot 3 = 15$ ways. [1] [2]

Each rule has a condition. Adding fails if something is in both groups, because it is then counted twice. [1] Multiplying needs the same number of options in the second step, whatever was chosen in the first. The options themselves may differ. [2]

### When order counts

Choose $k$ different things out of $n$, one after another. There are $n$ options for the first, $n - 1$ for the second, and so on, one fewer each time. The product of these $k$ numbers counts **ordered** choices. Taking all $n$ things gives the number of ways to put them in a row. It is written $n!$, "$n$ factorial": [3]

$$
n! = n \cdot (n - 1) \cdots 2 \cdot 1, \quad 0! = 1
$$

The value for 0 is a convention. It keeps formulas with factorials correct. The product of only the first $k$ numbers is $n!$ without the factors from $n - k$ down to 1, so it equals $n! / (n - k)!$. [3]

Does order count in your problem? Swap two of the chosen things and look at the result. In a door code, swapping two different digits makes another code, so order counts. On a pizza, swapping two toppings changes nothing, so only the set of toppings counts. [3]

### When order does not count

Then the ordered count is too big. Each set of $k$ things appears once for every order in which it can be picked, which is $k!$ times. Divide by $k!$ to count each set once. The result is the number of **subsets** of size $k$, the sets made from $k$ of the $n$ elements. It is written $C(n, k)$ and read "$n$ choose $k$": [3]

$$
C(n, k) = \frac{n!}{k! \, (n - k)!}
$$

Choosing some things also decides which ones are left. Every set of $k$ things leaves behind exactly one set of $n - k$ things, and every such set is left behind exactly once. So there are equally many of both kinds: $C(n, k) = C(n, n - k)$. [4]

### Worked example

How many ways are there to take 4 of 7 books on a trip?

1. Ordered choices: $7 \cdot 6 \cdot 5 \cdot 4 = 840$.
2. Four books can be picked in $4! = 4 \cdot 3 \cdot 2 \cdot 1 = 24$ orders, and all of them give the same luggage.
3. Sets of books: $840 / 24 = 35$.
4. Check, by choosing the 3 books that stay at home: $7 \cdot 6 \cdot 5 = 210$, and $210 / 3! = 210 / 6 = 35$.

### The usual mistake

One division is right only if every result was counted equally often. [3] Take two scoops of ice cream from three flavours. Both may be the same, and their order does not matter. There are $3 \cdot 3 = 9$ ordered choices, but 9 cannot be halved. A mixed pair is counted twice, and a double scoop only once. So treat the two cases separately, then add: 3 mixed pairs and 3 double scoops make 6.$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Discrete Mathematics: An Open Introduction: Sum Principle$$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#principle-sum'),
    (2, $$Discrete Mathematics: An Open Introduction: Product Principle$$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#principle-product'),
    (3, $$Combinatorics and Graph Theory: Combinations and permutations$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html'),
    (4, $$Combinatorics and Graph Theory: Symmetry of Pascal's Triangle$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.03.html#thm:pascals%20triangle%20symmetry')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('product-rule-condition', $card$You count pairs of choices by multiplying the options of the first step by those of the second. What condition must hold?$card$, $card$Every choice in the first step must leave the same number of options in the second.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#principle-product'),
    ('orders-of-n-things', $card$In how many orders can $n$ different things be put in a row?$card$, $card$$n!$, the product of all whole numbers from $n$ down to 1.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html'),
    ('n-choose-k-meaning', $card$What does $C(n, k)$, "$n$ choose $k$", count?$card$, $card$The subsets of size $k$ of a set with $n$ elements.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html'),
    ('n-choose-k-formula', $card$What is the formula for $C(n, k)$ in factorials?$card$, $card$$n!$ divided by $k! \, (n - k)!$.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html'),
    ('division-condition', $card$You have counted every result several times. When can a single division correct the count?$card$, $card$When every result was counted equally often.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('sum-or-product', 'ordered-or-not', 'divide-by-repeats', 'choose-who-stays');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'counting-by-pairing', 1, $$Pairing up and counting twice$$, $note$Some sets are hard to count directly. It can be easier to match them with a set that you can count, or to count one set in two ways.

### Pairing

Suppose that every element of one finite set can be paired with one element of another, with nobody left over and nobody used twice. Then the two sets have the same size. [1]

For example, describe a subset by saying "in" or "out" for each element. Every subset matches exactly one such list. With $n$ elements there are 2 options each time, so there are $2^n$ subsets, including the one with no elements. [2]

### Stars and bars

Share 5 identical coins among 4 different jars, where a jar may stay empty. Draw each coin as a star, and separate the jars with bars:

$$
\star \star \mid \star \mid \; \mid \star \star
$$

A bar stands for no coin. It is a border: the stars before it belong to one jar and the stars after it to the next. Here the jars hold 2, 1, 0 and 2 coins. Four jars need only 3 borders. Every way of sharing matches one row of 8 symbols, so choose which 3 of the 8 places hold bars: $C(8, 3) = 56$ ways. In general, $n$ identical things go into $k$ different boxes in $C(n + k - 1, k - 1)$ ways. [3]

### Partitions and compositions

Now write a positive whole number as a sum of positive whole numbers, its parts. One part alone is allowed, so 5 counts as a sum for 5. In a **composition** the order of the parts counts, so $2 + 2 + 1$ and $2 + 1 + 2$ are different. In a **partition** the order does not count, so they are the same. Parts may repeat in both. [4] [5]

Pairing counts the compositions. Write 5 as five ones in a row. In each of the 4 gaps, either split the row or do not. That gives $2^4 = 16$ compositions of 5, and $2^{n - 1}$ for a positive whole number $n$. [4] The number 5 has only 7 partitions. [5]

### Double counting

To prove that two formulas are equal, find one set that both of them count. This is **double counting**. [6] Take the pairs of different numbers from 1 to 5. There are $C(5, 2) = 10$ of them. Now sort them by the larger number: 2, 3, 4 and 5 have 1, 2, 3 and 4 smaller partners. Both ways count the same pairs, so $1 + 2 + 3 + 4 = C(5, 2)$.

A useful way to sort subsets is to mark one element. The subsets of size $k$ that contain it need $k - 1$ more from the other $n - 1$ elements. Those that do not contain it need all $k$ from the others. So, for $1 \le k < n$: [7]

$$
C(n, k) = C(n - 1, k - 1) + C(n - 1, k)
$$

### Worked example

Does a set of 4 elements have more subsets of even size or of odd size?

1. Mark one element.
2. Pair each subset with the one you get by switching the marked element: take it out if it is in, put it in if it is not.
3. Switching changes the size by one, so every pair has one even and one odd size. Switching again brings you back, so no subset is in two pairs.
4. There are $2^4 = 16$ subsets, so 8 are even and 8 are odd. Check by size: $1 + 6 + 1 = 8$ and $4 + 4 = 8$.

This works for every finite set that is not empty. [8]

### The usual mistake

A neat pairing may not do what you need. Try to pair each subset with its **complement**, the elements that it leaves out. In a set of 4, a subset of size 2 has a complement of size 2, so even is paired with even. Complements pair even with odd only if the whole set has odd size. [8]$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: The Bijection Rule$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=663'),
    (2, $$Combinatorics and Graph Theory: Binomial coefficients$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.03.html'),
    (3, $$Discrete Mathematics: An Open Introduction: Representing Multisets with Bit Strings$$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-multisets.html#subsec-representing-multisets-with-bit-strings'),
    (4, $$Encyclopedia of Mathematics: Composition (combinatorics)$$, 'https://encyclopediaofmath.org/wiki/Composition_(combinatorics)'),
    (5, $$Combinatorics and Graph Theory: Partitions of Integers$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section03.03.html'),
    (6, $$Mathematics for Computer Science: Giving a Combinatorial Proof$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=699'),
    (7, $$Combinatorics and Graph Theory: Pascal's identity$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.02.html#thm:pascal%20identity'),
    (8, $$Counting Rocks! An Introduction to Combinatorics: Bijective proofs$$, 'https://arxiv.org/pdf/2108.04902#page=86')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('perfect-pairing', $card$What does a perfect pairing between the elements of two finite sets prove?$card$, $card$That the two sets have the same size.$card$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=663'),
    ('number-of-subsets', $card$How many subsets does a set of $n$ elements have, and why?$card$, $card$$2^n$, because each element is either in or out.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.03.html'),
    ('identical-things-in-boxes', $card$In how many ways can $n$ identical things go into $k$ different boxes, if boxes may stay empty?$card$, $card$$C(n + k - 1, k - 1)$ ways.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-multisets.html#subsec-representing-multisets-with-bit-strings'),
    ('number-of-compositions', $card$How many compositions does a positive whole number $n$ have, and why?$card$, $card$$2^{n - 1}$. Write $n$ as a row of ones. Each of the $n - 1$ gaps is either split or not.$card$, 'https://encyclopediaofmath.org/wiki/Composition_(combinatorics)')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('bars-between-bags', 'order-of-the-parts', 'double-counting-idea', 'pascal-one-person', 'odd-and-even-subsets');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'overlaps-and-symmetry', 2, $$Overlaps and symmetry$$, $note$Many wrong counts have the same cause: some results were counted more often than others. The cure is to ask how often each single result is counted, and to correct the count until the answer is "once".

### At least one

From 5 adults and 4 children, how many groups of 3 contain at least one child? It is tempting to pick a child first, and then any 2 of the other 8 people: $4 \cdot C(8, 2) = 4 \cdot 28 = 112$. But there are only $C(9, 3) = 84$ groups in all. A group with two children was counted twice, once for each child who could have been "the first". A group with three children was counted three times.

It is easier to count everything and take away the results with none: [1]

$$
C(9, 3) - C(5, 3) = 84 - 10 = 74
$$

### Inclusion-exclusion

How many elements lie in at least one of some overlapping sets? For two sets, add the sizes, then subtract the size of the overlap once, because its elements were counted twice. [2]

For three finite sets, add the three sizes and subtract the three pairwise overlaps. Then follow one element: [2]

- In exactly one set: added once, never subtracted. It counts once.
- In exactly two sets: added twice, subtracted once. It counts once.
- In all three sets: added three times. It also lies in all three pairwise overlaps, so it is subtracted three times. It counts zero times.

So the elements in all three sets have dropped out, and their number must be added once. This is **inclusion-exclusion**. With more sets, you go on subtracting and adding in turn. [2]

### Nothing in its own place

Put $n$ letters into $n$ addressed envelopes at random, one in each. An order in which nothing is in its own place is a **derangement**. Inclusion-exclusion gives its chance, with signs that alternate: [3]

$$
1 - \frac{1}{1!} + \frac{1}{2!} - \frac{1}{3!} + \cdots \pm \frac{1}{n!}
$$

For 2, 3, 4, 5 and 6 letters this is about 0.500, 0.333, 0.375, 0.367 and 0.368. The terms soon become tiny, so the chance settles, close to 0.368. Two effects balance. More letters give more chances of a match, but each letter has a chance of only $1/n$ of being right. On average exactly one letter is right, whatever $n$ is. [3] [4]

### Worked example: symmetry

Paint each of the 3 squares of a strip black or white. There are $2 \cdot 2 \cdot 2 = 8$ colourings. Strips that differ only by turning them end to end now count as the same. How many are there?

1. Put colourings that count as the same in one group. Some groups are pairs, such as black-white-white and white-white-black.
2. A colouring that reads the same from both ends does not change when turned. It is alone in its group. There are 4 of these, such as black-white-black.
3. So the groups have different sizes, and $8 / 2$ is wrong.

**Burnside's theorem** corrects this. A **symmetry** is a move that turns each colouring into one that counts as the same. List all of them, including "do nothing". For each one, count the colourings that it leaves unchanged. The answer is the average. [5] "Do nothing" leaves all 8 unchanged. Turning leaves a colouring unchanged if both ends match, which gives $2 \cdot 2 = 4$. The average is $(8 + 4) / 2 = 6$.

### The usual mistake

Dividing by the number of symmetries looks natural, but is right only if every group has as many colourings as there are symmetries. A colouring that some symmetry leaves unchanged, apart from "do nothing", is in a smaller group. [5]$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Discrete Mathematics: An Open Introduction: The Sum and Product Principles$$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#sec_counting-combine-outcomes-9-9'),
    (2, $$Discrete Mathematics: An Open Introduction: The Principle of Inclusion/Exclusion$$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-non-disjoint.html#subsec-pie'),
    (3, $$Combinatorics and Graph Theory: Forbidden Position Permutations$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section02.02.html#sec:derangements'),
    (4, $$Mathematics for Computer Science: Linearity of Expectation$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=891'),
    (5, $$Combinatorics and Graph Theory: Burnside's Theorem$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section06.02.html#sec:burnside')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('union-of-two-sets', $card$How do you find the number of elements in at least one of two finite sets from their sizes?$card$, $card$Add the two sizes and subtract the size of the overlap once.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-non-disjoint.html#subsec-pie'),
    ('count-the-opposite', $card$What is often the easiest way to count the results that contain at least one of something?$card$, $card$Count all results and subtract those that contain none.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_counting-combine-outcomes.html#sec_counting-combine-outcomes-9-9'),
    ('derangement-meaning', $card$What is a derangement?$card$, $card$An order of some things in which nothing is in its own place.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section02.02.html#sec:derangements'),
    ('average-in-own-place', $card$$n$ things are put in a random order. On average, how many end up in their own place?$card$, $card$One, whatever $n$ is.$card$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=891'),
    ('burnside-average', $card$By Burnside's theorem, which average gives the number of different colourings of an object up to symmetry?$card$, $card$The average, over all symmetries, of the number of colourings that each one leaves unchanged. "Do nothing" is one of the symmetries.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section06.02.html#sec:burnside')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('at-least-one-overcount', 'triple-overlap-zero', 'hats-settle', 'symmetric-colourings');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'recurrences-and-generating-functions', 3, $$Recurrences and generating functions$$, $note$Often there is no quick formula for the number of things of size $n$. But a large thing can be taken apart into smaller ones that you have already counted.

### Recurrences

A **recurrence** gives each number of a sequence in terms of earlier ones. The first few must be given. [1] To find one, look at the last step, or at the first. Split the results by what this step was. The cases must cover everything and must not overlap. Then add them.

Fill a strip of length $n$ with tiles of length 1 and 3, and let $t(n)$ be the number of ways. The last tile has length 1 or 3. Before a last tile of length 1 there is a filled strip of length $n - 1$. Before one of length 3 there is a filled strip of length $n - 3$. So, for $n \ge 4$:

$$
t(n) = t(n - 1) + t(n - 3)
$$

With $t(1) = 1$, $t(2) = 1$ and $t(3) = 2$, this gives $t(4) = 2 + 1 = 3$, then $t(5) = 3 + 1 = 4$ and $t(6) = 4 + 2 = 6$.

### Splitting into two parts

Draw a path from $n$ steps up and $n$ steps down. It starts and ends on the ground, and never goes below it. Such a path matches a row of correctly matched brackets, with "up" for an opening bracket and "down" for a closing one. [2] [3]

How do you split such a path, if it is not empty? Go to the point where the path first comes back to the ground. The first step up and this step down belong together, like an opening bracket and its partner. Between them is a smaller path of the same kind, raised by one step. After them comes another. Either of the two may be empty. [2]

The pair uses one step up. If the path between has $k$ steps up, the one after has $n - 1 - k$. Every path of the first kind goes with every path of the second, so multiply. Then add over all $k$ from 0 to $n - 1$. This gives the **Catalan numbers** $C_n$, with $C_0 = 1$ for the empty path: [2]

$$
C_n = C_0 C_{n-1} + C_1 C_{n-2} + \cdots + C_{n-1} C_0
$$

So $C_1 = 1$, $C_2 = 1 + 1 = 2$ and $C_3 = 2 + 1 + 2 = 5$.

### Generating functions

A **generating function** stores a whole sequence in one expression: the number for size $n$ is the **coefficient** of $x^n$, the factor in front of it. [4] You need not give $x$ a value, because it only keeps the places apart. [5]

Multiplying two of them counts combined choices. When powers of $x$ are multiplied, their exponents add: $x^j \cdot x^k = x^{j + k}$. So the terms in $x^n$ come from all the ways to split $n$ into a first part $j$ and a second part $k$. For each split, the two coefficients are multiplied, because every first choice goes with every second. Then the results are added, which is how you would count by hand. [4]

### Worked example

Choose 2 books from 3 different novels and 2 different atlases.

1. The numbers of ways to choose 0, 1, 2 or 3 novels are 1, 3, 3 and 1. As a generating function: $1 + 3x + 3x^2 + x^3$. The first 1 belongs to $x^0$, which is 1.
2. For the atlases: $1 + 2x + x^2$.
3. In the product, $x^2$ comes from no novel and 2 atlases, one of each, or 2 novels: $1 \cdot 1 + 3 \cdot 2 + 3 \cdot 1 = 10$.
4. Check: $C(5, 2) = 10$.

### The usual mistake

Early values say little about long-run growth. For example, $5^{10}$ is 9,765,625 but $10!$ is only 3,628,800. Compare the factors of one step instead. From $n$ to $n + 1$, $5^n$ is always multiplied by 5, but $n!$ by $n + 1$. This factor grows without limit, and is above 5 from $n = 5$ on. So $n!$ catches up, and at $n = 12$ it is the larger one. In the same way, for every fixed positive number $c$, $n!$ is larger than $c^n$ from some $n$ on. [6]$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Combinatorics and Graph Theory: Recurrence Relations$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section03.04.html'),
    (2, $$Counting Rocks! An Introduction to Combinatorics: The Catalan numbers$$, 'https://arxiv.org/pdf/2108.04902#page=109'),
    (3, $$Combinatorics and Graph Theory: Catalan Numbers$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section03.05.html#sec:catalan%20numbers'),
    (4, $$Mathematics for Computer Science: Products of Generating Functions$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=746'),
    (5, $$Discrete Mathematics: An Open Introduction: Generating Functions$$, 'https://discrete.openmathbooks.org/dmoi4/sec_addtops-genfun.html'),
    (6, $$Basic Analysis: Power series, the example with factorials$$, 'https://www.jirka.org/ra/html/sec_moreonseries.html#ps_expex')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('recurrence-meaning', $card$What is a recurrence for a sequence of numbers?$card$, $card$A rule that gives each number in terms of earlier ones.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section03.04.html'),
    ('catalan-rule', $card$How do you get the Catalan number $C_4$ from $C_0$ to $C_3$?$card$, $card$$C_0 C_3 + C_1 C_2 + C_2 C_1 + C_3 C_0$, which is $5 + 2 + 2 + 5 = 14$.$card$, 'https://arxiv.org/pdf/2108.04902#page=109'),
    ('generating-function-meaning', $card$Where does a generating function store the $n$-th number of a sequence?$card$, $card$In the coefficient of $x^n$.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_addtops-genfun.html'),
    ('role-of-x', $card$In a generating function, what is $x$ for?$card$, $card$Its powers keep the numbers of the sequence apart. You need not give it a value.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_addtops-genfun.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('stairs-last-move', 'catalan-first-bracket', 'exponents-add', 'factorial-overtakes');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'proving-that-something-exists', 4, $$Proving that something exists$$, $note$Some questions do not ask how many, but whether there is any at all. You can often prove that something exists without finding it.

### The pigeonhole principle

If more than $n$ objects go into $n$ boxes, then some box holds at least two of them. Otherwise there would be at most $n$ objects. This is the **pigeonhole principle**. [1]

Take any 8 whole numbers. Dividing by 7 leaves a remainder from 0 to 6, so there are 7 boxes. Two of the numbers have the same remainder, and their difference is a multiple of 7.

The principle says no more than that. It does not name the box or the objects in it. Several boxes may be shared, and others may be empty. [2] A proof that shows that something exists, but not which one it is, is called **non-constructive**. [3]

### Order is unavoidable

Join every two of 6 points by a line, red or blue as you like. Some three points always have all their lines in one colour: [1]

1. Pick a point $P$. It has 5 lines in 2 colours, so at least 3 have the same colour, because 2 of each would make only 4. Say they are red. They lead to $A$, $B$ and $C$.
2. If one of the lines between $A$, $B$ and $C$ is red, its two ends form a red triangle with $P$.
3. If none is red, then $A$, $B$ and $C$ form a blue triangle.

With 5 points, it can be avoided. **Ramsey's theorem** says that the same happens for groups of any size $k$. Once there are enough points, every colouring has $k$ points with all lines between them in one colour. [1] "Enough" can be more than $k$: for groups of 3 it is 6. And you cannot choose the colour in advance: somebody may have used only the other one.

### Something different for everyone

Each child names the books they would like, and each should get a different one. Suppose that some group of children named, between them, fewer books than there are children in the group. Then it cannot work. **Hall's theorem** says that this is the only obstacle. For a finite number of children, it works exactly when every group, of every size, has named between them at least as many books as it has children. [4]

### Worked example: an average below one

There are 7 clubs with 4 members each, and people may be in several clubs. Can everybody be put into two teams, so that no club lies entirely in one team?

1. Let each person toss a fair coin for their team. The 4 members of a club make $2 \cdot 2 \cdot 2 \cdot 2 = 16$ equally likely results. In 2 of them, all four are together. So the chance is $2/16 = 1/8$.
2. To get the average number of such clubs, add the chances: $7 \cdot 1/8 = 7/8$. Adding is allowed even if the clubs share members. [5]
3. The number of such clubs is a whole number. If it were at least 1 every time, the average would be at least 1.
4. The average is below 1, so some result has no such club. [6]

This is the **probabilistic method**: choose at random, and show that a good result is possible. [7] Chance is only a tool here. The proof leaves no doubt that there is at least one good choice. It does not say how many there are, or find one.

### The usual mistake

For Hall's theorem, it is not enough to check the total, or only small groups. [4] Let four children name $\{a, b\}$, $\{b, c\}$, $\{a, c\}$ and $\{a, b, c\}$, and a fifth child $\{d, e, f\}$. There are 6 books for 5 children, and any two or three children named enough books. But the first four named only 3 books between them, so one of them gets nothing.$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Combinatorics and Graph Theory: The Pigeonhole Principle$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.06.html#sec:pigeonhole'),
    (2, $$Counting Rocks! An Introduction to Combinatorics: The Pigeonhole Principle$$, 'https://arxiv.org/pdf/2108.04902#page=90'),
    (3, $$Mathematics for Computer Science: The Pigeonhole Principle$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=688'),
    (4, $$Combinatorics and Graph Theory: Hall's Theorem$$, 'https://www.whitman.edu/mathematics/cgt_online/book/section04.01.html#thm:halls%20theorem'),
    (5, $$Mathematics for Computer Science: Linearity of Expectation$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=891'),
    (6, $$Applied Combinatorics: Applying Probability to Ramsey Theory$$, 'https://rellek.net/book/s_ramsey_probability.html#s_ramsey_probability-7'),
    (7, $$Probabilistic Methods in Combinatorics (Zhao): Introduction$$, 'https://yufeizhao.com/pm/probmethod_notes.pdf#page=6')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('pigeonhole-statement', $card$What does the pigeonhole principle say about more than $n$ objects in $n$ boxes?$card$, $card$Some box holds at least two of them.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.06.html#sec:pigeonhole'),
    ('non-constructive-proof', $card$What is a non-constructive proof?$card$, $card$One that shows that something exists, without showing which one it is.$card$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=688'),
    ('six-points-two-colours', $card$Every two of some points are joined by a red or blue line. How many points are needed to be sure of a triangle in one colour?$card$, $card$Six. With five points it can be avoided.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section01.06.html#sec:pigeonhole'),
    ('halls-theorem-use', $card$Which question does Hall's theorem answer?$card$, $card$Whether everyone can be given something from their own list, with a different thing for each.$card$, 'https://www.whitman.edu/mathematics/cgt_online/book/section04.01.html#thm:halls%20theorem'),
    ('average-number-of-events', $card$How do you find the average number of events that happen, when you know the chance of each?$card$, $card$Add the chances. This works even if the events influence each other.$card$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=891')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('shared-birthday-silence', 'ramsey-order-unavoidable', 'hall-every-group', 'average-below-one');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'invariants-and-extreme-cases', 5, $$Invariants and extreme cases$$, $note$Failing many times does not prove that a goal is out of reach. That needs a reason that covers every attempt. Two kinds of reason are common: something that never changes, and something that is already as large as it can be.

### Invariants

An **invariant** of a process is a property that no allowed step can change. If it holds at the start, it holds for ever. A goal without it can never be reached. [1]

To find one, ask what a single step does to some number. If every step changes it by an even amount, and 0 is even too, then an even number stays even and an odd number stays odd. The number itself may still go up and down. [2]

### Euler's formula

A **graph** is a set of points, its **vertices**, with some pairs joined by lines, its **edges**. It is **connected** if you can get from every vertex to every other along edges. A **cycle** is a round trip that uses no edge twice. When a graph is drawn in the plane without crossings, the edges divide the plane into regions, its **faces**. The region outside counts as one too. [3]

Draw a connected graph step by step. A single vertex has $V = 1$ vertex, $E = 0$ edges and $F = 1$ face. Then there are two kinds of step: [4]

- Add a new vertex and an edge to it. $V$ and $E$ go up by one, and $F$ stays the same.
- Add an edge between two vertices that are already there. This closes a cycle and cuts one face into two. $E$ and $F$ go up by one.

In both cases $V - E + F$ does not change, so it stays at $1 - 0 + 1 = 2$. This is **Euler's formula** for finite connected graphs drawn without crossings. Steps can also be undone. An edge on a cycle has a different face on each side, and without the edge these two are one face. The graph stays connected. [3]

### Extreme cases

A finite set of numbers that is not empty has a largest and a smallest member. The **extremal principle** is to pick such an extreme case and use that nothing goes beyond it. [5] If something had everything that the largest case has, and one thing more, it would be larger. That is impossible, so it must lack something that the largest case has.

For example, invite as many people as you can to a party, with no two enemies among them. Then everybody who is not invited has an enemy among the guests. Otherwise that person could come too, and the party would be larger.

### Worked example

Two jars start empty. In each step you put one bead into each jar, or take one bead out of each.

1. Each step changes the total number of beads by 2, so the total is always even.
2. Can the jars ever hold 2 beads and 1 bead? The total would be 3, which is odd. So it can never happen.
3. Can they hold 2 beads and 0 beads? The total would be 2, which is even. So this invariant does not rule it out.
4. It still cannot happen. The jars start with equally many beads, and every step keeps them equal.

### The usual mistake

An invariant works in one direction only. If start and goal differ in it, the goal is impossible. If they agree, nothing is decided, because there may be another obstacle, as for 2 beads and 0 beads.

The same holds when you try to cover a shape with tiles. Colour its squares in two colours, so that every tile must cover equally many of each. Unequal totals prove that no covering exists. Equal totals prove nothing: the outline of the shape may still prevent it. [6] This can happen even if the shape is in one piece. Say each tile covers two neighbouring squares, and two squares have the same third square as their only neighbour. A tile for one of them leaves the other uncovered.$note$
  FROM topics WHERE slug = 'combinatorics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: The Invariant Principle$$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=185'),
    (2, $$Introduction to Combinatorics (Aretakis): The Principle of Invariants$$, 'https://www.math.toronto.edu/aretakis/Combinatorics-Aretakis.pdf#page=23'),
    (3, $$Counting Rocks! An Introduction to Combinatorics: Euler's formula for planar graphs$$, 'https://arxiv.org/pdf/2108.04902#page=193'),
    (4, $$Discrete Mathematics: An Open Introduction: Euler's Formula for Planar Graphs$$, 'https://discrete.openmathbooks.org/dmoi4/sec_gt-planar.html#sec_gt-planar-4'),
    (5, $$Introduction to Combinatorics (Aretakis): The Principle of Extremals$$, 'https://www.math.toronto.edu/aretakis/Combinatorics-Aretakis.pdf#page=19'),
    (6, $$Tilings (Ardila and Stanley): Is there a tiling?$$, 'https://arxiv.org/pdf/math/0501170#page=3')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('invariant-meaning', $card$What is an invariant of a step-by-step process?$card$, $card$A property that no allowed step can change.$card$, 'https://courses.csail.mit.edu/6.042/spring18/mcs.pdf#page=185'),
    ('eulers-formula', $card$What does Euler's formula say about the $V$ vertices, $E$ edges and $F$ faces of a finite connected graph drawn without crossings?$card$, $card$$V - E + F = 2$, for every such graph.$card$, 'https://discrete.openmathbooks.org/dmoi4/sec_gt-planar.html#sec_gt-planar-4'),
    ('faces-of-a-drawing', $card$What are the faces of a graph drawn in the plane without crossings?$card$, $card$The regions into which its edges divide the plane, including the one outside.$card$, 'https://arxiv.org/pdf/2108.04902#page=193'),
    ('extremal-principle', $card$How does an argument by the extremal principle begin?$card$, $card$It picks a largest or smallest case, and then uses that nothing goes beyond it.$card$, 'https://www.math.toronto.edu/aretakis/Combinatorics-Aretakis.pdf#page=19')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('cups-stay-odd', 'rub-out-an-edge', 'most-wins-still-beaten', 'colours-balance-only');
