INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'groups-rings-fields';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'groups', 0, $$Groups$$, $note$Adding numbers, shuffling cards and turning a shape look like different things. Yet in each case two steps combine into one, and every step can be undone. A **group** is any set in which this works, so a fact proved once for groups holds in all of these places.

### The definition

A group is a set with an **operation**, a rule that takes two elements in order and gives one element. An element is a member of the set. Whatever the rule is, $gh$ stands for what it makes of $g$ and $h$, called their **product**. The result must always lie in the set: the set is **closed** under the operation. Three more conditions must hold: [1]

- **Associativity:** the brackets can be moved, so $(gh)k = g(hk)$ for all elements.
- **Identity:** one element $e$ changes nothing, so $eg = ge = g$ for every $g$.
- **Inverses:** every element $g$ has an element $g^{-1}$ that undoes it, so $gg^{-1} = g^{-1}g = e$.

A group has only one identity, and each element has only one inverse. [2] If the operation is addition, the result is written $g + h$, the identity is 0 and the inverse of $g$ is $-g$. [1]

One failure is enough to show that something is not a group:

- **No identity:** the even integers under multiplication. (The **integers** are the whole numbers, with 0 and the negative ones.) Only 1 could be the identity, and 1 is not even.
- **An inverse is missing:** all fractions under multiplication, counting integers and negative fractions too. The identity is 1, but 0 times anything is 0, never 1. Without 0, the fractions do form a group. [5]
- **Not associative:** the non-zero fractions under division, as $(8 \div 4) \div 2 = 1$ but $8 \div (4 \div 2) = 4$.

### When the order does not matter

Associativity moves brackets. It does not let you swap elements. Two elements **commute** if $gh = hg$. If this holds for every pair in the group, the group is **abelian**. [1]

### Permutations

A **permutation** of a set is a function from the set to itself that is one-to-one (no two elements go to the same place) and onto (every place is reached). [3] So it rearranges the set. The permutations of a set form a group. Its operation is **composition**: carry out one permutation, then carry out another on the result. The identity leaves everything where it is, and any rearrangement can be reversed. [4]

As with functions, the right one acts first: $gh$ means $h$, then $g$. The **symmetries** of a shape, the movements that put it back onto itself, are combined in the same way. [3]

### Undoing a product

To undo two steps, undo the last one first. So the inverse of $gh$ is $h^{-1}g^{-1}$, in every group. The inner pair cancels, then the outer pair: [2]

$$
(gh)(h^{-1}g^{-1}) = g(hh^{-1})g^{-1} = gg^{-1} = e
$$

### Worked example

Three cups stand in places 1, 2 and 3. Let $g$ swap the cups in places 1 and 2, and let $h$ swap those in places 2 and 3.

1. For $gh$, apply $h$ and then $g$. A cup in place 1 stays, then goes to 2. A cup in place 2 goes to 3, then stays. A cup in place 3 goes to 2, then to 1.
2. For $hg$, apply $g$ and then $h$. Now 1 goes to 3, 2 goes to 1, and 3 goes to 2.
3. The results differ, so this group is not abelian.
4. A swap is its own inverse, so $h^{-1}g^{-1} = hg$. Step 2 does reverse step 1: for example, $gh$ takes 1 to 2, and $hg$ takes 2 back to 1.

### The usual mistake

It is tempting to keep the order and write $g^{-1}h^{-1}$ for the inverse of $gh$. In the example, $g^{-1}h^{-1}$ is $gh$ itself. Doing $gh$ twice takes 1 to 2 and then to 3, not back to 1, so $gh$ does not undo itself. The order can be kept only when $g$ and $h$ commute.$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Abstract Algebra (Judson): Groups, Definitions and Examples$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html'),
    (2, $$Abstract Algebra (Judson): Basic Properties of Groups$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html#groups-subsection-basic-properties'),
    (3, $$Abstract Algebra (Judson): Symmetries$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-mod-n-sym.html#groups-subsection-symmetries'),
    (4, $$Abstract Algebra (Judson): Permutation Groups, Definitions and Notation$$, 'https://judsonbooks.org/aata-files/aata-html/permute-section-permutation-definitions.html'),
    (5, $$Abstract Algebra (Judson): The non-zero fractions as a group$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-subgroups.html#groups-example-multiplicative-subgroup')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('group-conditions', $card$A set is closed under an operation. Which three more conditions make it a group?$card$, $card$The operation is associative, there is an identity, and every element has an inverse.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html'),
    ('fractions-with-zero', $card$Why do the fractions, with 0 included, not form a group under multiplication?$card$, $card$0 has no inverse, because 0 times anything is 0 and never 1.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html#groups-example-z6-mult'),
    ('one-inverse', $card$How many inverses can one element of a group have?$card$, $card$Exactly one.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html#groups-subsection-basic-properties'),
    ('permutation-meaning', $card$What is a permutation of a set?$card$, $card$A function from the set to itself that is one-to-one and onto.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-mod-n-sym.html#groups-subsection-symmetries')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('spot-the-group', 'abelian-meaning', 'inverse-of-a-product', 'operation-on-permutations');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'subgroups-and-cosets', 1, $$Subgroups, cyclic groups and cosets$$, $note$A group often holds smaller groups inside it. Finding them shows how the group is built. The simplest ones come from repeating a single element.

### Subgroups

A **subgroup** of a group $G$ is a subset (some or all of its elements) that is itself a group under the same operation. To test a subset $H$, check three things: [1]

- the identity is in $H$;
- the product of any two elements of $H$ is in $H$;
- the inverse of every element of $H$ is in $H$.

Take the non-zero fractions under multiplication. The positive ones form a subgroup. The negative ones do not, because the product of two of them is positive. The whole numbers 1, 2, 3 and so on contain the identity and all their products, but not the inverse $\frac{1}{2}$ of 2. The set $\{\frac{1}{2}, 1, 2\}$ contains the inverses, but not $2 \cdot 2 = 4$.

### Repeating one element

For $n$ at least 1, the power $g^n$ is the product of $n$ copies of $g$. Also, $g^0$ is the identity $e$, and $g^{-n}$ is the product of $n$ copies of $g^{-1}$. [2] If the operation is addition, repeating means adding: $g + g$, $g + g + g$ and so on. [3]

The **order** of $g$ is the smallest positive $n$ with $g^n = e$. In words, it says how many times you must apply $g$ to be back at the start for the first time. If that never happens, the order is infinite. [3]

All powers of $g$, the negative ones included, form a subgroup. It is the subgroup **generated** by $g$. [3] If $g$ has order $n$, the powers repeat after $n$ steps and not sooner, so this subgroup has $n$ elements. [4]

A group is **cyclic** if one of its elements generates the whole group. That element is a **generator**. The other elements need not be generators, and they can have different orders. A cyclic group can be infinite: the powers of 2, such as $\frac{1}{2}$, 1, 2 and 4, form one under multiplication. [3]

### Cosets

Take a subgroup $H$ and multiply all its elements on the left by the same $g$. The resulting set $gH$ is a **left coset** of $H$. The right coset $Hg$ has $g$ on the right. If nothing else is said, "coset" here means a left coset. [5]

- Every $g$ lies in its own coset $gH$, because $g = ge$ and $e$ is in $H$. [6]
- Two cosets of $H$ are either the same set or have no element in common. [5]

So exactly one coset contains $e$, and that is $H$ itself. Any subgroup must contain $e$. This means that $H$ is the only one of its cosets that is a subgroup. All the others are shifted copies of $H$ without the identity. The coset $gH$ equals $H$ exactly when $g$ is in $H$. [5]

### Worked example

Multiply the numbers 1 to 10 **modulo 11**: after each product, keep only the remainder on division by 11. This gives a group. [7]

1. The powers of 2 are 2, 4, 8, 5, 10, 9, 7, 3, 6, 1. All ten elements appear, so 2 has order 10 and the group is cyclic.
2. The powers of 3 are 3, 9, 5, 4, 1. So 3 has order 5, and it generates the subgroup $\{1, 3, 4, 5, 9\}$.
3. As $10 \cdot 10 = 100 = 9 \cdot 11 + 1$, the element 10 has order 2 and $H = \{1, 10\}$ is a subgroup.
4. The cosets of $H$ are $\{1, 10\}$, $\{2, 9\}$, $\{3, 8\}$, $\{4, 7\}$ and $\{5, 6\}$. The coset $9H$ is $\{9, 2\}$, the same set as $2H$.

### The usual mistake

In the example, $3^{10}$ is also 1. That does not give 3 the order 10. The order is the **smallest** positive power that gives the identity, and $3^5$ gets there sooner.$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Abstract Algebra (Judson): Some Subgroup Theorems$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-subgroups.html#groups-subsection-subgroup-theorems'),
    (2, $$Abstract Algebra (Judson): Basic Properties of Groups$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html#groups-subsection-basic-properties'),
    (3, $$Abstract Algebra (Judson): Cyclic Subgroups$$, 'https://judsonbooks.org/aata-files/aata-html/cyclic-section-cyclic-subgroups.html'),
    (4, $$Orders of Elements in a Group (Conrad): Basic Properties$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/order.pdf#page=3'),
    (5, $$Abstract Algebra (Judson): Cosets$$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-cosets.html'),
    (6, $$Cosets and Lagrange's Theorem (Conrad): Introduction$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/coset.pdf#page=1'),
    (7, $$Abstract Algebra (Judson): The group of units modulo n$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-defnitions.html#groups-example-z6-mult')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('subgroup-test', $card$Which three things do you check to show that a subset of a group is a subgroup?$card$, $card$It contains the identity, the product of any two of its elements, and the inverse of each of its elements.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-subgroups.html#groups-subsection-subgroup-theorems'),
    ('infinite-order', $card$When does an element of a group have infinite order?$card$, $card$When no positive power of it is the identity.$card$, 'https://judsonbooks.org/aata-files/aata-html/cyclic-section-cyclic-subgroups.html'),
    ('generated-subgroup-size', $card$An element of a group has order $n$. How many elements does the subgroup that it generates have?$card$, $card$$n$, because its powers repeat after $n$ steps and not sooner.$card$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/order.pdf#page=3'),
    ('cosets-that-meet', $card$Two left cosets of the same subgroup have an element in common. What follows?$card$, $card$They are the same set.$card$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-cosets.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('order-of-a-quarter-turn', 'subgroup-of-the-integers', 'cyclic-group-meaning', 'coset-is-rarely-a-subgroup');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'lagrange-and-actions', 2, $$Lagrange's theorem and group actions$$, $note$Counting alone limits which subgroups a finite group can have, and how it can move other things about. In this section, $G$ is a finite group and $|G|$ is its size, the number of its elements.

### Lagrange's theorem

Let $H$ be a subgroup of $G$. Its cosets $gH$ have two properties:

- Each element of $G$ lies in exactly one of them. [1]
- Each has as many elements as $H$. Multiplying by $g$ never sends two elements to the same place, because for $h$ and $k$ in $H$, $gh = gk$ gives $h = k$ once you undo $g$. [2]

So the cosets cut $G$ into pieces of equal size: [2]

$$
|G| = \text{number of cosets} \cdot |H|
$$

This gives **Lagrange's theorem**: in a finite group, the size of any subgroup divides the size of the group. The powers of an element form a subgroup whose size is the order of the element, so that order divides $|G|$ too. [2]

### Groups of prime size

A prime number has only two divisors, 1 and itself. Let $|G|$ be a prime $p$, and take any $g$ other than the identity $e$. The subgroup generated by $g$ contains $e$ and $g$, so its size is more than 1. It must be $p$. So $g$ generates everything: $G$ is cyclic, and any element except $e$ is a generator. [2]

### What the theorem does not say

Lagrange's theorem rules sizes out. It does not promise a subgroup for every divisor. Call a permutation **even** if it can be made from an even number of swaps of two objects. The even permutations of five objects form a group of size 60, [3] [4] but it has no subgroup of size 30. [5]

For primes there is a promise. **Cauchy's theorem** says that if a prime $p$ divides $|G|$, then $G$ has an element of order $p$, and so a subgroup of size $p$. [5]

### Group actions

A group **acts** on a set $X$ if each $g$ in $G$ sends each point $x$ of $X$ to a point $gx$ of $X$. The identity must leave every point alone, and $(gh)x$ must equal $g(hx)$. [6] Two sets describe what happens to one point $x$: [7]

- The **orbit** of $x$ is the set of points to which $x$ can be moved. It includes $x$, because of the identity.
- The **stabiliser** of $x$ is the set of group elements that leave $x$ where it is. It is a subgroup of $G$.

Two elements of $G$ send $x$ to the same point exactly when they lie in the same coset of the stabiliser. So the orbit has as many points as the stabiliser has cosets: [8]

$$
|\text{orbit}| \cdot |\text{stabiliser}| = |G|
$$

This limits an orbit in two ways. Its size must divide $|G|$, [8] and it cannot be larger than $X$. An orbit of size 1 means that nothing in $G$ moves the point.

### Worked example

A rectangle that is not a square has four symmetries: doing nothing $e$, a half turn $r$, a left-right reflection $s$ and a top-bottom reflection $t$. [9] They act on its four sides.

1. The top side stays the top side under $e$ and $s$. (Its ends trade places under $s$, but it is the same side.)
2. The other two, $r$ and $t$, move it to the bottom.
3. So its stabiliser is $\{e, s\}$, its orbit is $\{\text{top}, \text{bottom}\}$, and $2 \cdot 2 = 4$.
4. No subgroup has size 3, as 3 does not divide 4.
5. Each of $r$, $s$ and $t$ has order 2, so none generates the group. It is not cyclic, which is possible because 4 is not prime.

### The usual mistake

An orbit consists of points, but a stabiliser consists of group elements. Also, an element of one point's stabiliser may still move other points. In the example, $s$ is in the stabiliser of the top side, yet it swaps the left and right sides.$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Abstract Algebra (Judson): Cosets$$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-cosets.html'),
    (2, $$Abstract Algebra (Judson): Lagrange's Theorem$$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-lagranges-theorem.html'),
    (3, $$Abstract Algebra (Judson): Even and odd permutations$$, 'https://judsonbooks.org/aata-files/aata-html/permute-section-permutation-definitions.html#permute-theorem-even-and-odd'),
    (4, $$Abstract Algebra (Judson): The even permutations of five objects$$, 'https://judsonbooks.org/aata-files/aata-html/sylow-section-sylow-theorems.html#sylow-example-a5-subgroups'),
    (5, $$Proof of Cauchy's Theorem (Conrad)$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/cauchypf.pdf#page=1'),
    (6, $$Abstract Algebra (Judson): Groups Acting on Sets$$, 'https://judsonbooks.org/aata-files/aata-html/actions-section-groups-acting-on-sets.html'),
    (7, $$Group Actions (Conrad): Orbits and Stabilizers$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=10'),
    (8, $$Group Actions (Conrad): The orbit-stabilizer formula$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=12'),
    (9, $$Abstract Algebra (Judson): Symmetries$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-mod-n-sym.html#groups-subsection-symmetries')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('lagrange-theorem', $card$What does Lagrange's theorem say about a subgroup of a finite group?$card$, $card$The number of elements in the subgroup divides the number of elements in the group.$card$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-lagranges-theorem.html#cosets-theorem-lagrange'),
    ('element-order-divides', $card$What can the order of an element of a finite group with $n$ elements be?$card$, $card$Only a divisor of $n$.$card$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-lagranges-theorem.html'),
    ('orbit-meaning', $card$A group acts on a set. What is the orbit of a point?$card$, $card$The set of points to which the group can move it.$card$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=10'),
    ('orbit-times-stabiliser', $card$A finite group acts on a set. What do you get if you multiply the size of a point's orbit by the size of its stabiliser?$card$, $card$The number of elements in the group.$card$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/gpaction.pdf#page=12')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('lagrange-reason', 'lagrange-converse', 'prime-size-means-cyclic', 'stabiliser-of-a-corner', 'five-acting-on-three');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'homomorphisms-and-quotients', 3, $$Homomorphisms and quotient groups$$, $note$Groups are compared through functions that respect their operations. Such a function may send several elements to one. A single subgroup decides which.

### Homomorphisms

A function $f$ from a group $G$ to a group $H$, written $f: G \to H$, is a **homomorphism** if, for all $g$ and $k$ in $G$, [1]

$$
f(gk) = f(g)\,f(k)
$$

On the left, the operation of $G$ is used, and on the right that of $H$. So it makes no difference whether you combine first and then apply $f$, or apply $f$ first and then combine. The operations may look different. For example, $f(n) = 2^n$ goes from the integers under addition to the non-zero fractions under multiplication: $2^{m+n} = 2^m \cdot 2^n$. [2]

It follows that a homomorphism sends the identity to the identity, and the inverse of $g$ to the inverse of $f(g)$. [3] But the rule is all that is asked of it. In particular, it need not be:

- **injective**, or one-to-one: different inputs always give different outputs;
- **surjective**, or onto: every element of $H$ is an output.

A homomorphism that is both is an **isomorphism**. [4] Then the two groups differ only in the names of their elements.

### The kernel

The **kernel** of $f$ is the set $K$ of all elements that $f$ sends to the identity of $H$. It is a subgroup of $G$. [5] It decides exactly which inputs are merged: $f(x) = f(y)$ exactly when $y = xk$ for some $k$ in $K$. [5] In other words, the elements with the same output as $x$ form the coset $xK$. Two facts follow:

- All cosets of $K$ have as many elements as $K$. [9] So if $K$ is finite, each element of $H$ that is an output at all comes from exactly $|K|$ inputs.
- $f$ is injective exactly when $K$ contains only the identity. [6] This says nothing about whether $f$ is surjective.

### Quotient groups

Now start from a subgroup $N$ of $G$ and try to make its cosets into a group. The natural rule is $(gN)(kN) = (gk)N$: pick one element from each coset, multiply, and take the coset of the result. But a coset usually has many elements to pick from, and another pick can lead to another coset. Then the rule gives no definite answer. [7]

The rule works exactly when $N$ is **normal**, which means $gN = Ng$ for every $g$ in $G$. [7] To see why normality is enough, pick $gn$ instead of $g$, with $n$ in $N$. As $Nk = kN$, the product $nk$ equals $kn'$ for some $n'$ in $N$. So $(gn)k = (gk)n'$, which is still in the coset $(gk)N$. Picking $kn$ instead of $k$ does no harm either, as $g(kn) = (gk)n$.

The cosets of a normal subgroup form the **quotient group** $G/N$, with $N$ itself as the identity. [7] In an abelian group every subgroup is normal. [8] The kernel of a homomorphism is always normal. [3]

### Worked example

Add the numbers 0 to 9 modulo 10, keeping the remainder on division by 10. Let $f(x)$ be the remainder of $x$ on division by 5, and add the outputs modulo 5.

1. $f$ respects the operation: taking away 10 does not change a remainder on division by 5. For example, $7 + 8$ gives 5 modulo 10, and $f(5) = 0$. Also $f(7) + f(8) = 2 + 3$, which is 0 modulo 5.
2. The kernel is $\{0, 5\}$.
3. The output 3 comes from its coset $\{3, 8\}$. Each of the five outputs comes from two inputs.

Now a subgroup that is not normal. Among the permutations of three places, let $g$ swap places 1 and 2, let $h$ swap places 2 and 3, and let $N = \{e, g\}$. The coset $hN$ is $\{h, hg\}$. Multiply this coset by itself:

1. Pick $h$ twice: $hh = e$, which is in $N$.
2. Pick $hg$ and $h$: the product $hgh$ swaps places 1 and 3, so it is not in $N$.

So the rule gives two different answers.

### The usual mistake

"Normal" does not say that $g$ commutes with each element of $N$. It only says that $gN$ and $Ng$ are the same **set**: $gn$ equals $n'g$, where $n'$ may differ from $n$. [7]$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Homomorphisms (Conrad): Introduction$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=1'),
    (2, $$Abstract Algebra (Judson): Cyclic groups as images of the integers$$, 'https://judsonbooks.org/aata-files/aata-html/homomorph-section-group-homomorphisms.html#homomorph-example-zn'),
    (3, $$Abstract Algebra (Judson): Group Homomorphisms$$, 'https://judsonbooks.org/aata-files/aata-html/homomorph-section-group-homomorphisms.html'),
    (4, $$Abstract Algebra (Judson): Isomorphisms, Definition and Examples$$, 'https://judsonbooks.org/aata-files/aata-html/isomorph-section-definitions.html'),
    (5, $$Homomorphisms (Conrad): The kernel and what it merges$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=9'),
    (6, $$Homomorphisms (Conrad): When a homomorphism is injective$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/homomorphisms.pdf#page=8'),
    (7, $$Quotient Groups (Conrad)$$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/quotientgroups.pdf'),
    (8, $$Abstract Algebra (Judson): Normal Subgroups$$, 'https://judsonbooks.org/aata-files/aata-html/normal-section-factor-groups.html#normal-subsection-normal-subgroups'),
    (9, $$Abstract Algebra (Judson): Lagrange's Theorem$$, 'https://judsonbooks.org/aata-files/aata-html/cosets-section-lagranges-theorem.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('homomorphism-identity', $card$Where does a group homomorphism send the identity?$card$, $card$To the identity of the other group.$card$, 'https://judsonbooks.org/aata-files/aata-html/homomorph-section-group-homomorphisms.html'),
    ('isomorphism-meaning', $card$What makes a group homomorphism an isomorphism?$card$, $card$It is both injective (one-to-one) and surjective (onto).$card$, 'https://judsonbooks.org/aata-files/aata-html/isomorph-section-definitions.html'),
    ('abelian-subgroups-normal', $card$Why is every subgroup $N$ of an abelian group normal?$card$, $card$Because $gn = ng$ for all elements, the cosets $gN$ and $Ng$ are the same set.$card$, 'https://judsonbooks.org/aata-files/aata-html/normal-section-factor-groups.html#normal-subsection-normal-subgroups'),
    ('normal-is-about-sets', $card$$N$ is a normal subgroup of $G$. Must every element of $G$ commute with every element of $N$?$card$, $card$No. Only the sets $gN$ and $Ng$ are equal, so $gn = n^{\prime}g$ for some $n^{\prime}$ in $N$.$card$, 'https://judsonbooks.org/aata-files/aata-html/normal-section-factor-groups.html#normal-subsection-normal-subgroups'),
    ('quotient-identity', $card$What is the identity of the quotient group $G/N$?$card$, $card$The coset $N$ itself.$card$, 'https://kconrad.math.uconn.edu/blurbs/grouptheory/quotientgroups.pdf#page=5')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('homomorphism-rule', 'trivial-kernel', 'each-value-hit-equally', 'why-normal-subgroups');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'rings-and-ideals', 4, $$Rings, units and ideals$$, $note$Ordinary numbers can be added and multiplied. A **ring** keeps the shared rules of these two operations and drops the rest. Then some habits of school algebra stop working, such as dividing by any non-zero number.

### Rings

A ring is a set with an addition and a multiplication such that [1]

- under addition it is an abelian group, with identity 0;
- multiplication is associative;
- multiplication distributes over addition: $a(b + c) = ab + ac$ and $(a + b)c = ac + bc$.

A ring is **commutative** if $ab = ba$ for all elements. [1] From here on, every ring is commutative and has an element 1, different from 0, with $1a = a$ for all $a$. The integers, the fractions and the real numbers are such rings, and so are the remainders modulo $n$ for any $n$ above 1. [1]

In a ring, every element has an **additive** inverse, so you can always subtract. A **multiplicative** inverse is not promised.

### Units and fields

A **unit** is an element $a$ with a multiplicative inverse: some $b$ in the ring gives $ab = 1$. A **field** is a commutative ring with $1 \neq 0$ in which every element except 0 is a unit. [2] So in a field you can divide by anything but 0 and stay inside. The fractions form a field. [1] A single non-zero element without an inverse in the ring is enough to stop a ring from being a field.

Modulo $n$, the number $a$ is a unit exactly when $a$ and $n$ have no common factor above 1. [3] If they share a factor $d$ above 1, then $d$ also divides every multiple of $a$ and its remainder, so that remainder is never 1.

### Zero divisors

With ordinary numbers, a product is 0 only if one of its factors is 0. A ring may break this rule. A non-zero $a$ is a **zero divisor** if $ab = 0$ for some non-zero $b$. A commutative ring with $1 \neq 0$ and without zero divisors is an **integral domain**. [2] The integers are one. [1]

This matters when you solve equations. In a ring with zero divisors, a product can be 0 although none of its factors is. So setting each factor to 0 may miss solutions.

A unit is never a zero divisor: if $ab = 0$, multiply by the inverse of $a$ to get $b = 0$. So every field is an integral domain.

### Ideals

Suppose that you want to count some elements of a ring $R$ as 0. If $a$ counts as 0, then so must $ra$ for **every** $r$ in $R$, because $r \cdot 0 = 0$. An **ideal** is a subset $I$ of $R$ that makes this possible: [4]

- $I$ is a subgroup of $R$ under addition;
- if $a$ is in $I$ and $r$ is anywhere in $R$, then $ra$ is in $I$.

The multiples of a fixed element always form an ideal. [4] As the operation is addition, the coset of $r$ is written $r + I$: the set of all $r + a$ with $a$ in $I$. The cosets of an ideal form a ring, the **quotient ring** $R/I$, with $(r + I)(s + I) = rs + I$. [5]

### Worked example

Take the remainders 0 to 8 modulo 9.

1. The units are 1, 2, 4, 5, 7 and 8. For example, $2 \cdot 5 = 10$ and $4 \cdot 7 = 28$ both leave the remainder 1.
2. The numbers 3 and 6 share the factor 3 with 9. They are zero divisors: $3 \cdot 6 = 18$ leaves 0. So this ring is neither a field nor an integral domain.
3. The equation $(x - 1)(x - 4) = 0$ has the solutions 1 and 4, and also 7, because $6 \cdot 3 = 18$ leaves 0.
4. This ring is the quotient of the integers by the ideal of all multiples of 9.

### The usual mistake

It is not enough that $I$ is closed under its own products. The integers lie inside the ring of fractions. They form a subgroup under addition, and a product of two integers is an integer. But $\frac{1}{2} \cdot 1$ is not an integer, so they are not an ideal of the fractions. The factor $r$ can be any element of the whole ring.$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Abstract Algebra (Judson): Rings$$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-definitions.html'),
    (2, $$Abstract Algebra (Judson): Integral Domains and Fields$$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-domains-and-fields.html'),
    (3, $$Abstract Algebra (Judson): The Integers mod n$$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-mod-n-sym.html#groups-subsection-integers-mod-n'),
    (4, $$Notes on Ideals (Conrad): Introduction$$, 'https://kconrad.math.uconn.edu/blurbs/ringtheory/ideals.pdf#page=1'),
    (5, $$Abstract Algebra (Judson): Factor rings$$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-homomorphisms.html#rings-theorem-factor-ring')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('ring-under-addition', $card$What kind of group is a ring under its addition?$card$, $card$An abelian group, with 0 as its identity.$card$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-definitions.html'),
    ('unit-modulo-n', $card$When does a whole number $a$ have a multiplicative inverse modulo $n$?$card$, $card$Exactly when $a$ and $n$ have no common factor above 1.$card$, 'https://judsonbooks.org/aata-files/aata-html/groups-section-mod-n-sym.html#groups-subsection-integers-mod-n'),
    ('integral-domain-meaning', $card$What is an integral domain?$card$, $card$A commutative ring with $1 \neq 0$ in which a product is 0 only if one of its factors is 0.$card$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-domains-and-fields.html'),
    ('quotient-ring-elements', $card$$I$ is an ideal of a ring $R$. What are the elements of the quotient ring $R/I$?$card$, $card$The cosets $r + I$, with $r$ in $R$.$card$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-homomorphisms.html#rings-theorem-factor-ring')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('integers-not-a-field', 'unit-modulo-ten', 'extra-root-modulo-six', 'ideal-absorbs-products');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'fields', 5, $$Fields and their sizes$$, $note$A field is a commutative ring with $1 \neq 0$ in which every element except 0 has a multiplicative inverse. [2] This leaves almost no ideals, and only certain sizes for a finite field.

### Only two ideals

An ideal is a subgroup under addition that also contains $ra$ for each of its elements $a$ and **every** $r$ in the ring. Every ring has the ideals $\{0\}$ and the whole ring. A field has no others. Suppose that an ideal contains some $a \neq 0$. Then it also contains $a^{-1}a = 1$, and so $r \cdot 1 = r$ for every $r$. It is the whole field. [1]

The reverse holds too. If a commutative ring with $1 \neq 0$ has only these two ideals, it is a field. The multiples of any $a \neq 0$ form an ideal that is not $\{0\}$, so it is the whole ring. Then it contains 1, which means that some multiple of $a$ is 1. [1]

### Finite integral domains

An integral domain is a commutative ring with $1 \neq 0$ in which a product of non-zero elements is never 0. The integers show that it need not be a field. [6] But every **finite** integral domain is a field: [2]

1. Fix $a \neq 0$ and multiply every element by $a$.
2. No two results are equal. If $ax = ay$, then $a(x - y) = 0$, so $x = y$.
3. So there are as many results as elements. The set is finite, so every element is a result.
4. In particular, $ax = 1$ for some $x$. So $a$ has an inverse.

Step 3 fails for an infinite set. Multiplying the integers by 5 never gives two equal results, yet it reaches only the multiples of 5.

For $n$ above 1, the remainders modulo $n$ form a field exactly when $n$ is prime. [3]

### Characteristic

Add 1 to itself again and again in a field. The **characteristic** is the smallest positive number of 1s whose sum is 0. If that never happens, as in the fractions, the characteristic is 0. [2] Otherwise it is a prime. It is not 1, because $1 \neq 0$. If it were $rs$ with smaller $r$ and $s$, then the sum of $r$ ones times the sum of $s$ ones would be 0, although neither sum is 0. A field does not allow that. [2]

In characteristic $p$, the sum of $p$ copies of **any** element $a$ is 0, because $(1 + \dots + 1)a = 0a = 0$. So when you expand brackets, each term whose coefficient, the number in front, is a multiple of $p$ disappears. In characteristic 3,

$$
(a + b)^3 = a^3 + 3a^2b + 3ab^2 + b^3 = a^3 + b^3
$$

The same happens for every prime $p$ with $(a + b)^p$: only $a^p + b^p$ is left. [4]

### How many elements a finite field has

In a finite field $F$, the sums of ones cannot all be different. Two equal sums differ by a sum that is 0, so the characteristic is not 0 but a prime $p$. The sums of ones form a field $K$ inside $F$, with $p$ elements. ($K$ is the whole of $F$ if $F$ has no others.) Now treat $F$ as a **vector space** over $K$: its elements can be added, and scaled by elements of $K$. It has a **basis** $v_1, \dots, v_n$, so each element of $F$ can be written in exactly one way as [5]

$$
c_1v_1 + c_2v_2 + \dots + c_nv_n, \quad \text{each } c_i \text{ in } K
$$

There are $p$ choices for each of the $n$ coefficients, so $F$ has $p^n$ elements. The size of a finite field is always a power of a prime. [5] For every such power there is a field. [3] So there is a field with 125 elements, but none with 100.

### Worked example

A field with 4 elements has characteristic 2 and a basis of 2 elements. Take 1 and $w$ as the basis, with coefficients 0 and 1. The elements are 0, 1, $w$ and $w + 1$. The rule $w^2 = w + 1$ then settles every product.

1. $w(w + 1) = w^2 + w = (w + 1) + w = 1$, because $w + w = 0$.
2. So $w$ and $w + 1$ are inverses of each other, and 1 is its own inverse. Every non-zero element has one.

### The usual mistake

The field with 4 elements is not the set of remainders modulo 4. There $2 \cdot 2 = 0$, so 2 has no inverse. Remainders give a field only for a prime, and fields of the other sizes need another construction. [3]$note$
  FROM topics WHERE slug = 'groups-rings-fields'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Notes on Ideals (Conrad): Ideals of a field$$, 'https://kconrad.math.uconn.edu/blurbs/ringtheory/ideals.pdf#page=2'),
    (2, $$Abstract Algebra (Judson): Integral Domains and Fields$$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-domains-and-fields.html'),
    (3, $$Finite Fields (Conrad): Construction$$, 'https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf#page=1'),
    (4, $$Abstract Algebra (Judson): Structure of a Finite Field$$, 'https://judsonbooks.org/aata-files/aata-html/finite-section-field.html#finite-lemma-freshmans-dream'),
    (5, $$Finite Fields (Conrad): Why the size is a prime power$$, 'https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf#page=2'),
    (6, $$Abstract Algebra (Judson): Rings$$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-definitions.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('characteristic-meaning', $card$What is the characteristic of a field?$card$, $card$The smallest positive number of 1s whose sum is 0, or 0 if no such sum is 0.$card$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-domains-and-fields.html'),
    ('characteristic-is-prime', $card$Why can the characteristic of a field not be a product $rs$ of two smaller numbers?$card$, $card$The sum of $r$ ones times the sum of $s$ ones would be 0, although neither sum is 0. A field has no such products.$card$, 'https://judsonbooks.org/aata-files/aata-html/rings-section-domains-and-fields.html#rings-theorem-integral-domain-characteristic'),
    ('remainders-form-a-field', $card$For which $n$ above 1 do the remainders modulo $n$ form a field?$card$, $card$Exactly when $n$ is prime.$card$, 'https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf#page=1'),
    ('finite-field-sizes', $card$Which numbers of elements can a finite field have?$card$, $card$Exactly the powers $p^n$ of a prime $p$, with $n$ at least 1.$card$, 'https://kconrad.math.uconn.edu/blurbs/galoistheory/finitefields.pdf#page=1')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('squaring-when-two-is-zero', 'field-has-two-ideals', 'finite-domain-is-field', 'no-field-of-six');
