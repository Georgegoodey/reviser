INSERT INTO topics (slug, title, path, description) VALUES ('logic-type-theory', $$Type theory$$, ARRAY['Mathematics', 'Formal logic'], $$Lambda calculus and reduction, simple types, propositions as types, dependent functions and pairs, inductive types and recursion, strict positivity, universes, judgemental and propositional equality, transport, quotients, proof irrelevance, and why normalisation makes proofs checkable and the logic consistent.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'beta-reduce-two-arguments', 'easy',
         $$`λx. t` is the function that takes `x` and returns `t`, and `f a b` means `(f a) b`. What is the normal form (the result once nothing is left to reduce) of `(λx. λy. y x) a b`?$$,
         $$Substituting `a` for `x` gives `(λy. y a) b`, and substituting `b` for `y` gives `b a`. There is no function applied to an argument left, so this is the normal form.$$,
         'https://builds.openlogicproject.org/content/lambda-calculus/introduction/reduction.pdf',
         ARRAY['lambda-calculus', 'reduction']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a b`$$, false),
  (1, $$`λy. y a`$$, false),
  (2, $$`b a`$$, true),
  (3, $$`b b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alpha-renaming-two-binders', 'easy',
         $$Two lambda terms are the same up to alpha renaming when they differ only in the names of their bound variables. Which term is the same as `λx. λy. x y`?$$,
         $$Rename the outer variable to `y` and the inner one to `x`, and the body `x y` becomes `y x`. The other terms change which binder a variable refers to, or leave a variable unbound.$$,
         'https://builds.openlogicproject.org/content/lambda-calculus/syntax/alpha.pdf',
         ARRAY['lambda-calculus', 'alpha-renaming']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`λy. λx. y x`$$, true),
  (1, $$`λy. λx. x y`$$, false),
  (2, $$`λx. λx. x x`$$, false),
  (3, $$`λz. λy. x y`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negation-as-function-type', 'easy',
         $$Read a proposition as the type of its proofs, and let `Empty` be the type with no elements, which stands for `⊥`. Which type stands for `¬A`?$$,
         $$A proof of `¬A` turns any proof of `A` into a proof of `⊥`, so it is a function `A → Empty`. The type `Empty → A` always has an element, `A × Empty` never has one, and `A + Empty` has one exactly when `A` does.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#negation-and-falsity',
         ARRAY['propositions-as-types', 'negation']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Empty → A`$$, false),
  (1, $$`A × Empty`$$, false),
  (2, $$`A + Empty`$$, false),
  (3, $$`A → Empty`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conjunction-swap-term', 'easy',
         $$Read as a type, `A ∧ B` holds pairs `(a, b)` of a proof of `A` and a proof of `B`, with projections `fst` and `snd`. Which term is a proof of `(A ∧ B) → (B ∧ A)` for all `A` and `B`?$$,
         $$The proof is a function that takes a pair `p : A ∧ B` and must return a pair in `B ∧ A`, so the proof of `B`, `snd p`, comes first. The term `λa. λb. (b, a)` proves `A → (B → (B ∧ A))`, which takes two separate arguments.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#conjunction',
         ARRAY['propositions-as-types', 'proof-terms']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`λp. (fst p, snd p)`$$, false),
  (1, $$`λp. (snd p, fst p)`$$, true),
  (2, $$`λa. λb. (b, a)`$$, false),
  (3, $$`λp. (snd p, (fst p, snd p))`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependent-function-vector-length', 'easy',
         $$`Vec(k)` is the type of lists of exactly `k` numbers. `Π(n : ℕ) Vec(n + 1)` is the type of functions that send every `n` to an element of `Vec(n + 1)`. Which function has this type?$$,
         $$The list `[0, 1, …, n]` has `n + 1` entries for every `n`. The other lists have `n`, `1` and `n + 2` entries, so they land in the wrong type for some `n`.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#what-makes-dependent-type-theory-dependent',
         ARRAY['dependent-types', 'pi-types']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n ↦ [1, 2, …, n]`$$, false),
  (1, $$`n ↦ [n]`$$, false),
  (2, $$`n ↦ [0, 1, …, n]`$$, true),
  (3, $$`n ↦ [0, 1, …, n + 1]`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recursor-ingredients', 'easy',
         $$You define a function `f` on the natural numbers by recursion. What do you have to give?$$,
         $$Every natural number is 0 or a successor, so these two parts cover all of them. Induction has the same shape, with proofs in place of values.$$,
         'https://plato.stanford.edu/entries/type-theory-intuitionistic/#NatuNumb',
         ARRAY['inductive-types', 'recursor']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The value `f(0)`, and a rule that gets `f(n + 1)` from `n` and `f(n)`$$, true),
  (1, $$The value `f(0)`, and a rule that gets `f(n)` from `f(n + 1)`$$, false),
  (2, $$The value `f(0)`, and a proof that `f` is never 0 again$$, false),
  (3, $$Only a rule that gets `f(n + 1)` from `n` and `f(n)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'type-of-apply-twice', 'easy',
         $$In the simply typed lambda calculus, what does the term `λf. λx. f (f x)`, which applies `f` twice, require of `f`?$$,
         $$The result `f x` is passed to `f` again, so what `f` returns must be something that `f` accepts. That makes `f : A → A` and `x : A`, and the whole term has type `(A → A) → A → A`.$$,
         'https://softwarefoundations.cis.upenn.edu/plf-current/Stlc.html#lab229',
         ARRAY['simple-types', 'typing']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing: it may turn any type `A` into any other type `B`$$, false),
  (1, $$It must return another function$$, false),
  (2, $$It must take two arguments, one for each use$$, false),
  (3, $$Its input type and output type must be the same$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'typing-is-a-judgement', 'easy',
         $$In set theory `a ∈ S` is a proposition that may be true or false of any `a` and `S`. How does `a : A` differ in dependent type theory?$$,
         $$Every element comes with its type, and `a : A` is a judgement made about the theory's terms, not a proposition inside it. To talk about membership as a proposition you use a predicate on a type that `a` already belongs to.$$,
         'https://arxiv.org/pdf/1308.0729#page=30',
         ARRAY['types-vs-sets', 'judgements']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is a proposition as well, so `¬(a : A)` is a type that may have elements$$, false),
  (1, $$It is a judgement, so its negation cannot be stated inside the theory$$, true),
  (2, $$It is a proposition, but one that is always provable for a closed term `a`$$, false),
  (3, $$It is a judgement that `a` and `A` compute to the same normal form$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'capture-avoiding-substitution', 'medium',
         $$In `(λx. λy. x y) y` the last `y` is a free variable. What does this term reduce to?$$,
         $$Putting `y` for `x` directly would let the inner `λy` capture the free `y`. First rename the bound variable to get `λx. λz. x z`, then substitute to get `λz. y z`, in which `y` is still free.$$,
         'https://builds.openlogicproject.org/content/lambda-calculus/syntax/substitution.pdf',
         ARRAY['lambda-calculus', 'substitution']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`λz. y z`$$, true),
  (1, $$`λy. y y`$$, false),
  (2, $$`λz. z y`$$, false),
  (3, $$`λz. z z`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'omega-discarded-argument', 'medium',
         $$Let `Ω = (λx. x x) (λx. x x)`, which reduces only to itself. What is true of `t = (λx. λy. y) Ω`?$$,
         $$Reducing the outer application throws `Ω` away and gives `λy. y`, while reducing inside `Ω` gives back `t` for ever. Confluence (any two reductions of one term can be brought back together) means a term has at most one normal form, up to renaming.$$,
         'https://plato.stanford.edu/entries/lambda-calculus/#Red',
         ARRAY['lambda-calculus', 'normal-forms', 'confluence']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has no normal form, because its argument `Ω` has no normal form$$, false),
  (1, $$Every way of reducing it stops at `λy. y`, because `Ω` is thrown away$$, false),
  (2, $$It has two different normal forms, depending on which part is reduced first$$, false),
  (3, $$Its only normal form is `λy. y`, but some ways of reducing it never stop$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-application-not-simply-typed', 'medium',
         $$Simple types are finite expressions built from base types with `→`. Why does `λx. x x` have no simple type?$$,
         $$The first `x` must be a function `S → T` whose input is `x` itself, so `x` needs both type `S → T` and type `S`. No finite expression `S` is equal to `S → T`. The term is already in normal form, so termination is not what blocks it.$$,
         'https://plato.stanford.edu/entries/lambda-calculus/#TypedLambda',
         ARRAY['simple-types', 'self-application']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`x` occurs twice, and in a simply typed term each variable may be used only once$$, false),
  (1, $$`x` would need a type `S` with `S = S → T`, and no finite expression satisfies that$$, true),
  (2, $$Reducing `λx. x x` on its own never stops, and typed terms must terminate$$, false),
  (3, $$The type `T` of its result is not determined, and a typed term must have a unique type$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'or-proof-carries-side', 'medium',
         $$When propositions are read as types, what is a proof of `A ∨ B`?$$,
         $$It is the type with two constructors, one for each side. A pair is a proof of `A ∧ B`, and a function is a proof of `A → B`.$$,
         'https://arxiv.org/pdf/1308.0729#page=58',
         ARRAY['propositions-as-types', 'proof-terms']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A pair made of a proof of `A` and a proof of `B`$$, false),
  (1, $$A function that turns proofs of `A` into proofs of `B`$$, false),
  (2, $$A proof of `A` or a proof of `B`, labelled with which one it is$$, true),
  (3, $$A proof that `A` and `B` cannot both be false$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sigma-or-pi-element', 'medium',
         $$`F(true)` and `F(false)` are two types. What is an element of `Σ(b : Bool) F(b)`, and what is an element of `Π(b : Bool) F(b)`?$$,
         $$`Σ` is the type of pairs `(b, x)` with `x : F(b)`, so it plays the part of `∃`. `Π` is the type of functions that send each `b` to an element of `F(b)`, so it plays the part of `∀`.$$,
         'https://plato.stanford.edu/entries/type-theory-intuitionistic/#PropTypeIntuTypeTheo',
         ARRAY['dependent-types', 'sigma-types', 'pi-types']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Σ`: one choice of `b` with an element of `F(b)`. `Π`: an element of `F(b)` for every `b`$$, true),
  (1, $$`Σ`: an element of `F(b)` for every `b`. `Π`: one choice of `b` with an element of `F(b)`$$, false),
  (2, $$`Σ`: something that is in both of the types. `Π`: something that is in at least one of the types$$, false),
  (3, $$`Σ`: a pair of elements of one type. `Π`: a function from `F(true)` to `F(false)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'double-not-needs-cases', 'medium',
         $$Let `not(true) = false` and `not(false) = true` be computation rules. Two terms are judgementally equal when they compute to the same normal form. For a variable `b : Bool`, what is the status of `not(not(b)) = b`?$$,
         $$`not` can only compute when it sees `true` or `false`, so `not(not(b))` is stuck and its normal form is not `b`. In each of the two cases both sides compute to the same value, so case analysis proves the propositional equality.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Inductive-Types/#enumerated-types',
         ARRAY['judgemental-equality', 'propositional-equality']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two sides are judgementally equal, since the two uses of `not` cancel out$$, false),
  (1, $$It is not provable, since the two sides have different normal forms$$, false),
  (2, $$It is provable by cases on `b`, but the two sides are not judgementally equal$$, true),
  (3, $$It is provable only with the law of excluded middle, since `b` is an unknown value$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'transport-vector-along-equality', 'medium',
         $$`Vec(k)` is the type of lists of length `k`. For variables `m n : ℕ` you have `v : Vec(m + n)` and `p : m + n = n + m`, but `m + n` and `n + m` do not compute to the same normal form. How do you get an element of `Vec(n + m)`?$$,
         $$Transport says that `p : a = b` and an element of `C(a)` give an element of `C(b)`, here with `C(k) = Vec(k)`. Without it `v` has the wrong type, because the checker identifies types only when they compute to the same thing.$$,
         'https://arxiv.org/pdf/1308.0729#page=81',
         ARRAY['transport', 'dependent-types']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `v` itself, because a proof of `m + n = n + m` makes the two types judgementally equal$$, false),
  (1, $$Apply `p` to `v`, because a proof of an equality is itself a function on lists$$, false),
  (2, $$There is no way, because elements can never move between two types that do not compute to the same type$$, false),
  (3, $$Transport `v` along `p` in the family `k ↦ Vec(k)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'infinite-branching-induction-hypothesis', 'medium',
         $$An inductive type `T` has constructors `leaf : T` and `node : (ℕ → T) → T`. You prove `P(t)` for all `t : T` by induction. What may you assume in the case `node(f)`?$$,
         $$`node(f)` has one immediate subtree `f(n)` for each number `n`, and induction gives the hypothesis for every one of them. So the case to prove is: if `P(f(n))` for all `n`, then `P(node(f))`.$$,
         'https://softwarefoundations.cis.upenn.edu/lf-current/IndPrinciples.html#lab360',
         ARRAY['inductive-types', 'induction']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`P(f(n))` for one unknown `n : ℕ`$$, false),
  (1, $$`P(f(n))` for every `n : ℕ`$$, true),
  (2, $$`P(f)`, since `f` is the argument of `node`$$, false),
  (3, $$Nothing, since `f` is a function and not a tree$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'type-of-all-types', 'medium',
         $$A universe is a type whose elements are types. What goes wrong if a dependent type theory has one universe `U` containing every type, with the rule `U : U`?$$,
         $$A paradox of self-reference can be encoded, and it gives an element of every type, including the empty type that stands for `⊥`. Theories avoid this with a hierarchy `U₀ : U₁ : U₂ : …` in which no universe contains itself.$$,
         'https://arxiv.org/pdf/1308.0729#page=36',
         ARRAY['universes', 'paradox']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every type gets an element, even the empty one, so every proposition is provable$$, true),
  (1, $$The logic stays consistent, but functions can no longer take a type as an argument$$, false),
  (2, $$The logic stays consistent, but some statements about `U` can be neither proved nor refuted$$, false),
  (3, $$Nothing goes wrong, because `U` is a type like any other and may contain itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quotient-map-condition', 'hard',
         $$A quotient type treats related elements as equal. You define a function on it by saying what it does to ordinary elements. What must you prove?$$,
         $$Related elements are the same thing in the quotient, so a function cannot tell them apart. Unrelated elements may still share a value.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Axioms-and-Computation/#quotients',
         ARRAY['quotients', 'well-defined']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Unrelated elements are sent to different values$$, false),
  (1, $$Related elements are sent to equal values$$, true),
  (2, $$Every possible value comes from some element$$, false),
  (3, $$Each group of related elements has a smallest one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'choice-from-pairs', 'hard',
         $$Read "there is a `y`" as a pair: a witness `y` and a proof about it. You have a proof that for every `x` there is a `y` related to `x`. Why can you get a function from each `x` to such a `y` without a choice axiom?$$,
         $$Such a proof is itself a function that returns pairs, and the first part of each pair is the witness. The axiom is needed when "there is" hides its witness.$$,
         'https://plato.stanford.edu/entries/type-theory-intuitionistic/#AxioChoiTheo',
         ARRAY['sigma-types', 'pi-types', 'axiom-of-choice']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Excluded middle decides which `y` should be used for each `x`$$, false),
  (1, $$Every type has a smallest element, which can always be used$$, false),
  (2, $$There can be only one `y` that is related to each `x`$$, false),
  (3, $$The proof already gives a witness for each `x`, so you just read it off$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-positivity-is-required', 'hard',
         $$`Empty` is a type with no elements. Why do type theories forbid an inductive type `D` with a constructor that takes a `D → Empty`?$$,
         $$An element of `D` could then hold a function that is applied to that same element. This self-reference works like the liar paradox and gives a proof of false.$$,
         'https://agda.readthedocs.io/en/latest/language/data-types.html#strict-positivity',
         ARRAY['inductive-types', 'strict-positivity']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It would have no elements at all, so it could never be used$$, false),
  (1, $$Its elements could never be compared with each other for equality$$, false),
  (2, $$It would let you build an element of `Empty`, so everything could be proved$$, true),
  (3, $$It would have to be larger than every universe of types$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'normalisation-gives-consistency', 'hard',
         $$In a type theory every closed term reduces to a normal form of the same type, and a closed normal term of an inductive type starts with one of its constructors. `⊥` is the inductive type with no constructors. Why does it follow that `⊥` has no closed proof?$$,
         $$Suppose `t : ⊥` is closed. Its normal form is a closed normal term of type `⊥`, so it must start with a constructor of `⊥`, and there are none. This is a proof about the theory, made outside it.$$,
         'https://arxiv.org/pdf/1308.0729#page=442',
         ARRAY['normalisation', 'consistency']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its normal form would have to start with a constructor of `⊥`, and there is none$$, true),
  (1, $$Reducing such a proof would go on for ever, since `⊥` has no value for it to reach$$, false),
  (2, $$Such a proof would have two different normal forms, and normal forms are unique$$, false),
  (3, $$A checker can compute the normal forms of all closed terms and see that none has type `⊥`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-transport-does', 'hard',
         $$`C` is a family of types, so `C(a)` and `C(b)` are types that depend on a value. What does a proof of `a = b` let you do?$$,
         $$This is called transport, and it is the typed form of "replace equals by equals". Symmetry and transitivity of equality both follow from it.$$,
         'https://arxiv.org/pdf/1308.0729#page=81',
         ARRAY['transport', 'identity-types']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Turn any element of `C(a)` into a proof of `a = b`$$, false),
  (1, $$Turn any element of `C(a)` into an element of `C(b)`$$, true),
  (2, $$Treat `C(a)` and `C(b)` as types with only one element$$, false),
  (3, $$Conclude that `a` and `b` are written in the same way$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-irrelevance-hides', 'hard',
         $$Proof irrelevance says that any two proofs of the same proposition are equal. What can a program then no longer get out of a proof of `A ∨ B`?$$,
         $$A proof through `A` and a proof through `B` now count as the same thing, so no function may treat them differently. Only the fact that `A ∨ B` holds is left.$$,
         'https://softwarefoundations.cis.upenn.edu/lf-current/ProofObjects.html#lab348',
         ARRAY['proof-irrelevance', 'propositions-as-types']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$What the propositions `A` and `B` say$$, false),
  (1, $$That at least one of the sides is true$$, false),
  (2, $$That the proof has been checked$$, false),
  (3, $$Which of the two sides was proved$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'law-without-a-program', 'hard',
         $$Read each law as a type, for all `A` and `B`, with `¬A` meaning `A → Empty`. Which one has no program of that type unless you add an axiom?$$,
         $$From a proof that `¬A` is impossible, there is no way to produce an actual element of `A`. The other three can be written as short functions.$$,
         'https://softwarefoundations.cis.upenn.edu/lf-current/Logic.html#lab236',
         ARRAY['propositions-as-types', 'intuitionistic-logic']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`A → ¬¬A`$$, false),
  (1, $$`(A ∧ B) → A`$$, false),
  (2, $$`¬¬A → A`$$, true),
  (3, $$`¬(A ∧ ¬A)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'non-terminating-definition-harm', 'hard',
         $$A dependent type theory normally accepts only functions that terminate. Suppose it also accepted `f : ℕ → ℕ` with the computation rule `f(n) = f(n) + 1`. What would follow?$$,
         $$Both sides of `f(0) = f(0) + 1` are equal by computation, and cancelling `f(0)` gives `0 = 1`, so every proposition is provable. A checker must also compute with the terms inside types to compare them, and unfolding `f` never reaches a normal form.$$,
         'https://softwarefoundations.cis.upenn.edu/lf-current/ProofObjects.html#lab342',
         ARRAY['normalisation', 'type-checking', 'consistency']
  FROM topics WHERE slug = 'logic-type-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A checker may never finish, but no false statement becomes provable, as `f(n)` has no value$$, false),
  (1, $$`0 = 1` becomes provable, and a checker that unfolds `f` may never finish$$, true),
  (2, $$`0 = 1` becomes provable, but checking still always finishes, as every proof is a finite term$$, false),
  (3, $$Neither the logic nor the checker is harmed, as `f(n)` is just an undefined number$$, false)
) AS v(position, text, is_correct);
