INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'logic-propositional-predicate';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'connectives-and-implication', 0, $$Connectives and implication$$, $note$In everyday speech it is not always clear what "or" and "if" commit you to. Logic settles this by fixing, for each such word, exactly when the whole sentence is true. [1]

### Connectives

A **proposition** is a statement that is either true or false. Taking for granted that there is no third possibility is what makes logic **classical**. [2] The letters $p$, $q$ and $r$ stand for propositions. Each letter is already a **formula**, and **connectives** build larger formulas from smaller ones. Let $A$ and $B$ be any formulas: [1]

| Formula | Read as | True when |
| --- | --- | --- |
| $\neg A$ | not $A$ | $A$ is false |
| $A \land B$ | $A$ and $B$ | both are true |
| $A \lor B$ | $A$ or $B$ | at least one is true, or both |
| $A \to B$ | if $A$, then $B$ | $A$ is false, or $B$ is true, or both |
| $A \leftrightarrow B$ | $A$ if and only if $B$ | both are true, or both are false |

The fourth line is an **implication**. It is false in one case only: its left side is true and its right side is false. It says nothing about causes. [1] [3]

### Truth tables

A **truth table** has one row for each choice of truth values: two rows for one letter, four for two letters, eight for three. [4] A formula that is true in every row is a **tautology**. [5] Two formulas are **equivalent** if they have the same truth value in every row. [6]

For an implication you rarely need the whole table. Ask which rows make the left side true and the right side false. Those are the rows where it is false. If there are none, it is a tautology.

### Worked example

Is $((p \to q) \land \neg q) \to \neg p$ a tautology?

1. To make it false, the right side $\neg p$ must be false, so $p$ is true.
2. The left side must be true, so $\neg q$ is true and $q$ is false.
3. The left side also needs $p \to q$ to be true. But with $p$ true and $q$ false, it is false.

No row makes the formula false, so it is a tautology. Compare $(p \to q) \to p$. It is false whenever $p$ is false, because $p \to q$ is then true. So it is not a tautology.

### An implication inside an implication

"If it rains, then if the roof leaks, the floor gets wet." Only one situation breaks this promise: rain, a leak and a dry floor, all together. In general, $A \to (B \to C)$ is false only when $A$ and $B$ are both true and $C$ is false. Each "if" adds one more condition that has to be met. [7] The brackets matter. In $(A \to B) \to C$ the condition is itself an implication, and that says something else.

### Turning an implication round

Take any implication $A \to B$.

- Its **converse** is $B \to A$. This is a different claim, and in general not equivalent.
- Its **contrapositive** is $\neg B \to \neg A$: swap the sides and negate both. It is equivalent to $A \to B$, because each of the two is false only when $A$ is true and $B$ is false. [8]

There is another way to say $A \to B$. $A$ is **sufficient** for $B$, because having $A$ is enough. $B$ is **necessary** for $A$, because $A$ cannot be had without $B$. [3] Being a square is sufficient for having four sides. It is not necessary, because a rectangle 2 wide and 3 high has four sides too. If both directions hold, then $A \leftrightarrow B$, and each is necessary and sufficient for the other. [9]

### The usual mistake

People often hear the converse as well. "If the battery is flat, the car does not start" does not say that a car that does not start has a flat battery. The tank may be empty. But if the car does start, the battery is not flat: that is the contrapositive.$note$
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$forall x: Calgary, Characteristic truth tables$$, 'https://forallx.openlogicproject.org/html/Ch9.html'),
    (2, $$Logic and Proof: Truth Values and Assignments$$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_propositional_logic.html#truth-values-and-assignments'),
    (3, $$forall x: Calgary, Conditional$$, 'https://forallx.openlogicproject.org/html/Ch5.html#S4'),
    (4, $$forall x: Calgary, Building complete truth tables$$, 'https://forallx.openlogicproject.org/html/Ch11.html#S2'),
    (5, $$forall x: Calgary, Tautologies and contradictions$$, 'https://forallx.openlogicproject.org/html/Ch12.html#S1'),
    (6, $$forall x: Calgary, Equivalence$$, 'https://forallx.openlogicproject.org/html/Ch12.html#S2'),
    (7, $$Logic and Proof: The Universal Quantifier$$, 'https://leanprover-community.github.io/logic_and_proof/first_order_logic.html#the-universal-quantifier'),
    (8, $$Mathematics for Computer Science: Implications and Contrapositives$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=58'),
    (9, $$forall x: Calgary, Biconditional$$, 'https://forallx.openlogicproject.org/html/Ch5.html#S5')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('implication-false-when', $card$In which single case is the implication $A \to B$ false?$card$, $card$When $A$ is true and $B$ is false.$card$, 'https://forallx.openlogicproject.org/html/Ch9.html'),
    ('logical-or-inclusive', $card$In logic, is $A \lor B$ true when both $A$ and $B$ are true?$card$, $card$Yes. It needs at least one of them, and both will do.$card$, 'https://forallx.openlogicproject.org/html/Ch9.html'),
    ('equivalent-formulas', $card$When are two formulas made of truth-value letters equivalent?$card$, $card$When they have the same truth value for every choice of truth values.$card$, 'https://forallx.openlogicproject.org/html/Ch12.html#S2'),
    ('converse-definition', $card$What is the converse of $A \to B$, and is it equivalent to it?$card$, $card$$B \to A$. In general it is not equivalent.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=58'),
    ('necessary-as-implication', $card$Which implication says that $A$ is necessary for $B$?$card$, $card$$B \to A$: without $A$ there is no $B$.$card$, 'https://forallx.openlogicproject.org/html/Ch5.html#S4')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('or-implies-and', 'contrapositive-divisibility', 'necessary-or-sufficient', 'spot-the-tautology', 'stacked-assumptions');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'entailment-and-normal-forms', 1, $$Entailment and normal forms$$, $note$A truth table with 30 letters has over a billion rows. [1] So it pays to rewrite formulas into simpler ones, and to turn a question about reasoning into one that a program can answer.

### Moving negations inwards

In classical logic, where every proposition is true or false, these pairs are equivalent: [2]

| Formula | Equivalent formula |
| --- | --- |
| $\neg\neg A$ | $A$ |
| $\neg(A \land B)$ | $\neg A \lor \neg B$ |
| $\neg(A \lor B)$ | $\neg A \land \neg B$ |
| $A \to B$ | $\neg A \lor B$ |

The second and third are **De Morgan's laws**. When $\neg$ moves into the brackets, it negates each part and swaps $\land$ with $\lor$. For example, $\neg(p \lor \neg q)$ becomes $\neg p \land \neg\neg q$, which is $\neg p \land q$.

### Entailment

An **assignment** gives each letter a truth value, like one row of a truth table. A formula is **satisfiable** if at least one assignment makes it true. [3]

Some formulas, the premises, **entail** a formula $C$, the conclusion, if every assignment that makes all the premises true makes $C$ true as well. This is written with the sign $\models$, as in $A, B \models C$. [4]

So one thing refutes an entailment: an assignment where the premises are true and the conclusion is false. Such an assignment makes the premises and $\neg C$ true together. This gives a test. The entailment holds exactly when the premises and the negated conclusion cannot all be true at once, that is, when they are unsatisfiable together. [4] [5]

### Conjunctive normal form

A **clause** joins letters and negated letters with $\lor$. A single one counts as a clause too. A formula is in **conjunctive normal form**, or CNF, if it is one clause, or several joined by $\land$. Every formula made of letters and connectives has an equivalent one in CNF. [6] For a formula without $\leftrightarrow$, you can find one like this: [2] [7]

1. Replace each $A \to B$ by $\neg A \lor B$.
2. Move every $\neg$ inwards until it stands directly before a letter, and remove double negations.
3. While some $\land$ is inside a $\lor$, spread the $\lor$ over it: $A \lor (B \land C)$ becomes $(A \lor B) \land (A \lor C)$. It works the same way with $A$ on the right.

### Worked example

If it rains or snows, the match is off. It is raining. Does it follow that the match is off? With $p$ for rain, $q$ for snow and $r$ for "the match is off", the premises are $(p \lor q) \to r$ and $p$.

1. The first premise becomes $\neg(p \lor q) \lor r$, then $(\neg p \land \neg q) \lor r$, then $(\neg p \lor r) \land (\neg q \lor r)$.
2. Add the other premise $p$ and the negated conclusion $\neg r$.
3. Now $p$ must be true and $r$ false. But then the clause $\neg p \lor r$ is false.

All of this cannot be true at once, so the entailment holds.

### What some connectives cannot say

With $\neg$ and any one of $\land$, $\lor$ and $\to$, you can write a formula for every truth table. Some other selections are too weak. [8] To prove this, look for an **invariant**: a property that single letters have, and that every allowed connective passes on from the parts to the whole. Then every formula you can build has it, and a table without it is out of reach.

Allow only $\land$ and $\lor$, and look at the row where every letter is false. Each of the two gives false when both of its sides are false. So every such formula is false in that row, and $p \to p$, which is always true, cannot be written. For other connectives, look at another row where all the letters have the same value, and ask whether every connective gives that value back. [8]

An invariant can also be about a count. In the table for two letters, a single letter is true in two of the four rows. $\neg$ swaps the true rows with the false ones, so it turns an even number of true rows into another even number. If all the connectives you allow keep the number even, a table with an odd number of true rows is out of reach. [9]

### The usual mistake

An assignment where the premises and the conclusion are all true does not prove an entailment. Another assignment may still make the premises true and the conclusion false. [4]$note$
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Proving Equivalences$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=61'),
    (2, $$Logic and Proof: Some Classical Principles$$, 'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#some-classical-principles'),
    (3, $$Mathematics for Computer Science: Validity and Satisfiability$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=59'),
    (4, $$forall x: Calgary, Entailment and validity$$, 'https://forallx.openlogicproject.org/html/Ch12.html#S4'),
    (5, $$forall x: Calgary, Validity, entailment and satisfiability$$, 'https://forallx.openlogicproject.org/html/Ch33.html#S3'),
    (6, $$forall x: Calgary, Conjunctive normal form$$, 'https://forallx.openlogicproject.org/html/Ch45.html#S3'),
    (7, $$Mathematics for Computer Science: The Algebra of Propositions$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=60'),
    (8, $$forall x: Calgary, Functional completeness$$, 'https://forallx.openlogicproject.org/html/Ch46.html'),
    (9, $$The Logic Notes (ANU): Functional Completeness$$, 'https://users.cecs.anu.edu.au/~jks/LogicNotes/functional-completeness.html')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('de-morgan-or', $card$De Morgan's laws: what is $\neg(A \lor B)$ equivalent to?$card$, $card$$\neg A \land \neg B$$card$, 'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#some-classical-principles'),
    ('satisfiable-formula', $card$When is a formula made of truth-value letters satisfiable?$card$, $card$When at least one choice of truth values makes it true.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=59'),
    ('entailment-definition', $card$What does it mean that some premises entail a conclusion?$card$, $card$Whenever all the premises are true, the conclusion is true too.$card$, 'https://forallx.openlogicproject.org/html/Ch12.html#S4'),
    ('spread-or-over-and', $card$How do you rewrite $A \lor (B \land C)$ so that $\land$ is on the outside?$card$, $card$$(A \lor B) \land (A \lor C)$$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=60'),
    ('invariant-of-connectives', $card$How does an invariant show that some connectives cannot express a truth table?$card$, $card$Every formula built with them has the invariant, but the table does not.$card$, 'https://forallx.openlogicproject.org/html/Ch46.html#S2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('de-morgan-mixed', 'entailment-by-unsatisfiability', 'implication-to-cnf', 'no-negation-from-and-or-implies', 'even-rows-invariant');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'quantifiers-and-variables', 2, $$Quantifiers and variables$$, $note$Letters for whole propositions cannot show why "Rex is a dog" follows from "every pet here is a dog" and "Rex is a pet here". For that, a formula has to speak about things. **Predicate logic** adds this to the connectives. It is also called first-order logic. [1]

### Predicates and quantifiers

A **predicate** is a statement with gaps to fill in. $P(x)$ might say "$x$ is red", and $R(x, y)$ might say "$x$ is taller than $y$". [1] [2] The things you talk about form the **domain**. In standard logic it has at least one member. Two **quantifiers** range over it: [3] [4]

- $\forall x\, P(x)$ says that every $x$ in the domain satisfies $P$.
- $\exists x\, P(x)$ says that at least one $x$ in the domain satisfies $P$. A member that does is called a **witness**. [13]

### Speaking about part of the domain

"Every $F$ is $G$" uses an implication, and "some $F$ is $G$" uses "and": [5]

$$
\forall x\, (F(x) \to G(x)) \qquad\qquad \exists x\, (F(x) \land G(x))
$$

$F(x)$ is often "$x$ is an element of the set or list $S$", written $x \in S$.

What if nothing is $F$? Then $F(x)$ is false for every $x$, so each implication is true. The first formula is **vacuously true**. The second is false, because it needs a thing that really is $F$. [6]

### An implication under ∃

$\exists x\, (F(x) \to G(x))$ does not say that some $F$ is $G$. Anything that is not $F$ makes the implication true, so it is already a witness. [5]

Now let $B$ be a statement that does not depend on $x$. It may itself be about the whole domain. Look at $\exists x\, (F(x) \to B)$. There are two cases:

- Something is not $F$. That thing is a witness, whatever $B$ says.
- Everything is $F$. Then any $x$ is a witness if $B$ is true, and there is none if $B$ is false.

So $\exists x\, (F(x) \to B)$ is equivalent to $(\forall x\, F(x)) \to B$. [7] If $B$ is $\forall x\, F(x)$ itself, both sides of that arrow say the same, so it can never fail. No cause is involved: one thing's being $F$ need not bring about $B$.

### Worked example

The domain is three pets: Mia, a sleeping cat, Tom, a cat that is awake, and Rex, a dog that is awake.

1. "Every cat is asleep" is false, because of Tom.
2. "Some cat is asleep" is true, with Mia as the witness.
3. "Every bird is asleep" is vacuously true, as there is no bird.
4. "Some bird is asleep" is false.
5. $\exists x\, (\mathrm{Bird}(x) \to \mathrm{Asleep}(x))$ is true. Even Rex is a witness, because he is not a bird.

### Free and bound variables

The **scope** of a quantifier is the part of the formula that it governs. In $\forall z\, F(z) \land G(z)$ it is only $F(z)$, by the usual convention in logic. [10] In $\forall z\, (F(z) \land G(z))$ the brackets make it both parts. [8] A place where a variable occurs is **bound** if it lies in the scope of a quantifier for that same variable. Otherwise it is **free**. One letter can be both: in $F(z) \land \forall z\, H(z, w)$, the first $z$ is free, the $z$ in $H(z, w)$ is bound, and $w$ is free. [9]

A formula says something about its free variables. A bound variable is only a placeholder, so you may rename it to a letter that is not yet in use. [10]

### The usual mistake

A **term** is an expression that stands for a thing, such as $4$ or $n + 1$. [11] To substitute a term for $x$ is to put it in every free place of $x$. Over the whole numbers, let $E(x)$ be $\exists n\, (x = 2n)$, "$x$ is even". Put $n + 1$ for $x$ without care, and you get $\exists n\, (n + 1 = 2n)$. That is simply true, with $n = 1$, and no longer says anything about a given $n$. The quantifier has **captured** the $n$ of the term. [12]

So first rename the bound variable to a new letter, and then substitute. This gives $\exists m\, (n + 1 = 2m)$, "$n + 1$ is even", where $n$ is still free.$note$
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$forall x: Calgary, Building blocks of FOL$$, 'https://forallx.openlogicproject.org/html/Ch23.html'),
    (2, $$forall x: Calgary, Many-placed predicates$$, 'https://forallx.openlogicproject.org/html/Ch25.html#S1'),
    (3, $$forall x: Calgary, Quantifiers$$, 'https://forallx.openlogicproject.org/html/Ch23.html#S4'),
    (4, $$forall x: Calgary, Domains$$, 'https://forallx.openlogicproject.org/html/Ch23.html#S5'),
    (5, $$forall x: Calgary, Common quantifier phrases$$, 'https://forallx.openlogicproject.org/html/Ch24.html#S1'),
    (6, $$forall x: Calgary, Empty predicates$$, 'https://forallx.openlogicproject.org/html/Ch24.html#S2'),
    (7, $$Logic and Proof: Counterexamples and Relativized Quantifiers$$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    (8, $$forall x: Calgary, Quantifiers and scope$$, 'https://forallx.openlogicproject.org/html/Ch24.html#S5'),
    (9, $$forall x: Calgary, Sentences and free variables$$, 'https://forallx.openlogicproject.org/html/Ch27.html#S3'),
    (10, $$Logic and Proof: The Universal Quantifier$$, 'https://leanprover-community.github.io/logic_and_proof/first_order_logic.html#the-universal-quantifier'),
    (11, $$Logic and Proof: Truth in a Model$$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#truth-in-a-model'),
    (12, $$Open Logic Project: Substitution$$, 'https://builds.openlogicproject.org/content/first-order-logic/syntax-and-semantics/substitution.pdf'),
    (13, $$forall x: Calgary, Validity, entailment and satisfiability$$, 'https://forallx.openlogicproject.org/html/Ch33.html#S3')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('every-f-is-g', $card$How do you write "every $F$ is $G$" in predicate logic?$card$, $card$$\forall x\, (F(x) \to G(x))$$card$, 'https://forallx.openlogicproject.org/html/Ch24.html#S1'),
    ('some-f-is-g', $card$How do you write "some $F$ is $G$" in predicate logic?$card$, $card$$\exists x\, (F(x) \land G(x))$$card$, 'https://forallx.openlogicproject.org/html/Ch24.html#S1'),
    ('quantifier-scope', $card$What is the scope of a quantifier?$card$, $card$The part of the formula that it governs.$card$, 'https://forallx.openlogicproject.org/html/Ch27.html#S2'),
    ('renaming-bound-variable', $card$In a formula, which kind of variable can you rename without changing the meaning, free or bound?$card$, $card$Bound, as long as the new letter is not already in use.$card$, 'https://leanprover-community.github.io/logic_and_proof/first_order_logic.html#the-universal-quantifier'),
    ('variable-capture', $card$In logic, what is variable capture?$card$, $card$You substitute a term, and one of its free variables ends up bound by a quantifier.$card$, 'https://builds.openlogicproject.org/content/first-order-logic/syntax-and-semantics/substitution.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('vacuous-truth-empty-list', 'find-the-free-variable', 'exists-with-implies', 'substitution-capture', 'exists-implies-forall');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'order-negation-counting', 3, $$Order, negation and counting$$, $note$Most statements in mathematics use several quantifiers: for every this there is a that. Three things then need care: the order of the quantifiers, how to deny such a statement, and how to count with it. As before, $\forall x$ means "for every $x$" and $\exists x$ means "there is an $x$".

### The order of quantifiers

Read a formula from left to right. What is chosen later may depend on what was chosen earlier, but not the other way round. [1] [2]

- $\forall x\, \exists y\, R(x, y)$: for each $x$ there is some $y$, perhaps a different one each time.
- $\exists y\, \forall x\, R(x, y)$: a single $y$, fixed first, works for every $x$.

Let $R(x, y)$ mean "guest $x$ sits on chair $y$". The first says that every guest has a chair. The second says that all the guests share one. The second always implies the first, but not the reverse. [3]

The same trap appears with numbers. Take an endless list $a_1, a_2, a_3, \dots$ of numbers. "For every $n$ there is a $b$ with $a_n < b$" is true of any list, because $b = a_n + 1$ will do. It says nothing about the list. "The list stays below one bound" is a real claim, and it needs $\exists b\, \forall n\, (a_n < b)$. A constant that must serve every $n$ has to be chosen before $n$. [1]

### Negating quantifiers

In classical logic, these pairs are equivalent: [4]

| Formula | Equivalent formula |
| --- | --- |
| $\neg \forall x\, A(x)$ | $\exists x\, \neg A(x)$ |
| $\neg \exists x\, A(x)$ | $\forall x\, \neg A(x)$ |
| $\neg \forall x\, (F(x) \to G(x))$ | $\exists x\, (F(x) \land \neg G(x))$ |
| $\neg \exists x\, (F(x) \land G(x))$ | $\forall x\, (F(x) \to \neg G(x))$ |

So a negation that moves inwards turns each $\forall$ into $\exists$ and each $\exists$ into $\forall$. The order stays as it was, and at the end the innermost statement is negated. The last two lines show that a restriction to the $F$s stays: "not every swan is white" means "some swan is not white".

### Worked example

"In every town there is a month when every day is dry." To deny it, go from left to right:

1. "In every town" becomes "in some town".
2. "There is a month" becomes "in every month".
3. "Every day is dry" becomes "some day is not dry".

The negation is: in some town, every month has a day that is not dry.

Now take "from some point on, the lamp is always on". With $n$ for the minutes, it says that there is an $N$ such that the lamp is on at every $n \ge N$. The negation is: for every $N$ there is an $n \ge N$ when the lamp is off. However long you wait, it will be off again at some time. It need not stay off.

### Counting with =

"At least one" is $\exists x\, P(x)$. "At most one" is the negation of "at least two". It says that any two things satisfying $P$ are the same thing, so it is also true when nothing satisfies $P$: [5]

$$
\forall x\, \forall y\, ((P(x) \land P(y)) \to x = y)
$$

"Exactly one" joins these two claims with "and". There is also a shorter way to write such counts: name the things that satisfy $P$, then say that whatever satisfies $P$ is one of them. For "exactly two", with $\neg(x = y)$ to make them different, this gives [6]

$$
\exists x\, \exists y\, (P(x) \land P(y) \land \neg(x = y) \land \forall z\, (P(z) \to (z = x \lor z = y)))
$$

For "exactly one", name a single thing instead of two. The last arrow must start from $P(z)$, because that is what shuts out everything else. Turned round, it would only repeat that the named things satisfy $P$.

To deny "exactly one", remember that it is an "and". The negation of an "and" says that at least one of the parts fails, without saying which.

### The usual mistake

The negation is not the opposite extreme. "Not everyone is asleep" does not mean "everyone is awake". It means that someone is awake. In the same way, the negation of "from some point on, always on" is not "from some point on, always off".$note$
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$forall x: Calgary, The order of quantifiers$$, 'https://forallx.openlogicproject.org/html/Ch25.html#S3'),
    (2, $$Mathematics for Computer Science: Order of Quantifiers$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=67'),
    (3, $$Mathematics for Computer Science: Validity for Predicate Formulas$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=69'),
    (4, $$Logic and Proof: Counterexamples and Relativized Quantifiers$$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    (5, $$forall x: Calgary, There are at most$$, 'https://forallx.openlogicproject.org/html/Ch26.html#S4'),
    (6, $$forall x: Calgary, There are exactly$$, 'https://forallx.openlogicproject.org/html/Ch26.html#S5')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('choice-may-depend', $card$In $\forall x\, \exists y\, R(x, y)$, may the $y$ be a different one for each $x$?$card$, $card$Yes, because it is chosen after $x$.$card$, 'https://forallx.openlogicproject.org/html/Ch25.html#S3'),
    ('quantifier-swap-direction', $card$Which of $\forall x\, \exists y\, R(x, y)$ and $\exists y\, \forall x\, R(x, y)$ implies the other?$card$, $card$$\exists y\, \forall x\, R(x, y)$ implies $\forall x\, \exists y\, R(x, y)$: one $y$ for all is also one for each.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=69'),
    ('negate-for-all', $card$What is $\neg \forall x\, P(x)$ equivalent to in classical logic?$card$, $card$$\exists x\, \neg P(x)$$card$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    ('negate-every-f-is-g', $card$What is the negation of "every $F$ is $G$"?$card$, $card$Some $F$ is not $G$.$card$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    ('at-most-one-allows-none', $card$Is "at most one thing satisfies $P$" true when nothing satisfies $P$?$card$, $card$Yes. It only excludes two or more.$card$, 'https://forallx.openlogicproject.org/html/Ch26.html#S4')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('one-key-every-door', 'bound-depends-on-n', 'negate-a-limit', 'exactly-one', 'not-exactly-one-meaning');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'counterexamples-and-domains', 4, $$Counterexamples and domains$$, $note$How do you show that a conclusion does not follow? You describe one small world where the premises are true and the conclusion is false. The same idea shows which hidden assumptions a piece of reasoning needs.

### Interpretations

A formula such as $\forall x\, P(x)$ is neither true nor false until you say what it is about. An **interpretation** chooses a domain, the collection of things that $x$ ranges over, and says what each predicate means there. [1] Premises **entail** a conclusion, written with the sign $\models$, if every interpretation that makes the premises true makes the conclusion true. [2]

A **countermodel** is an interpretation that makes all the premises true and the conclusion false. One is enough to refute an entailment. [3] Check both halves. An interpretation that makes a premise false shows nothing, and neither does one that makes the conclusion true.

### Splitting a quantifier

$\forall$ can be split over "and", and $\exists$ over "or": [4]

- $\forall x\, (A(x) \land B(x))$ is equivalent to $\forall x\, A(x) \land \forall x\, B(x)$.
- $\exists x\, (A(x) \lor B(x))$ is equivalent to $\exists x\, A(x) \lor \exists x\, B(x)$.

The other two combinations work in one direction only. $\forall x\, A(x) \lor \forall x\, B(x)$ entails $\forall x\, (A(x) \lor B(x))$. [5] And $\exists x\, (A(x) \land B(x))$ entails $\exists x\, A(x) \land \exists x\, B(x)$, since one thing with both properties serves for each. The reverse directions fail, as one countermodel shows.

### Worked example

The domain is two people. Ana plays chess and nothing else. Ben plays the piano and nothing else.

1. "Someone plays chess, and someone plays the piano" is true. "Someone plays both" is false. Two separate claims of existence may be about different things.
2. "Everyone plays chess or the piano" is true. "Everyone plays chess" is false, and so is "everyone plays the piano". Which side of the "or" is true may change from one person to the next.

### If nothing exists

Standard logic assumes that the domain has at least one member. [6] In an empty domain, $\forall x\, A(x)$ is vacuously true whatever $A(x)$ says, because there is nothing that could break it. And $\exists x\, A(x)$ is always false, because there is no example. [7]

To see whether an entailment needs the assumption, try it in the empty domain. It breaks there if the premises come out true and the conclusion false. For example, $\neg \exists x\, P(x) \models \forall x\, \neg P(x)$ survives, because both sides are true there.

### Relations

A **relation** is a predicate with two places. Some common properties, each for all $x$, $y$ and $z$ in the domain, are: [8] [9]

- **Reflexive:** $R(x, x)$.
- **Irreflexive:** never $R(x, x)$.
- **Symmetric:** if $R(x, y)$, then $R(y, x)$.
- **Transitive:** if $R(x, y)$ and $R(y, z)$, then $R(x, z)$.

The letters need not stand for different things: $z$ may be the same as $x$.

Symmetry and transitivity are implications. They make new links out of links that are already there, but they never supply a first one. So they say nothing about a thing that has no links at all. [10]

Now let $R$ be transitive and irreflexive, such as "$x$ ranks below $y$" in a firm. Start with someone, go to a person above, then to one above that, and so on. By transitivity, everyone you have passed ranks below everyone you reach later. If you met a person a second time, that person would rank below themselves, and irreflexivity forbids it. So the climb never comes back to anyone. In a finite firm it must therefore end, at someone with nobody above. [8] [11]

### The usual mistake

"Take some $y$ with $R(x, y)$" sounds harmless, but it claims that there is such a $y$. Whenever an argument says "take" or "choose", ask what guarantees that the thing exists.$note$
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Logic and Proof: Interpretations$$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#interpretations'),
    (2, $$forall x: Calgary, Validities, entailment and more$$, 'https://forallx.openlogicproject.org/html/Ch32.html#S1'),
    (3, $$forall x: Calgary, Validity, entailment and satisfiability$$, 'https://forallx.openlogicproject.org/html/Ch33.html#S3'),
    (4, $$Logic and Proof: Counterexamples and Relativized Quantifiers$$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    (5, $$Theorem Proving in Lean 4: Quantifiers and Equality, Exercises$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#Theorem-Proving-in-Lean-4--Quantifiers-and-Equality--Exercises'),
    (6, $$forall x: Calgary, Domains$$, 'https://forallx.openlogicproject.org/html/Ch23.html#S5'),
    (7, $$forall x: Calgary, Empty domains$$, 'https://forallx.openlogicproject.org/html/Ch36.html#S3'),
    (8, $$Logic and Proof: Order Relations$$, 'https://leanprover-community.github.io/logic_and_proof/relations.html#order-relations'),
    (9, $$Logic and Proof: Equivalence Relations and Equality$$, 'https://leanprover-community.github.io/logic_and_proof/relations.html#equivalence-relations-and-equality'),
    (10, $$Book of Proof: Solutions for Section 11.2, Exercise 15$$, 'https://richardhammack.github.io/BookOfProof/Main.pdf#page=358'),
    (11, $$Some Notes on Finite Sets: Proposition 2.15$$, 'https://arxiv.org/pdf/1509.02747v6#page=34')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('interpretation-fixes', $card$What does an interpretation of a formula in predicate logic fix?$card$, $card$The domain, and what each predicate means in it.$card$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#interpretations'),
    ('countermodel-definition', $card$What two things must a countermodel to an entailment do?$card$, $card$Make all the premises true and the conclusion false.$card$, 'https://forallx.openlogicproject.org/html/Ch33.html#S3'),
    ('quantifiers-that-split', $card$Over which connective does $\forall$ split into two equivalent halves, and over which does $\exists$?$card$, $card$$\forall$ over "and", $\exists$ over "or".$card$, 'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers'),
    ('transitive-definition', $card$When is a relation $R$ transitive?$card$, $card$When $R(x, y)$ and $R(y, z)$ together always give $R(x, z)$.$card$, 'https://leanprover-community.github.io/logic_and_proof/relations.html#order-relations'),
    ('irreflexive-definition', $card$When is a relation irreflexive?$card$, $card$When nothing is related to itself.$card$, 'https://leanprover-community.github.io/logic_and_proof/relations.html#order-relations')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('countermodel-exists-and', 'forall-over-or', 'empty-domain-inference', 'symmetric-transitive-not-reflexive', 'no-largest-means-infinite');
