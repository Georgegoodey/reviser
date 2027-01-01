INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'category-theory';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'objects-arrows-composition', 0, $$Objects, arrows and composition$$, $note$Sets with functions, numbers with an order, and a single set with an operation look very different. Yet all three contain steps that can be done one after the other. Category theory studies this pattern alone, without looking inside the things that the steps connect.

### What a category is

A **category** consists of: [1]

- **objects**, written $A$, $B$, $C$ and so on
- **arrows** between objects. The notation $f: A \to B$ says that the arrow $f$ starts at $A$ and ends at $B$. There may be many arrows from $A$ to $B$, or none.
- **composition**. If $f: A \to B$ and $g: B \to C$, there is a composite arrow $g \circ f: A \to C$, read "$g$ after $f$".
- an **identity** arrow $1_A: A \to A$ for each object $A$.

Two arrows can be composed only if the second starts at the object where the first ends. The composite then runs from the start of the first to the end of the second.

There are two laws: [1]

1. **Identities change nothing.** For $f: A \to B$, both $f \circ 1_A$ and $1_B \circ f$ are $f$ itself. Composing with an identity is like adding 0 to a number.
2. **Brackets do not matter.** $(h \circ g) \circ f = h \circ (g \circ f)$ whenever these composites exist. This is called **associativity**.

In the **category of sets**, the objects are sets and the arrows are functions. Composition means doing one function after the other. The identity of a set sends each element to itself. [2]

### Arrows need not be functions

Nothing in the definition says that an object has elements, or that an arrow is a function. [3] Two simple kinds of category show this.

**One object.** A **monoid** is a set with an associative operation and an identity element, which changes nothing. The numbers 0, 1, 2 and so on with addition are a monoid, with identity 0. Every monoid is a category with a single object. The elements of the monoid are the arrows, all from that object to itself. The operation is composition, and the identity element is the identity arrow. The object has no content: it is only the place where all the arrows start and end, so any two of them can be composed. Arrows need not be reversible here. If every arrow is undone by some arrow, the monoid is a **group**. [4]

**At most one arrow between two objects.** Take a set with a relation $\le$, which holds for some pairs of elements and not for others. Draw one arrow from $a$ to $b$ exactly when $a \le b$. When is the result a category?

- Identity arrows need $a \le a$ for every $a$. The relation must be **reflexive**.
- Composite arrows need this: whenever one arrow leads from $a$ to $b$ and another from $b$ to $c$, there is one from $a$ to $c$. The relation must be **transitive**.

Such a relation is a **preorder**. The two laws then hold by themselves, since two arrows with the same start and the same end are equal. [4] [5]

### Worked example

Take the objects $P = \{1\}$, $Q = \{1, 2\}$ and $R = \{1, 2, 3\}$, with one arrow whenever the first set is contained in the second.

1. Every set contains itself, which gives three identities.
2. There are arrows $P \to Q$ and $Q \to R$. Their composite must be an arrow $P \to R$, and $P$ is indeed contained in $R$. That makes six arrows.
3. $Q$ is not contained in $P$, so there is no arrow $Q \to P$.

Now keep the three sets, but let every function between them be an arrow. Then there is one arrow $Q \to P$, which sends both 1 and 2 to 1. There are two arrows $P \to Q$. So the objects alone do not tell you which category you are in. [2] [5]

### The usual mistake

The composite $g \circ f$ is easily read from left to right, but the arrow on the **right** comes first. That $g \circ f$ exists does not mean that $f \circ g$ does: for that, $f$ would have to start where $g$ ends. [1]$note$
  FROM topics WHERE slug = 'category-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Category Theory: the definition of a category (page 10)$$, 'https://arxiv.org/pdf/1612.09375#page=18'),
    (2, $$Basic Category Theory: the category of sets (page 11)$$, 'https://arxiv.org/pdf/1612.09375#page=19'),
    (3, $$Basic Category Theory: objects and maps need not be sets and functions (page 13)$$, 'https://arxiv.org/pdf/1612.09375#page=21'),
    (4, $$Basic Category Theory: groups, monoids and preorders as categories (page 15)$$, 'https://arxiv.org/pdf/1612.09375#page=23'),
    (5, $$Category Theory in Context: preorders as categories (page 5)$$, 'https://emilyriehl.github.io/files/context.pdf#page=25')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('category-parts', $card$Apart from objects and arrows, what does every category have?$card$, $card$A composition of arrows, and an identity arrow for each object.$card$, 'https://arxiv.org/pdf/1612.09375#page=18'),
    ('associativity-of-arrows', $card$What does associativity say about composing three arrows $f$, $g$ and $h$?$card$, $card$$(h \circ g) \circ f = h \circ (g \circ f)$ whenever these composites exist, so brackets can be left out.$card$, 'https://arxiv.org/pdf/1612.09375#page=18'),
    ('composition-order', $card$In the composite $g \circ f$, which arrow comes first?$card$, $card$$f$, the one on the right.$card$, 'https://arxiv.org/pdf/1612.09375#page=18'),
    ('arrows-not-functions', $card$Must the arrows of a category be functions?$card$, $card$No. For example, an arrow can simply record that one element is at most another.$card$, 'https://arxiv.org/pdf/1612.09375#page=21'),
    ('preorder-definition', $card$What is a preorder?$card$, $card$A relation that is reflexive and transitive.$card$, 'https://arxiv.org/pdf/1612.09375#page=23')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('when-arrows-compose', 'identity-arrow-role', 'monoid-as-category', 'preorder-as-category');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'isomorphisms-duality', 1, $$Isomorphisms and duality$$, $note$When do two objects count as the same? For sets, you could match up their elements. Objects of a category need not have elements, so the answer may use only arrows, composition and identities.

### Isomorphisms

An arrow $f: A \to B$ is an **isomorphism** if some arrow $g: B \to A$ undoes it from both sides: [1]

$$
g \circ f = 1_A \quad \text{and} \quad f \circ g = 1_B
$$

Some arrow back is not enough: both round trips must be identities. The arrow $g$ is the **inverse** of $f$, and $f$ has at most one. [1] [4] If there is an isomorphism from $A$ to $B$, the two objects are **isomorphic**. In the category of sets, the isomorphisms are exactly the **bijections**, the functions that hit every element of the target exactly once. [1]

### When a bijection is not enough

A **partially ordered set** is a set with a preorder in which $a \le b$ and $b \le a$ hold together only if $a = b$. A function $f$ between two such sets is **order-preserving** if $a \le b$ always gives $f(a) \le f(b)$. [7] Partially ordered sets and order-preserving functions form a category. [2]

In this category an inverse must be an arrow too, so it must preserve the order. A bijection always has an inverse function, but that function may break the order. Then the bijection is an arrow, but not an isomorphism. [3]

**Example.** Order the four subsets of $\{1, 2\}$ by containment. Send the empty set to 0, $\{1\}$ to 1, $\{2\}$ to 2 and $\{1, 2\}$ to 3.

1. If one subset is contained in another, its number is at most as large. So this bijection preserves the order.
2. Go back. The numbers satisfy $1 \le 2$, but $\{1\}$ is not contained in $\{2\}$. The inverse function does not preserve the order.

### Seeing an object from outside

An arrow $h: Y \to X$ is like a view of $X$ from $Y$. An arrow $u: Z \to Y$ turns it into a view from $Z$, namely $h \circ u$.

Now suppose that the views of $X$ and $X'$ match. For every object $Y$, the arrows $Y \to X$ correspond one to one to the arrows $Y \to X'$. The match also respects composition: if $h$ matches $h'$, then $h \circ u$ matches $h' \circ u$ for every $u$. Then $X$ and $X'$ are isomorphic. This follows from the **Yoneda lemma**. It holds in every category in which the arrows between any two objects form a set. [5]

So the arrows into an object, together with the way they compose, determine the object up to isomorphism. "Up to isomorphism" means that another object can fit, but only if it is isomorphic to the first. No look inside is needed.

### Duality

The **opposite category** of a category keeps the objects and turns every arrow round: an arrow from $A$ to $B$ now counts as an arrow from $B$ to $A$. Nothing is undone, so the arrows need no inverses. Composites are the same as before, read in the other order. [4] The opposite of a preorder swaps $\le$ for $\ge$. [6] Turning all arrows round twice brings back the original category. [7]

The opposite of a category is again a category. So a theorem about **all** categories also holds in every opposite. Read back in the original category, it says the same with all arrows turned round. This second theorem needs no new proof. The principle is called **duality**. [4] [6]

### The usual mistake

Arrows in both directions do not make two objects isomorphic. There are functions from $\{1, 2\}$ to $\{1\}$ and back. But on the way through $\{1\}$, the elements 1 and 2 are sent to the same place, and no function can separate them again. That round trip is never an identity. [1]$note$
  FROM topics WHERE slug = 'category-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Category Theory: isomorphisms (page 12)$$, 'https://arxiv.org/pdf/1612.09375#page=20'),
    (2, $$Category Theory in Context: partially ordered sets and their category (pages 4 and 5)$$, 'https://emilyriehl.github.io/files/context.pdf#page=24'),
    (3, $$Category Theory for Computing Science: a bijection that is not an isomorphism (page 43)$$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=61'),
    (4, $$Basic Category Theory: opposite categories and duality (page 16)$$, 'https://arxiv.org/pdf/1612.09375#page=24'),
    (5, $$Basic Category Theory: isomorphism of representables (page 104)$$, 'https://arxiv.org/pdf/1612.09375#page=112'),
    (6, $$Category Theory in Context: duality (page 10)$$, 'https://emilyriehl.github.io/files/context.pdf#page=30'),
    (7, $$Basic Category Theory: order-preserving maps, and the opposite of an opposite (page 22)$$, 'https://arxiv.org/pdf/1612.09375#page=30')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('isomorphisms-of-sets', $card$Which arrows are the isomorphisms in the category of sets and functions?$card$, $card$The bijections, which hit every element of the target exactly once.$card$, 'https://arxiv.org/pdf/1612.09375#page=20'),
    ('number-of-inverses', $card$How many inverses can an arrow of a category have?$card$, $card$At most one.$card$, 'https://arxiv.org/pdf/1612.09375#page=24'),
    ('order-preserving-definition', $card$When is a function $f$ between partially ordered sets order-preserving?$card$, $card$When $a \le b$ always gives $f(a) \le f(b)$.$card$, 'https://arxiv.org/pdf/1612.09375#page=30'),
    ('opposite-twice', $card$What do you get if you take the opposite of the opposite of a category?$card$, $card$The original category.$card$, 'https://arxiv.org/pdf/1612.09375#page=30')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('isomorphism-in-a-category', 'bijective-but-not-isomorphism', 'yoneda-idea', 'opposite-category', 'two-theorems-for-one');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'universal-properties', 2, $$Universal properties$$, $note$In general, you cannot describe an object of a category by what is inside it. You can describe it by its arrows to or from all other objects. A **universal property** does this: it says that for every object of some kind there is **exactly one** arrow that fits. [1]

### Terminal and initial objects

An object $T$ is **terminal** if every object has exactly one arrow to $T$. An object $I$ is **initial** if $I$ has exactly one arrow to every object. [2] Turning all arrows round swaps the two ideas. [3]

In the category of sets, a function has to choose a value for each element of the set where it starts.

- If the target has one element, there is no choice. So every one-element set is terminal. [2]
- If the starting set is empty, there is nothing to choose, and there is exactly one function to any set. So the empty set is initial. [2] No other set is: as soon as the starting set has an element, there are several functions to a set with two elements.

Two terminal objects $S$ and $T$ need not be equal, as $\{1\}$ and $\{2\}$ show. But they are always isomorphic: [3]

1. There is exactly one arrow $S \to T$ and exactly one arrow $T \to S$.
2. Going from $S$ to $T$ and back is an arrow $S \to S$. So is the identity of $S$. But $S$ is terminal, so there is only one arrow $S \to S$, and the round trip is the identity. The same holds for $T$.

So there is an isomorphism, and no second one, because there is only one arrow $S \to T$. In short, if a category has a terminal object, it is **unique up to unique isomorphism**. [2] [3]

### Products

A **product** of $A$ and $B$ is an object $P$ with two arrows $p_1: P \to A$ and $p_2: P \to B$, its **projections**. Whenever an object $X$ has arrows $f: X \to A$ and $g: X \to B$, there must be exactly one arrow $u: X \to P$ with $p_1 \circ u = f$ and $p_2 \circ u = g$. [4] So one arrow into $P$ carries the same information as an arrow into $A$ together with an arrow into $B$.

For sets, $P$ is the set of all pairs $(a, b)$, and $u(x) = (f(x), g(x))$. [5] The same works for **types**, which are kinds of value such as whole numbers or texts. With types as objects and functions as arrows, a value of the product holds one value of each type, and the projections read them off. [6]

In a partially ordered set seen as a category, an arrow means $\le$. So the product $P$ satisfies $P \le A$ and $P \le B$, and every $X$ with $X \le A$ and $X \le B$ also has $X \le P$. It is the greatest object below both, where "greatest" and "below" refer to the relation that gives the arrows. For subsets ordered by containment, this is the part that the two have in common. [7]

### Coproducts

Turn all the arrows round, and you get a **coproduct** of $A$ and $B$: an object $Q$ with arrows $A \to Q$ and $B \to Q$. For any two arrows $f: A \to X$ and $g: B \to X$, there must be exactly one arrow $Q \to X$ that gives $f$ after $A \to Q$ and $g$ after $B \to Q$. [8]

For sets, $Q$ is the **disjoint union**: each element is marked with the set it comes from. [9] Take $A = \{a, b\}$ and $B = \{b, c\}$. Let $f$ send all of $A$ to "left", and $g$ all of $B$ to "right".

1. The plain union $\{a, b, c\}$ holds $b$ once. A function gives $b$ one value, but $f$ asks for "left" and $g$ for "right". No function fits both.
2. The disjoint union has four elements: $a$ and $b$ from $A$, and $b$ and $c$ from $B$. Each copy of $b$ can have its own value, so exactly one function fits.

### The usual mistake

A product in a category need not be a multiplication. For real numbers with the usual $\le$, the product of 3 and 5 is 3, the smaller one. [7] With another relation as the arrows, such as "divides", the product can be another number: "below" and "greatest" are then meant in the sense of that relation, not of size. Always ask what the arrows are.$note$
  FROM topics WHERE slug = 'category-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Category Theory: universal properties (page 2)$$, 'https://arxiv.org/pdf/1612.09375#page=10'),
    (2, $$Basic Category Theory: initial and terminal objects (page 48)$$, 'https://arxiv.org/pdf/1612.09375#page=56'),
    (3, $$Basic Category Theory: uniqueness of initial and terminal objects (page 49)$$, 'https://arxiv.org/pdf/1612.09375#page=57'),
    (4, $$Basic Category Theory: the definition of a product (page 108)$$, 'https://arxiv.org/pdf/1612.09375#page=116'),
    (5, $$Basic Category Theory: products of sets (page 109)$$, 'https://arxiv.org/pdf/1612.09375#page=117'),
    (6, $$Category Theory for Computing Science: record types (page 174)$$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=192'),
    (7, $$Basic Category Theory: products in ordered sets (page 110)$$, 'https://arxiv.org/pdf/1612.09375#page=118'),
    (8, $$Basic Category Theory: sums, also called coproducts (page 127)$$, 'https://arxiv.org/pdf/1612.09375#page=135'),
    (9, $$Category Theory for Computing Science: sums of sets (page 180)$$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=198')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('universal-property-meaning', $card$What does a universal property say about an object?$card$, $card$For every object of some kind, there is exactly one arrow to it, or from it, that fits.$card$, 'https://arxiv.org/pdf/1612.09375#page=10'),
    ('terminal-dual', $card$An object is terminal in a category. What is it in the opposite category?$card$, $card$Initial.$card$, 'https://arxiv.org/pdf/1612.09375#page=57'),
    ('product-projections', $card$Besides an object, what belongs to a product of $A$ and $B$ in a category?$card$, $card$Two projections: an arrow from the product to $A$ and one to $B$.$card$, 'https://arxiv.org/pdf/1612.09375#page=116'),
    ('coproduct-from-product', $card$How do you turn the definition of a product into that of a coproduct?$card$, $card$Turn all the arrows round.$card$, 'https://arxiv.org/pdf/1612.09375#page=135')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('terminal-object-meaning', 'initial-set', 'terminal-objects-isomorphic', 'product-of-types', 'product-under-divisibility', 'coproduct-not-plain-union');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'functors-naturality', 3, $$Functors and natural transformations$$, $note$Arrows connect the objects of one category. The same idea works one level up. A functor leads from one category to another, and a natural transformation leads from one functor to another.

### Functors

A **functor** $F$ from a category $C$ to a category $D$ sends each object $A$ of $C$ to an object $F(A)$ of $D$, and each arrow $f: A \to B$ to an arrow $F(f): F(A) \to F(B)$. It must preserve identities and composites: [1]

$$
F(1_A) = 1_{F(A)} \quad \text{and} \quad F(g \circ f) = F(g) \circ F(f)
$$

Nothing more is asked. In particular, $F$ may send different objects to the same object, or different arrows to the same arrow. [1] Between two preorders, a functor is just an order-preserving function. [2]

**The list functor.** Let $F(A)$ be the set of all finite lists of items from the set $A$. For a function $f: A \to B$, let $F(f)$ apply $f$ to each item of a list. Both laws hold. Leaving each item alone leaves the list alone. Applying $g \circ f$ to each item, in one go, gives the same list as applying $f$ to each item and then $g$ to each item. [3]

The laws have a consequence. If $g$ is the inverse of $f$, then

$$
F(g) \circ F(f) = F(g \circ f) = F(1_A) = 1_{F(A)}
$$

and the same works in the other order. So $F(g)$ is the inverse of $F(f)$: functors send isomorphisms to isomorphisms. [4]

### Natural transformations

Let $F$ and $G$ be two functors, both from $C$ to $D$. A **natural transformation** from $F$ to $G$ gives one arrow $\alpha_A: F(A) \to G(A)$ of $D$ for each object $A$ of $C$. These arrows are its **components**. They must fit together: for **every** arrow $f: A \to B$ of $C$, [5]

$$
G(f) \circ \alpha_A = \alpha_B \circ F(f)
$$

Both sides go from $F(A)$ to $G(B)$. On the left, the component comes first and $G(f)$ second. On the right, $F(f)$ comes first. **Naturality** says that the order makes no difference. Two steps whose order makes no difference are said to **commute**.

For the list functor, a natural transformation to itself is an operation on lists that is given for every set of items. Naturality then says: do the operation and then apply $f$ to each item, or apply $f$ first and then do the operation. The resulting list is the same, for every $f$. An operation that only moves, drops or repeats items by their position has this property, because it never looks at the items themselves. [6]

### Worked example

Start with the list $(1, 4, 8)$, and let $f$ add 3 to a number.

**Drop every second item.**

1. Dropping first gives $(1, 8)$, and adding 3 then gives $(4, 11)$.
2. Adding first gives $(4, 7, 11)$, and dropping then gives $(4, 11)$.

The two lists agree, as they do for every $f$.

**Keep only numbers above 5.**

1. Keeping first gives $(8)$, and adding 3 then gives $(11)$.
2. Adding first gives $(4, 7, 11)$, and keeping then gives $(7, 11)$.

The lists differ. This operation looks at the values, and $f$ changes what it sees.

### Operations that compare items

Putting a list of numbers in increasing order also looks at the values: it asks which of two numbers is smaller. Suppose that $f$ keeps the order: $x \le y$ always gives $f(x) \le f(y)$. Then a sorted list is still sorted after $f$ is applied, so it does not matter whether you sort before or after. [7]

This condition is also needed. Suppose that $f$ turns the order of one pair round: $x < y$, but $f(x) > f(y)$. Take the list $(x, y)$.

1. Sorting first changes nothing, and applying $f$ then gives $(f(x), f(y))$.
2. Applying $f$ first gives $(f(x), f(y))$, and sorting then gives $(f(y), f(x))$.

The results differ. So sorting commutes with $f$ on **every** list exactly when $f$ never turns the order of two numbers round. It may send different numbers to the same one.

### The usual mistake

One function $f$ for which the order makes no difference proves nothing. With the $f$ that leaves every number alone, even the operation that keeps numbers above 5 passes the test. Naturality must hold for every arrow. [5]$note$
  FROM topics WHERE slug = 'category-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Basic Category Theory: the definition of a functor (page 17)$$, 'https://arxiv.org/pdf/1612.09375#page=25'),
    (2, $$Basic Category Theory: functors between ordered sets (page 22)$$, 'https://arxiv.org/pdf/1612.09375#page=30'),
    (3, $$Category Theory for Computing Science: the free monoid functor and the list functor (page 69)$$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=87'),
    (4, $$Category Theory in Context: functors preserve isomorphisms (page 19)$$, 'https://emilyriehl.github.io/files/context.pdf#page=39'),
    (5, $$Basic Category Theory: the definition of a natural transformation (page 28)$$, 'https://arxiv.org/pdf/1612.09375#page=36'),
    (6, $$Theorems for free! (page 1)$$, 'https://ccs.neu.edu/~cmartens/Courses/7400-f24/readings/theorems-for-free.pdf#page=1'),
    (7, $$Theorems for free!: sorting (page 6)$$, 'https://ccs.neu.edu/~cmartens/Courses/7400-f24/readings/theorems-for-free.pdf#page=6')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('functor-on-arrow', $card$$F$ is a functor and $f: A \to B$ is an arrow. Where does $F(f)$ start and end?$card$, $card$It starts at $F(A)$ and ends at $F(B)$.$card$, 'https://arxiv.org/pdf/1612.09375#page=25'),
    ('functor-between-preorders', $card$Two preorders are seen as categories. What is a functor between them?$card$, $card$An order-preserving function.$card$, 'https://arxiv.org/pdf/1612.09375#page=30'),
    ('naturality-equation', $card$The arrows $\alpha_A: F(A) \to G(A)$ form a natural transformation. Which equation holds for an arrow $f: A \to B$?$card$, $card$$G(f) \circ \alpha_A = \alpha_B \circ F(f)$$card$, 'https://arxiv.org/pdf/1612.09375#page=36'),
    ('natural-transformation-ends', $card$Between what kind of things does a natural transformation go?$card$, $card$Between two functors that start at the same category and end at the same category.$card$, 'https://arxiv.org/pdf/1612.09375#page=35')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('functor-keeps', 'functors-preserve-isomorphisms', 'mapping-twice', 'natural-transformation-parts', 'reversing-is-natural', 'sorting-is-not-natural');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'adjunctions-monads', 4, $$Adjunctions and monads$$, $note$Two functors in opposite directions can be closely linked without being inverse to each other. The link is between arrows: those that start at a value of one functor match those that end at a value of the other. It is called an adjunction, and every adjunction gives rise to a monad.

### Free monoids

A monoid is a set with an associative operation and an identity element. A **monoid homomorphism** is a function between two monoids that respects the operation, $h(x \cdot y) = h(x) \cdot h(y)$, where the dot is the operation of each monoid, and sends the identity element to the identity element. [1]

Let $X$ be a set of symbols. The finite lists of symbols, with joining end to end as the operation, form the **free monoid** on $X$. Its identity element is the empty list. Now take any monoid $M$, and choose an element $u(x)$ of $M$ for each symbol $x$. Any choice is allowed. Then there is exactly one homomorphism from the lists to $M$ that sends each one-item list $(x)$ to $u(x)$. It has no freedom left: a longer list is made by joining one-item lists, so it must go to the images of its symbols, combined in the same order with the operation of $M$. [1]

**Example.** Let $M$ be the numbers 0, 1, 2 and so on with addition. Choose $u(a) = 2$ and $u(b) = 5$. The list $(a, b, a)$ must go to $2 + 5 + 2 = 9$, and the empty list to 0.

### Adjunctions

Let $F$ and $G$ be functors in opposite directions between two categories. $F$ is **left adjoint** to $G$, and $G$ **right adjoint** to $F$, if [2]

$$
\text{arrows } F(A) \to B \quad \text{match one to one with} \quad \text{arrows } A \to G(B)
$$

for every object $A$ of the category where $F$ starts and every object $B$ of the category where $G$ starts, in a way that respects composition. The left adjoint is used where an arrow starts, the right adjoint where one ends. The free monoid is an example. $F$ sends a set to the monoid of its lists. $G$, the **forgetful functor**, sends a monoid to its set of elements. Homomorphisms $F(X) \to M$ match functions $X \to G(M)$. [1] [3]

**Two inputs or one.** Fix a set $B$. Let $F(A)$ be the set $A \times B$ of pairs, and let $G(C)$ be the set of all functions $B \to C$. A function of a pair $(a, b)$ can take its inputs one at a time: fix $a$, and a function of $b$ remains. So each function $A \times B \to C$ gives a function from $A$ to the set of functions $B \to C$, and this step can be reversed. [4] For example, addition takes two numbers. Seen the other way, it sends 3 to the function "add 3".

### Monads

A **monad** is a functor $T$ from a category to itself, with two natural transformations: into $T$ from the functor that changes nothing, and from $T$ applied twice. Their components are $\eta_A: A \to T(A)$, the **unit**, and $\mu_A: T(T(A)) \to T(A)$, the **multiplication**. The unit adds one layer of $T$. The multiplication **flattens**: it turns two layers into one. Adding a layer, outside or inside, and then flattening changes nothing. With three layers, it does not matter whether the outer two or the inner two are flattened first. [5] If $F$ is left adjoint to $G$, then $G \circ F$ (first $F$, then $G$) is the functor of a monad. [6]

The free monoid gives the **list monad**. $T(A)$ is the set of lists of items from $A$. The unit sends $a$ to the one-item list $(a)$. The multiplication joins the inner lists into a single list: $((1, 2), (), (3))$ becomes $(1, 2, 3)$. [7]

### Chaining steps

Take $f: A \to T(B)$ and $g: B \to T(C)$. In general they cannot be composed, because $f$ ends at $T(B)$ and $g$ starts at $B$. The functor helps: $T(g)$ starts at $T(B)$ and ends at $T(T(C))$. Then $\mu_C$ removes the extra layer. The result is $\mu_C \circ T(g) \circ f$, an arrow $A \to T(C)$. [8]

**Example.** With lists of numbers, let $f(n) = (n, n + 1)$ and $g(n) = (n, 10n)$. Start from 2.

1. $f$ gives $(2, 3)$.
2. $T(g)$ applies $g$ to each item: $((2, 20), (3, 30))$.
3. Flattening gives $(2, 20, 3, 30)$.

### The usual mistake

Adjoint does not mean inverse. Start with the set $\{a\}$, make all its lists, and forget the operation. The result is the endless set of lists $()$, $(a)$, $(a, a)$ and so on, not $\{a\}$. Only the arrows match, not the objects. [2] [3]$note$
  FROM topics WHERE slug = 'category-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Category Theory for Computing Science: the free monoid (page 348)$$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=366'),
    (2, $$Basic Category Theory: the definition of adjoint functors (page 41)$$, 'https://arxiv.org/pdf/1612.09375#page=49'),
    (3, $$Category Theory in Context: free and forgetful functors (page 135)$$, 'https://emilyriehl.github.io/files/context.pdf#page=155'),
    (4, $$Basic Category Theory: functions of two inputs (pages 47 and 48)$$, 'https://arxiv.org/pdf/1612.09375#page=55'),
    (5, $$Category Theory in Context: the definition of a monad (page 184)$$, 'https://emilyriehl.github.io/files/context.pdf#page=204'),
    (6, $$Category Theory in Context: monads from adjunctions (page 185)$$, 'https://emilyriehl.github.io/files/context.pdf#page=205'),
    (7, $$Category Theory in Context: the list monad (page 186)$$, 'https://emilyriehl.github.io/files/context.pdf#page=206'),
    (8, $$Category Theory in Context: composition with a monad (page 194)$$, 'https://emilyriehl.github.io/files/context.pdf#page=214')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('empty-list-image', $card$A monoid homomorphism goes from lists, with joining as the operation, to a monoid $M$. Where does it send the empty list?$card$, $card$To the identity element of $M$.$card$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=366'),
    ('left-adjoint-definition', $card$The functor $F$ is left adjoint to $G$. Which arrows match the arrows $F(A) \to B$ one to one?$card$, $card$The arrows $A \to G(B)$.$card$, 'https://arxiv.org/pdf/1612.09375#page=49'),
    ('forgetful-functor-monoids', $card$What does the forgetful functor from monoids to sets do to a monoid?$card$, $card$It keeps the set of elements and forgets the operation.$card$, 'https://www.math.mcgill.ca/triples/Barr-Wells-ctcs.pdf#page=366'),
    ('monad-from-adjunction', $card$$F$ is left adjoint to $G$. Which composite of the two is the functor of a monad?$card$, $card$$G \circ F$: first $F$, then $G$.$card$, 'https://emilyriehl.github.io/files/context.pdf#page=205')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('free-monoid-property', 'currying-adjunction', 'list-monad', 'composing-monadic-arrows');
