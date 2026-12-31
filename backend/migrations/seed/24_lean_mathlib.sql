INSERT INTO topics (slug, title, field, category, description)
VALUES ('lean-mathlib', $$Lean: Mathlib and formalising mathematics$$, 'Programming', 'Lean', $$What Mathlib provides, its algebraic type classes, casts, finite sets, filters and junk values, stating theorems faithfully, Mathlib's tactics, finding lemmas, and how large formalisation projects use blueprints, shared work and AI translation.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-mathlib-is', 'easy',
         $$What does `import Mathlib` give a Lean project?$$,
         $$Mathlib is a community-built library of mathematics formalised in Lean. New work builds on its definitions, theorems and tactics instead of starting from the axioms each time.$$,
         'https://github.com/leanprover-community/mathlib4',
         ARRAY['mathlib', 'library']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A large shared library of formalised mathematics, with tactics to use it$$, true),
  (1, $$A faster kernel that is specialised for checking long mathematical proofs$$, false),
  (2, $$A set of extra axioms that lets Lean accept results from published papers$$, false),
  (3, $$An online service that looks up proofs on the web while your file compiles$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'division-by-zero-is-zero', 'easy',
         $$In Mathlib, what is `(1 : ℝ) / 0`?$$,
         $$Functions in Lean are total, so division has to return something for every input, and the convention is `0`. This is harmless in itself, but theorems about division usually need a hypothesis that the denominator is nonzero.$$,
         'https://leanprover-community.github.io/extras/pitfalls.html#division-by-0',
         ARRAY['junk-values', 'division']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A type error, until you prove the denominator is nonzero$$, false),
  (1, $$`0`, by convention$$, true),
  (2, $$An unknown real number about which nothing can be proved$$, false),
  (3, $$`⊤`, the point at infinity that Mathlib adds to `ℝ`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lemma-name-conclusion-first', 'easy',
         $$Going by Mathlib's naming conventions, what does the lemma `lt_of_le_of_ne` say?$$,
         $$Mathlib names describe the statement: the conclusion comes first and the hypotheses follow after `of`, in order. So this name reads as "less than, from less or equal, from not equal", and you can often guess a name you need.$$,
         'https://mathlib.org/contribute/naming.html#identifiers-and-theorem-names',
         ARRAY['naming', 'finding-lemmas']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a ≤ b → a ≠ b → a < b`$$, true),
  (1, $$`a < b → a ≤ b ∧ a ≠ b`$$, false),
  (2, $$`a < b → b ≠ c → a < c`$$, false),
  (3, $$`a ≤ b → b < c → a < c`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ring-proves-identities', 'easy',
         $$With `a b : ℝ`, which goal does the `ring` tactic prove?$$,
         $$`ring` proves equations that follow from the axioms of commutative rings by normalising both sides. It does not prove inequalities, does not use your hypotheses and does not cancel a division such as `a / a`.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Ring/Basic.html',
         ARRAY['tactics', 'ring']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a / a = 1`$$, false),
  (1, $$`2 * a * b ≤ a ^ 2 + b ^ 2`$$, false),
  (2, $$`a + 1 = b + 1`, when the hypothesis `h : a = b` is in the context$$, false),
  (3, $$`(a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exact-question-mark-searches', 'easy',
         $$You think your goal is already a lemma in Mathlib, but you do not know its name. Which tactic searches the library for a lemma that closes it?$$,
         $$`exact?` looks through the available definitions and theorems for one that solves the goal with `exact`, and suggests the call. The other three try to prove the goal by a fixed method and do not look up a matching lemma for you.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.exact?',
         ARRAY['finding-lemmas', 'tactics']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`exact?`$$, true),
  (1, $$`decide`$$, false),
  (2, $$`norm_num`$$, false),
  (3, $$`ring`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bracket-instance-argument', 'easy',
         $$A theorem begins `theorem foo {G : Type*} [Group G] (a b : G) : ...`. What does `[Group G]` mean?$$,
         $$Square brackets mark an argument that type class inference fills in. The theorem holds for any type with a registered group structure, and you never pass that structure by hand.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C07_Structures.html#algebraic-structures',
         ARRAY['type-classes', 'algebra']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`G` is a subgroup of one fixed group that Mathlib names `Group`$$, false),
  (1, $$The caller must write out a proof of the group axioms each time `foo` is used$$, false),
  (2, $$`G` carries a group structure, which Lean finds by instance search$$, true),
  (3, $$`G` is a list of groups, and the theorem holds for each group in it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'finset-versus-set', 'easy',
         $$How does `Finset α` differ from `Set α` in Mathlib?$$,
         $$A `Set α` is described by a predicate that says which elements belong, so it may be infinite. A `Finset α` holds a finite collection as data, which is what makes finite sums and `Finset.card` straightforward.$$,
         'https://leanprover-community.github.io/theories/sets.html',
         ARRAY['finset', 'sets']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `Finset` may contain the same element twice; a `Set` may not contain duplicates$$, false),
  (1, $$A `Finset` is any `Set` whose element type `α` is itself a finite type$$, false),
  (2, $$A `Finset` holds finitely many elements as data; a `Set` is given by a predicate$$, true),
  (3, $$A `Finset` is only for running programs; theorems have to be about a `Set`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-a-blueprint-is', 'easy',
         $$In a large Lean formalisation project, what is the blueprint?$$,
         $$A blueprint is a human-readable version of the proof, broken into small lemmas and definitions that are linked to the Lean code. It lets mathematicians plan the work and see what is still missing.$$,
         'https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/',
         ARRAY['blueprints', 'collaboration']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The compiled proof object that the kernel checks at the end of each project$$, false),
  (1, $$A readable outline of the proof, with its steps linked to the Lean code$$, true),
  (2, $$A file of `axiom` declarations that replaces the hardest parts of the proof$$, false),
  (3, $$A log generated by Lean that lists the tactics used in each finished proof$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linarith-linear-goals', 'medium',
         $$All variables are real numbers. Which goal can `linarith` prove?$$,
         $$`linarith` adds up multiples of the hypotheses and the negated goal to reach a contradiction, here `2 * x < 2 * y ≤ z`. It does not multiply hypotheses together, add facts about squares or find witnesses for `∃`.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Linarith/Frontend.html',
         ARRAY['tactics', 'linarith']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`h₁ : 0 < x`, `h₂ : 0 < y` ⊢ `0 < x * y`$$, false),
  (1, $$`h₁ : x < y`, `h₂ : 2 * y ≤ z` ⊢ `2 * x < z`$$, true),
  (2, $$`h : x < y` ⊢ `∃ z, x < z ∧ z < y`$$, false),
  (3, $$no hypotheses ⊢ `0 ≤ x ^ 2`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'positivity-goal-shape', 'medium',
         $$With `x y : ℝ` and no hypotheses, which goal can `positivity` prove?$$,
         $$`positivity` proves goals of the form `0 ≤ e`, `0 < e` or `e ≠ 0` by working through the structure of `e`. An even power is nonnegative and adding `1` makes it positive, but with no hypothesis comparing its two sides a subtraction gives it nothing to build on, even when the result happens to be a square.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/Positivity/Core.html#Mathlib.Tactic.Positivity.positivity',
         ARRAY['tactics', 'positivity']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`0 ≤ x ^ 2 - 2 * x + 1`$$, false),
  (1, $$`x ^ 2 ≤ x ^ 2 + 1`$$, false),
  (2, $$`0 ≤ x * y`$$, false),
  (3, $$`0 < x ^ 2 + 1`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gcongr-remaining-goals', 'medium',
         $$Over `ℝ`, the goal is `⊢ x ^ 2 * a + c ≤ x ^ 2 * b + d` and nothing is known about `a`, `b`, `c` or `d`. Which goals remain after `gcongr`?$$,
         $$`gcongr` compares two expressions of the same shape and reduces the goal to the parts that differ. The side condition `0 ≤ x ^ 2`, needed to multiply an inequality by `x ^ 2`, is discharged automatically by `positivity`.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/GCongr/Core.html',
         ARRAY['tactics', 'gcongr']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a ≤ b` and `c ≤ d`$$, true),
  (1, $$`x ^ 2 * a ≤ x ^ 2 * b` and `c ≤ d`$$, false),
  (2, $$`a = b` and `c = d`$$, false),
  (3, $$`a ≤ b`, `c ≤ d` and `0 ≤ x ^ 2`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cast-after-nat-division', 'medium',
         $$What real number is `((7 / 2 : ℕ) : ℝ)`?$$,
         $$The division happens in `ℕ`, where results are rounded down, and only then is the answer converted to a real number. Writing `(7 : ℝ) / 2` divides in `ℝ` and gives `3.5`, so where the cast sits changes the statement.$$,
         'https://leanprover-community.github.io/extras/pitfalls.html#integer-division',
         ARRAY['coercions', 'junk-values']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`3.5`$$, false),
  (1, $$`3`$$, true),
  (2, $$`4`$$, false),
  (3, $$`0`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tendsto-sequence-limit', 'medium',
         $$For `u : ℕ → ℝ`, what does `Tendsto u atTop (𝓝 x)` say?$$,
         $$`atTop` describes "`n` large" and `𝓝 x` describes "close to `x`". `Tendsto` says every neighbourhood of `x` contains `u n` for all large enough `n`, which is the usual limit. The same definition covers other kinds of limit by changing the filters.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C11_Topology.html#filters',
         ARRAY['filters', 'limits']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The sequence `u` equals `x` from some index onwards$$, false),
  (1, $$The sequence `u` comes close to `x` infinitely often, but may also leave again$$, false),
  (2, $$The sequence `u` is increasing and `x` is its largest value$$, false),
  (3, $$The sequence `u` converges to `x`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'loogle-search-by-shape', 'medium',
         $$You want lemmas about the square root of a product, but you know only the shape of the expression, not any lemma name. Which Loogle query fits?$$,
         $$Loogle searches statements by constants and patterns, with `_` standing for any subexpression. Text in quotation marks is matched against lemma names, so an English description finds nothing useful.$$,
         'https://loogle.lean-lang.org/',
         ARRAY['finding-lemmas', 'loogle']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`"square root of a product"`$$, false),
  (1, $$`"lemma: sqrt, product"`$$, false),
  (2, $$`Real.sqrt, "product rule"`$$, false),
  (3, $$`Real.sqrt (_ * _)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weaker-class-lemma-reused', 'medium',
         $$Mathlib has a lemma stated for `{M : Type*} [Monoid M]`. You are working with `{G : Type*} [Group G]`. Can you use the lemma on elements of `G`?$$,
         $$`Group` extends `Monoid`, so instance search can obtain the monoid structure from the group. This is why Mathlib states a lemma for the weakest structure that supports it: every stronger structure gets it for free.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C09_Groups_and_Rings.html#monoids-and-groups',
         ARRAY['type-classes', 'algebra']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, it has to be stated and proved again for groups$$, false),
  (1, $$Only after you declare a separate `Monoid G` instance by hand$$, false),
  (2, $$Only if `G` is commutative, because every `Monoid` is commutative$$, false),
  (3, $$Yes, Lean finds the `Monoid G` structure from `Group G`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'norm-num-concrete-numbers', 'medium',
         $$The goal is `⊢ (7 : ℝ) / 2 < 4`. Which tactic proves it?$$,
         $$`norm_num` evaluates concrete numerical expressions and settles equalities and inequalities between them. `ring` proves only equations, `omega` works with `ℕ` and `ℤ`, and `positivity` needs `0` on the left of the comparison.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/NormNum/Core.html#Mathlib.Tactic.normNum',
         ARRAY['tactics', 'norm-num']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`norm_num`$$, true),
  (1, $$`ring`$$, false),
  (2, $$`omega`$$, false),
  (3, $$`positivity`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aesop-routine-logic', 'medium',
         $$With `s t : Set α`, the goal is `⊢ x ∈ s ∩ t → x ∈ t ∩ s`. Which tactic is suited to this goal?$$,
         $$`aesop` searches for a proof with a set of registered rules, including `simp`, which suits routine steps such as unpacking and rebuilding a conjunction. The other three work on arithmetic or algebraic expressions, and there are none here.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Aesop/Frontend/Tactic.html#Aesop.Frontend.Parser.aesopTactic',
         ARRAY['tactics', 'aesop']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`linarith`$$, false),
  (1, $$`ring`$$, false),
  (2, $$`aesop`$$, true),
  (3, $$`positivity`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nat-subtraction-missing-hypothesis', 'hard',
         $$`theorem sub_add (a b : ℕ) : a - b + b = a` cannot be proved. Which added hypothesis makes it true?$$,
         $$Subtraction on `ℕ` stops at `0`, so when `a < b` the left side is `0 + b = b`, not `a`. For example `a = 1` and `b = 2` gives `2`. Requiring `b ≤ a` rules out exactly the cases where the subtraction loses information.$$,
         'https://leanprover-community.github.io/extras/pitfalls.html#natural-number-subtraction',
         ARRAY['junk-values', 'statements']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a ≤ b`$$, false),
  (1, $$`0 < a`$$, false),
  (2, $$`b ≠ 0`$$, false),
  (3, $$`b ≤ a`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'square-hint-for-linarith', 'hard',
         $$With `a b : ℝ`, the goal is `⊢ 2 * a * b ≤ a ^ 2 + b ^ 2`. Which fact makes `linarith [fact]` succeed?$$,
         $$`sq_nonneg (a - b)` says `0 ≤ (a - b) ^ 2`, which expands to `0 ≤ a ^ 2 - 2 * a * b + b ^ 2`. That is the goal rearranged, so only linear arithmetic is left. The other facts are true but give no upper bound on `a * b`.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#using-theorems-and-lemmas',
         ARRAY['tactics', 'linarith']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`sq_nonneg (a - b)`$$, true),
  (1, $$`sq_nonneg (a + b)`$$, false),
  (2, $$`sq_nonneg (a * b)`$$, false),
  (3, $$`add_nonneg (sq_nonneg a) (sq_nonneg b)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'field-simp-needs-nonzero', 'hard',
         $$You state `theorem t (a b : ℝ) : a / b * b = a` and neither `field_simp` nor `ring` finishes the proof. What is wrong?$$,
         $$Because `a / 0 = 0`, the left side is `0` when `b = 0`, so the statement fails for any nonzero `a`. `field_simp` cancels a denominator only when it can show that it is nonzero, so the fix is to add `hb : b ≠ 0`.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Tactic/FieldSimp.html#Mathlib.Tactic.FieldSimp.fieldSimp',
         ARRAY['tactics', 'junk-values']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The statement is true, but only `nlinarith` can cancel a denominator$$, false),
  (1, $$The statement is false when `b = 0`, so it needs `b ≠ 0`$$, true),
  (2, $$The statement has a type error, since `/` takes a proof that `b ≠ 0`$$, false),
  (3, $$The statement is true, but division on `ℝ` is `noncomputable`, so tactics fail$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'formalise-infinitely-many-primes', 'hard',
         $$Which statement about natural numbers faithfully says that there are infinitely many primes?$$,
         $$Infinitely many means that primes occur beyond every bound `n`. Swapping the quantifiers asks for one `p` above every number, which is false. Using `→` lets you pick a `p` that is not above `n`, and assuming `n` is prime lets you pick `p = n`, so both of those are trivially true.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C05_Elementary_Number_Theory.html#infinitely-many-primes',
         ARRAY['statements', 'quantifiers']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∃ p, ∀ n, n < p ∧ p.Prime`$$, false),
  (1, $$`∀ n, ∃ p, n < p → p.Prime`$$, false),
  (2, $$`∀ n, ∃ p, n < p ∧ p.Prime`$$, true),
  (3, $$`∀ n, n.Prime → ∃ p, n ≤ p ∧ p.Prime`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'autoformalisation-main-risk', 'hard',
         $$An AI translates a textbook theorem into Lean and proves it. The kernel accepts the proof and only the standard axioms are used. Which failure could still go unnoticed?$$,
         $$The kernel checks that the proof matches the Lean statement, not that the Lean statement matches the textbook. A dropped condition or a wrong definition can leave a correct proof of a different theorem, so a person has to compare the two.$$,
         'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/',
         ARRAY['autoformalisation', 'statements']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A step in the middle of the proof does not follow from the earlier steps$$, false),
  (1, $$The Lean statement says something different from the textbook$$, true),
  (2, $$The proof relies on a helper lemma that was left unproved with `sorry`$$, false),
  (3, $$The proof assumes the theorem itself and so argues in a circle$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'work-ahead-of-unproved-lemma', 'hard',
         $$In a blueprint project, lemma `A` is stated in Lean but its proof is still `sorry`. Theorem `B` uses `A`. Can someone work on `B` now?$$,
         $$A proof that uses `A` depends only on what `A` says, so people can work on different parts at the same time. `B` is complete only once everything it depends on is, and until then `#print axioms B` still shows `sorryAx`.$$,
         'https://terrytao.wordpress.com/2023/11/18/formalizing-the-proof-of-pfr-in-lean4-using-blueprint-a-short-tour/',
         ARRAY['blueprints', 'collaboration']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, Lean refuses to use a lemma whose proof contains `sorry`$$, false),
  (1, $$No, the statement of `A` is unknown until its proof is finished$$, false),
  (2, $$Yes, though `B` is not fully proved until `A` is$$, true),
  (3, $$Yes, and `B` counts as fully proved once its own proof has no `sorry`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eventually-unfolded', 'hard',
         $$For `P : ℕ → Prop`, which statement is equivalent to `∀ᶠ n in atTop, P n`?$$,
         $$"Eventually" means that `P n` holds for all sufficiently large `n`, so there is a point `N` after which it never fails. Swapping the quantifiers gives "infinitely often", which is weaker: it holds for "`n` is even", for example.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Mathlib/Order/Filter/Defs.html#Filter.Eventually',
         ARRAY['filters', 'quantifiers']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∃ N, ∀ n ≥ N, P n`$$, true),
  (1, $$`∀ N, ∃ n ≥ N, P n`$$, false),
  (2, $$`∃ s : Finset ℕ, ∀ n ∈ s, P n`$$, false),
  (3, $$`∃ n, P n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deriv-junk-value', 'hard',
         $$Someone formalises "`f : ℝ → ℝ` has derivative zero at `x`" as `deriv f x = 0`. What is the problem?$$,
         $$`deriv` is a total function that returns `0` when `f` is not differentiable at `x`, so the equation can hold for the wrong reason. `HasDerivAt f 0 x` states the intended claim, because it includes differentiability.$$,
         'https://leanprover-community.github.io/extras/pitfalls.html#other-partial-functions',
         ARRAY['junk-values', 'statements']
  FROM topics WHERE slug = 'lean-mathlib'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is none: `deriv f x` type checks only if `f` is differentiable at `x`$$, false),
  (1, $$It is never true, because `deriv f` is a function and cannot be equal to `0` at a point$$, false),
  (2, $$It also holds when `f` is not differentiable at `x`, such as `|y|` at `0`$$, true),
  (3, $$It is too strong, because it forces `f` to be constant on an interval around `x`$$, false)
) AS v(position, text, is_correct);
