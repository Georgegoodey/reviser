INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'lean-mathlib';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'finding-theorems', 0, $$Mathlib and how to search it$$, $note$A mathematics paper cites known results instead of proving them again. A **formal proof** is written in so much detail that a computer can check every step. It needs known results even more. For Lean 4, they are in **Mathlib**, a shared library with hundreds of thousands of theorems. [1]

### What the library holds

The line `import Mathlib` at the top of a file makes the whole library available. It holds definitions, such as the real numbers and limits, and theorems about them. It also holds **tactics**, which are commands that build a proof or a part of one. [2]

A theorem in Mathlib is not an assumption. Lean's **kernel**, the part that accepts or rejects finished proofs, has checked the library. [1] The compiled files are on your own computer, usually downloaded once. Compiling them yourself can take over an hour. [3]

These notes were run with Lean 4.37.1 and the matching Mathlib. Names in the library can change later.

### Reading a small proof

```lean
import Mathlib

example (x y : ℝ) (h : y ≤ x) : 0 ≤ x - y := by
  exact sub_nonneg_of_le h
```

`example` states a theorem without a name. The brackets hold what is given: two real numbers, and a **hypothesis** `h`, which says `y ≤ x`. After the colon comes the **goal**, the statement to prove. When Lean shows a goal, it writes `⊢` before it. `by` starts a list of tactics. `exact` closes the goal with the proof that follows it, here the theorem `sub_nonneg_of_le` applied to `h`. [4] Lean reports no error, so the proof is accepted.

### Names describe statements

You can often guess a name, because most names spell out the statement. The conclusion comes first. The hypotheses follow, each after the word `of`, in the order in which the theorem takes them. [5]

| In a name | Meaning |
| --- | --- |
| `lt`, `le` | `<`, `≤` |
| `ne` | `≠` |
| `pos`, `nonneg` | `0 < …`, `0 ≤ …` |
| `add`, `sub`, `mul` | `+`, `-`, `*` |

Read `add_lt_add_of_lt_of_le` piece by piece:

1. Before the first `of` stands `add_lt_add`: the conclusion is one sum less than another.
2. The first hypothesis is `lt`, and the second is `le`.
3. Together: `a < b → c ≤ d → a + c < b + d`. The arrows mean "if `a < b` and `c ≤ d`, then `a + c < b + d`".

A few basic laws have traditional names instead, such as `mul_comm` for `a * b = b * a`. [5]

### Searching for a name

Inside a proof, `exact?` searches the imported library for a theorem that closes the whole goal, and suggests the line to write. `apply?` also accepts a theorem that leaves new goals to prove. [6]

```lean
example (a b c : ℝ) (h : a ≤ b) (hc : 0 ≤ c) :
    a * c ≤ b * c := by
  exact?
```

```text
Try this:
  [apply] exact mul_le_mul_of_nonneg_right h hc
```

In an editor, you can click on the suggestion to put it into your file. [8] Outside a proof, the website Loogle searches by the form of a statement. [7]

- A constant, such as `Real.sin`, finds theorems that mention it.
- A pattern finds theorems that contain an expression of that shape. Each `_` stands for any expression.
- Text in quotation marks must be a part of the theorem's **name**.
- Filters separated by commas must all match.

Suppose you want a fact about the absolute value of a sum. The pattern `|_ + _|` finds `abs_add_le`, which says `|a + b| ≤ |a| + |b|`.

**The usual mistake** is to type an English description into Loogle. In quotation marks it is compared with names, and no name contains `absolute value of a sum`. Write the shape instead. [7]$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$What Mathematicians Should Know about the Lean Theorem Prover (Thomas Hales)$$, 'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/'),
    (2, $$Mathlib: README$$, 'https://github.com/leanprover-community/mathlib4'),
    (3, $$Lean community: Forgetting the Mathlib cache$$, 'https://leanprover-community.github.io/extras/pitfalls.html#forgetting-the-mathlib-cache'),
    (4, $$Mathematics in Lean: Using theorems and lemmas$$, 'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#using-theorems-and-lemmas'),
    (5, $$Mathlib naming conventions: Identifiers and theorem names$$, 'https://mathlib.org/contribute/naming.html#identifiers-and-theorem-names'),
    (6, $$Lean documentation: exact? and apply?$$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.exact?'),
    (7, $$Loogle: Usage$$, 'https://loogle.lean-lang.org/'),
    (8, $$Formalizing the Proof of PFR in Lean 4 Using Blueprint (Terence Tao)$$, 'https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('nonneg-in-names', $card$In the name of a Mathlib theorem, what do `pos` and `nonneg` mean?$card$, $card$`pos` means `0 < …`, and `nonneg` means `0 ≤ …`.$card$, 'https://mathlib.org/contribute/naming.html#identifiers-and-theorem-names'),
    ('apply-search', $card$In Lean, what can `apply?` suggest that `exact?` cannot?$card$, $card$A theorem that leaves new goals to prove. `exact?` must close the goal.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.exact?'),
    ('loogle-commas', $card$In a Loogle search for Lean theorems, what does a comma between two filters mean?$card$, $card$Each result must match both filters.$card$, 'https://loogle.lean-lang.org/'),
    ('mathlib-cache', $card$Why download Mathlib's compiled files instead of compiling the library yourself?$card$, $card$Compiling it for the first time can take over an hour.$card$, 'https://leanprover-community.github.io/extras/pitfalls.html#forgetting-the-mathlib-cache')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('what-mathlib-is', 'lemma-name-conclusion-first', 'exact-question-mark-searches', 'loogle-search-by-shape');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'structures-sets', 1, $$Structures, sets and finite sets$$, $note$Rings, groups and sets occur in every branch of mathematics. A library would be huge if it proved each fact again for every number system. Mathlib proves a fact once, for everything that has the needed structure. [1]

### Structure in square brackets

A **monoid** has a multiplication that is associative and has a neutral element `1`. A **group** is a monoid in which every element has an inverse. [2] A **ring** has an addition that can be undone by subtraction, and a multiplication linked to it by the distributive law. A commutative ring is a ring in which also `a * b = b * a`. [1]

```lean
theorem add_self_mul {R : Type*} [Ring R] (a b : R) :
    (a + a) * b = a * b + a * b := by
  rw [add_mul]
```

There are three kinds of brackets:

- `(a b : R)` holds what you give yourself when you use the theorem: two elements of `R`.
- `{R : Type*}` says that `R` may be any **type**, a kind of object such as the integers `ℤ` or the real numbers `ℝ`. The curly brackets tell Lean to work out `R` from the rest. [3]
- `[Ring R]` says that `R` has a ring structure. Lean fills this in by **instance search**: it looks through the structures that are registered for a type, called **instances**. You do not write it. If Lean finds none, it reports an error. [4]

`rw` rewrites the goal with an equation, here `add_mul`, which says `(a + b) * c = a * c + b * c`. [3]

### Stronger structures reuse weaker theorems

```lean
example (a b : ℤ) : (a + a) * b = a * b + a * b :=
  add_self_mul a b

example {S : Type*} [CommRing S] (a b : S) :
    (a + a) * b = a * b + a * b :=
  add_self_mul a b
```

After `:=` comes the proof, here the earlier theorem applied to `a` and `b`. Lean accepts both. In the second, only `CommRing S` is given, yet the theorem needs `Ring S`. Every commutative ring is a ring, and instance search knows how to get the weaker structure from the stronger one. So a theorem about a weaker structure holds for every stronger one, with nothing to prove or declare again. [1] The same is true of monoids and groups, where the weaker structure is the monoid. This is why many facts that you might look for under groups are stated for monoids. [2]

**The usual mistake** is to go the other way. The integers form a ring. The natural numbers do not, because they have no negatives, so `add_self_mul` fails for `a b : ℕ`:

```text
failed to synthesize instance of type class
  Ring ℕ
```

### `Set` and `Finset`

A `Set α` holds elements of one type `α`. It is made from a **predicate**, a condition that each element either meets or not. [5] `{n : ℕ | 100 < n}` is the set of natural numbers above 100. To prove that 250 belongs to it, you prove `100 < 250`. Such a set may be infinite.

A `Finset α` is a finite set stored as data: a list in which order does not matter and no element occurs twice. [6] So Lean can count and add up its elements. [7]

```lean
def few : Finset ℕ := {2, 3, 3, 5}
#eval few.card
#eval ∑ i ∈ few, i
```

```text
3
10
```

`def` gives the finite set the name `few`, `#eval` prints a value, `card` counts the elements, and `∑` adds them up. The second `3` changes nothing. You can prove theorems about both kinds of set.

### Routine steps with `aesop`

`x ∈ s ∩ t` means that `x` is in both sets, and `x ∈ s ∪ t` that it is in at least one. The **goal** is what is left to prove, and Lean writes `⊢` before it. Many goals about sets only ask you to take such facts apart and put them together again.

```lean
example {α : Type*} (s t u : Set α) (x : α) :
    x ∈ s ∩ (t ∩ u) → x ∈ u ∪ s := by
  aesop
```

`aesop` searches for a proof by applying a set of registered rules, and it simplifies as it goes. [8] It suits goals that need only logic, such as "and", "or" and membership. `aesop?` also prints the proof it found. [8]$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics in Lean: Algebraic structures$$, 'https://leanprover-community.github.io/mathematics_in_lean/C07_Structures.html#algebraic-structures'),
    (2, $$Mathematics in Lean: Monoids and groups$$, 'https://leanprover-community.github.io/mathematics_in_lean/C09_Groups_and_Rings.html#monoids-and-groups'),
    (3, $$Mathematics in Lean: Proving identities in algebraic structures$$, 'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#proving-identities-in-algebraic-structures'),
    (4, $$Lean Language Reference: Type classes$$, 'https://lean-lang.org/doc/reference/latest/Type-Classes/'),
    (5, $$Mathlib documentation: Set$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Set/Defs.html#Set'),
    (6, $$Mathlib documentation: Finset$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Finset/Defs.html#Finset'),
    (7, $$Mathematics in Lean: Finsets and fintypes$$, 'https://leanprover-community.github.io/mathematics_in_lean/C06_Discrete_Mathematics.html#finsets-and-fintypes'),
    (8, $$Lean documentation: aesop$$, 'https://leanprover-community.github.io/mathlib4_docs/Aesop/Frontend/Tactic.html#Aesop.Frontend.Parser.aesopTactic')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('curly-bracket-argument', $card$In a Lean theorem, what do curly brackets around an argument mean, as in `{R : Type*}`?$card$, $card$Lean works the argument out from the rest, so you do not write it.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#proving-identities-in-algebraic-structures'),
    ('ring-theorem-naturals', $card$In Lean, why does a theorem that needs `[Ring R]` fail for the natural numbers?$card$, $card$They have no negatives, so they are not a ring, and Lean finds no instance.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C07_Structures.html#algebraic-structures'),
    ('prove-set-membership', $card$In Lean, `{x | p x}` is the set of all `x` that meet a condition `p`. How do you prove `a ∈ {x | p x}`?$card$, $card$Prove `p a`: that `a` meets the condition.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Data/Set/Defs.html#Set'),
    ('aesop-question-mark', $card$What does `aesop?` do in Lean that `aesop` does not?$card$, $card$It also prints the proof that it found.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Aesop/Frontend/Tactic.html#Aesop.Frontend.Parser.aesopTactic')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('bracket-instance-argument', 'weaker-class-lemma-reused', 'finset-versus-set', 'aesop-routine-logic');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'algebra-inequality-tactics', 2, $$Tactics for algebra and inequalities$$, $note$On paper, you write "expand the brackets" or "add the two inequalities" and move on. Mathlib has tactics that take such steps for you. Each one handles one kind of goal and fails on others, so you need to know which to pick. The **goal** is what is left to prove, and Lean writes `⊢` before it. The **hypotheses** are the facts you are given. All variables here are real numbers.

### `ring`: equations that always hold

```lean
example (x y : ℝ) : (x - y) * (x + y) = x ^ 2 - y ^ 2 := by
  ring
```

`ring` rewrites both sides to one standard form and checks that the two forms are the same. [1] So it proves equations that follow from the rules for `+`, `-` and `*` alone, whatever the variables are. It does not use your hypotheses [2], and it does not prove inequalities. It also does not cancel a division such as `x / x`, because that is not 1 when `x` is 0. [1]

### `linarith`: adding up inequalities

An expression is **linear** if it only adds up fixed numbers and variables multiplied by fixed numbers, like `3 * x + y + 2`. `linarith` proves a linear inequality from linear hypotheses. It assumes that the goal is false, and looks for multiples of the facts that add up to a contradiction. [3]

```lean
example (p q r : ℝ) (h₁ : p ≤ q) (h₂ : q + 3 < r) : p < r := by
  linarith
```

Here `p ≤ q < q + 3 < r`. `linarith` does not multiply one variable or hypothesis by another, and it does not know that squares are not negative. Nor does it find a number whose existence is claimed by `∃` ("there is"). The variant `nlinarith` tries some products first and so proves some non-linear goals. [3]

### Giving `linarith` a square

You can hand over extra facts in square brackets. [3] A useful one is `sq_nonneg t`, which says `0 ≤ t ^ 2` for any `t`. [4]

```lean
example (x : ℝ) : 6 * x ≤ x ^ 2 + 9 := by
  linarith [sq_nonneg (x - 3)]
```

1. The fact is `0 ≤ (x - 3) ^ 2`.
2. Expanded, it says `0 ≤ x ^ 2 - 6 * x + 9`.
3. Adding `6 * x` to both sides gives the goal.

Once the square is expanded, `x ^ 2` counts as one unknown, and the rest is linear. Choose the square by its middle term. The goal bounds `6 * x` from above, so the expansion must contain `- 6 * x`. With `sq_nonneg (x + 3)`, the term is `+ 6 * x`. That fact is true too, but `linarith` fails with it.

### `positivity`: comparing with 0

`positivity` proves goals of exactly three forms: `0 ≤ e`, `0 < e` and `e ≠ 0`. It works through the parts of `e`. If it can show that the parts are positive, or at least not negative, it combines this into a result for `e`. [5]

```lean
example (x : ℝ) : 0 ≤ 3 * x ^ 4 + |x| := by
  positivity
```

An even power and an absolute value are never negative, so neither is the sum. If one part of a sum is positive, such as the number 2, and the others are not negative, the sum is even positive, and `positivity` can prove that with `<`. A single variable may have either sign, so nothing is known about a product such as `x * y` without hypotheses. A subtraction with variables also stops it if no hypothesis compares the two sides. [7] It fails on `0 ≤ x ^ 2 - 4 * x + 4`, although this is `(x - 2) ^ 2`.

### `gcongr`: comparing matching shapes

Suppose both sides of an inequality have the same pattern and differ only in some places. `gcongr` reduces the goal to comparing those places. [6]

```lean
example (k p q : ℝ) (h : p + 2 ≤ q + 2) :
    k ^ 4 * p ≤ k ^ 4 * q := by
  gcongr
  linarith
```

After `gcongr`, the only goal left is `p ≤ q`. Parts that are equal on both sides leave no goal. Each place that differs leaves one, unless a hypothesis already settles it. [6]

Multiplying an inequality by `k ^ 4` is only allowed if `0 ≤ k ^ 4`. `gcongr` tries to prove such a **side condition** itself, with `positivity`. [6] If that fails, you get it as another goal. With `k` in place of `k ^ 4`, two goals remain: `0 ≤ k` and `p ≤ q`.$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathlib documentation: The ring tactic$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Ring/Basic.html'),
    (2, $$Mathematics in Lean: Calculating$$, 'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#calculating'),
    (3, $$Mathlib documentation: linarith$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Linarith/Frontend.html'),
    (4, $$Mathematics in Lean: Using theorems and lemmas$$, 'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#using-theorems-and-lemmas'),
    (5, $$Mathlib documentation: positivity$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Positivity/Core.html#Mathlib.Tactic.Positivity.positivity'),
    (6, $$Mathlib documentation: The gcongr tactic$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/GCongr/Core.html'),
    (7, $$Mathlib documentation: positivity for a subtraction$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Positivity/Basic.html#Mathlib.Meta.Positivity.evalSub')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('ring-method', $card$How does the `ring` tactic in Lean prove an equation?$card$, $card$It rewrites both sides to a standard form and checks that the forms are the same.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Ring/Basic.html'),
    ('linear-expression', $card$What makes an expression linear, for the tactic `linarith` in Lean?$card$, $card$It only adds up fixed numbers and variables multiplied by fixed numbers.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Linarith/Frontend.html'),
    ('nlinarith-extra', $card$What can `nlinarith` in Lean do that `linarith` cannot?$card$, $card$Prove some goals that are not linear.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Linarith/Frontend.html'),
    ('positivity-method', $card$How does `positivity` in Lean deal with a long expression?$card$, $card$It shows that the parts are positive or not negative, and combines the results.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Positivity/Core.html#Mathlib.Tactic.Positivity.positivity')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('ring-proves-identities', 'linarith-linear-goals', 'positivity-goal-shape', 'gcongr-remaining-goals', 'square-hint-for-linarith');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'functions-with-default-values', 3, $$Division, subtraction and conversions$$, $note$On paper, `8 / 0` has no value. In Lean it does. If you do not know this, you may state a theorem that is false, and then wonder why no tactic proves it.

### Every function gives a result

A function that Lean lets you reason about in proofs is **total**: it returns something for every input of its type, and it cannot stop with an error. [1] Mathlib could ask for a proof that the denominator is not 0 before each division. That would be tedious. Instead, it picks a fixed result for the inputs without a sensible one. Such a result is called a **junk value**. [1]

| Expression | Result in Mathlib |
| --- | --- |
| `x / 0` for a real `x` | `0` [1] |
| `Real.sqrt x` for a negative `x` | `0` [2] |
| `m - n` for natural numbers with `m < n` | `0` [3] |

This is a definition, not a contradiction. Lean's `/` agrees with ordinary division whenever the denominator is not 0. The condition moves into the theorems: a law that cancels a denominator asks for a proof that it is not 0. [1] [4]

### Dividing whole numbers

With natural numbers, `/` rounds down, so that the result is a natural number again. [5] `17 / 5` is `3`. With real numbers, it is `3.4`.

A statement may mix both kinds. `(e : ℝ)` says that `e` is to be read as a real number. If `e` is a natural number, it is converted, which is called a **cast**. The cast does not go back and change how `e` was calculated. So look at the numbers that are divided:

- In `((17 / 5 : ℕ) : ℝ)`, the inner label makes it a division of natural numbers. It gives `3`, and then `3` becomes a real number.
- In `(17 : ℝ) / 5`, the 17 is real before the division, so the result is `3.4`. The same holds for `(17 / 5 : ℝ)`, where nothing marks the 17 and the 5 as natural numbers.

### Checking with `norm_num`

`norm_num` works out expressions made of concrete numbers, without variables. It then proves `=`, `≠`, `<` or `≤` between them. [6] You can test your understanding with it:

```lean
example : (8 : ℝ) / 0 = 0 := by norm_num
example : ((17 / 5 : ℕ) : ℝ) = 3 := by norm_num
example : (17 : ℝ) / 5 = 3.4 := by norm_num
example : (17 : ℝ) / 5 < 3.5 := by norm_num
```

Lean accepts all four.

### Clearing denominators

`field_simp` simplifies fractions. It brings them to a common denominator, or removes the denominators from an equation by multiplying. It only cancels a denominator if it can show that it is not 0, for example from a hypothesis. Otherwise it skips that step. [7]

```lean
example (x : ℝ) (hx : x ≠ 0) :
    (x ^ 2 + 3 * x) / x = x + 3 := by
  field_simp
```

Often an equation without fractions is left, and `ring`, which proves equations that follow from the rules of algebra, finishes it. The tactic `field` does both steps. [7]

### The usual mistake: a missing condition

Leave out `hx`, and the proof stops here:

```text
unsolved goals
x : ℝ
⊢ x * (x + 3) / x = x + 3
```

The sign `⊢` stands before the goal. Another tactic will not help, because the statement is false. Put in 0 for `x`. The left side is `0 / 0`, which is `0`, and the right side is `3`.

So if tactics get stuck on a fraction, test the statement with a denominator of 0. If it fails there, the cure is a new hypothesis that the denominator is not 0. There is no type error to warn you: `/` takes two numbers and no proof. [1]$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Lean community: Division by 0$$, 'https://leanprover-community.github.io/extras/pitfalls.html#division-by-0'),
    (2, $$Lean community: Other partial functions$$, 'https://leanprover-community.github.io/extras/pitfalls.html#other-partial-functions'),
    (3, $$Lean community: Natural number subtraction$$, 'https://leanprover-community.github.io/extras/pitfalls.html#natural-number-subtraction'),
    (4, $$Xena Project: Division by zero in type theory$$, 'https://xenaproject.wordpress.com/2020/07/05/division-by-zero-in-type-theory-a-faq/'),
    (5, $$Lean community: Integer division$$, 'https://leanprover-community.github.io/extras/pitfalls.html#integer-division'),
    (6, $$Mathlib documentation: norm_num$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/NormNum/Core.html#Mathlib.Tactic.normNum'),
    (7, $$Mathlib documentation: field_simp$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/FieldSimp.html#Mathlib.Tactic.FieldSimp.fieldSimp')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('total-function', $card$What does it mean that functions in Lean are total?$card$, $card$They return a result for every input of their type, and cannot stop with an error.$card$, 'https://leanprover-community.github.io/extras/pitfalls.html#division-by-0'),
    ('junk-value', $card$In Mathlib, what is a junk value?$card$, $card$A fixed result for inputs where the function has no sensible one.$card$, 'https://leanprover-community.github.io/extras/pitfalls.html#division-by-0'),
    ('sqrt-negative', $card$What is `Real.sqrt x` in Mathlib when `x` is negative?$card$, $card$`0`, a junk value.$card$, 'https://leanprover-community.github.io/extras/pitfalls.html#other-partial-functions'),
    ('field-tactic', $card$What does the tactic `field` in Mathlib do?$card$, $card$It clears denominators with `field_simp` and then finishes with `ring`.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/FieldSimp.html#Mathlib.Tactic.FieldSimp.fieldSimp')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('division-by-zero-is-zero', 'cast-after-nat-division', 'norm-num-concrete-numbers', 'field-simp-needs-nonzero');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'limits-large-numbers', 4, $$Limits, large numbers and derivatives$$, $note$Mathematicians say "for large `n`", "infinitely often" and "close to `x`" and understand each other. In Lean, each phrase needs an exact form, and two that sound alike can differ in meaning.

### For all large numbers, or again and again

A **predicate** `P` on the natural numbers, written `P : ℕ → Prop`, is a condition that each number meets or does not meet. Write `∀` for "for all", `∃` for "there is" and `∧` for "and". Read the comma after `∃ N` as "such that", and `atTop` as "as `n` gets large". Two statements are easy to confuse:

| In words | Written out | Mathlib's notation |
| --- | --- | --- |
| `P` holds **eventually**: from some point on, always | `∃ N, ∀ n ≥ N, P n` | `∀ᶠ n in atTop, P n` [1] |
| `P` holds **frequently**: beyond every point, again | `∀ N, ∃ n ≥ N, P n` | `∃ᶠ n in atTop, P n` [1] |

Let `P n` say that `n` is divisible by 10. Beyond every `N` there is such a number, so `P` holds frequently. But whatever `N` you pick, `P` fails at some later number, so it does not hold eventually.

On the natural numbers, "frequently" means "for infinitely many". A finite collection of numbers has a largest one, and `P` would fail beyond it. You can also use `<`: `∀ N, ∃ n, N < n ∧ P n`. For prime numbers, `P n` would be `n.Prime`, which says that `n` is prime.

### Small changes, different claims

Take the last statement and change it:

- `∃ n, ∀ N, N < n ∧ P n` swaps the first two parts. One fixed `n` would have to be larger than every number, even itself. This is always false.
- `∀ N, ∃ n, N < n → P n` has an arrow, "if … then", in place of `∧`. An "if" statement is true when its first part is false. So pick an `n` that is not above `N`, and there is nothing to show. This is always true.
- `∀ N, P N → ∃ n, N ≤ n ∧ P n` assumes `P N`. Pick `n = N`. This is always true as well.

Lean accepts all three as statements. Only the reader can see that they say something else.

### Limits

A sequence of real numbers is a function `u : ℕ → ℝ`. It **converges** to `x` if, for every `ε > 0`, there is an `N` such that `|u n - x| < ε` for all `n ≥ N`. [2] However small the distance, the sequence eventually stays within it.

There are many kinds of limit: at a point, from one side, at infinity. Mathlib covers them with one definition, based on **filters**. A filter describes a way of approaching something. `atTop` stands for "`n` gets large", and `𝓝 x` for "close to `x`". [1]

```lean
open Filter Topology

example : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat
```

`open` lets you use short names, and `fun n ↦ …` is the function that sends `n` to the expression. `Tendsto f F G` says that `f` approaches `G` as its input approaches `F`. Here it says that `1 / (n + 1)` converges to 0. With these two filters, `Tendsto` means the convergence defined above. [1] The terms never equal 0, and they need not: a limit is about getting and staying close.

### Derivatives

`deriv f x` is the derivative of `f` at `x`, the slope of its graph there. Lean wants a result even where there is none, and Mathlib then returns `0`. [3] So `deriv f x = 0` has two possible reasons: the derivative is 0, or `f` has no derivative there. Take a function that jumps from 0 to 1 at the point 0. It has no derivative there, but `deriv` still gives `0`.

`HasDerivAt f d x` says that `f` has a derivative at `x`, and that it is `d`. [4] For example, `HasDerivAt (fun y ↦ y ^ 2) (2 * x) x` is true. From `HasDerivAt f d x` follows `deriv f x = d`, but not the other way round when `d` is 0. [3]

**The usual mistake** is to state a claim with `deriv` alone. Use `HasDerivAt` if the existence of the derivative is part of the claim.$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Mathematics in Lean: Filters$$, 'https://leanprover-community.github.io/mathematics_in_lean/C11_Topology.html#filters'),
    (2, $$Mathematics in Lean: Sequences and convergence$$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#sequences-and-convergence'),
    (3, $$Mathematics in Lean: Elementary differential calculus$$, 'https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus'),
    (4, $$Mathlib documentation: HasDerivAt$$, 'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Analysis/Calculus/Deriv/Basic.html#HasDerivAt')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('frequently-at-top', $card$In Mathlib, what does `∃ᶠ n in atTop, P n` say about natural numbers `n`?$card$, $card$For every `N` there is an `n ≥ N` with `P n`. So `P` holds infinitely often.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C11_Topology.html#filters'),
    ('convergence-definition', $card$When does a sequence of real numbers converge to $x$, in terms of a distance $\varepsilon$?$card$, $card$For every $\varepsilon > 0$, all terms from some point on are within $\varepsilon$ of $x$.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#sequences-and-convergence'),
    ('why-filters', $card$Why does Mathlib define limits with filters?$card$, $card$One definition then covers every kind of limit: at a point, from one side or at infinity.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C11_Topology.html#filters'),
    ('hasderivat-gives-deriv', $card$In Mathlib, what is `deriv f x` if `HasDerivAt f d x` holds?$card$, $card$`d`.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C12_Differential_Calculus.html#elementary-differential-calculus')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('tendsto-sequence-limit', 'eventually-unfolded', 'formalise-infinitely-many-primes', 'deriv-junk-value');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'statements-blueprints', 5, $$Checking statements and sharing the work$$, $note$When Lean accepts a proof, you no longer have to check its steps. You still have to check what was proved. In a large project, you also have to keep track of what is still missing.

### What the kernel does not check

The kernel, the part of Lean that accepts or rejects proofs, checks that each proof really proves its Lean statement. It cannot know whether this statement says what you meant. [1] An example of a statement with a hidden fault:

```lean
theorem double_back (n : ℕ) : 2 * (n - 3) + 6 = 2 * n := by
  omega
```

On paper, this is simple algebra. But `omega`, a tactic for linear arithmetic with whole numbers [2], cannot prove it:

1. Subtraction of natural numbers stops at 0, so that the result is a natural number. [3]
2. Try `n = 1`. Then `n - 3` is `0`, and the left side is `2 * 0 + 6 = 6`.
3. The right side is `2`, so the statement is false.

For natural numbers, `m - k` is the true difference only if `k ≤ m`, that is, if you do not take away more than there is. That comparison is the hypothesis to add. Here it is `3 ≤ n`. The corrected theorem:

```lean
theorem double_back (n : ℕ) (h : 3 ≤ n) :
    2 * (n - 3) + 6 = 2 * n := by
  omega
```

Lean accepts this. Try small and extreme values, such as 0, before you start a proof.

### Proofs written by AI

**Autoformalisation** means that an AI turns mathematics from a book or paper into formal proofs, for example in Lean. [4] A wrong step is not the main danger, because the kernel rejects it, apart from rare bugs in the kernel itself. [4] This assumes an honest file. One that you do not trust needs a separate check. The danger is a correct proof of the wrong statement. A condition may be missing, or a definition may not mean what its name suggests. So a person must compare the statement and its definitions with the original. This is usually much easier than checking the proof. [4]

### Gaps marked with `sorry`

`sorry` stands in for a missing proof. Lean gives a warning, but it lets you use the unfinished theorem. Here the second proof is complete in itself:

```lean
theorem key_bound (n : ℕ) : n < 2 ^ n := by
  sorry

theorem final (n : ℕ) : n ≤ 2 ^ n := by
  exact le_of_lt (key_bound n)

#print axioms final
```

```text
'final' depends on axioms: [propext, sorryAx]
```

An **axiom** is accepted without proof. `#print axioms` lists all axioms behind a theorem, including those of the theorems it uses. Three are standard: `propext`, `Classical.choice` and `Quot.sound`. `sorryAx` means that there is a gap somewhere. [5] So `final` is not fully proved, although its own lines hold no `sorry`.

### Blueprints

A large proof is too much for one person to hold in the head. Many projects therefore write a **blueprint**. It is a text for people that breaks the proof into small definitions and lemmas and links each one to its Lean code. A **lemma** is a smaller theorem on the way to the main one. From the blueprint comes a **dependency graph**, a diagram of which result uses which. Its colours show what is done: whether the statement is in Lean, and whether the proof is. [6]

To use a lemma, you need its statement, not its proof. Once the statement is written in Lean, people can build on it while someone else proves it. In this way, many people work at the same time. A result is fully proved only when its own proof and the proofs of everything it depends on are finished. [6]

**The usual mistake** is to treat a statement as settled because others already build on it. If it turns out to need another hypothesis, every proof that uses it must now supply that hypothesis. Check the statements with care before the work is shared out.$note$
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Lean Language Reference: Validating a Lean proof$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/'),
    (2, $$Lean documentation: omega$$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.omega'),
    (3, $$Lean community: Natural number subtraction$$, 'https://leanprover-community.github.io/extras/pitfalls.html#natural-number-subtraction'),
    (4, $$What Mathematicians Should Know about the Lean Theorem Prover (Thomas Hales)$$, 'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/'),
    (5, $$Lean Language Reference: Printing axioms$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    (6, $$Formalizing the Proof of PFR in Lean 4 Using Blueprint (Terence Tao)$$, 'https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('sorry-meaning', $card$What does `sorry` do in a Lean proof?$card$, $card$It stands in for a missing proof. Lean gives a warning but lets you go on.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    ('sorryax-in-list', $card$In Lean, what does `sorryAx` in the output of `#print axioms` tell you?$card$, $card$The theorem, or something it depends on, is not fully proved.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    ('standard-axioms', $card$Name the three standard axioms that a finished Lean proof may depend on.$card$, $card$`propext`, `Classical.choice` and `Quot.sound`.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    ('dependency-graph', $card$What does the dependency graph of a Lean blueprint show?$card$, $card$Which result uses which, and how much of each is already in Lean.$card$, 'https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('nat-subtraction-missing-hypothesis', 'autoformalisation-main-risk', 'what-a-blueprint-is', 'work-ahead-of-unproved-lemma');
