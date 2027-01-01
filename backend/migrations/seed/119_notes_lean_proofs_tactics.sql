INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'lean-proofs-tactics';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'proofs-are-terms', 0, $$Propositions are types, proofs are terms$$, $note$A proof on paper has to convince a reader. A proof in **Lean** is an expression that a program checks. That works because Lean treats statements as types and proofs as values of those types. [1] The code in these notes was run in Lean 4.37.1.

### Statements are types

An expression in Lean is called a **term**, and every term has a type. `3 : Nat` says that the term `3` has the type `Nat`, the natural numbers 0, 1, 2 and so on. A **proposition** is a statement that is open to proof, and false statements are propositions too. [2] `Prop` is the type of all propositions.

Each proposition is itself a type, and its terms are its proofs. So `h : a` reads "`h` is a proof of `a`". To prove `a`, you build a term of type `a`, and Lean checks the proof by checking the type of that term. [1]

```lean
theorem sum : 3 + 4 = 7 := rfl
```

After `theorem` come a name, a colon, the proposition, `:=` and the proof. [3] `rfl` proves that something equals itself. It works here because both sides compute to the same number. [4] Lean shows no error, so the proof is accepted.

### Implication is a function

`a → b` means "if `a`, then `b`". A proof of it is a function that turns any proof of `a` into a proof of `b`. [1] To use an implication, apply it: for `f : a → b` and `ha : a`, the term `f ha` proves `b`. Lean needs no brackets around the argument. To prove an implication, write a function: `fun ha => …` takes a proof `ha` and returns what follows the arrow `=>`. [3]

```lean
theorem once (a b : Prop) (f : a → a → b) : a → b :=
  fun ha => f ha ha
```

The brackets before the last colon list what is given: two propositions and the proof `f`. Lean reads `a → a → b` as `a → (a → b)`. [5] So `f ha` proves `a → b`, and `f ha ha` proves `b`.

**The usual mistake** is to use an implication backwards. With `f : a → b` and `hb : b`, the term `f hb` is rejected, because `f` expects a proof of `a`:

```text
Application type mismatch: The argument
  hb
has type
  b
but is expected to have type
  a
```

### "And" is a pair

`a ∧ b` means "`a` and `b`". Its proof is a pair `⟨ha, hb⟩` of two proofs. From `h : a ∧ b` you get the parts back as `h.left` and `h.right`. [6] A function can also take its pair apart at once, with a pattern in angle brackets: [7]

```lean
theorem use (a b : Prop) : a ∧ (a → b) → b :=
  fun ⟨ha, f⟩ => f ha
```

This function has **one** argument, a pair. Without the angle brackets, `fun ha f => f ha` has two arguments, one after the other. It proves a different statement, `a → (a → b) → b`.

### "Not" is a function too

`False` is a proposition that has no proof of its own. `¬a`, "not `a`", is defined as `a → False`. So a proof of `¬a` is a function that turns a proof of `a` into a proof of `False`. In the other direction, if `hna : ¬a` and `ha : a`, then `hna ha` proves `False`. [8]

```lean
theorem notBoth (a b : Prop) (hna : ¬a) : ¬(a ∧ b) :=
  fun ⟨ha, _⟩ => hna ha
```

The statement `¬(a ∧ b)` unfolds to its definition, `a ∧ b → False`, so the function receives a pair. The `_` stands for the part that is not needed. Whenever a term proves a negation, you can apply that term to one more proof, because a negation is a function.

### `sorry` leaves a gap

```lean
theorem wrong : 2 * 3 = 7 := sorry
```

```text
declaration uses `sorry`
```

This message is a warning, not an error. `sorry` is accepted as a proof of anything, even of a false statement. It marks a step to be filled in later. Until then, that step has not been proved. [9]$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Theorem Proving in Lean 4: Propositions as Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types'),
    (2, $$Lean Language Reference: Propositions$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions'),
    (3, $$Theorem Proving in Lean 4: Working with Propositions as Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#working-with-propositions-as-types'),
    (4, $$Theorem Proving in Lean 4: Equality$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#equality'),
    (5, $$Theorem Proving in Lean 4: Propositional Logic$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositional-logic'),
    (6, $$Theorem Proving in Lean 4: Conjunction$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#conjunction'),
    (7, $$Theorem Proving in Lean 4: The Existential Quantifier$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-existential-quantifier'),
    (8, $$Theorem Proving in Lean 4: Negation and Falsity$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#negation-and-falsity'),
    (9, $$Theorem Proving in Lean 4: Examples of Propositional Validities$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#examples-of-propositional-validities')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('prop-type', $card$What is `Prop` in Lean?$card$, $card$The type of all propositions. Each proposition is itself a type.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types'),
    ('negation-definition', $card$How does Lean define `¬p`?$card$, $card$As `p → False`.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#negation-and-falsity'),
    ('arrow-grouping', $card$How does Lean read `p → q → r`?$card$, $card$As `p → (q → r)`: a function that takes a proof of `p`, then a proof of `q`.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositional-logic'),
    ('pattern-in-fun', $card$In Lean, what do the angle brackets in `fun ⟨x, y⟩ => …` mean?$card$, $card$The function takes one argument, a pair, and names its two parts.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-existential-quantifier')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('proof-is-a-term', 'implication-is-a-function', 'prove-not-and', 'sorry-is-a-hole');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'tactics-and-goals', 1, $$Tactics and the proof state$$, $note$A long proof is hard to write as a single term. **Tactics** are instructions that build the term one step at a time, while Lean shows what is left to prove. [1]

### Reading the state

The word `by` starts a block of tactics. [2] At each point, Lean shows one or more **goals**. A goal has the thing to prove after the sign `⊢`, and above it the **context**: everything you may use, each with a name and a type. [3] A proof in the context is called a **hypothesis**. All goals together are the **proof state**. The proof is complete when no goal is left. [1]

| Tactic | For a goal like | What it does |
| --- | --- | --- |
| `intro ha` | `a → b` | adds `ha : a` to the context and leaves `b` |
| `constructor` | `a ∧ b` | leaves one goal for each part |
| `left` or `right` | `a ∨ b` ("`a` or `b`") | leaves `a`, or leaves `b` |
| `apply f` | the conclusion of `f` | leaves one goal for each premise still missing |
| `exact t` | the type of `t` | closes the goal with the term `t` |

The table follows these pages: [4] [2] [5] [6]

A **premise** of `f` is something that stands before an arrow. The **conclusion** stands after the last arrow.

### Step by step

```lean
theorem both (a b c : Prop) (f : a → b) (g : a → c) : a → b ∧ c := by
  intro ha
  constructor
  · apply f
    exact ha
  · exact g ha
```

After `intro ha`, the state is:

```text
a b c : Prop
f : a → b
g : a → c
ha : a
⊢ b ∧ c
```

`constructor` replaces this goal by two, `⊢ b` and `⊢ c`, with the same context. Each dot `·` works on one of them. [2] In the first, `apply f` works backwards: to get `b`, it is enough to have `a`. So the goal becomes `⊢ a`, and `ha` closes it. With two premises, `apply` would leave two goals. None of this adds a premise to the context: premises are what you still have to prove.

### Goals with "not"

`¬a` is defined as `a → False`. So `intro` works on a negation as it does on any implication: it adds a proof of `a` and leaves the goal `False`. [7]

```lean
example (a b : Prop) (h : ¬(a ∨ b)) : ¬a := by
  intro ha
  apply h
  left
  exact ha
```

An `example` is a theorem without a name. [8] After `intro ha`, the context holds `ha : a` and the goal is `False`. The conclusion of `h` is `False`, so `apply h` leaves its premise, `a ∨ b`.

### Cases and helper facts

```lean
example (a b c d : Prop) (h : a ∨ b) (f : a → c) (g : b → c)
    (k : c → d) : d := by
  have hc : c := by
    rcases h with ha | hb
    · exact f ha
    · exact g hb
  exact k hc
```

`have` proves a helper fact on the way. Its own block proves `c`. Afterwards `hc : c` is in the context, and the main goal is still `d`. [9] The name `hc` exists only inside this proof.

`rcases` takes a hypothesis apart. From `h : a ∨ b` you do not know which side holds, so you must be ready for either. You get the same goal twice, here `c`: once with `ha : a` in the context, and once with `hb : b`. [6]

**The usual mistake** is to mix up "and" with "or". A hypothesis `a ∧ b` gives you both parts, so `rcases h with ⟨ha, hb⟩` leaves one goal with two new facts. [5] A hypothesis `a ∨ b` leaves two goals with one new fact each. In a goal it is the other way round: for `a ∧ b` you prove both parts, and for `a ∨ b` you choose one side.$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Lean Language Reference: Tactic Proofs$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/#tactics'),
    (2, $$Theorem Proving in Lean 4: Entering Tactic Mode$$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#entering-tactic-mode'),
    (3, $$Lean Language Reference: Reading Proof States$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Reading-Proof-States/#proof-states'),
    (4, $$Theorem Proving in Lean 4: Basic Tactics$$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#basic-tactics'),
    (5, $$Mathematics in Lean: Conjunction and Iff$$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#conjunction-and-iff'),
    (6, $$Mathematics in Lean: Disjunction$$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#disjunction'),
    (7, $$Mathematics in Lean: Negation$$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#negation'),
    (8, $$Theorem Proving in Lean 4: Conjunction$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#conjunction'),
    (9, $$Theorem Proving in Lean 4: Introducing Auxiliary Subgoals$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#introducing-auxiliary-subgoals')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('turnstile', $card$In a Lean proof state, what stands after the sign `⊢`, and what stands above it?$card$, $card$After it, what is to be proved. Above it, the context: what you may use.$card$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Reading-Proof-States/#proof-states'),
    ('exact-tactic', $card$What does the Lean tactic `exact t` do?$card$, $card$It closes the goal, if the term `t` has exactly the goal as its type.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#entering-tactic-mode'),
    ('left-right', $card$Which Lean tactics choose a side when the goal is `a ∨ b`?$card$, $card$`left` leaves the goal `a`, and `right` leaves the goal `b`.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#disjunction'),
    ('rcases-on-and', $card$What does `rcases h with ⟨ha, hb⟩` leave when `h : a ∧ b`?$card$, $card$The same single goal, with both `ha : a` and `hb : b` in the context.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#conjunction-and-iff'),
    ('proof-complete', $card$When is a tactic proof in Lean complete?$card$, $card$When no goals are left.$card$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/#tactics')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('constructor-splits-and', 'have-adds-a-fact', 'intro-on-negation', 'apply-creates-premises', 'rcases-on-or');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'quantifiers', 2, $$For all and there exists$$, $note$Most statements are about many objects: every number has some property, or some number has it. Such statements need `∀`, "for all", and `∃`, "there exists".

Below, `P : Nat → Prop` is a **predicate**: for each number `n`, `P n` is a proposition. [1]

### For all

A proof of `∀ n : Nat, P n` is a function: given any number `n`, it returns a proof of `P n`. To prove it, start with `intro n`. The name `n` then stands for an arbitrary number. To use `h : ∀ n : Nat, P n`, apply it: `h 5` proves `P 5`. [1] [2]

### There exists

A proof of `∃ n : Nat, P n` is a pair. First comes the **witness**, a number that you choose. Then comes a proof that this very number has the property. [3]

```lean
example : ∃ n : Nat, n + 4 = 10 := ⟨6, rfl⟩
```

With the witness 6, the property reads `6 + 4 = 10`, and `rfl` proves it by computing. With the witness 5, Lean would want a proof of `5 + 4 = 10` and reject the pair.

To use such a fact in a proof, `obtain` takes the pair apart: [4]

```lean
example (P Q : Nat → Prop) (h : ∃ k, P k)
    (all : ∀ k, P k → Q k) : ∃ k, Q k := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, all k hk⟩
```

After `obtain`, the context holds a number `k` and the fact `hk : P k`. Here `all k hk` proves `Q k`, so the same `k` can serve as the new witness. But `hk` is all you know about `k`. Its value stays hidden, and any further property of `k` needs a proof of its own. [3] [5]

### The order matters

```lean
example : ∀ n : Nat, ∃ m : Nat, n < m :=
  fun n => ⟨n + 1, Nat.lt_succ_self n⟩

example : ∃ m : Nat, ∀ n : Nat, n * m = n :=
  ⟨1, fun n => Nat.mul_one n⟩
```

`Nat.lt_succ_self n` is a library proof of `n < n + 1`, and `Nat.mul_one n` is one of `n * 1 = n`.

In the first statement, `∀` comes first. You receive `n` and may then choose a witness that depends on it. In the second, `∃` comes first. You must choose **one** witness before any `n` is known, and then give a proof that covers every `n`. So the proof has the shape ⟨witness, function⟩. [3] [4] [6]

**The usual mistake** is to start the second proof with `intro n`. The goal begins with `∃`, so there is nothing to introduce, and Lean reports an error. Proving `∀ n, ∃ m, …` instead is not enough, because there `m` may change with `n`.

### A proof does not store data

Any two proofs of the same proposition count as equal in Lean. This rule is called **proof irrelevance**. [7] It explains why Lean rejects this function, which should tell which side of an "or" was proved:

```lean
def which (a b : Prop) (h : a ∨ b) : Bool :=
  match h with
  | .inl _ => true
  | .inr _ => false
```

`match` looks at how `h` was built: `.inl` is a proof of the left side, and `.inr` of the right side. `Bool` is the type of the values `true` and `false`. Suppose `a` and `b` both hold. Then `h` can be proved from either side, and the two proofs count as equal. Yet `which` would give different answers for them. Equal inputs must give equal results, so Lean forbids the function. [5]

The same holds for `∃`: a function that returns a number cannot read the witness out of a proof. As a rule, a proof can be taken apart only to build another proof. [8] That is why `obtain` and `match` are fine inside a proof.

If `h : ∃ k, P k`, then `Classical.choose h` does give some number with the property, but it does not say which. A function that uses `Classical.choose` has to be marked `noncomputable`: Lean cannot run it. [5]$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Theorem Proving in Lean 4: The Universal Quantifier$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-universal-quantifier'),
    (2, $$Theorem Proving in Lean 4: Basic Tactics$$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#basic-tactics'),
    (3, $$Theorem Proving in Lean 4: The Existential Quantifier$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-existential-quantifier'),
    (4, $$Mathematics in Lean: The Existential Quantifier$$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#the-existential-quantifier'),
    (5, $$Common Lean Pitfalls: Trying to extract data from proofs of propositions$$, 'https://leanprover-community.github.io/extras/pitfalls.html#trying-to-extract-data-from-proofs-of-propositions'),
    (6, $$The Mechanics of Proof: For all and implication$$, 'https://hrmacbeth.github.io/math2001/04_Proofs_with_Structure_II.html#for-all-and-implication'),
    (7, $$Lean Language Reference: Propositions$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions'),
    (8, $$Theorem Proving in Lean 4: Inductively Defined Propositions$$, 'https://lean-lang.org/theorem_proving_in_lean4/Inductive-Types/#inductively-defined-propositions')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('forall-proof', $card$In Lean, what is a proof of `∀ n : Nat, P n`?$card$, $card$A function that turns any number `n` into a proof of `P n`.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-universal-quantifier'),
    ('proof-irrelevance', $card$What does proof irrelevance mean in Lean?$card$, $card$Any two proofs of the same proposition count as equal.$card$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions'),
    ('witness-may-depend', $card$In `∀ n, ∃ m, R n m`, may the witness `m` depend on `n`?$card$, $card$Yes. `n` is given first, and `m` is chosen afterwards.$card$, 'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#the-existential-quantifier'),
    ('classical-choose', $card$In Lean, what does `Classical.choose h` give when `h : ∃ k, P k`?$card$, $card$Some `k` with `P k`, without saying which. Definitions that use it are `noncomputable`.$card$, 'https://leanprover-community.github.io/extras/pitfalls.html#trying-to-extract-data-from-proofs-of-propositions')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('exists-needs-witness-and-proof', 'obtain-from-exists', 'exists-forall-order', 'no-data-from-exists');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'rewriting-and-induction', 3, $$Rewriting, calculation and induction$$, $note$Much of a proof consists of replacing equals by equals. Lean has one tactic for a single chosen replacement, one for many at once, and a layout for chains of steps.

### One replacement: `rw`

For `h : x = y`, the tactic `rw [h]` looks for the **left** side of `h` in the goal and replaces every occurrence of it by the right side. An arrow turns the direction round: `rw [← h]` looks for the right side and puts the left side in its place. [1]

```lean
example (total x y : Nat) (h : total = x + y) (k : total < 50) :
    x + y < 50 := by
  rw [← h]
  exact k
```

After `rw [← h]`, the goal is `total < 50`. Without the arrow, `rw [h]` searches for `total`, which the goal does not contain:

```text
Tactic `rewrite` failed: Did not find an occurrence of the pattern
  total
in the target expression
  x + y < 50
```

If a rewrite turns the goal into `t = t`, `rw` closes it. [1]

### Chains: `calc`

```lean
theorem chain (x y z w : Nat) (h₁ : x < y) (h₂ : y = z)
    (h₃ : z ≤ w) : x < w :=
  calc
    x < y := h₁
    _ = z := h₂
    _ ≤ w := h₃
```

Each `_` stands for the right side of the line above. The block proves a relation between the first expression and the last one. [2] Lean works out which relation from the steps: links with `=` change nothing, and a chain of `≤` and `<` gives `<` as soon as one link is `<`. [3] Here that is `x < w`. If all links were `≤`, the result would be `≤`.

### Many replacements: `simp`

`@[simp]` in front of a theorem adds it to the rules that `simp` uses:

```lean
def double (n : Nat) : Nat := n + n

@[simp] theorem double_eq (n : Nat) : double n = 2 * n := by
  rw [double, Nat.two_mul]

example (x : Nat) : double x + 0 = 2 * x := by
  simp
```

In the theorem, `rw [double]` puts in the definition, and `Nat.two_mul` is the library fact `2 * n = n + n`. Both sides are then `n + n`, so `rw` closes the goal. In the example, `simp` uses the new rule without being told its name. It also knows that adding 0 changes nothing.

`simp` uses each rule from left to right only, and it repeats until no rule applies. So the right side should be the simpler one. [4] To use an equation `h` from right to left in one call, write `simp [← h]`. [5]

### Induction

To prove a statement for every natural number `n`, prove it for 0, and prove it for `n + 1` from the statement for `n`. That last statement is the **induction hypothesis**, here `ih`. The tactic `induction n` makes one goal for each case. [6]

```lean
def addTo : Nat → Nat → Nat
  | 0, m => m
  | n + 1, m => addTo n (m + 1)
```

Each line after a `|` is one case: for 0 the result is `m`, and for `n + 1` the function calls itself. So `addTo 3 5` is `addTo 2 6`, then `addTo 1 7`, then `addTo 0 8`, which is 8. An argument such as `m`, which collects the result on the way, is called an **accumulator**. We prove that `addTo` adds:

```lean
theorem addTo_eq (n m : Nat) : addTo n m = m + n := by
  induction n generalizing m with
  | zero => rfl
  | succ n ih =>
    rw [addTo, ih, Nat.add_assoc, Nat.add_comm 1]
```

`zero` is the case 0, and `succ n ih` is the case `n + 1`. There, `rw [addTo]` turns the left side into `addTo n (m + 1)`. Now `ih` must say something about `m + 1`.

- After a plain `induction n`, it does not: `ih : addTo n m = m + n` speaks of one fixed `m`. The rewrite fails.
- With `generalizing m`, `ih : ∀ (m : Nat), addTo n m = m + n` holds for every `m`, so also for `m + 1`. [6] [7]

Rewriting with this `ih` gives `m + 1 + n`. The other two rewrites turn that into `m + (1 + n)` and then into `m + (n + 1)`, the right side of the goal.

**The usual mistake** is to keep a variable fixed that changes in the recursive call. Put that variable after `generalizing`.

Induction on a list works in the same way. The cases are the empty list and `x :: xs`, a list with first element `x` and remaining list `xs`. There `ih` is the statement for `xs`. [6] [8] The tactic `cases` makes the same cases as `induction`, but gives no induction hypothesis at all. [9]$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Theorem Proving in Lean 4: Rewriting$$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#rewriting'),
    (2, $$Theorem Proving in Lean 4: Calculational Proofs$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#calculational-proofs'),
    (3, $$Lean Community: How to use calc, with more than one operator$$, 'https://leanprover-community.github.io/extras/calc.html#using-more-than-one-operator'),
    (4, $$Lean Community: Simp lemmas$$, 'https://leanprover-community.github.io/extras/simp.html#simp-lemmas'),
    (5, $$Lean Community: Basic usage of simp$$, 'https://leanprover-community.github.io/extras/simp.html#basic-usage'),
    (6, $$Lean API documentation: the induction tactic$$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.induction'),
    (7, $$Mathematics in Lean: More Induction$$, 'https://leanprover-community.github.io/mathematics_in_lean/C05_Elementary_Number_Theory.html#more-induction'),
    (8, $$Theorem Proving in Lean 4: Other Recursive Data Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Inductive-Types/#other-recursive-data-types'),
    (9, $$Lean API documentation: the cases tactic$$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.cases')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('rw-closes', $card$When does `rw` in Lean close the goal by itself?$card$, $card$When the rewrite turns the goal into an equality with the same thing on both sides.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#rewriting'),
    ('calc-underscore', $card$In a Lean `calc` block, what does `_` at the start of a step stand for?$card$, $card$The right side of the step before.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#calculational-proofs'),
    ('good-simp-rule', $card$What makes a good `@[simp]` theorem in Lean?$card$, $card$Its right side is simpler than its left side.$card$, 'https://leanprover-community.github.io/extras/simp.html#simp-lemmas'),
    ('induction-hypothesis', $card$What is the induction hypothesis in a proof by induction on a natural number?$card$, $card$The statement for `n`, which you may use to prove the statement for `n + 1`.$card$, 'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.induction')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('rw-right-to-left', 'calc-combines-relations', 'simp-lemma-direction', 'induction-generalizing');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'automation-and-kernel', 4, $$Automation and the kernel$$, $note$Many goals are routine arithmetic or a check of a few cases. Lean has tactics that settle such goals alone. Each has a limited range, and it helps to know where that range ends.

### `omega`: linear arithmetic

Arithmetic is **linear** when unknowns are only added, subtracted, compared, and multiplied by fixed numbers. `omega` proves such goals over the natural numbers `Nat` and the integers `Int`, using the hypotheses in the context. [1]

```lean
example (x y : Nat) (h : 3 * x + y = 20) (h' : y < 3) : x = 6 := by
  omega
```

By hand: `y` is 0, 1 or 2, and `20 - y` must be a multiple of 3. Only `y = 2` fits, so `3 * x = 18`.

Outside its range are products of two unknowns such as `x * y`, powers with an unknown exponent such as `2 ^ x`, and other kinds of number, such as the fractions of the type `Rat`. Even inside its range, `omega` can fail on some true goals. [1]

### `decide`: run a check

Some propositions come with a procedure that computes whether they are true. Lean calls them `Decidable`. The tactic `decide` runs the procedure, and the goal is proved if the answer is true. [2] [3]

```lean
example : ∀ n < 12, n * (n + 1) ≠ 50 := by
  decide
```

`≠` means "is not equal to", and `∀ n < 12` means "for every number `n` below 12". There are 12 cases, and each can be computed. A `∀` or `∃` over finitely many numbers is fine, because Lean can try them all. [4] So is `∀ x : Fin 12, …`. `Fin 12` is the type of the numbers below 12, and `x.val` is such an `x` as an ordinary number. [5]

`decide` fails in two common situations:

- **Infinitely many cases.** For `∀ n : Nat, …` or `∃ n : Nat, …` without a limit on `n`, trying them all may never end, so Lean normally has no procedure to run. This holds even if the statement is true.
- **Unknowns in the goal.** Plain `decide` refuses a goal that mentions a variable from the context, because the goal has no fixed value to compute. [3]

### The kernel has the last word

A tactic such as `omega` is a large program and may contain mistakes. You need not trust `omega` itself. An ordinary tactic only builds a proof term. Then the **kernel**, the small type checker at the core of Lean, checks the finished term. [6] If a faulty tactic builds a wrong term, the kernel rejects it. So a bug in a tactic normally leads to an error, not to a false theorem. [7] [8]

Two limits remain. The kernel is a program too: mistakes have been found in it, and repaired. [11] And code that is written to deceive can get round the kernel, as the next section explains.

### `native_decide`: faster, but with more to trust

With `decide`, Lean works through the check step by step, and the kernel does this too. A large check is slow that way, or stops at a limit. Take the example above with 3000 cases in place of 12:

```lean
theorem big : ∀ n < 3000, n * (n + 1) ≠ 50 := by
  native_decide

#print axioms big
```

```text
'big' depends on axioms: [big._native.native_decide.ax_1_1]
```

In Lean 4.37.1 with its default settings, `decide` fails on this goal with "maximum recursion depth has been reached". `native_decide` compiles the check to machine code and runs that. Its answer then goes into the proof as an **axiom**, a statement accepted without proof. The kernel does not repeat the computation. So the theorem now also rests on the Lean compiler, and on any fast machine code that stands in for a Lean function. A mistake in either could make a false statement look proved. [9] [10]

Lean 4.37.1 accepts this code as it stands. Version 4.38, tested here as the release candidate 4.38.0-rc2, rejects `native_decide` unless you allow it, for example with `set_option trustEvalAsAxioms true in` before the theorem. [10] Lean 4.37.1 does not know that option.

**The usual mistake** is to swap `decide` for `native_decide` only because it is faster. The theorem looks the same, but the kernel no longer checks the computation behind it.$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Lean Language Reference: the omega tactic$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#omega'),
    (2, $$Theorem Proving in Lean 4: Decidable Propositions$$, 'https://lean-lang.org/theorem_proving_in_lean4/Type-Classes/#decidable-propositions'),
    (3, $$Lean Language Reference: the decide tactic$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#decide'),
    (4, $$Mathematics in Lean: Infinitely Many Primes$$, 'https://leanprover-community.github.io/mathematics_in_lean/C05_Elementary_Number_Theory.html#infinitely-many-primes'),
    (5, $$Lean Language Reference: Finite Natural Numbers$$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/#Fin'),
    (6, $$Lean Language Reference: The Kernel$$, 'https://lean-lang.org/doc/reference/latest/Elaboration-and-Compilation/#The-Lean-Language-Reference--Elaboration-and-Compilation--The-Kernel'),
    (7, $$Lean Language Reference: Tactic Proofs$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/#tactics'),
    (8, $$Lean Language Reference: Validating a Lean Proof, The Blue Double Check Marks$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-blue-check-marks'),
    (9, $$Lean Language Reference: the native_decide tactic$$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#native_decide'),
    (10, $$Lean Language Reference: Standard Axioms$$, 'https://lean-lang.org/doc/reference/latest/Axioms/#standard-axioms'),
    (11, $$What mathematicians should know about the Lean Theorem Prover: questions of reliability and AI$$, 'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('linear-arithmetic', $card$What makes arithmetic linear?$card$, $card$Unknowns are only added, subtracted, compared, or multiplied by fixed numbers.$card$, 'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#omega'),
    ('decidable-meaning', $card$What does it mean in Lean that a proposition is `Decidable`?$card$, $card$Lean has a procedure that computes whether it is true.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Type-Classes/#decidable-propositions'),
    ('fin-type', $card$What is the type `Fin n` in Lean?$card$, $card$The natural numbers below `n`. It has exactly `n` elements.$card$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/#Fin'),
    ('what-is-an-axiom', $card$What is an axiom in Lean?$card$, $card$A statement accepted without proof.$card$, 'https://lean-lang.org/doc/reference/latest/Axioms/#standard-axioms')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('omega-linear-integer-goals', 'decide-finite-check', 'native-decide-extra-trust', 'kernel-catches-buggy-tactic');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'what-a-proof-shows', 5, $$What a checked proof shows$$, $note$When Lean accepts a theorem in an honest file, its kernel has checked that the proof fits the statement. Three questions remain. Does the proof rest on a gap? Does the statement say what you mean? Could the file itself be deceiving you?

### List the axioms

An **axiom** is a statement that Lean accepts without proof. `#print axioms` lists every axiom that a theorem uses, directly or through other theorems. [1]

```lean
theorem step (n : Nat) : n ≤ n * n := sorry
theorem final : 7 ≤ 7 * 7 := step 7

#print axioms final
```

```text
'final' depends on axioms: [sorryAx]
```

Lean warns about `sorry` only at `step`, where the word stands. There is no warning at `final`, whose own proof looks complete. But `final` uses `step`, and `step` was never proved. `sorryAx` is the axiom behind `sorry` and behind unfinished proofs. So `sorryAx` in the list means a gap somewhere below, perhaps in a file that yours imports. [1]

Three axioms are part of Lean's ordinary logic and cause no concern: `propext`, `Classical.choice` and `Quot.sound`. Names with `_native` come from native computation. Anything else was added by someone, and the theorem is only as sound as that addition. [1]

### Assumptions that cannot all hold

```lean
theorem odd (x : Nat) (h : x + 3 = 1) : x = 50 := by
  omega

#print axioms odd
```

```text
'odd' depends on axioms: [propext, Classical.choice, Quot.sound]
```

The proof is correct and has no gap. But no natural number plus 3 gives 1, so `h` can never be true. From a false assumption anything follows, so the conclusion could have been any statement at all. [2] Such a theorem is called **vacuous**: it is valid, but it never applies to anything. This often happens when a statement is translated wrongly into Lean. [3] Here the author may have meant `Int`, which includes negative numbers. With `x : Int`, the hypothesis holds for -2, and `x = 50` cannot be proved.

To test a theorem, look for one example that meets all its hypotheses together. If you find none, try to prove `False` from them.

### Read the statement, not the proof

The kernel checks that the proof proves the statement as written. It cannot know what you had in mind. So a person must read the theorem's statement, and every definition that the statement uses, and ask whether they say what was meant. [4] [5]

The proof itself needs no such reading, as long as it has been checked and uses only accepted axioms. Its length then does not matter, nor whether a person or an AI wrote it. The steps and the helper theorems inside it have been checked too. But a proof from a source you do not trust needs the stricter check described below. Reading the statement is usually far less work than checking the proof by hand. [5]

### Files you do not trust

Lean files can contain **metaprograms**: code that runs inside Lean while the file is being checked. Most are honest and useful. A hostile one can add a "theorem" that the kernel never saw. `#print axioms` in the same file can then look clean, because that code has changed what the report is based on. The manual counts AI proofs that nobody has reviewed among the possibly hostile ones. [6]

So do not let the file judge itself:

1. Write the theorem statement yourself, in a file that you trust, with `sorry` as its proof.
2. Let a separate tool compare both statements, with all the definitions they use, and check the proof again outside the untrusted file.

Lean's tool for this is `lake comparator`. It builds the untrusted file in isolation, exports the proof, and runs it through Lean's kernel. It also rejects axioms that you have not allowed. For files that may be hostile, the manual asks for the option `--paranoid`, which adds other, independently written kernels. [6] For everyday work among people who trust each other, `#print axioms` and a careful reading of the statement are enough. [6]$note$
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Lean Language Reference: Validating a Lean Proof, Printing Axioms$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    (2, $$Theorem Proving in Lean 4: Negation and Falsity$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#negation-and-falsity'),
    (3, $$Faults in Our Formal Benchmarking: Vacuous hypotheses$$, 'https://arxiv.org/html/2606.29493v1#S3.SS1.SSS0.Px6'),
    (4, $$Lean Language Reference: Validating a Lean Proof, The Blue Double Check Marks$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-blue-check-marks'),
    (5, $$What mathematicians should know about the Lean Theorem Prover: questions of reliability and AI$$, 'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/'),
    (6, $$Lean Language Reference: Validating a Lean Proof, comparator and External Checkers$$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-comparator')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('print-axioms', $card$What does `#print axioms` show for a Lean theorem?$card$, $card$Every axiom the theorem uses, directly or through other theorems.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    ('standard-axioms', $card$Which three axioms are normal in a Lean proof?$card$, $card$`propext`, `Classical.choice` and `Quot.sound`.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms'),
    ('vacuous-theorem', $card$What is a vacuous theorem?$card$, $card$One whose hypotheses can never all be true together.$card$, 'https://arxiv.org/html/2606.29493v1#S3.SS1.SSS0.Px6'),
    ('metaprogram', $card$What is a metaprogram in Lean?$card$, $card$Code that runs inside Lean while a file is being checked.$card$, 'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-comparator'),
    ('test-hypotheses', $card$How can you test that the hypotheses of a theorem are not contradictory?$card$, $card$Find one example that meets all of them together.$card$, 'https://arxiv.org/html/2606.29493v1#S3.SS1.SSS0.Px6')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('print-axioms-shows-sorryax', 'vacuous-hypotheses', 'what-to-review-in-ai-proof', 'recheck-outside-untrusted-file');
