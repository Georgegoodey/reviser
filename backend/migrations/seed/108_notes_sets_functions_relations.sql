INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'sets-functions-relations';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'sets-and-subsets', 0, $$Sets, subsets and power sets$$, $note$Mathematics keeps collecting things: the solutions of an equation, the points of a circle, the primes below 100. Sets are the common language for such collections. [1] Two ideas are easy to mix up from the start: being **in** a set, and being **part of** one.

### Elements

A **set** is a collection of things, its **elements**. You can list them between braces, as in $S = \{3, 5, 8\}$. Then $5 \in S$ says that 5 is an element of $S$, and $4 \notin S$ says that 4 is not. [1] Only the elements count, not their order or how often they are written: $\{8, 3, 3, 5\}$ is the same set as $S$. The **empty set** $\varnothing$ has no elements. [2]

You can also pick elements by a condition. $\{x \in S : x > 4\}$ is read "all $x$ in $S$ such that $x > 4$", which is $\{5, 8\}$. [3]

A set can be an element of another set. The outer set then holds the inner set as one single thing, and not the things inside it. So $T = \{5, 6, \{7, 8\}\}$ has three elements: 5, 6 and the set $\{7, 8\}$. The number 7 is not one of them. [4]

### Subsets

$A$ is a **subset** of $B$, written $A \subseteq B$, if every element of $A$ is also an element of $B$. Every set is a subset of itself. The empty set is a subset of every set, itself included, because it has no element that could be missing. [5]

### Union and intersection

The **union** $A \cup B$ holds everything that is in $A$, in $B$ or in both. The **intersection** $A \cap B$ holds what is in both. [6] The union of a set with one of its subsets is just the set itself. The reverse is true too. If adding $A$ to $B$ changes nothing, then $B$ already had every element of $A$, so $A$ is a subset of $B$. [7]

### Power sets

The **power set** of $A$ is the set of all subsets of $A$. [8] To build a subset, decide for each element whether it goes in or stays out. Start with $\varnothing$ and bring in the elements one at a time: [9]

1. With no elements yet, there is one subset: $\varnothing$.
2. Bring in $p$. The old subset gives two, one without $p$ and one with it: $\varnothing$, $\{p\}$.
3. Bring in $q$. Each of these two gives two again, without $q$ and with it: $\varnothing$, $\{p\}$, $\{q\}$, $\{p, q\}$.

Each new element doubles the number of subsets. So a finite set with $n$ elements has $2^n$ subsets. For $n = 0$ this gives $2^0 = 1$: the empty set has one subset, itself. [9] So no power set is empty, not even that of $\varnothing$: it always has $\varnothing$ as an element. [5]

### Not every condition gives a set

Suppose that $R$ were the set of all sets that are not elements of themselves. Is $R$ an element of $R$? If it is, it breaks the condition, so it is not. If it is not, it meets the condition, so it is. Either answer contradicts itself, so there is no such set. This is **Russell's paradox**. [10]

Standard set theory avoids it with a rule: a condition may only pick elements out of a set that you already have. Take any set $B$ and let $M = \{x \in B : x \notin x\}$, the elements of $B$ that are not elements of themselves. This set exists. But if $M$ were an element of $B$, then $M$ would be in $M$ exactly when it is not. So $M$ is not an element of $B$. Every set leaves something out in this way, and therefore no set contains all sets. [11]

### The usual mistake

Do not look through the inner braces. In the example above, $\{7, 8\} \in T$ is true. $\{7, 8\} \subseteq T$ is false, because it would need 7 and 8 themselves to be elements of $T$. $\{5, 6\} \subseteq T$ is true. [4] [5] In the same way, $\{\varnothing\}$ is not empty. It has one element, and that element is the empty set. [4]$note$
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Book of Proof: 1.1 Introduction to Sets$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=15'),
    (2, $$Sets, Logic, Computation: 1.1 Extensionality$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=23'),
    (3, $$Book of Proof: Set-builder notation$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=17'),
    (4, $$Book of Proof: Sets as elements, and the empty set$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=16'),
    (5, $$Book of Proof: 1.3 Subsets$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=24'),
    (6, $$Book of Proof: 1.5 Union, Intersection, Difference$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=30'),
    (7, $$Wikipedia: Subset, other properties of inclusion$$, 'https://en.wikipedia.org/wiki/Subset#Other_properties_of_inclusion'),
    (8, $$Book of Proof: 1.4 Power Sets$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=27'),
    (9, $$Book of Proof: Counting subsets$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=25'),
    (10, $$Sets, Logic, Computation: 1.6 Russell's Paradox$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=34'),
    (11, $$Stanford Encyclopedia of Philosophy: Russell's Paradox in Contemporary Logic$$, 'https://plato.stanford.edu/entries/russell-paradox/#RussParaSubs20thCentContLogi')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('subset-definition', $card$What does $A \subseteq B$ say about two sets $A$ and $B$?$card$, $card$Every element of $A$ is also an element of $B$.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=24'),
    ('empty-set-is-a-subset', $card$Why is the empty set a subset of every set?$card$, $card$It has no element that could be missing from the other set.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=24'),
    ('number-of-subsets', $card$How many subsets does a set with $n$ elements have?$card$, $card$$2^n$$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=25'),
    ('russell-paradox', $card$Why can there be no set of all sets that are not elements of themselves?$card$, $card$It would be an element of itself exactly when it is not.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=34')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('element-versus-subset', 'one-more-element-doubles', 'union-changes-nothing', 'power-set-of-empty', 'russell-inside-a-set');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'pairs-and-functions', 1, $$Pairs and functions$$, $note$A set has no first or second element. But a point on a map needs a first and a second number, and a function needs to tell its input from its output. Ordered pairs supply that order, and functions can be built from them.

### Ordered pairs

An **ordered pair** $(a, b)$ is a list of two things. Its entries can be anything: numbers, letters or sets. [1] Two pairs are equal only if their first entries are equal and their second entries are equal. So $(3, 7) \ne (7, 3)$, although $\{3, 7\} = \{7, 3\}$. [2] The two entries may be the same thing, as in $(3, 3)$.

The **Cartesian product** $A \times B$ is the set of all pairs with the first entry from $A$ and the second from $B$. [1] For $A = \{1, 2, 3\}$ and $B = \{p, q\}$ it holds six pairs:

$$
(1, p), \; (1, q), \; (2, p), \; (2, q), \; (3, p), \; (3, q)
$$

For finite sets, the number of pairs is the number of elements of $A$ times that of $B$. [3] Each pair needs an entry from both sets. So if one set is empty, there are no pairs, however large the other set is. If both sets have an element, there is at least one pair. [4]

### Functions

A **function** $f: A \to B$ gives each element $a$ of $A$ exactly one element of $B$, its output $f(a)$. The rule can also be written with an arrow: $n \mapsto n + 5$ sends each $n$ to $n + 5$. You can see it as a set of pairs $(a, f(a))$, in which each element of $A$ comes first exactly once. [5] The set $A$ of inputs is the **domain**. The set $B$ that the outputs must lie in is the **codomain**. The outputs that really occur form the **range**, which may be smaller than the codomain. [6]

The definition demands something of every input, and nothing of the elements of $B$. One of them may be the output of several inputs, or of none.

### Two extra properties

Some functions do more: [7]

- **Injective**, or one-to-one: different inputs always have different outputs.
- **Surjective**, or onto: every element of the codomain is the output of at least one input. In other words, the range is the whole codomain. [8]

A function with both properties is **bijective**. It pairs off the two sets: each element of $B$ belongs to exactly one input. [10]

### Worked example

Take $A = \{1, 2, 3\}$ and $B = \{p, q\}$ again.

1. $\{(1, p), (2, p), (3, q)\}$ is a function. It is surjective, but not injective, because 1 and 2 share the output $p$.
2. $\{(1, p), (1, q), (2, q)\}$ is not a function. The input 1 has two outputs, and 3 has none.

Now let $h(n) = n + 5$, from the natural numbers $1, 2, 3, \dots$ to the natural numbers. It is injective. It is not surjective, because it misses 1 to 5.

3. Shrink the codomain to $6, 7, 8, \dots$, and $h$ becomes surjective. The outputs are the same, but nothing in the codomain is missed any more.
4. Shrink the domain to $10, 11, 12, \dots$ instead. The outputs are now $15, 16, 17, \dots$, so even more is missed.

This holds for every function. Whether it is surjective depends on the codomain, and shrinking the codomain to the range always makes it so. [8] [9] Leaving out inputs can never help, because it adds no new outputs.

### The usual mistake

"No input has two outputs" sounds like "no output has two inputs". The first is true of every function, as part of the definition. [5] Only the second makes a function injective. [7] Neither of them says that every element of $B$ is reached.$note$
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Book of Proof: 1.2 The Cartesian Product$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=20'),
    (2, $$Sets, Logic, Computation: 1.5 Pairs, Tuples, Cartesian Products$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=32'),
    (3, $$Book of Proof: The size of a product$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=21'),
    (4, $$ProofWiki: Cartesian Product is Empty iff Factor is Empty$$, 'https://proofwiki.org/wiki/Cartesian_Product_is_Empty_iff_Factor_is_Empty#Theorem'),
    (5, $$Book of Proof: Definition of a function$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=236'),
    (6, $$Book of Proof: Domain, codomain and range$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=237'),
    (7, $$Book of Proof: 12.2 Injective and Surjective Functions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=240'),
    (8, $$Book of Proof: Surjective functions and their codomain$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=241'),
    (9, $$Sets, Logic, Computation: 3.2 Kinds of Functions$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=56'),
    (10, $$Sets, Logic, Computation: Bijective functions$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=58')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('equal-pairs', $card$When are the ordered pairs $(a, b)$ and $(c, d)$ equal?$card$, $card$When $a = c$ and $b = d$.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=32'),
    ('size-of-a-product', $card$$A$ has $m$ elements and $B$ has $n$. How many pairs are in $A \times B$?$card$, $card$$m \cdot n$$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=21'),
    ('codomain-and-range', $card$How does the range of a function differ from its codomain?$card$, $card$The codomain is the set that the outputs must lie in. The range holds only the outputs that really occur.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=237'),
    ('bijective-definition', $card$What does it mean that a function is bijective?$card$, $card$It is both injective and surjective, so each element of the codomain comes from exactly one input.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=240')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('pair-versus-set', 'empty-product', 'what-makes-a-function', 'injective-meaning', 'make-squaring-surjective');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'composition-inverses-images', 2, $$Composition, inverses and images$$, $note$Functions are rarely used one at a time and one input at a time. They are chained together, run backwards and applied to whole sets. Whether that works well depends on two properties. A function is injective if different inputs have different outputs. It is surjective if every element of its codomain is an output. [1]

### Composition

Let $f: A \to B$ and $g: B \to C$. The **composition** $g \circ f$ takes an element $a$ of $A$ to $g(f(a))$. So you work from right to left: first $f$, then $g$. [2] The order matters. Take $\mathbb{R}$, the set of **real numbers**, which are all the numbers on the number line. With $f(x) = x + 3$ and $g(x) = x^2$ on it, $g(f(2)) = 5^2 = 25$, but $f(g(2)) = 4 + 3 = 7$.

If $f$ and $g$ are both injective, so is $g \circ f$. If both are surjective, so is $g \circ f$. [3]

Now go the other way, and suppose only that $g \circ f$ is injective. Then $f$ must be injective: once $f$ gives two inputs the same output, $g$ receives the same thing twice, so the final outputs are equal too. But $g$ need not be injective. It may give two elements of $B$ the same output if $f$ does not reach both of them, since no chain then runs into the clash. [4]

### Inverses

An **inverse** of $f: A \to B$ is a function $f^{-1}: B \to A$ that undoes $f$, and that $f$ undoes. It exists exactly when $f$ is bijective. If two inputs share an output, there is no single way back. If an element of $B$ is never reached, then wherever you send it in $A$, $f$ does not bring it back. [5] [6]

If $f$ is only surjective, half of this can be saved. A **right inverse** is a function $g: B \to A$ with $f(g(b)) = b$ for every $b$. Every $b$ is the output of at least one input, so let $g(b)$ be one of these inputs. [6] Going the other way round, $g(f(a))$ may differ from $a$, because $g$ may have picked another input with the same output.

Often a rule does the picking, such as "take the smallest". But there may be infinitely many $b$, each with several inputs, and no rule that picks one for all of them. Then it takes the **axiom of choice**, a basic assumption of set theory, to know that such a $g$ exists. The axiom says that for any collection of non-empty sets, some function picks one element from each. [7] [8]

### Images and preimages

For a subset $X$ of $A$, the **image** $f(X)$ is the set of all outputs of inputs in $X$. For a subset $Y$ of $B$, the **preimage** $f^{-1}(Y)$ is the set of all inputs whose output lies in $Y$. It can be empty, and it can hold several inputs. [9]

### Worked example

Let $f(1) = p$, $f(2) = p$, $f(3) = q$ and $f(4) = q$, with codomain $\{p, q, r\}$.

1. The preimage of $\{p, r\}$ is $\{1, 2\}$. The preimage of $\{r\}$ is $\varnothing$, the empty set.
2. Let $X = \{1, 3\}$ and $Z = \{2, 3\}$. Both images are $\{p, q\}$.
3. The two sets share only 3, so $f(X \cap Z) = \{q\}$. But $f(X) \cap f(Z) = \{p, q\}$.

The extra $p$ came from 1 in one set and from 2 in the other. For every function, $f(X \cap Z)$ is a subset of $f(X) \cap f(Z)$. [10] The two are equal for all subsets $X$ and $Z$ exactly when $f$ is injective. Then an output in both images comes from one input, which has to lie in both sets. If $f$ is not injective, two inputs with the same output, one put in each set, break the equality. [11] Whether $f$ is surjective makes no difference.

### The usual mistake

The sign $f^{-1}$ has two meanings. As a function on the elements of $B$, it exists only if $f$ is bijective. In front of a **subset** of $B$, it means the preimage, which exists for every function. The function in the example has no inverse, yet all its preimages make sense. [5] [9] Neither meaning is a division by $f$.$note$
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Book of Proof: 12.2 Injective and Surjective Functions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=240'),
    (2, $$Book of Proof: 12.4 Composition$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=248'),
    (3, $$Book of Proof: Composing injective and surjective functions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=249'),
    (4, $$Wikipedia: Injective function, other properties$$, 'https://en.wikipedia.org/wiki/Injective_function#Other_properties'),
    (5, $$Book of Proof: 12.5 Inverse Functions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=252'),
    (6, $$Sets, Logic, Computation: 3.4 Inverses of Functions$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=61'),
    (7, $$Sets, Logic, Computation: Right inverses and the axiom of choice$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=62'),
    (8, $$Stanford Encyclopedia of Philosophy: Origins of the Axiom of Choice$$, 'https://plato.stanford.edu/entries/axiom-choice/#OriChrAxiCho'),
    (9, $$Book of Proof: 12.6 Image and Preimage$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=254'),
    (10, $$Book of Proof: Rules for images and preimages$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=255'),
    (11, $$ProofWiki: Image of Intersection under Injection$$, 'https://proofwiki.org/wiki/Image_of_Intersection_under_Injection#Theorem')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('when-an-inverse-exists', $card$Which functions have an inverse function?$card$, $card$Exactly the bijective ones.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=252'),
    ('right-inverse-definition', $card$What is a right inverse of a function $f: A \to B$?$card$, $card$A function $g: B \to A$ with $f(g(b)) = b$ for every $b$ in $B$.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=61'),
    ('axiom-of-choice', $card$What does the axiom of choice say?$card$, $card$For any collection of non-empty sets, some function picks one element from each set.$card$, 'https://plato.stanford.edu/entries/axiom-choice/#OriChrAxiCho'),
    ('composing-surjections', $card$$f: A \to B$ and $g: B \to C$ are both surjective. What does this tell you about $g \circ f$?$card$, $card$It is surjective too.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=249')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('composition-order', 'composite-injective', 'surjection-right-inverse', 'preimage-without-inverse', 'image-of-intersection');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'equivalences-and-orders', 3, $$Equivalence relations and orders$$, $note$Two jobs come up everywhere. One is to treat different things as the same, such as fractions with equal values. The other is to put things in order. Relations do both, and a few properties tell the two kinds apart.

### Relations and their properties

A **relation** on a set $A$ says for each pair of elements whether the first is related to the second. Formally, it is the set of the pairs for which it holds, a subset of $A \times A$. [1] It is called

- **reflexive** if every element is related to itself, [2]
- **symmetric** if, whenever $x$ is related to $y$, also $y$ is related to $x$, [2]
- **transitive** if, whenever $x$ is related to $y$ and $y$ to $z$, also $x$ is related to $z$, [2]
- **antisymmetric** if two different elements are never related both ways round. [3]

One counterexample is enough to lose a property.

### Equivalence relations

An **equivalence relation** is reflexive, symmetric and transitive. [4] It expresses some kind of sameness. [5] "Has the same length as" is one. So is every relation of the form "has the same ... as", if each element has exactly one such value, because equality has all three properties. [4]

"Is close to" is not one. On the whole numbers, let $x$ be related to $y$ if they differ by at most 1. This is reflexive and symmetric, but not transitive: 1 is related to 2 and 2 to 3, but not 1 to 3.

The **equivalence class** of $x$ is the set of all elements related to $x$. [5] Suppose that the classes of $x$ and $y$ share an element $z$. The relation is symmetric and transitive, so $x$ is related to $y$ through $z$. Then whatever is related to one is related to the other, and the two classes are the same set. So two different classes never overlap. [6]

Every element is in its own class, because the relation is reflexive. So the classes form a **partition**: they split the set into non-empty parts, with every element in exactly one part. It works in reverse too. Start from any partition, and call two elements related if they are in the same part. This is an equivalence relation, and its classes are the parts. [6] [7]

**Example.** On $\{1, 2, \dots, 7\}$, relate two numbers if they leave the same remainder when divided by 3. The classes are $\{1, 4, 7\}$, $\{2, 5\}$ and $\{3, 6\}$.

### Orders

A **partial order** is reflexive, transitive and antisymmetric. Here it is written $\le$, even if it is not about size. If $x \le y$ or $y \le x$, the two elements can be **compared**. If any two elements can be compared, the order is **total**. [8] The usual order of numbers is total.

The subset relation $\subseteq$ is a partial order. It is usually not total: if each of two sets has an element that the other lacks, neither is a subset of the other. [8]

### Maximal and greatest

If $x \le y$ and $x \ne y$, then $x$ is **strictly below** $y$, and $y$ is strictly above $x$. An element is **maximal** if nothing is strictly above it. It is the **greatest** element if all others are below it. [9]

**Example.** Order $\{2, 3, 4, 6, 8\}$ by divisibility: $x \le y$ if $x$ divides $y$. This is a partial order. [8]

1. 2 is below 4, 6 and 8. 3 is below 6. 4 is below 8.
2. 6 and 8 are both maximal, because neither divides another number in the set.
3. There is no greatest element. It would have to be above both 6 and 8, and no number in the set is.

### The usual mistake

"Nothing is above $m$" does not mean "$m$ is above everything". If $m$ is maximal, any other element is either below $m$ or cannot be compared with it. That is all you know, even in a finite set, and there can be several maximal elements. [9] In a total order, where every two elements can be compared, a maximal element is always the greatest. [9]$note$
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Book of Proof: 11.1 Relations$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=214'),
    (2, $$Book of Proof: 11.2 Properties of Relations$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=217'),
    (3, $$Sets, Logic, Computation: 2.2 Special Properties of Relations$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=40'),
    (4, $$Book of Proof: 11.3 Equivalence Relations$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=222'),
    (5, $$Book of Proof: Equivalence classes$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=223'),
    (6, $$Book of Proof: 11.4 Equivalence Classes and Partitions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=229'),
    (7, $$Book of Proof: Partitions$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=228'),
    (8, $$Sets, Logic, Computation: 2.4 Orders$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=43'),
    (9, $$Wikipedia: Maximal and minimal elements, greatest and least elements$$, 'https://en.wikipedia.org/wiki/Maximal_and_minimal_elements#Greatest_and_least_elements')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('transitive-definition', $card$What does it mean that a relation is transitive?$card$, $card$Whenever $x$ is related to $y$ and $y$ to $z$, then $x$ is related to $z$.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=217'),
    ('partition-definition', $card$What is a partition of a set?$card$, $card$A way to split it into non-empty parts, so that every element is in exactly one part.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=228'),
    ('partial-order-properties', $card$Which three properties make a relation a partial order?$card$, $card$It is reflexive, transitive and antisymmetric.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=43'),
    ('antisymmetric-definition', $card$What does it mean that a relation is antisymmetric?$card$, $card$Two different elements are never related both ways round.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=40'),
    ('greatest-element-definition', $card$What is the greatest element of a partially ordered set?$card$, $card$An element that all the others are below.$card$, 'https://en.wikipedia.org/wiki/Maximal_and_minimal_elements#Greatest_and_least_elements')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('spot-the-equivalence-relation', 'overlapping-classes', 'partition-gives-relation', 'subset-order-not-total', 'maximal-not-greatest');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'infinite-sets', 4, $$Comparing infinite sets$$, $note$You compare finite sets by counting their elements. For infinite sets the counting never ends, so another method is needed.

### The same size

A **bijection** from $A$ to $B$ is a bijective function. It pairs off the elements, with none left over on either side. Two sets have the same size if there is a bijection between them. This works for infinite sets too. [1]

Compare the natural numbers $1, 2, 3, \dots$ with all the integers. Pair them like this: [2]

| Natural number | 1 | 2 | 3 | 4 | 5 | ... |
|---|---|---|---|---|---|---|
| Integer | 0 | −1 | 1 | −2 | 2 | ... |

Every integer turns up once, so the sizes are the same, although the natural numbers are only a part of the integers. So for infinite sets, a part can be as large as the whole.

### Lists

A set is **countable** if it is finite, or if all its elements can be put in one endless list: first, second, third and so on. [3] [5] Each element must turn up after finitely many steps. The order of the list is up to you, and need not follow the size of the numbers. [4]

A **rational number** is a fraction of two integers, with the numerator above and the denominator below, which is not 0. The rationals cannot be listed in order of size, because between any two of them there are more. But take the positive fractions in lowest terms (not 2/4, as it equals 1/2), and sort them by numerator plus denominator:

$$
\frac11, \; \frac12, \; \frac21, \; \frac13, \; \frac31, \; \frac14, \; \frac23, \; \frac32, \; \frac41, \; \dots
$$

Each sum has only finitely many fractions, so each fraction gets its turn. Put 0 in front and each negative after its positive, and all rationals are in one list. They are countable. [5]

### The diagonal argument

Now take any list of infinite sequences of 0s and 1s. Build a new sequence: in place $n$, write the opposite of what sequence $n$ has there. [6] For example:

| Sequence | Place 1 | Place 2 | Place 3 | Place 4 |
|---|---|---|---|---|
| 1 | **0** | 0 | 1 | 0 |
| 2 | 1 | **1** | 1 | 1 |
| 3 | 0 | 1 | **0** | 1 |
| 4 | 1 | 0 | 0 | **0** |

The new sequence starts 1, 0, 1, 1. It differs from every sequence on the list in at least one place, so it is not on the list. If you put it at the front, you have a new list, and the same steps build another missing sequence. **No** list holds them all, so the set of these sequences is **uncountable**, which means not countable. [3] [7] The real numbers are uncountable too. The argument works on their decimals. [8]

One detail matters with decimals: 0.3000... and 0.2999... are the same number. If the new number has no digit 0 or 9, it cannot be such a second way of writing a number on the list. [9]

### Power sets are larger

The power set of $A$ is the set of all its subsets. No function $g$ from $A$ to its power set reaches every subset. Let $M$ be the set of all $x$ in $A$ that are not elements of $g(x)$. If $x$ is in $g(x)$, it is not in $M$. If it is not in $g(x)$, it is in $M$. Exactly one of $M$ and $g(x)$ contains $x$, so they are different sets. That is so for every $x$, so $g$ misses $M$. It works for every $g$ and every set $A$, finite or infinite. [10] So there is no bijection, and the sizes differ. The power set is at least as large as $A$, because each $x$ can be paired with $\{x\}$. So it is larger. [11] So there is no largest size. [10]

### The usual mistake

The diagonal argument gives something that is not on the list. That shows a gap only if the new thing **belongs to the set** that you wanted to list. A new decimal is always a real number, so a list of real numbers has a gap. But if a list holds all the rationals, the new number cannot be rational, as it is not on the list. It is **irrational**, a real number that is not a fraction of integers. So the list of rationals has no gap. [9]$note$
  FROM topics WHERE slug = 'sets-functions-relations'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Book of Proof: 14.1 Sets with Equal Cardinalities$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=281'),
    (2, $$Book of Proof: Natural numbers and integers$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=282'),
    (3, $$Book of Proof: 14.2 Countable and Uncountable Sets$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=287'),
    (4, $$Sets, Logic, Computation: 4.2 Enumerations and Countable Sets$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=68'),
    (5, $$Book of Proof: The rational numbers are countable$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=288'),
    (6, $$Sets, Logic, Computation: 4.6 Uncountable Sets$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=79'),
    (7, $$Sets, Logic, Computation: Why the diagonal sequence is missing$$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=80'),
    (8, $$Book of Proof: The real numbers are uncountable$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=284'),
    (9, $$S. C. Hsieh: Two Answers to a Common Question on Diagonalization$$, 'https://arxiv.org/pdf/1501.01207#page=2'),
    (10, $$Book of Proof: A set and its power set$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=294'),
    (11, $$Book of Proof: 14.3 Comparing Cardinalities$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=293')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('countable-definition', $card$What does it mean that an infinite set is countable?$card$, $card$All its elements can be put in one endless list, so that each turns up after finitely many steps.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=288'),
    ('real-numbers-uncountable', $card$Are the real numbers countable?$card$, $card$No. Every list of real numbers misses at least one.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=284'),
    ('diagonal-construction', $card$How does Cantor's diagonal argument make a sequence that is not on a given list?$card$, $card$In place $n$, it differs from sequence $n$ of the list.$card$, 'https://slc.openlogicproject.org/slc-screen.pdf#page=79'),
    ('no-largest-size', $card$Why is there no largest size of infinite set?$card$, $card$The power set of any set is larger than the set itself.$card$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=294')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('evens-same-size', 'rationals-can-be-listed', 'add-the-diagonal-sequence', 'diagonal-on-rationals', 'no-map-onto-power-set');
