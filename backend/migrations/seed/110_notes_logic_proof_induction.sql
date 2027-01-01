INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'logic-proof-induction';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'natural-deduction', 0, $$Natural deduction$$, $note$In a formal proof, every line is an assumption or follows from earlier lines by a fixed rule. [1] So you can check the proof line by line, without knowing what the statements are about. **Natural deduction** is a system of such rules.

### Valid steps

Letters such as $A$ and $B$ stand for statements. $\neg A$ means "not $A$" and is the **negation** of $A$. $A \land B$ means "$A$ and $B$", and $A \lor B$ means "$A$ or $B$, or both". $A \to B$ means "if $A$ then $B$", and is called an **implication**. [2]

A step leads from some statements, the **premises**, to a conclusion. It is **valid** if there is no case in which all premises are true and the conclusion is false. A single such case is a **counterexample**, and makes the step invalid. [3] These steps are valid:

- **Modus ponens:** from $A \to B$ and $A$, infer $B$. [2]
- **Modus tollens:** from $A \to B$ and $\neg B$, infer $\neg A$. [4]
- **Disjunctive syllogism:** from $A \lor B$ and the negation of one part, infer the other part. [4]
- From $A \land B$, infer either part. From $A$, infer $A \lor B$, whatever $B$ says. [2]

An "if" cannot be read backwards. "If a shape is a square, it has four sides" is true. A long, thin rectangle also has four sides, but it is not a square. So knowing $A \to B$ and its second part $B$ does not give you $A$.

### Introducing and eliminating

An **introduction rule** says how to prove a statement with a certain symbol. An **elimination rule** says how to use one. Modus ponens is the elimination rule for $\to$. [2]

**To prove** $A \to B$, assume $A$ for the time being, and **derive** $B$, which means: reach it by the rules. Then **discharge** the assumption: the conclusion $A \to B$ no longer depends on $A$. From then on, you may not use the assumption, or any line derived under it. Those lines were only shown to hold if $A$ does. [7]

**To use** $A \lor B$, remember that you do not know which part is true. To reach a conclusion $C$ you need two derivations: one of $C$ from $A$, and one of $C$ from $B$. Then $C$ holds either way. This is **proof by cases**. [2]

**To use "there is"**, for example "there is a thing with property $P$", give the thing a name and reason about it. Its property $P$ is all you know about it. So the name must be new: it may not appear in the "there is" statement itself, or in any assumption still in force. The final conclusion may not mention it either. [5] A name that already stands for something would bring along facts that you were never given about the new thing.

### Worked example

Here is a proof of $(A \lor B) \to (B \lor A)$.

1. Assume $A \lor B$.
2. First case: assume $A$. Then $B \lor A$ follows, because $A$ is one of its parts.
3. Second case: assume $B$. Then $B \lor A$ follows for the same reason.
4. Both cases end in $B \lor A$, so it follows from line 1. The assumptions of the two cases are discharged.
5. Discharge line 1. This gives $(A \lor B) \to (B \lor A)$.

No assumption is left, so the last line has been proved outright. Such a statement is a **theorem**. [6]

### The usual mistake

It is easy to carry a result out of the place where it was proved. Suppose you assume that a number can be divided by 4, and derive that it is even. After discharging the assumption you have "if the number can be divided by 4, it is even". You do not have "the number is even". To get that, you need the first part from somewhere else, as a fact and not as the old assumption. [7]$note$
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$forall x: Calgary: The idea of a formal proof$$, 'https://forallx.openlogicproject.org/html/Ch17.html#S1'),
    (2, $$Logic and Proof: Propositional Logic, Rules of Inference$$, 'https://leanprover-community.github.io/logic_and_proof/propositional_logic.html#rules-of-inference'),
    (3, $$forall x: Calgary: The scope of logic$$, 'https://forallx.openlogicproject.org/html/Ch2.html#S2'),
    (4, $$forall x: Calgary: Additional rules for TFL$$, 'https://forallx.openlogicproject.org/html/Ch19.html'),
    (5, $$forall x: Calgary: Basic rules for FOL, Existential elimination$$, 'https://forallx.openlogicproject.org/html/Ch36.html#S5'),
    (6, $$forall x: Calgary: Proof-theoretic concepts$$, 'https://forallx.openlogicproject.org/html/Ch20.html'),
    (7, $$forall x: Calgary: Additional assumptions and subproofs$$, 'https://forallx.openlogicproject.org/html/Ch17.html#S5')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('valid-step', $card$When is a step from premises to a conclusion valid?$card$, $card$When there is no case in which all premises are true and the conclusion is false.$card$, 'https://forallx.openlogicproject.org/html/Ch2.html#S2'),
    ('introduction-elimination-rules', $card$In natural deduction, what is the difference between an introduction rule and an elimination rule?$card$, $card$An introduction rule says how to prove a statement with a symbol. An elimination rule says how to use one.$card$, 'https://leanprover-community.github.io/logic_and_proof/propositional_logic.html#rules-of-inference'),
    ('modus-tollens', $card$What does modus tollens infer, and from what?$card$, $card$From $A \to B$ and $\neg B$, it infers $\neg A$.$card$, 'https://forallx.openlogicproject.org/html/Ch19.html'),
    ('theorem-no-assumptions', $card$In natural deduction, what makes a statement a theorem?$card$, $card$It has a proof in which every assumption has been discharged.$card$, 'https://forallx.openlogicproject.org/html/Ch20.html')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('spot-invalid-inference', 'implication-introduction', 'or-elimination', 'discharged-assumption', 'witness-name-reused');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'classical-and-constructive', 1, $$Classical and constructive proof$$, $note$Some proofs show that a thing exists without telling you what it is. That is not enough if you need the thing itself. The difference comes down to one principle of logic.

$\neg A$ means "not $A$", the negation of $A$. $\land$ means "and", $\lor$ means "or", and $A \to B$ means "if $A$ then $B$".

### Refuting and proving

A **contradiction** is a statement together with its negation. To prove $\neg A$, assume $A$ and derive a contradiction. [1] In general, a contradiction refutes the statement that you assumed, and what you have proved is that statement with "not" in front. So if the assumption itself was $\neg A$, the result is $\neg\neg A$: "it cannot be that $A$ fails". [2]

**Classical logic**, the logic of ordinary mathematics, lets you go on from $\neg\neg A$ to $A$. This step is **double negation elimination**. Two other principles have the same strength. If you accept any one of the three for every statement, the remaining rules give you the other two. [3]

- **Proof by contradiction:** derive a contradiction from $\neg A$, and conclude $A$.
- **Excluded middle:** $A \lor \neg A$ holds for every statement $A$.

**Intuitionistic logic** leaves these principles out and keeps the other rules. [7] It does not call them false. It accepts them only where they can be proved. For example, "this number is prime or it is not" is fine for a given natural number, because you can check it. [7]

### What a constructive proof contains

A proof is **constructive** if it hands over what it claims: [2]

- A proof of $A \lor B$ contains a proof of $A$ or a proof of $B$, so you know which.
- A proof of "there is an $x$ with property $P$" gives an $x$ and shows that it has the property.

Excluded middle breaks this pattern. A classical proof may split into the cases $A$ and $\neg A$ without knowing which one holds, and find a different example in each. In classical logic the proof is valid, and an example certainly exists. But unless the question of $A$ is settled, the proof does not single one out. [4]

### Which theorems need classical logic?

Look at the conclusion. If it is an "or", ask whether the premises tell you which part holds. [2] From $A \to B$, classical logic derives $\neg A \lor B$. The premise does not say which part is true, so in general there is no intuitionistic proof. The other direction, from $\neg A \lor B$ to $A \to B$, needs nothing classical. [5] If the conclusion is a negation $\neg C$, you can assume $C$ and look for a contradiction, which is always allowed. [1] For several negations joined by "and", do this for each. If the conclusion is an "if", assume its first part, and then look at the second part in the same way.

For statements built from letters with "not", "and", "or" and "if", there is an exact link. **Glivenko's theorem** says that classical logic proves $A$ exactly when intuitionistic logic proves $\neg\neg A$. [6] So a classical theorem that is lost comes back once you put $\neg\neg$ in front of all of it.

### Worked example

Claim: every endless list of natural numbers has a smallest entry, one that no other entry is below.

1. Suppose that such a list has no smallest entry.
2. Then 0 is not in the list. Nothing is below 0, so it would be the smallest.
3. So 1 is not in the list either. Only 0 is below 1, and 0 is missing, so 1 would be the smallest. In the same way, 2 is missing, then 3, and so on.
4. So no number is in the list. But a list has entries: a contradiction.

Classical logic concludes that there is a smallest entry. [8] The proof does not say which, and you can never look through the whole list. Intuitionistically, these steps show only that it is impossible for there to be no smallest entry. [2]

### The usual mistake

Not every proof with a contradiction in it is classical. "There is no largest whole number" is a negation. Assume that there is one, add 1, and you have a contradiction. That proof is constructive. The classical step comes when you assume $\neg A$ and end with $A$ itself. [2]$note$
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Logic and Proof: Propositional Logic, Negation and Falsity$$, 'https://leanprover-community.github.io/logic_and_proof/propositional_logic.html#negation-and-falsity'),
    (2, $$Stanford Encyclopedia of Philosophy: Constructive Mathematics, The Constructive Interpretation of Logic$$, 'https://plato.stanford.edu/entries/mathematics-constructive/#ConsInteLogi'),
    (3, $$Logic and Proof: Classical Reasoning, Proof by Contradiction$$, 'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#proof-by-contradiction'),
    (4, $$Stanford Encyclopedia of Philosophy: Constructive Mathematics, Introduction$$, 'https://plato.stanford.edu/entries/mathematics-constructive/#Intr'),
    (5, $$Logic and Proof: Classical Reasoning, Some Classical Principles$$, 'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#some-classical-principles'),
    (6, $$Stanford Encyclopedia of Philosophy: Intuitionistic Logic, Translating classical into intuitionistic logic$$, 'https://plato.stanford.edu/entries/logic-intuitionistic/#TranClasIntuLogi'),
    (7, $$Stanford Encyclopedia of Philosophy: Intuitionistic Logic, Rejection of Tertium Non Datur$$, 'https://plato.stanford.edu/entries/logic-intuitionistic/#RejeTertNonDatu'),
    (8, $$Logic and Proof: Variants of Induction, The Least Element Principle$$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#variants-of-induction')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('excluded-middle', $card$What does the law of excluded middle say?$card$, $card$For every statement $A$, $A \lor \neg A$ holds.$card$, 'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#proof-by-contradiction'),
    ('proving-a-negation', $card$How do you prove $\neg A$, in classical and in intuitionistic logic?$card$, $card$Assume $A$ and derive a contradiction.$card$, 'https://plato.stanford.edu/entries/mathematics-constructive/#ConsInteLogi'),
    ('intuitionistic-logic', $card$How does intuitionistic logic differ from classical logic?$card$, $card$It leaves out excluded middle and the principles equivalent to it, such as proof by contradiction.$card$, 'https://plato.stanford.edu/entries/logic-intuitionistic/#RejeTertNonDatu'),
    ('constructive-or', $card$What does a constructive proof of $A \lor B$ contain?$card$, $card$A proof of $A$ or a proof of $B$, so you know which part holds.$card$, 'https://plato.stanford.edu/entries/mathematics-constructive/#ConsInteLogi')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('refuting-a-negation', 'needs-classical-logic', 'existence-without-witness', 'double-negated-excluded-middle');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'induction', 2, $$Induction$$, $note$There are infinitely many natural numbers, 0, 1, 2, 3 and so on, so you can never check them all one by one. Induction proves a claim for all of them with two finite pieces of work.

### The principle

Write $P(n)$ for "the number $n$ has property $P$", and $\to$ for "if … then". A proof by **induction** has two parts: [1]

- **Base case:** prove $P(0)$.
- **Induction step:** prove $P(n) \to P(n + 1)$ for every $n$. Inside the step you assume $P(n)$, the **induction hypothesis**, and derive $P(n + 1)$.

Together they give $P(n)$ for every natural number $n$. The base gives $P(0)$, the step turns that into $P(1)$, then into $P(2)$, and so on.

Both parts are needed. The step only says "**if** the claim holds here, it holds at the next number". You can prove this "if" without the claim being true anywhere. So without a base case, the step proves the claim for no number at all.

### Which numbers are covered?

By itself, an induction proves the claim for the numbers that you can reach from its base cases by its steps, and for no others. With base case 5 and a step from $n$ to $n + 1$, that is every number from 5 on. [2] With base case 0 and a step from $n$ to $n + 3$, it is only 0, 3, 6, 9 and so on.

You can also ask this from the other end. Suppose the claim starts at $m$, and the step for $n$ uses the claim for $n - k$. The step works only if $n - k$ is at least $m$. So the first $k$ numbers, from $m$ to $m + k - 1$, all need their own check. If the step uses several earlier numbers, let $n - k$ be the furthest back. [6]

### Strong induction

In **strong induction**, the step for $n$ may assume the claim for **every** smaller number in its range, not only for $n - 1$. [2] Use it when the step leads back to smaller numbers but you cannot say in advance to which ones. It proves nothing that ordinary induction could not. It only makes some proofs easier to write. [3]

### Worked example

A sequence of numbers $a_0, a_1, a_2, \ldots$ starts with $a_0 = 2$ and $a_1 = 5$. After that, $a_n = 5a_{n-1} - 6a_{n-2}$. Claim: $a_n = 2^n + 3^n$.

1. The step for $n$ uses the claim for $n - 1$ and $n - 2$, so it works from $n = 2$ on. The numbers 0 and 1 need a check: $2^0 + 3^0 = 2$ and $2^1 + 3^1 = 5$.
2. For $n \ge 2$, put the hypothesis into the rule: $a_n = 5(2^{n-1} + 3^{n-1}) - 6(2^{n-2} + 3^{n-2})$.
3. Since $2^{n-1} = 2 \cdot 2^{n-2}$, the powers of 2 add up to $(10 - 6) \cdot 2^{n-2} = 4 \cdot 2^{n-2} = 2^n$.
4. In the same way, the powers of 3 add up to $(15 - 6) \cdot 3^{n-2} = 9 \cdot 3^{n-2} = 3^n$.

So $a_n = 2^n + 3^n$ for every natural number $n$.

### When the step will not work

Try to prove **more**. A stronger claim is also a stronger hypothesis, so the step has more to work with. [4] The stronger claim must still be true, of course. [7] Take the claim "the sum of the first $n$ odd numbers is a square". The hypothesis says only "some square", and adding the next odd number $2n + 1$ leads nowhere. Now claim that the sum is $n^2$. The step is then $n^2 + 2n + 1 = (n + 1)^2$.

### The usual mistake

The step must work for **every** $n$ from the base case on, also for the first. A step can be right for all large $n$ and still use something that is missing when $n$ is small. If just one link fails, the claim is not proved for any number after it. [5] So run through the step at the smallest value, and check that everything it speaks of is there.$note$
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Logic and Proof: The Principle of Induction$$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction'),
    (2, $$Logic and Proof: Variants of Induction$$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#variants-of-induction'),
    (3, $$Mathematics for Computer Science: Strong Induction vs. Induction vs. Well Ordering$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=138'),
    (4, $$Mathematics for Computer Science: A More Challenging Example$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=130'),
    (5, $$Mathematics for Computer Science: A Faulty Induction Proof$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=133'),
    (6, $$Mathematics for Computer Science: Making Change$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=135'),
    (7, $$Mathematics for Computer Science: A More Challenging Example, conclusion$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=131')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('two-parts-of-induction', $card$Which two parts does a proof by induction on the natural numbers have?$card$, $card$The base case $P(0)$, and the step: $P(n) \to P(n + 1)$ for every $n$.$card$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction'),
    ('induction-hypothesis', $card$In a proof by ordinary induction, what is the induction hypothesis?$card$, $card$The assumption, made inside the step, that the claim holds for the number you step from.$card$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction'),
    ('strong-induction-power', $card$Can strong induction prove more than ordinary induction?$card$, $card$No. Every proof by strong induction can be rewritten as an ordinary one.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=138')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('step-of-two', 'strong-hypothesis-for-primes', 'step-without-base', 'same-colour-horses', 'why-strengthen-hypothesis', 'how-many-base-cases');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'well-founded-induction', 3, $$Descent, structure and invariants$$, $note$Induction is not only for counting upwards. The same idea shows that processes stop, or that some states can never be reached.

### The least counterexample

Every non-empty set of natural numbers has a least element. [1] So you can prove a claim for all natural numbers like this: suppose that it fails somewhere, take the **least** number where it fails, and derive a contradiction.

This method needs a set in which **every** non-empty subset has a least element. Such a set is called **well ordered**. Any set of integers with a lower bound, a number that none of them is below, is well ordered. [2] One least element for the whole set is not enough. Take 0 together with $1, \frac{1}{2}, \frac{1}{3}, \frac{1}{4}$ and so on. The whole set has the least element 0. But the part without 0 has no least element, because the next fraction is always smaller. [3]

### Going down must end

Read $y \prec x$ as "$y$ is below $x$". The relation $\prec$ is **well founded** if every non-empty subset has a **minimal** element, one with nothing of the subset below it. Then there is no infinite descending sequence, where each member is below the one before. [4] So a process stops if every step goes down in a well-founded relation.

Often you can find a **measure**: a natural number, worked out from the current state, that gets smaller at every step. The process must then stop, and the measure at the start is a limit on the number of steps. [5]

One number is not always enough. [7] For **pairs** of natural numbers, use the **lexicographic order**: compare the first numbers, and compare the second numbers only if the first are equal. This order has no infinite descending sequence either. [6] The first number can drop only a limited number of times, and in between, the second one must keep dropping. But whenever the first number drops, the second may jump to any height: $(1, 0)$ is above $(0, 1000)$. So every descent ends, although there may be no limit on its length that you could name at the start. [7] Pairs have a fixed length. For words of any length, comparing letter by letter as in a dictionary is **not** well founded: with two or more letters to choose from, longer and longer words can come earlier and earlier, without end. [4]

### Structural induction

Many objects are built up from basic ones by a few building steps. **Structural induction** proves a claim for all of them, with one case for each way of building: [8]

- Prove the claim for each basic object.
- For each building step, prove the claim for the new object, assuming it for all the parts it is made from.

### Worked example

A formula is a letter, or $\neg F$ ("not $F$"), or $(F * G)$, where $F$ and $G$ are formulas and $*$ is one of the signs for "and", "or" and "if". Claim: every formula has one more letter than it has signs $*$, counting repeats.

1. A letter: 1 letter and 0 signs.
2. $\neg F$: the counts are the same as in $F$, so the claim carries over from $F$.
3. $(F * G)$: let $F$ and $G$ have $f$ and $g$ letters. By assumption they have $f - 1$ and $g - 1$ signs. The new formula has $f + g$ letters and $(f - 1) + (g - 1) + 1 = f + g - 1$ signs.

### Invariants

An **invariant** of a process is a property that every allowed move preserves: if it holds before the move, it holds after. If it also holds at the start, it holds in every state that can be reached. This is induction on the number of moves. [9] So if a state lacks the property, it can never be reached.

### The usual mistake

An invariant tells you about reachable states, and nothing more. Start at 0 and add 6 at each move. "The number is even" holds at the start and is preserved, so it is always true. But 4 is even too, and is never reached. Nor does an invariant show that a process stops: this one runs forever.$note$
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: The Well Ordering Principle$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=36'),
    (2, $$Mathematics for Computer Science: Well Ordered Sets, lower bounds$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=41'),
    (3, $$Mathematics for Computer Science: Well Ordered Sets$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=40'),
    (4, $$Wikipedia: Well-founded relation$$, 'https://en.wikipedia.org/wiki/Well-founded_relation'),
    (5, $$Mathematics for Computer Science: Derived Variables$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=151'),
    (6, $$University of Cambridge: Well-founded Induction and Recursion, Lexicographic products$$, 'https://www.cl.cam.ac.uk/teaching/1819/DiscMath/AddWFI.pdf#page=8'),
    (7, $$Mathematics for Computer Science: A Southeast Jumping Robot$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=152'),
    (8, $$Open Logic Project: Structural Induction$$, 'https://builds.openlogicproject.org/content/methods/induction/structural-induction.pdf'),
    (9, $$Mathematics for Computer Science: The Invariant Principle$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=144')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('well-ordered-set', $card$When is a set of numbers well ordered?$card$, $card$When each of its non-empty subsets has a least element.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=40'),
    ('termination-measure', $card$How can a natural number show that a process stops?$card$, $card$Work out a natural number from each state. If it gets smaller at every step, the process must stop.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=151'),
    ('lexicographic-order', $card$How does the lexicographic order compare two pairs?$card$, $card$By the first entries. Only if these are equal does it compare the second entries.$card$, 'https://www.cl.cam.ac.uk/teaching/1819/DiscMath/AddWFI.pdf#page=8'),
    ('invariant-definition', $card$What is an invariant of a process?$card$, $card$A property that every allowed move preserves: if it holds before the move, it holds after.$card$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=144')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('structural-induction-tree', 'what-an-invariant-gives', 'least-counterexample-domain', 'lexicographic-termination', 'which-relation-is-well-founded');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'axioms-and-choice', 4, $$Axioms, models and choice$$, $note$An **axiom** is a statement that you accept without proof. [1] Two questions follow. What can be derived from given axioms? And how could you ever show that something can **not** be derived?

### Theorems

Let $T$ be a set of axioms. $T \vdash \varphi$ says that the statement $\varphi$ can be derived from $T$: some derivation, a finite formal proof, ends in $\varphi$ and rests only on axioms in $T$. Then $\varphi$ is a **theorem** of $T$. [2]

Add axioms, and every old derivation is still a derivation. So you never lose a theorem, and you may gain some. [2] What you can lose is **consistency**. A set of axioms is **consistent** if no contradiction can be derived from it. From an inconsistent set, every statement can be derived. [2]

### Models

A **structure** is a collection of objects, with a meaning for each symbol in the axioms. It is a **model** of $T$ if all axioms in $T$ are true in it. **Soundness** links models to proofs: whatever can be derived from $T$ is true in **every** model of $T$. [3] So a single model can settle a lot:

- A model of $T$ shows that $T$ is consistent, since a contradiction is true nowhere. [4]
- A model of $T$ in which $\varphi$ is false shows that $\varphi$ cannot be derived from $T$. [3]

Trying many derivations without success shows nothing, because a longer one might still work. [5]

A model need not be the structure that you had in mind when you wrote the axioms. [4] It may contain extra or odd objects. Take axioms about numbers and their **successors**, where the successor of a number is the next one. [8] In a model of them, the objects need not be numbers. All that counts is whether each axiom is true in it.

### Worked example

Two axioms describe a relation $R$ between objects. $R(x, y)$ says that $x$ stands in this relation to $y$. The axioms hold for all $x$, $y$ and $z$, which can also be written $\forall x\, \forall y\, \forall z$:

1. $R(x, x)$.
2. If $R(x, y)$ and $R(y, z)$, then $R(x, z)$.

Can you derive "if $R(x, y)$, then $R(y, x)$"? Take the whole numbers, and let $R(x, y)$ mean $x \le y$. Both axioms are true. But $2 \le 5$ is true and $5 \le 2$ is false. So the statement cannot be derived. [3]

Can you refute it, then? Let $R(x, y)$ mean $x = y$. Again both axioms are true, and now the statement is true as well. So its negation cannot be derived either. The statement is **independent** of the two axioms: they neither prove nor refute it. [9]

### The usual mistake

A model in which $\varphi$ is true does **not** show that $\varphi$ can be derived. It shows only that $\varphi$ cannot be refuted. For a derivation, $\varphi$ would have to be true in every model.

### The axiom of choice

Take a **family** of sets: a non-empty set $A_i$ for each $i$ in some index set $I$. A **choice function** $f$ picks one element from each set, so $f(i)$ is in $A_i$ for every $i$, written $f(i) \in A_i$. The **axiom of choice** says that every family of non-empty sets has a choice function. [6]

It says only that such a function exists. It does not say how to find one. Nor does it say that there is just one: for the two sets $\{4, 7\}$ and $\{9\}$ there are already two choice functions. [6]

Often you do not need the axiom. For finitely many sets, induction is enough. [6] For infinitely many, it is enough to have **one rule** that names a definite element in every set of the family. [7] "Take the least element" is such a rule if every set in the family is sure to have a least element, as every non-empty set of natural numbers does. Among the real numbers that can fail: the numbers strictly between 0 and 1 have no least one. [10] Without a rule, it does not help that every set is finite, nor that the sets come one after another in a sequence. In both cases, the other usual axioms of set theory do not guarantee a choice function. [11]$note$
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics for Computer Science: The Axiomatic Method$$, 'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=18'),
    (2, $$Open Logic Project: Proof-Theoretic Notions$$, 'https://builds.openlogicproject.org/content/first-order-logic/natural-deduction/proof-theoretic-notions.pdf'),
    (3, $$Logic and Proof: Semantics of First Order Logic, Soundness and Completeness$$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#soundness-and-completeness'),
    (4, $$Open Logic Project: Theories and Their Models, Introduction$$, 'https://builds.openlogicproject.org/content/first-order-logic/models-theories/introduction.pdf'),
    (5, $$forall x: Calgary: Proof-theoretic concepts$$, 'https://forallx.openlogicproject.org/html/Ch20.html'),
    (6, $$Stanford Encyclopedia of Philosophy: The Axiom of Choice$$, 'https://plato.stanford.edu/entries/axiom-choice/#OriChrAxiCho'),
    (7, $$Wikipedia: Axiom of choice, Cases where the axiom of choice is not needed$$, 'https://en.wikipedia.org/wiki/Axiom_of_choice#Cases_where_the_axiom_of_choice_is_not_needed'),
    (8, $$Logic and Proof: The Principle of Induction$$, 'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction'),
    (9, $$Stanford Encyclopedia of Philosophy: Set Theory, The incompleteness phenomenon$$, 'https://plato.stanford.edu/entries/set-theory/#IncPhe'),
    (10, $$Wikipedia: Axiom of choice, Real numbers$$, 'https://en.wikipedia.org/wiki/Axiom_of_choice#Real_numbers'),
    (11, $$Stanford Encyclopedia of Philosophy: The Axiom of Choice, Independence and Consistency$$, 'https://plato.stanford.edu/entries/axiom-choice/#IndConAxiCho')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('consistent-axioms', $card$When is a set of axioms consistent?$card$, $card$When no contradiction can be derived from it.$card$, 'https://builds.openlogicproject.org/content/first-order-logic/natural-deduction/proof-theoretic-notions.pdf'),
    ('soundness', $card$In logic, what does soundness say about the statements derived from some axioms?$card$, $card$They are true in every model of those axioms.$card$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#soundness-and-completeness'),
    ('model-of-axioms', $card$What is a model of a set of axioms?$card$, $card$A structure in which all of the axioms are true.$card$, 'https://leanprover-community.github.io/logic_and_proof/semantics_of_first_order_logic.html#soundness-and-completeness'),
    ('inconsistent-axioms', $card$What can be derived from an inconsistent set of axioms?$card$, $card$Every statement.$card$, 'https://builds.openlogicproject.org/content/first-order-logic/natural-deduction/proof-theoretic-notions.pdf'),
    ('choice-finite-families', $card$Do you need the axiom of choice to pick one element from each of finitely many non-empty sets?$card$, $card$No. Induction on the number of sets is enough.$card$, 'https://plato.stanford.edu/entries/axiom-choice/#OriChrAxiCho')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('adding-an-axiom', 'commutativity-independent', 'successor-fixed-point', 'what-choice-says', 'choice-not-needed');
