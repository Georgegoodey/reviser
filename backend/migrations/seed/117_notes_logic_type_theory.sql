INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'logic-type-theory';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'lambda-calculus', 0, $$The lambda calculus$$, $note$In type theory many proofs are functions. So it first needs an exact way to write a function down and to work out its result. The **lambda calculus** is a small language that does only this.

### Terms

An expression of the language is called a **term**. There are three kinds: [1]

- a **variable**, such as $x$ or $f$
- an **application** $f\,a$, which means $f$ applied to $a$
- an **abstraction** $\lambda x.\, t$, the function that takes $x$ and returns $t$

So $\lambda x.\, x$ returns its input unchanged. Applications group to the left: $f\,a\,b$ means $(f\,a)\,b$. The body of a $\lambda$ reaches as far to the right as it can. [1]

Each function takes one input. A function of two inputs is written as a function that returns a function. For example, $\lambda x.\, \lambda y.\, x$ takes $x$, then takes $y$, and returns $x$. [2]

### Names of variables

The $\lambda x$ in $\lambda x.\, t$ **binds** the $x$ in $t$. A variable that no $\lambda$ binds is **free**. It stands for something outside the term. The name of a bound variable does not matter: $\lambda x.\, x$ and $\lambda z.\, z$ are the same function. [1]

So two terms are the same **up to renaming** when matching places point to the matching $\lambda$, whatever the names are. In both $\lambda x.\, \lambda y.\, x$ and $\lambda y.\, \lambda z.\, y$ the body points to the outer $\lambda$, so they are the same. In $\lambda x.\, \lambda y.\, y$ it points to the inner one, so this is a different function. Free variables may not be renamed. [3]

### Reduction

To compute $(\lambda x.\, t)\,u$, take $t$ and put $u$ in place of each $x$ that this $\lambda$ binds. This step is called **reduction**. A term in which no step is possible anywhere is in **normal form**. [4]

Worked example, with two inputs:

1. Start with $(\lambda x.\, \lambda y.\, x\,y\,y)\,f\,a$. The first input is $f$.
2. Put $f$ for $x$. This gives $(\lambda y.\, f\,y\,y)\,a$.
3. Put $a$ for $y$. This gives $f\,a\,a$.
4. Here $f$ is a variable, not an abstraction, so nothing is left to reduce.

### The usual mistake

Plain replacement can go wrong when the input has a free variable. Take $(\lambda x.\, \lambda z.\, z\,x)\,(f\,z)$. The $z$ in $f\,z$ is free. Putting $f\,z$ straight into $\lambda z.\, z\,x$ gives $\lambda z.\, z\,(f\,z)$. Now the inner $\lambda z$ has **captured** it, and it means something else. So rename the bound variable first: $\lambda x.\, \lambda w.\, w\,x$. The correct result is $\lambda w.\, w\,(f\,z)$, in which $z$ is still free. [4] [5]

### Reduction that never stops

Some terms have no normal form. Let $T = \lambda x.\, x\,x\,x$. Then $T\,T$ reduces to $T\,T\,T$, then to $T\,T\,T\,T$, and so on. At each point there is only one possible step, and it makes the term longer. [4]

Now look at $(\lambda x.\, a)\,(T\,T)$, which can be reduced in two places. The function does not use its input. Reduce the outer application and $T\,T$ is thrown away, leaving the normal form $a$. Reduce inside $T\,T$ each time instead, and you never finish. So a term can have a normal form although some ways of reducing it go on for ever. Always reducing the reducible application that starts furthest to the left does reach the normal form, if there is one. [6]

The order cannot change the answer, though. By **confluence**, whenever one term reduces to two different terms, those two can be reduced, in zero or more steps, to a common term. A normal form allows no step. So a term has at most one normal form, up to renaming. [7]$note$
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Open Logic Project: The Syntax of the Lambda Calculus$$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/syntax.pdf'),
    (2, $$Open Logic Project: Currying$$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/currying.pdf'),
    (3, $$Open Logic Project: Alpha-Conversion$$, 'https://builds.openlogicproject.org/content/lambda-calculus/syntax/alpha.pdf'),
    (4, $$Open Logic Project: Reduction of Lambda Terms$$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/reduction.pdf'),
    (5, $$Open Logic Project: Substitution$$, 'https://builds.openlogicproject.org/content/lambda-calculus/syntax/substitution.pdf'),
    (6, $$Stanford Encyclopedia of Philosophy: The Lambda Calculus, Reduction Strategies$$, 'https://plato.stanford.edu/entries/lambda-calculus/#RedStr'),
    (7, $$Open Logic Project: The Church-Rosser Property$$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/church-rosser.pdf')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('two-inputs-one-lambda-each', $card$In the lambda calculus each function takes one input. How do you write a function of two inputs?$card$, $card$As a function that takes the first input and returns a function that takes the second.$card$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/currying.pdf'),
    ('free-variable', $card$When is a variable in a lambda term free?$card$, $card$When no $\lambda$ around it binds it. It then stands for something outside the term.$card$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/syntax.pdf'),
    ('normal-form-definition', $card$When is a lambda term in normal form?$card$, $card$When no reduction step is possible anywhere in it: no part of it is an abstraction applied to an input.$card$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/reduction.pdf'),
    ('variable-capture', $card$What is variable capture in the lambda calculus?$card$, $card$A free variable of the input ends up under a $\lambda$ with the same name, which then binds it and changes its meaning.$card$, 'https://builds.openlogicproject.org/content/lambda-calculus/syntax/substitution.pdf'),
    ('confluence', $card$What does confluence say about the lambda calculus?$card$, $card$Whenever one term reduces to two different terms, those two can be reduced, in zero or more steps, to a common term.$card$, 'https://builds.openlogicproject.org/content/lambda-calculus/introduction/church-rosser.pdf')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('beta-reduce-two-arguments', 'alpha-renaming-two-binders', 'capture-avoiding-substitution', 'omega-discarded-argument');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'propositions-as-types', 1, $$Simple types and propositions as types$$, $note$The plain lambda calculus lets you apply anything to anything. Types rule out applications that make no sense. They also turn out to do a second job: a type can be read as a statement, and its elements as proofs.

### Simple types

Write $t : A$ for "the term $t$ has type $A$", or "$t$ is an element of $A$". **Simple types** are finite expressions. They are built from base types, such as $\mathbb{N}$ for the numbers 0, 1, 2 and so on, with an arrow. The type $A \to B$ holds the functions from $A$ to $B$. Arrows group to the right: $A \to B \to C$ means $A \to (B \to C)$. Two rules decide which terms have a type: [1] [2]

- If $f : A \to B$ and $a : A$, then $f\,a : B$.
- If $t : B$ whenever $x : A$, then $\lambda x.\, t : A \to B$.

Take $\lambda f.\, \lambda g.\, \lambda x.\, g\,(f\,x)$. The result of $f$ is passed to $g$. So whatever type $f$ returns must be the type that $g$ accepts. With $f : A \to B$ we need $g : B \to C$ and $x : A$. The whole term has type $(A \to B) \to (B \to C) \to A \to C$, and $A$, $B$, $C$ can be any types.

A variable may be used many times, but it has the same type at each use. [2] Some terms then get no type. In $\lambda f.\, \lambda a.\, f\,a\,f$, the variable $f$ is also an input of $f$. So its type $F$ would have to be $A \to (F \to C)$. Then $F$ would contain itself as a smaller part, and no finite expression does. The term is rejected for this reason, although it is already in normal form. [2]

### Propositions as types

A **proposition** is a statement, whether or not it has a proof. Read it as the type of its proofs: to prove it is to give an element. Here $\bot$ is the false proposition, and $\text{Empty}$ is a type with no elements. [3]

| Proposition | Type | What a proof is |
| --- | --- | --- |
| if $A$ then $B$ | $A \to B$ | a function that turns each proof of $A$ into a proof of $B$ |
| $A \land B$ ("and") | $A \times B$ | a pair $(a, b)$ with a proof of each |
| $A \lor B$ ("or") | $A + B$ | a proof of one side, with a label that says which side |
| $\bot$ | $\text{Empty}$ | there is none |
| $\neg A$ ("not") | $A \to \text{Empty}$ | a function that turns each proof of $A$ into a proof of $\bot$ |

If $p$ is the pair $(a, b)$, then $\text{fst}\,p$ is $a$ and $\text{snd}\,p$ is $b$. To use a proof of $A \lor B$, say what to do for each side. A function from $\text{Empty}$ to any type exists, as there are no cases to handle. So anything follows from $\bot$. [3]

### Worked example

We prove "if $A$ and not $B$, then not (if $A$ then $B$)". We need a function that takes $p : A \times (B \to \text{Empty})$ and then $f : A \to B$, and returns an element of $\text{Empty}$.

1. From $p$ we get $\text{fst}\,p : A$.
2. Apply $f$ to it: $f\,(\text{fst}\,p) : B$.
3. The second part of $p$ turns that into an element of $\text{Empty}$.

The proof is $\lambda p.\, \lambda f.\, (\text{snd}\,p)\,(f\,(\text{fst}\,p))$. Checking it is only checking types.

### The usual mistake

Not every law of ordinary logic has such a program. To prove $A \lor \neg A$ for every $A$, the **law of excluded middle**, a program would have to decide each proposition and return the right side. There is no such program. [4]

"Proof by contradiction" means two different things. Assume $A$ and reach $\bot$: this proves $\neg A$, by the meaning of $\neg$. Now assume $\neg A$ and reach $\bot$. This gives a function that takes proofs of $\neg A$ and returns elements of $\text{Empty}$, which is a proof of $\neg\neg A$. Nothing in it produces an element of $A$, so for a general $A$ you cannot conclude $A$. [3]

You can add either law as an **axiom**, an element that is assumed without a program behind it. [4] [5]$note$
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.2 Function types$$, 'https://arxiv.org/pdf/1308.0729#page=33'),
    (2, $$Stanford Encyclopedia of Philosophy: The Lambda Calculus, Typed lambda calculus$$, 'https://plato.stanford.edu/entries/lambda-calculus/#TypedLambda'),
    (3, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.11 Propositions as types$$, 'https://arxiv.org/pdf/1308.0729#page=53'),
    (4, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.11 Propositions as types, constructive logic$$, 'https://arxiv.org/pdf/1308.0729#page=56'),
    (5, $$Software Foundations: Logic in Rocq, Classical vs. Constructive Logic$$, 'https://softwarefoundations.cis.upenn.edu/lf-current/Logic.html#lab233')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('application-typing-rule', $card$In type theory $f : A \to B$. What can you apply $f$ to, and what is the type of the result?$card$, $card$To any $a : A$. The result $f\,a$ has type $B$.$card$, 'https://arxiv.org/pdf/1308.0729#page=33'),
    ('proof-as-element', $card$Propositions are read as types. What does it mean to prove a proposition?$card$, $card$To give an element of its type.$card$, 'https://arxiv.org/pdf/1308.0729#page=53'),
    ('implication-proof', $card$Propositions are read as types. What is a proof of "if $A$ then $B$"?$card$, $card$A function that turns each proof of $A$ into a proof of $B$.$card$, 'https://arxiv.org/pdf/1308.0729#page=54'),
    ('function-from-empty', $card$Why does false imply everything when propositions are read as types?$card$, $card$False is the type with no elements. A function from it to any type exists, as there are no cases to handle.$card$, 'https://arxiv.org/pdf/1308.0729#page=46'),
    ('excluded-middle-program', $card$Without axioms, why can type theory not prove $A \lor \neg A$ for every $A$?$card$, $card$The proof would be a program that decides every proposition, and there is none.$card$, 'https://arxiv.org/pdf/1308.0729#page=56')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('type-of-apply-twice', 'self-application-not-simply-typed', 'negation-as-function-type', 'conjunction-swap-term', 'or-proof-carries-side', 'law-without-a-program');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'dependent-types', 2, $$Dependent types and universes$$, $note$Simple types cannot mention a value. So they cannot express "for every number $n$, something about $n$", or "a string of exactly $n$ digits". **Dependent types** can.

### Families

A **family of types** gives one type for each element of another type. [1] As an example, let $\text{Bits}(n)$ be the type of strings of exactly $n$ binary digits. Then $0110 : \text{Bits}(4)$. The family has a type for every $n : \mathbb{N}$, where $\mathbb{N}$ holds the numbers 0, 1, 2 and so on. A family over $\text{Bool}$, the type with just the elements $\text{true}$ and $\text{false}$, is a pair of types.

### Two ways to use a family

Let $B(x)$ be a family over the type $A$. [2] [3]

- $\Pi(x : A)\, B(x)$ is the type of functions that send **every** $x : A$ to an element of $B(x)$.
- $\Sigma(x : A)\, B(x)$ is the type of pairs $(a, b)$, with **one** choice of $a : A$ and then an element $b : B(a)$.

To check that a function belongs to a $\Pi$ type, compare its result with the type for that same input, for a general $x$. Let $f(n)$ be $n$ ones followed by two zeros, so $f(0) = 00$ and $f(3) = 11100$. It always has $n + 2$ digits, so $f : \Pi(n : \mathbb{N})\, \text{Bits}(n + 2)$. The function that always returns $01$ does not have this type. It is right for $n = 0$ and wrong for all others.

An element of $\Sigma(n : \mathbb{N})\, \text{Bits}(n)$ is a length together with one string of that length, such as $(3, 101)$.

When propositions are read as types, a family $P(x)$ of propositions is a statement about $x$. Then $\Pi$ is "for all", written $\forall$, and $\Sigma$ is "there is", written $\exists$. So a proof of "there is an $x$ with $P(x)$" is a pair: an example $a$, called the **witness**, and a proof of $P(a)$. [3]

### Choosing without an axiom

Let $g$ prove "for every $n$ there is an even $m$ greater than $n$". Then $g$ is a function, and $g(n)$ is a pair whose first part is a suitable $m$. Suppose that $g(n) = (2n + 2, q)$, where $q$ is the proof about $2n + 2$. Taking the first part of each pair gives the function that sends $n$ to $2n + 2$, written $n \mapsto 2n + 2$. It sends 3 to 8.

In the same way, when "there is" is read as a pair, any proof of "for every $x$ there is a $y$" contains a function that picks a $y$ for each $x$. The choices were made when the proof was written. [4] The **axiom of choice** says that such a function exists even when "there is" means only that some $y$ exists, with no witness given. Then there is nothing to read off, so an axiom is needed. [5]

### Having a type is not a proposition

In set theory, $a \in S$ is a proposition about two things that exist separately. It can be denied. In type theory an element never comes without its type. The line $a : A$ is a **judgement**: a statement about the theory's terms, made from outside by its rules. Propositions are types inside the theory. A judgement is not one, so you cannot write "not $a : A$" or "if $a : A$ then". To say inside the theory that a number belongs to some collection, use a family, such as $\text{Even}(n)$ for $n : \mathbb{N}$. That is a proposition, and it can be negated. [6]

### Universes, and the usual mistake

A **universe** is a type whose elements are types. It lets a function take a type as its input. [1] [2] It is tempting to have a single universe $U$ of all types, with $U : U$. But then the paradox of the set of all sets that do not contain themselves can be rebuilt inside the theory: such a set would contain itself exactly when it does not. The result is an element of every type, even of $\text{Empty}$, the type without elements that stands for false. So every proposition has a proof, and a proof no longer shows anything. Instead there is an endless row $U_0 : U_1 : U_2 : \dots$, where each universe is an element of the next, and none contains itself. [1]$note$
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.3 Universes and families$$, 'https://arxiv.org/pdf/1308.0729#page=36'),
    (2, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.4 Dependent function types$$, 'https://arxiv.org/pdf/1308.0729#page=37'),
    (3, $$Stanford Encyclopedia of Philosophy: Intuitionistic Type Theory, Propositions as Types$$, 'https://plato.stanford.edu/entries/type-theory-intuitionistic/#PropTypeIntuTypeTheo'),
    (4, $$Stanford Encyclopedia of Philosophy: Intuitionistic Type Theory, The Axiom of Choice is a Theorem$$, 'https://plato.stanford.edu/entries/type-theory-intuitionistic/#AxioChoiTheo'),
    (5, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 3.8 The axiom of choice$$, 'https://arxiv.org/pdf/1308.0729#page=127'),
    (6, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.1 Type theory versus set theory$$, 'https://arxiv.org/pdf/1308.0729#page=30')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('family-of-types', $card$What is a family of types over a type $A$?$card$, $card$One type $B(x)$ for each element $x$ of $A$.$card$, 'https://arxiv.org/pdf/1308.0729#page=36'),
    ('quantifiers-as-types', $card$Propositions are read as types. Which types stand for "for all" and "there is"?$card$, $card$$\Pi$ types stand for "for all", and $\Sigma$ types for "there is".$card$, 'https://plato.stanford.edu/entries/type-theory-intuitionistic/#PropTypeIntuTypeTheo'),
    ('membership-as-predicate', $card$In type theory, how do you state as a proposition that a number belongs to some collection?$card$, $card$With a family of propositions over the numbers, such as $\text{Even}(n)$. It can be proved or negated.$card$, 'https://arxiv.org/pdf/1308.0729#page=30'),
    ('universe-definition', $card$What is a universe in type theory?$card$, $card$A type whose elements are types.$card$, 'https://arxiv.org/pdf/1308.0729#page=36'),
    ('universe-hierarchy', $card$How are the universes of a dependent type theory arranged?$card$, $card$In an endless row. Each one is an element of the next, and none contains itself.$card$, 'https://arxiv.org/pdf/1308.0729#page=36')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('dependent-function-vector-length', 'sigma-or-pi-element', 'choice-from-pairs', 'typing-is-a-judgement', 'type-of-all-types');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'inductive-types', 3, $$Inductive types and consistency$$, $note$Numbers, lists and trees are all defined in the same way: list the means of building them, and allow nothing else. Recursion and induction follow from that list. But without limits on it, false statements become provable.

### Constructors

An **inductive type** is given by its **constructors**, the basic ways to build its elements. [1] The type $\text{Bool}$ has two, $\text{true}$ and $\text{false}$. The type $\mathbb{N}$ of numbers also has two: $0$, and the step from $n$ to its **successor** $n + 1$. The type $\text{Empty}$ has none, and stands for the false proposition. [2]

### Recursion and induction

To define a function out of an inductive type, give one case for each constructor. A case may use the inputs of the constructor. It may also use the results for those inputs that belong to the type itself. [1] For $\mathbb{N}$, this means the result for 0, and a step that works for any $n$: given $n$ and the result for $n$, it returns the result for $n + 1$. [2]

For example, let $f(0) = 0$ and $f(n + 1) = f(n) + (n + 1)$. These two equations are **computation rules**: the left side reduces to the right side. So $f(3) = f(2) + 3 = f(1) + 2 + 3 = f(0) + 1 + 2 + 3 = 6$.

Induction has the same shape, with proofs in place of values. To prove a statement $P(n)$ for all $n$, prove $P(0)$, and prove $P(n + 1)$ from $P(n)$. [2]

Other types follow the same pattern. Let a type $\text{Tree}$ have a constructor that takes a function $f : \text{Bool} \to \text{Tree}$. Such an $f$ holds two smaller trees, $f(\text{true})$ and $f(\text{false})$. In the proof for the new tree you may assume $P$ for both. In general, you get one assumption for **every** value of the function, even if there are infinitely many. [1] [3] You do not get $P(f)$, because $P$ is about trees and $f$ is a function.

### Two limits

**No functions out of the type itself.** A constructor of a type $D$ may take elements of $D$, or functions that return them. It may not take functions with $D$ anywhere in the type of an input. This is **strict positivity**. [1] [4] Suppose $D$ had a single constructor $c$, and $c$ did take functions $D \to A$.

1. Define $s : D \to A$ by $s(c(g)) = g(c(g))$. It takes $g$ out of an element and applies it to that same element.
2. Then $s$ itself can be given to $c$, so $s(c(s))$ is an element of $A$.

This works for any $A$, even for $\text{Empty}$. So false would have a proof.

**No endless recursion.** A function may call itself only on smaller inputs. [5] A computation rule counts as an equality that holds, whether or not computing ever ends. Let $\text{not}$ swap $\text{true}$ and $\text{false}$, and suppose the rule $g(n) = \text{not}(g(n))$ were allowed. Whichever value $g(0)$ has, the rule says that $\text{true} = \text{false}$. But type theory also proves that these two are different. [7] So false has a proof, and everything follows from it. A rule $h(n) = h(n) + 2$ on numbers is as bad: subtract $h(n)$, and $0 = 2$ is left.

There is a second harm. A **checker** is a program that tests whether a term has a given type. Types can contain terms, so the checker computes them before it compares two types. [5] A rule that never stops unfolding can keep it busy for ever.

### Why false has no proof

A term is **closed** if it has no free variables. For basic type theory, with these limits and without added axioms, it can be shown that every closed term reduces to a normal form of the same type, and the closed normal form of an element of an inductive type starts with one of the constructors. [6] So a closed element of $\text{Bool}$ reduces to $\text{true}$ or $\text{false}$, and one of $\mathbb{N}$ to a definite number.

Apply this to $\text{Empty}$. A closed element would need a normal form that starts with a constructor, but $\text{Empty}$ has none. So it has no closed element, and false has no proof. The theory is **consistent**. This argument is about the theory, and is made from outside it. [6]

### The usual mistake

Do not expect this after adding an axiom. An axiom is an element without a computation rule, so a closed term can stop at it, without a constructor in front. Consistency then needs another argument. [6]$note$
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 5.6 The general syntax of inductive definitions$$, 'https://arxiv.org/pdf/1308.0729#page=174'),
    (2, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.7 to 1.9 Coproducts, booleans and natural numbers$$, 'https://arxiv.org/pdf/1308.0729#page=45'),
    (3, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 5.3 W-types$$, 'https://arxiv.org/pdf/1308.0729#page=163'),
    (4, $$Agda documentation: Data Types, Strict positivity$$, 'https://agda.readthedocs.io/en/latest/language/data-types.html#strict-positivity'),
    (5, $$Software Foundations: The Curry-Howard Correspondence, Rocq's Trusted Computing Base$$, 'https://softwarefoundations.cis.upenn.edu/lf-current/ProofObjects.html#lab342'),
    (6, $$Homotopy Type Theory: Univalent Foundations of Mathematics, A.4 Basic metatheory$$, 'https://arxiv.org/pdf/1308.0729#page=441'),
    (7, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 2.12 Coproducts, Remark 2.12.6$$, 'https://arxiv.org/pdf/1308.0729#page=103')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('inductive-type-definition', $card$What defines an inductive type?$card$, $card$Its constructors, the basic ways to build its elements.$card$, 'https://arxiv.org/pdf/1308.0729#page=174'),
    ('one-case-per-constructor', $card$You define a function out of an inductive type by recursion. How many cases do you give?$card$, $card$One for each constructor.$card$, 'https://arxiv.org/pdf/1308.0729#page=174'),
    ('strict-positivity-rule', $card$What does strict positivity forbid in an inductive type?$card$, $card$A constructor that takes a function with that same type anywhere in the type of an input.$card$, 'https://agda.readthedocs.io/en/latest/language/data-types.html#strict-positivity'),
    ('checker-must-compute', $card$Why must the checker of a dependent type theory be able to compute?$card$, $card$Types can contain terms. It has to compute them before it can compare two types.$card$, 'https://softwarefoundations.cis.upenn.edu/lf-current/ProofObjects.html#lab342'),
    ('closed-number-normal-form', $card$In a type theory without axioms, what does a closed term of type $\mathbb{N}$ reduce to?$card$, $card$To a definite number: $0$ with the successor step applied some number of times.$card$, 'https://arxiv.org/pdf/1308.0729#page=442')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('recursor-ingredients', 'infinite-branching-induction-hypothesis', 'why-positivity-is-required', 'non-terminating-definition-harm', 'normalisation-gives-consistency');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'equality', 4, $$Equality, transport and quotients$$, $note$Some equations can be settled by computing both sides. Others need a proof. Type theory keeps the two apart, and the difference decides when one type can stand in for another.

### Equal by computing

Two terms are **judgementally equal** when they compute to the same normal form, the result once no step is left. [1] A checker, the program that tests whether terms have their types, can settle this by itself. Types that are judgementally equal have the same elements. [2]

As an example, define a function on the numbers by two computation rules: $\text{copy}(0) = 0$ and $\text{copy}(n + 1) = \text{copy}(n) + 1$. It rebuilds its input step by step. So $\text{copy}(2)$ computes to $\text{copy}(1) + 1$, then to $\text{copy}(0) + 1 + 1$, then to $2$.

### Equal by proof

For $a$ and $b$ of one type there is also a type $a = b$, whose elements are proofs that $a$ and $b$ are equal. This is **propositional equality**. Its basic element is $\text{refl}$, a proof of $a = a$. If two terms are judgementally equal, $\text{refl}$ proves that they are equal. [3]

A proof can exist when computing does not settle the matter. Let $n$ be a variable. A function defined by cases can compute only when it sees a constructor, one of the basic forms of the type: here $0$, or a number plus 1. Given just $n$, it is **stuck**. So $\text{copy}(n)$ is already in normal form, and it is not the term $n$. [1] [4] The two are not judgementally equal. But $\text{copy}(n) = n$ has a proof, by induction:

1. For 0, the left side computes to 0.
2. For $n + 1$, it computes to $\text{copy}(n) + 1$. By the assumption $\text{copy}(n) = n$, this equals $n + 1$.

Cases work for the same reason on a variable $b : \text{Bool}$. Once $b$ is replaced by $\text{true}$ or by $\text{false}$, a stuck function can compute. No axiom is needed, because those are the only two constructors. [5]

### Transport

Let $F$ be a family of types, and let $p$ be a proof of $s = t$. **Transport** along $p$ is a function from $F(s)$ to $F(t)$. [6] It is "replace equals by equals", for types.

Let $\text{Bits}(n)$ be the type of strings of exactly $n$ binary digits, and let $w : \text{Bits}(\text{copy}(n))$. Then $w$ is not yet accepted as an element of $\text{Bits}(n)$, because $\text{copy}(n)$ is stuck. Transport along the proof of $\text{copy}(n) = n$, in the family $k \mapsto \text{Bits}(k)$, gives an element of $\text{Bits}(n)$.

The usual mistake is to use $w$ directly because a proof of equality exists. A proof in $a = b$ does not make the two types judgementally equal. Nor is the proof itself a function that you apply to $w$. Transport is the step that gets a function from it. [3] [6]

### Quotients

A **quotient** of a type is built from the same elements, but counts some of them as equal: those joined by a chosen relation. Take binary strings, and relate two strings when one is a reordering of the other. Then $01$ and $10$ become equal. [7]

To define a function on the quotient, define it first on the original type. Then prove, for any two elements that the relation joins, that it gives the same result for both. Equal things cannot have different results. Length passes this test. "The first digit" fails, because it gives 0 for $01$ and 1 for $10$. The other pairs of elements do not matter: $00$ and $01$ may both have length 2. [7]

### Proof irrelevance

Some theories add **proof irrelevance**: any two proofs of the same proposition are equal. Lean 4 does this for its propositions. [8] No function can then give different results for two proofs of one proposition.

Take "there is an even number greater than 3", as a proposition of this kind and not as a $\Sigma$ type. One proof uses 4, another uses 10. They now count as equal, so a program cannot read the number out of a proof. In general, all that is left is that the proposition holds. Whatever choice was made inside the proof is hidden from programs. [8] [9]$note$
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Stanford Encyclopedia of Philosophy: Intuitionistic Type Theory, Propositional Identity$$, 'https://plato.stanford.edu/entries/type-theory-intuitionistic/#PropIden'),
    (2, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.1 Judgmental equality$$, 'https://arxiv.org/pdf/1308.0729#page=31'),
    (3, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 1.12 Identity types$$, 'https://arxiv.org/pdf/1308.0729#page=59'),
    (4, $$Homotopy Type Theory: Univalent Foundations of Mathematics, A.4 Basic metatheory$$, 'https://arxiv.org/pdf/1308.0729#page=441'),
    (5, $$Theorem Proving in Lean 4: Enumerated Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Inductive-Types/#enumerated-types'),
    (6, $$Homotopy Type Theory: Univalent Foundations of Mathematics, 2.3 Transport$$, 'https://arxiv.org/pdf/1308.0729#page=81'),
    (7, $$Theorem Proving in Lean 4: Quotients$$, 'https://lean-lang.org/theorem_proving_in_lean4/Axioms-and-Computation/#quotients'),
    (8, $$Theorem Proving in Lean 4: Propositions as Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types'),
    (9, $$Theorem Proving in Lean 4: Choice$$, 'https://lean-lang.org/theorem_proving_in_lean4/Axioms-and-Computation/#choice')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('judgemental-equality', $card$When are two terms judgementally equal in type theory?$card$, $card$When they compute to the same normal form.$card$, 'https://plato.stanford.edu/entries/type-theory-intuitionistic/#PropIden'),
    ('propositional-equality', $card$In type theory, what are the elements of the type $a = b$?$card$, $card$Proofs that $a$ and $b$ are equal.$card$, 'https://arxiv.org/pdf/1308.0729#page=59'),
    ('stuck-on-variable', $card$In type theory, why does a function defined by cases get stuck on a variable?$card$, $card$It can compute only when it sees a constructor, and a variable does not show one.$card$, 'https://arxiv.org/pdf/1308.0729#page=441'),
    ('quotient-type-definition', $card$What does a quotient of a type do?$card$, $card$It treats elements that are related as equal.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Axioms-and-Computation/#quotients'),
    ('proof-irrelevance-definition', $card$What does proof irrelevance say?$card$, $card$Any two proofs of the same proposition are equal.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('double-not-needs-cases', 'transport-vector-along-equality', 'what-transport-does', 'quotient-map-condition', 'what-irrelevance-hides');
