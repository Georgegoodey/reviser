INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'logic-completeness-decidability';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'satisfiability-and-resolution', 0, $$Satisfiability and resolution$$, $note$Can all of these conditions be true together? Planning a timetable often comes down to this question. If the answer is yes, one solution proves it. If the answer is no, you need another kind of proof.

### Satisfiable and valid

Here a formula is built from letters such as $a$ and $b$ with $\neg$ (not), $\lor$ (or, where both may be true) and $\land$ (and). An **assignment** makes each letter true or false. Sort formulas by how many assignments make them true: [1]

| Name | True for | Example |
| --- | --- | --- |
| **valid** | every assignment | $a \lor \neg a$ |
| **satisfiable** | at least one assignment | $a \lor b$ |
| **unsatisfiable** | no assignment | $a \land \neg a$ |

The negation $\neg\varphi$ is true exactly where the formula $\varphi$ is false. Hence $\varphi$ is valid exactly when $\neg\varphi$ is unsatisfiable. [1]

With $n$ letters there are $2^n$ assignments, over a million for 20 letters. Trying them all soon takes too long. [2]

### Resolution

A **clause** joins letters and negated letters with $\lor$. One of them alone also counts. A clause is true if at least one of its parts is true. **Resolution** makes a new clause from two old ones. One contains a letter $x$ and the other contains $\neg x$. Drop $x$ from the first and $\neg x$ from the second, and join everything that is left with $\lor$. [3] If a part now appears twice, write it once.

For example, $a \lor b$ and $\neg b \lor \neg d$ give $a \lor \neg d$.

Why is this allowed? Take any assignment that makes both old clauses true. If $x$ is true, then $\neg x$ is false, so something else in the second clause is true. If $x$ is false, something else in the first clause is true. Either way, a part of the new clause is true. So each step **preserves truth**: an assignment that makes the given clauses true also makes every derived clause true.

### The empty clause

Resolving $x$ with $\neg x$ leaves nothing. This is the **empty clause**. It has no part that could be true, so every assignment makes it false. Now suppose that you derive it. An assignment that made all the given clauses true would also have to make it true. So there is no such assignment: together, the given clauses are unsatisfiable.

A derivation of the empty clause is a **refutation**. Resolution is **refutation complete**: every unsatisfiable set of clauses has one. [3]

### Worked example

Given are (1) $a \lor b$, (2) $a \lor \neg b$, (3) $\neg a \lor c$ and (4) $\neg a \lor \neg c$.

1. From (1) and (2), drop $b$ and $\neg b$. This gives (5) $a$.
2. From (3) and (4), drop $c$ and $\neg c$. This gives (6) $\neg a$.
3. From (5) and (6), drop $a$ and $\neg a$. This gives the empty clause.

No assignment makes (1) to (4) all true.

### Evidence for yes and for no

To check a satisfying assignment, work out the truth value of the formula once. That is quick, even if the assignment was hard to find. [6]

To check a refutation, go through the list. Is each clause given, or the result of resolving two earlier ones? Is the last one empty? You need not know or trust how the list was found. But the list can be extremely long. In some families of formulas, each made of clauses joined with $\land$, the length of the shortest refutation grows faster than any fixed power of the length of the formula. [5]

Would some other kind of evidence for "unsatisfiable" always be both short and quick to check? Short means that its length is bounded by a fixed power of the length of the formula. No such evidence is known. Whether it exists is an open problem, written as "does NP equal coNP?" NP contains the yes-or-no questions for which every yes has such evidence, and coNP those for which every no has it. [4] [5]

### The usual mistake

One step removes **one** letter. From $a \lor b$ and $\neg a \lor \neg b$ you cannot get the empty clause by dropping both letters at once. Dropping $a$ leaves $b \lor \neg b$, which says nothing. Indeed both clauses are true when $a$ is true and $b$ is false.$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: Validity and Satisfiability$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=59'),
    (2, $$Stanford Encyclopedia of Philosophy: Automated Reasoning, SAT Solvers$$, 'https://plato.stanford.edu/entries/reasoning-automated/#SATSol'),
    (3, $$Stanford Encyclopedia of Philosophy: Automated Reasoning, Resolution$$, 'https://plato.stanford.edu/entries/reasoning-automated/#Res'),
    (4, $$Stanford Encyclopedia of Philosophy: Computational Complexity Theory, NP and coNP$$, 'https://plato.stanford.edu/entries/computational-complexity/#NPcoNP'),
    (5, $$Stanford Encyclopedia of Philosophy: Computational Complexity Theory, Proof Complexity$$, 'https://plato.stanford.edu/entries/computational-complexity/#ProCom'),
    (6, $$Stanford Encyclopedia of Philosophy: Computational Complexity Theory, Deterministic and Non-deterministic Models$$, 'https://plato.stanford.edu/entries/computational-complexity/#DetNonDetModCom')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('validity-by-negation', $card$A program can only test whether a formula is satisfiable. How do you use it to test whether a formula is valid?$card$, $card$Give it the negation. The formula is valid exactly when its negation is unsatisfiable.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=59'),
    ('clause-in-logic', $card$In logic, what is a clause?$card$, $card$Letters and negated letters joined by "or".$card$, 'https://plato.stanford.edu/entries/reasoning-automated/#Res'),
    ('resolution-removes-one-letter', $card$On how many letters does a single resolution step act?$card$, $card$Exactly one. It is dropped from one clause, and its negation from the other.$card$, 'https://plato.stanford.edu/entries/reasoning-automated/#Res'),
    ('refutation-complete', $card$What does it mean that resolution is refutation complete?$card$, $card$From every unsatisfiable set of clauses, it can derive the empty clause.$card$, 'https://plato.stanford.edu/entries/reasoning-automated/#Res')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('satisfiable-versus-valid', 'resolution-single-step', 'empty-clause-meaning', 'trust-checked-refutation', 'sat-certificates-asymmetry');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'proofs-and-models', 1, $$Proofs and models$$, $note$What can be derived from given axioms? That is a question about proofs. In which situations do the axioms hold? That is a question about truth. Two theorems connect them.

### Two signs

A **theory** $T$ is given by a set of sentences, its **axioms**. The sentences belong to **first-order logic**: they use "and", "or", "not", "for all" and "there is", where "all" means all objects, not all sets of objects. A **structure** is a collection of objects with a meaning for each symbol. It is a **model** of $T$ if all axioms of $T$ are true in it.

- $T \vdash \varphi$: there is a derivation of the sentence $\varphi$ from $T$, a finite formal proof. We say that $T$ proves $\varphi$.
- $T \models \varphi$: $\varphi$ is true in **every** model of $T$.

With a line through it, as in $T \nvdash \varphi$, a sign says "not". **Soundness** says that $T \vdash \varphi$ implies $T \models \varphi$. **Completeness** of first-order logic says the reverse: whatever is true in every model of $T$ has a derivation from $T$. [1]

### What one model shows

By soundness, a sentence that $T$ proves is true in every model of $T$. So **one** model of $T$ in which $\varphi$ is false rules out every derivation of $\varphi$. This needs soundness only, not completeness. It does not show that $T$ proves the negation $\neg\varphi$, because $\varphi$ may be true in another model of $T$. [1]

### Consistent theories

$T$ is **inconsistent** if it proves some sentence and also its negation. In classical logic, **every** sentence can then be derived from $T$, even one that has nothing to do with the contradiction. [2] Otherwise $T$ is **consistent**. Completeness can also be put like this: every consistent theory has a model. [1]

### Complete theories

A theory $T$ is **complete** if it settles every sentence of its language: for each $\varphi$, it proves $\varphi$ or proves $\neg\varphi$. [3] This is a property of one theory, and differs from the completeness of the logic. To show that $T$ is **not** complete, find a sentence that is true in one model of $T$ and false in another. Then $T$ proves neither the sentence nor its negation.

A complete theory can still have many models, even of different sizes. They only have to agree on every sentence. For example, take all the sentences with $<$ that are true of the real numbers. They form a complete theory, and the fractions with their usual order are a model of it too. Yet the fractions can be put in an endless list, and the real numbers cannot. [4] [5]

### Worked example

Let $F(x, y)$ mean that $x$ is a friend of $y$. There are two axioms: nobody is their own friend, and if $F(x, y)$, then $F(y, x)$. Is the sentence "everyone has a friend" settled?

1. Two people who are friends of each other: both axioms are true, and so is the sentence.
2. Two people who are not friends: both axioms are true, but the sentence is false.

So neither the sentence nor its negation can be derived. The theory is consistent, because a contradiction would have to be true in its models. But it is not complete.

### Translating one theory into another

Suppose that the basic words of a theory $S$ can be defined in the language of a theory $T$, so that every theorem of $S$ becomes a theorem of $T$. Then $S$ is **interpretable** in $T$. [6] For example, if $T$ is about an order $\leq$, you can define $x < y$ as "$x \leq y$ and $x \neq y$".

Let the translation keep "not" as "not". Then a contradiction in $S$ would become a contradiction in $T$. So if $T$ is consistent, $S$ is consistent too. [6] The guarantee runs in this direction only, and it has an "if": whether $T$ is consistent is left open.

### The usual mistake

"$T$ does not prove $\varphi$" is not the same as "$T$ proves $\neg\varphi$". An incomplete theory can be silent about $\varphi$.$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Stanford Encyclopedia of Philosophy: Classical Logic, Meta-theory$$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    (2, $$Stanford Encyclopedia of Philosophy: Classical Logic, Deduction$$, 'https://plato.stanford.edu/entries/logic-classical/#Ded'),
    (3, $$Open Logic Project: Incompleteness, Definitions$$, 'https://builds.openlogicproject.org/content/incompleteness/introduction/definitions.pdf'),
    (4, $$Open Logic Project: The Theory of a Structure$$, 'https://builds.openlogicproject.org/content/model-theory/basics/theory-of-m.pdf'),
    (5, $$Open Logic Project: Dense Linear Orders$$, 'https://builds.openlogicproject.org/content/model-theory/basics/dlo.pdf'),
    (6, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, Some Formalized Theories$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#SomForThe')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('completeness-of-logic', $card$What does the completeness of first-order logic say about a sentence that is true in every model of a theory?$card$, $card$It can be derived from the theory.$card$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    ('consistent-theory-has-model', $card$What does completeness of first-order logic guarantee for every consistent theory?$card$, $card$It has a model.$card$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    ('complete-theory-models-agree', $card$For every sentence of its language, a consistent theory proves the sentence or its negation. What do all its models have in common?$card$, $card$Exactly the same sentences of that language are true in them.$card$, 'https://builds.openlogicproject.org/content/model-theory/basics/theory-of-m.pdf'),
    ('interpretable-theory', $card$When is a theory $S$ interpretable in a theory $T$?$card$, $card$When the basic notions of $S$ can be defined in $T$ so that theorems of $S$ become theorems of $T$.$card$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#SomForThe')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('countermodel-rules-out-derivation', 'inconsistent-theory-proves-everything', 'linear-order-theory-not-complete', 'interpretation-relative-consistency');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'compactness-and-model-size', 2, $$Compactness and the size of models$$, $note$You write axioms to describe something, such as the natural numbers. Do they describe only that? In first-order logic, where "for all" and "there is" speak about objects, often not. A **structure** is a collection of objects with a meaning for each symbol. A **model** of a set of sentences is a structure in which all of them are true.

### Compactness

The **compactness theorem** says: if every finite part of a set $T$ of first-order sentences has a model, then $T$ as a whole has a model. [1]

The reason is that proofs are finite. Suppose that $T$ had no model. Then a contradiction could be derived from $T$, because every consistent set has a model. That derivation uses only finitely many sentences of $T$. So this finite part would have no model either. [1] [2]

The finite parts may all have different models, and none of these has to be a model of $T$. A model of $T$ may have to be larger.

### The method

To show that $T$ has a model that you did not plan for: [1]

1. Add infinitely many sentences that together describe the unwanted thing. Often they use a **constant**, a new name for one element.
2. Check that each finite part of the larger set has a model.
3. By compactness, the whole larger set has a model. It is a model of $T$, and it contains the unwanted thing.

$T$ itself may be infinite, so writing more axioms does not help.

### Worked example

A **graph** has points, some of them joined by edges. It is **connected** if you can walk from any point to any other in finitely many steps. Is there a set $T$ of first-order sentences about points and edges whose models are exactly the connected graphs?

1. Add two new constants $c$ and $d$, and for each $n$ the sentence "no walk of at most $n$ steps leads from $c$ to $d$".
2. A finite part contains only finitely many of these. Let $k$ be the largest $n$ in it, or 0 if it has none. Draw a path with $k + 1$ edges, and call its ends $c$ and $d$. This graph is connected, so $T$ is true in it. The added sentences are true too.
3. So the whole set has a model. No finite walk leads from its $c$ to its $d$.

This model of $T$ is not connected, so no such $T$ exists. [6]

### Extra elements still obey the axioms

Take all first-order sentences about $+$ and $\cdot$ that are true in $\mathbb{N}$, the natural numbers 0, 1, 2 and so on. Besides $\mathbb{N}$, this set has **non-standard** models. They contain extra elements, which are not the value of any **numeral**, that is, of any of the names 0, 1, 2 and so on. [3] But every one of the sentences is still true there. So whatever such a sentence says of all numbers also holds for the extra elements. For example, each of them is even or odd.

### Small models of large things

A set is **countable** if its elements can be put in a finite or endless list: first, second, third and so on. Otherwise it is **uncountable**. By the **Löwenheim–Skolem theorem**, every consistent set of first-order sentences, in a language with countably many symbols, has a countable model. [2] [4]

**ZFC** is the usual list of axioms for set theory. It proves that some sets are uncountable. If ZFC is consistent, it has a countable model $M$ all the same. [4] This is possible because, in a model, "there is" means: there is **among the elements of this model**. [5]

For a small case, take "there is a $y$ with $y + y = 6$". It is true in $\mathbb{N}$, but false in the structure of the even numbers alone, because 3 is missing. Likewise, "there is no list of this set" is true in $M$ if no element of $M$ is such a list. Seen from outside, a list can exist. [5]

### The usual mistake

The same sentence can say different things in different models, because "for all" and "there is" cover only what the model contains.$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Logic Project: The Compactness Theorem$$, 'https://builds.openlogicproject.org/content/first-order-logic/completeness/compactness.pdf'),
    (2, $$Stanford Encyclopedia of Philosophy: Classical Logic, Meta-theory$$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    (3, $$Open Logic Project: Non-Standard Models$$, 'https://builds.openlogicproject.org/content/model-theory/models-of-arithmetic/non-standard-models.pdf'),
    (4, $$Open Logic Project: The Löwenheim-Skolem Theorem$$, 'https://builds.openlogicproject.org/content/first-order-logic/completeness/downward-ls.pdf'),
    (5, $$Stanford Encyclopedia of Philosophy: Skolem's Paradox, A Generic Solution$$, 'https://plato.stanford.edu/entries/paradox-skolem/#2.2'),
    (6, $$Anton Freund: An Introduction to Mathematical Logic, Exercise 2.4.3$$, 'https://arxiv.org/pdf/2310.09921v2#page=24')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('unsatisfiable-finite-part', $card$A set of first-order sentences has no model. Why must some finite part of it have no model either?$card$, $card$A contradiction can be derived from the set, and a derivation uses only finitely many sentences.$card$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    ('non-standard-number', $card$In a model of the true sentences about the natural numbers, what is a non-standard element?$card$, $card$One that is not the value of any of the numerals 0, 1, 2 and so on.$card$, 'https://builds.openlogicproject.org/content/model-theory/models-of-arithmetic/non-standard-models.pdf'),
    ('lowenheim-skolem-countable', $card$What does the Löwenheim–Skolem theorem say about a consistent set of first-order sentences with countably many symbols?$card$, $card$It has a countable model.$card$, 'https://builds.openlogicproject.org/content/first-order-logic/completeness/downward-ls.pdf'),
    ('quantifiers-range-over-model', $card$In logic, over which objects does "there is" range when you evaluate a sentence in a model?$card$, $card$Over the elements of that model only.$card$, 'https://plato.stanford.edu/entries/paradox-skolem/#2.2')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('compactness-statement-use', 'nonstandard-element-from-compactness', 'finiteness-not-first-order', 'countable-model-of-set-theory');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'decidable-and-semi-decidable', 3, $$Decidable and semi-decidable$$, $note$To show that a program can answer every question of some kind, you write the program. To show that none can, you need an argument about all programs at once.

### Two kinds of answer

Let $S$ be a set of things that a program can take as input, such as numbers, sentences or other programs. The **complement** of $S$ is everything of this kind that is not in $S$.

- $S$ is **decidable** if some program stops on every input and says correctly whether it is in $S$. [1]
- $S$ is **semi-decidable** if some program stops and says yes on every member of $S$, and never stops on anything else. [2]

With the second kind of program, every member gets its yes after finitely many steps. But there need not be a limit, known in advance, on how many. So while the program is still running, you cannot tell a slow member from a non-member. Waiting longer never turns silence into a no.

### Two searches make a decision

Suppose that both $S$ and its complement are semi-decidable. Run the two programs side by side, one step of each in turn. One of them must stop, and then you know the answer. So $S$ is decidable. [3]

Read the other way, this gives a useful test. **If $S$ is semi-decidable but not decidable, its complement is not semi-decidable.** [3]

### The halting problem

Does program $p$ stop when it runs on input $x$? This is the **halting problem**. It is semi-decidable: run $p$ on $x$ and say yes if it stops. [5] It is not decidable. [4]

To see why, suppose that some program always stopped with the correct answer. Then you could build a program $C$ that does the contrary. Given the code of any program $p$, $C$ asks for the verdict on "$p$ running on its own code". If the verdict is "stops", $C$ runs for ever. If it is "runs for ever", $C$ stops. Now give $C$ its own code. Whatever the verdict on $C$ is, $C$ does the opposite, so the verdict is wrong. This works against **every** program that claims to solve the halting problem, however it is written. [4]

### Reductions

A **reduction** from a problem $A$ to a problem $B$ is a computable way to turn each question of $A$ into a question of $B$ with the same answer. [5] Then a program for $B$ would also solve $A$. So if $A$ is undecidable, $B$ is undecidable too. In the same way, if $B$ is semi-decidable, so is $A$.

To prove that a new problem is undecidable, reduce a **known undecidable problem to the new one**.

### Worked example

Is it decidable whether a program stops on the input 0?

1. Take any question of the halting problem: a program $p$ and an input $x$.
2. Write a program $q$ that ignores its own input and runs $p$ on $x$.
3. Then $q$ stops on 0 exactly when $p$ stops on $x$.

So a program that decides "stops on 0" would solve the halting problem. There is no such program.

### Valid sentences

A first-order sentence is **valid** if it is true in every **structure**, that is, in every collection of objects with a meaning for its symbols. The valid sentences are exactly those that have a proof, and a program can go through all proofs one by one. So validity is semi-decidable. But it is not decidable, as the halting problem can be reduced to it. [6] By the test above, the sentences that are **not** valid are not semi-decidable. Trying out finite structures is not enough: some sentences are false only in infinite structures. [7]

### The usual mistake

A reduction in the wrong direction does not show that a problem is undecidable. If you turn the new problem into the halting problem, you show only that the new one is no harder. That is true of easy problems too.$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Logic Project: Computable Sets$$, 'https://builds.openlogicproject.org/content/computability/computability-theory/computable-sets.pdf'),
    (2, $$Open Logic Project: Equivalent Definitions of Computably Enumerable Sets$$, 'https://builds.openlogicproject.org/content/computability/computability-theory/equiv-ce-defs.pdf'),
    (3, $$Open Logic Project: Computably Enumerable Sets not Closed under Complement$$, 'https://builds.openlogicproject.org/content/computability/computability-theory/complement-ce.pdf'),
    (4, $$Open Logic Project: The Halting Problem$$, 'https://builds.openlogicproject.org/content/computability/computability-theory/halting-problem.pdf'),
    (5, $$Open Logic Project: Reducibility$$, 'https://builds.openlogicproject.org/content/computability/computability-theory/reducibility.pdf'),
    (6, $$Open Logic Project: The Decision Problem is Unsolvable$$, 'https://builds.openlogicproject.org/content/turing-machines/undecidability/unsolvability-decision-problem.pdf'),
    (7, $$Open Logic Project: Expressing the Size of Structures$$, 'https://builds.openlogicproject.org/content/first-order-logic/models-theories/size-of-structures.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('decidable-set', $card$When is a set decidable?$card$, $card$When some program stops on every input and says correctly whether it is in the set.$card$, 'https://builds.openlogicproject.org/content/computability/computability-theory/computable-sets.pdf'),
    ('decidable-from-two-searches', $card$How do you get a program that decides a set from one that confirms its members and one that confirms its non-members?$card$, $card$Run both side by side. One of them must stop.$card$, 'https://builds.openlogicproject.org/content/computability/computability-theory/complement-ce.pdf'),
    ('halting-problem-question', $card$Which question does the halting problem ask?$card$, $card$Whether a given program ever stops on a given input.$card$, 'https://builds.openlogicproject.org/content/computability/computability-theory/halting-problem.pdf'),
    ('reduction-definition', $card$What is a reduction from a problem $A$ to a problem $B$?$card$, $card$A computable way to turn each question of $A$ into a question of $B$ with the same answer.$card$, 'https://builds.openlogicproject.org/content/computability/computability-theory/reducibility.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('semi-decision-no-answer-yet', 'halting-diagonal-program', 'reduction-direction', 'satisfiable-not-semi-decidable');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'deciding-a-theory', 4, $$Which theories can be decided$$, $note$Could a program find out for you whether a given sentence follows from some axioms? For some theories it can, and for others it provably cannot. All sentences here are **first-order**: "for all" and "there is" speak about objects such as numbers, not about sets of them.

### Listing the theorems

A theory $T$ **proves** a sentence if there is a formal proof of it from the axioms of $T$. Suppose that a program can list the axioms. Then a program can also list all proofs from $T$, one by one. [1] So if $T$ proves $\varphi$, a search will find the proof. If it does not, this search runs for ever.

Now let $T$ also be **consistent** and **complete**: for every $\varphi$, it proves either $\varphi$ or its negation $\neg\varphi$, and never both. Then watch the list for **either** of the two. One must turn up, and it gives the answer. So $T$ is **decidable**: a program can tell for every sentence whether $T$ proves it. [2]

### Arithmetic with addition only

Let $\mathbb{N}$ be the natural numbers 0, 1, 2 and so on. Some program decides the truth in $\mathbb{N}$ of every first-order sentence with $+$, $<$, $=$, 0 and 1. This is called **Presburger arithmetic**. [3] Multiplying by a fixed number is allowed, because it is short for adding: $3x$ means $x + x + x$. [4] A variable times a variable is not allowed, not even $y \cdot y$.

So the program can decide $\exists x\, \exists y\, (3x = 5y + 1)$, which says that there are such $x$ and $y$. ($\exists x$ means "there is an $x$", and $\forall x$ means "for all $x$".) The sentence is true: take $x = 2$ and $y = 1$. The sentence $\exists y\, (y \cdot y = 5)$ is outside its reach.

### Arithmetic with multiplication

With both $+$ and $\cdot$, a formula about $\mathbb{N}$ can say that a given program stops on a given input. [5] No program can decide that for all programs and inputs. So no program decides the truth of all such sentences about $\mathbb{N}$. [1]

Multiplication is not always fatal. For the real numbers $\mathbb{R}$ with $+$ and $\cdot$, there is such a program. [6]

### Carrying the result over

Let $B$ be a part of a larger structure $A$, with the same operations. Suppose that some formula $D(x)$ is true in $A$ of exactly the elements of $B$. Then every sentence about $B$ can be rewritten as one about $A$: "for all $x$" becomes "for all $x$ with $D(x)$", and "there is an $x$" becomes "there is an $x$ with $D(x)$". A program that decides the sentences about $A$ would then decide those about $B$. [7]

**Worked example.** Let $A$ be the integers $\mathbb{Z}$, which include the negative numbers, and $B$ be $\mathbb{N}$. An integer is at least 0 exactly when it is a sum of four squares of integers, and a formula with $+$ and $\cdot$ can say that. For instance, $7 = 2^2 + 1^2 + 1^2 + 1^2$. As no program decides the sentences about $\mathbb{N}$, none decides those about $\mathbb{Z}$. [7]

Read backwards: if the sentences about $A$ can be decided and those about $B$ cannot, then **no formula** in the language of $A$ is true of exactly the elements of $B$. That $B$ is a part of $A$ does not help.

### All true sentences as a theory

**True arithmetic** is the set of all sentences with $+$ and $\cdot$ that are true in $\mathbb{N}$. It is consistent. It is also complete, since each sentence or its negation is true. If a program could list axioms for it, it would be decidable, by the first method above. It is not. So no program can list axioms for true arithmetic. [1]

The same reasoning gives the **first incompleteness theorem**. A theory is not complete if it is consistent, a program can list its axioms, and it proves enough simple facts about $+$ and $\cdot$ to follow any computation. Such a theory is never decidable, so it cannot be complete. [1]

### The usual mistake

An incomplete theory need not be undecidable. Incomplete means that at least one sentence is left open. Undecidable means that no single program answers for all sentences. Some theories are incomplete and still decidable. [8]$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Logic Project: Undecidability and Incompleteness$$, 'https://builds.openlogicproject.org/content/incompleteness/introduction/undecidability.pdf'),
    (2, $$Open Logic Project: Axiomatizable Complete Theories are Decidable$$, 'https://builds.openlogicproject.org/content/incompleteness/theories-computability/complete-decidable.pdf'),
    (3, $$Carnegie Mellon University: Presburger Arithmetic is Decidable$$, 'https://www.cs.cmu.edu/~cdm/pdf/86-Presburger-autom.pdf#page=21'),
    (4, $$Carnegie Mellon University: Presburger Arithmetic, Multiplication by a Constant$$, 'https://www.cs.cmu.edu/~cdm/pdf/86-Presburger-autom.pdf#page=20'),
    (5, $$Open Logic Project: The Undefinability of Truth$$, 'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/tarski-thm.pdf'),
    (6, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, Some Formalized Theories$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#SomForThe'),
    (7, $$Bjorn Poonen: Undecidability in Number Theory$$, 'https://math.mit.edu/~poonen/papers/h10_notices.pdf'),
    (8, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, The Undecidability Results$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#UndRes')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('decidable-theory', $card$When is a theory decidable?$card$, $card$When a program can tell, for every sentence of its language, whether the theory proves it.$card$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#UndRes'),
    ('listing-theorems', $card$A program can list the axioms of a theory. What else can a program then list?$card$, $card$All proofs from these axioms, and so all theorems.$card$, 'https://builds.openlogicproject.org/content/incompleteness/introduction/undecidability.pdf'),
    ('addition-only-arithmetic', $card$For the natural numbers with addition but without multiplication, can a program decide which first-order sentences are true?$card$, $card$Yes. This is Presburger arithmetic.$card$, 'https://www.cs.cmu.edu/~cdm/pdf/86-Presburger-autom.pdf#page=21'),
    ('true-arithmetic', $card$What is true arithmetic?$card$, $card$The set of all first-order sentences with $+$ and $\cdot$ that are true in the natural numbers.$card$, 'https://builds.openlogicproject.org/content/incompleteness/introduction/definitions.pdf'),
    ('naturals-among-integers', $card$A formula with $+$ and $\cdot$ can pick out the natural numbers among the integers. What does it say about $x$?$card$, $card$That $x$ is a sum of four squares of integers.$card$, 'https://math.mit.edu/~poonen/papers/h10_notices.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('complete-axiomatised-theory-decidable', 'sentence-in-linear-arithmetic', 'integers-not-definable-in-reals', 'true-arithmetic-escapes-incompleteness');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'incompleteness', 5, $$Incompleteness, consistency and truth$$, $note$Could one list of axioms settle every question about the natural numbers without contradicting itself? The incompleteness theorems say no, for every list that a program can produce. Keep three things apart: what a theory proves, whether it is consistent, and what is true.

### The theories

**Peano arithmetic**, or PA, is the usual first-order theory of the natural numbers $\mathbb{N}$. Its axioms describe "plus one", $+$ and $\cdot$, and include every instance of induction: what holds for 0, and passes from each number to the next, holds for all. There are infinitely many axioms, but a program can recognise them, and so list them. All of them are true in $\mathbb{N}$. [1]

A theory is **consistent** if it never proves both a sentence and its negation. A **model** of a theory is a structure in which its axioms are true. So $\mathbb{N}$ is a model of PA.

### The first theorem

Let $T$ be a consistent theory in the language of arithmetic that contains PA and whose axioms a program can list. Then some sentence is left open: $T$ proves neither the sentence nor its negation. [2]

Proofs and sentences can be coded as numbers. So a formula of arithmetic can say "this number codes a proof from $T$ of that sentence". [9] With such a formula one builds a sentence $G$, the **Gödel sentence** of $T$. $T$ itself proves that $G$ is equivalent to "$T$ does not prove $G$". If $T$ is consistent, it does not prove $G$. And so $G$ is true in $\mathbb{N}$. If all axioms of $T$ are true in $\mathbb{N}$, $T$ does not prove $\neg G$ either. Some other consistent theories do prove $\neg G$, and then a different sentence is open. [2]

"Unprovable" always refers to one theory. You may add an open sentence as a new axiom, and then it is provable at once. But if the larger theory is consistent, it meets the same conditions, so it leaves a sentence of its own open. No such extension ever closes all gaps. [3]

### Why complete logic does not help

First-order logic is called complete because everything that is true in **all** models of a theory can be proved from it. [4] A theory is called complete if it settles **every** sentence. [1] These are two different claims. A sentence that $T$ leaves open is true in some models of $T$ and false in others. [5] So the logic never promised a proof of it.

### The second theorem

"PA is consistent" can also be written as a sentence of arithmetic: no number codes a proof of $0 = 1$ from PA. If PA is consistent, it does **not** prove this sentence. [6]

### Worked example: consistent but false

Let $T$ be consistent, and suppose that it does not prove $\varphi$. Then you can add $\neg\varphi$ as an axiom, and the result is still consistent. For if $T$ and $\neg\varphi$ together gave a contradiction, $T$ alone would prove $\varphi$. [7]

Apply this to PA and its Gödel sentence $G$, taking PA to be consistent.

1. PA does not prove $G$, so PA with the axiom $\neg G$ is consistent.
2. But $G$ is true in $\mathbb{N}$, so the new axiom is false there. $\mathbb{N}$ is not a model of the new theory.
3. Every consistent theory has a model. [4] Here each model must contain extra elements besides 0, 1, 2 and so on. [5]

The same works for any true sentence that PA does not prove.

### Truth and proof

A formula of arithmetic can pick out the sentences that $T$ proves: it says "some number codes a proof of this sentence". [9] But **no** formula of arithmetic picks out the sentences that are true in $\mathbb{N}$. This is **Tarski's theorem**. [8] So for no theory whose axioms a program can list are "provable" and "true" the same. If such a theory proves only truths, then the truths must reach further than the proofs.

### The usual mistake

Consistent does not mean true. A consistent theory may contain a false axiom about $\mathbb{N}$, and the axiom does not become true by being added.$note$
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Logic Project: Incompleteness, Definitions$$, 'https://builds.openlogicproject.org/content/incompleteness/introduction/definitions.pdf'),
    (2, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, The First Incompleteness Theorem$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#FirIncTheCom'),
    (3, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, Some Formalized Theories$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#SomForThe'),
    (4, $$Stanford Encyclopedia of Philosophy: Classical Logic, Meta-theory$$, 'https://plato.stanford.edu/entries/logic-classical/#MetThe'),
    (5, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, Incompleteness and Non-standard Models$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#IncNonStaMod'),
    (6, $$Open Logic Project: The Second Incompleteness Theorem$$, 'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/second-incompleteness-thm.pdf'),
    (7, $$Open Logic Project: Derivability and Consistency$$, 'https://builds.openlogicproject.org/content/first-order-logic/natural-deduction/provability-consistency.pdf'),
    (8, $$Open Logic Project: The Undefinability of Truth$$, 'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/tarski-thm.pdf'),
    (9, $$Stanford Encyclopedia of Philosophy: Gödel's Incompleteness Theorems, Arithmetization of the Formal Language$$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#AriForLan')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('godel-sentence', $card$What is the Gödel sentence of a theory $T$ equivalent to, provably in $T$?$card$, $card$"$T$ does not prove this very sentence."$card$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#FirIncTheCom'),
    ('second-incompleteness', $card$What does the second incompleteness theorem say about Peano arithmetic?$card$, $card$If it is consistent, it does not prove the sentence of arithmetic that says so.$card$, 'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/second-incompleteness-thm.pdf'),
    ('coding-proofs', $card$How can a formula about numbers say something about proofs?$card$, $card$Sentences and proofs are coded as numbers.$card$, 'https://plato.stanford.edu/entries/goedel-incompleteness/#AriForLan'),
    ('tarski-truth', $card$What does Tarski's theorem say about the true sentences of arithmetic?$card$, $card$No formula of arithmetic picks out exactly these sentences.$card$, 'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/tarski-thm.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('complete-logic-incomplete-theory', 'adding-the-godel-sentence', 'pa-plus-its-own-inconsistency', 'truth-undefinable-provability-definable');
