INSERT INTO topics (slug, title, field, category, description)
VALUES ('lean-proofs-tactics', $$Lean: propositions, proofs and tactics$$, 'Programming', 'Lean', $$Propositions as types, proving and using logical connectives and quantifiers, reading goal states, the core tactics (`intro`, `apply`, `rw`, `simp`, `induction`, `rcases`, `omega`, `decide`), and what you have to trust when Lean accepts a proof: the kernel, axioms, `sorry`, `native_decide` and the statement itself.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'proof-is-a-term', 'easy',
         $$In Lean a proposition such as `2 + 2 = 4` is itself a type. What does it mean to prove a proposition `p`?$$,
         $$Under propositions as types, `p : Prop` is a type and its terms are its proofs. Checking a proof is therefore type checking: Lean confirms that your term really has type `p`.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types',
         ARRAY['curry-howard', 'propositions']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To show that the boolean `p` evaluates to `true` when the program runs$$, false),
  (1, $$To declare `p` as an axiom, which the kernel then records as true$$, false),
  (2, $$To construct a term whose type is `p`$$, true),
  (3, $$To test `p` on many inputs without finding a counterexample$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'implication-is-a-function', 'easy',
         $$You have `h : p → q` and `hp : p`. Which term is a proof of `q`?$$,
         $$An implication is a function type, so a proof of `p → q` is a function that turns a proof of `p` into a proof of `q`. Modus ponens is just function application.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types',
         ARRAY['curry-howard', 'implication']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`h hp`$$, true),
  (1, $$`hp h`$$, false),
  (2, $$`⟨h, hp⟩`$$, false),
  (3, $$`fun hp => h`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constructor-splits-and', 'easy',
         $$The goal is `⊢ p ∧ q`. What is left to prove after the tactic `constructor`?$$,
         $$A proof of `p ∧ q` is a pair of proofs, so `constructor` asks for each part in turn. Each part becomes its own goal with the same hypotheses.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#conjunction-and-iff',
         ARRAY['tactics', 'conjunction']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One goal, `q`, with `p` added as a hypothesis for free$$, false),
  (1, $$Two goals, `p` and `q`$$, true),
  (2, $$One goal, `p ∨ q`, which is easier to prove$$, false),
  (3, $$One goal, either `p` or `q`, whichever you choose to prove$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'have-adds-a-fact', 'easy',
         $$Your goal is `⊢ a < c`. You write `have hb : b < c := by omega` and that inner proof succeeds. What is the state now?$$,
         $$`have` proves an intermediate fact and adds it to the context. The main goal is untouched, and later steps can use the new hypothesis by name.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#introducing-auxiliary-subgoals',
         ARRAY['tactics', 'have']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`hb : b < c` is in the context and the goal is still `a < c`$$, true),
  (1, $$The goal has changed from `a < c` to `b < c`, and `a < c` is dropped$$, false),
  (2, $$The goal is closed, because proving any `have` ends the current proof$$, false),
  (3, $$`hb` is now a global theorem that other files can import by its name$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-needs-witness-and-proof', 'easy',
         $$Which term proves `∃ n : Nat, n * n = 9`?$$,
         $$A proof of `∃ n, P n` is a pair: a witness and a proof that the witness satisfies `P`. Here the witness is `3`, and `3 * 3 = 9` holds by computation, so `rfl` proves it.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#the-existential-quantifier',
         ARRAY['exists', 'proof-terms']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`⟨rfl, 3⟩`$$, false),
  (1, $$`⟨3, rfl⟩`$$, true),
  (2, $$`⟨9, rfl⟩`$$, false),
  (3, $$`fun n => rfl`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'intro-on-negation', 'easy',
         $$The goal is `⊢ ¬p`. What does the state look like after `intro h`?$$,
         $$`¬p` is defined as `p → False`. Introducing the hypothesis of that implication gives a proof of `p`, and what remains is to derive `False`.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#negation-and-falsity',
         ARRAY['tactics', 'negation']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`h : ¬p` in the context, with goal `False`$$, false),
  (1, $$`h : p` in the context, with goal `¬p` unchanged$$, false),
  (2, $$`h : p` in the context, with goal `False`$$, true),
  (3, $$An error, because `intro` only works on goals that start with `∀`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sorry-is-a-hole', 'easy',
         $$What does it mean when a Lean proof contains `sorry`?$$,
         $$`sorry` produces a proof of anything, so it is a placeholder and not an argument. It is handy while sketching a proof, but a theorem that relies on it has not been proved.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#examples-of-propositional-validities',
         ARRAY['trust', 'sorry']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Lean searched its library and found a proof, but could not print it$$, false),
  (1, $$The statement was shown to be false, so later theorems may not use it$$, false),
  (2, $$The step was proved with classical logic instead of by a construction$$, false),
  (3, $$That step was skipped: Lean accepts the goal without any proof$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'kernel-catches-buggy-tactic', 'easy',
         $$A tactic has a bug and builds an incorrect proof term for a false goal. What is designed to stop the theorem from being accepted?$$,
         $$Tactics only build proof terms, and the kernel type checks the finished term. That is why a bug in a tactic normally causes an error message and not a false theorem.$$,
         'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/',
         ARRAY['trust', 'kernel']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tactic framework, which only runs tactics that have been formally verified$$, false),
  (1, $$The compiler, which runs the proof on sample inputs before accepting it$$, false),
  (2, $$The kernel, which type checks the finished proof term itself$$, true),
  (3, $$The editor, which compares the goal before and after each tactic$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'apply-creates-premises', 'medium',
         $$You have `h : p → q → r` and the goal is `⊢ r`. What goals remain after `apply h`?$$,
         $$`apply` matches the goal with the conclusion of `h` and leaves the premises it could not fill in as new goals. This is reasoning backwards: to get `r`, it is enough to prove `p` and `q`.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Tactics/#basic-tactics',
         ARRAY['tactics', 'apply']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`r`, with `p` and `q` added to the context$$, false),
  (1, $$`p` and `q`$$, true),
  (2, $$`p → q`$$, false),
  (3, $$None, because `h` ends in `r`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rcases-on-or', 'medium',
         $$The state is `h : p ∨ q ⊢ r`. What do you have after `rcases h with hp | hq`?$$,
         $$A proof of `p ∨ q` came from one side or the other, and you do not know which. You must therefore prove the same goal `r` twice, once from each possibility.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#disjunction',
         ARRAY['tactics', 'disjunction']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One goal `r`, with both `hp : p` and `hq : q` available in its context$$, false),
  (1, $$Two goals `r`, one with `hp : p` and the other with `hq : q`$$, true),
  (2, $$Two goals, `p` and `q`, each to be proved from the original context$$, false),
  (3, $$One goal `r`, with whichever of `hp` or `hq` Lean can prove to be true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'obtain-from-exists', 'medium',
         $$In a proof you have `h : ∃ n : Nat, P n` and run `obtain ⟨n, hn⟩ := h`. What do you now know about `n`?$$,
         $$Unpacking an existential gives some witness and the fact that it satisfies `P`, and nothing more. Any further property, such as `n` being the least one, needs its own proof.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#the-existential-quantifier',
         ARRAY['tactics', 'exists']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That `n` is the smallest number for which `P` holds$$, false),
  (1, $$That `n` unfolds to the exact number used to prove `h`$$, false),
  (2, $$That `n` is the only number for which `P` holds$$, false),
  (3, $$Only that `P n` holds$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rw-right-to-left', 'medium',
         $$You have `h : a = b` and the goal is `⊢ b * c = d`, which does not mention `a`. Which tactic turns the goal into `a * c = d`?$$,
         $$`rw [h]` replaces the left side of `h` by the right side, so it looks for `a`, which is not in the goal. The arrow in `rw [← h]` reverses the direction, so `b` is replaced by `a`.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C02_Basics.html#calculating',
         ARRAY['tactics', 'rw']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`rw [← h]`$$, true),
  (1, $$`rw [h]`$$, false),
  (2, $$`exact h`$$, false),
  (3, $$`apply h`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'print-axioms-shows-sorryax', 'medium',
         $$Your file has no `sorry` and builds without warnings, but `#print axioms main_theorem` lists `sorryAx`. What does that tell you?$$,
         $$`#print axioms` follows every dependency, direct or indirect, and `sorryAx` is the axiom behind `sorry` and incomplete proofs. A theorem can look finished in its own file and still rest on an unproved lemma elsewhere.$$,
         'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-printing-axioms',
         ARRAY['trust', 'axioms']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The theorem is proved, and `sorryAx` is one of the three standard axioms of Lean$$, false),
  (1, $$The theorem uses classical logic, which Lean reports under the name `sorryAx`$$, false),
  (2, $$The kernel ran out of time and will check the theorem again on the next build$$, false),
  (3, $$Something the theorem depends on, perhaps in an imported file, is unproved$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'omega-linear-integer-goals', 'medium',
         $$Each option gives some hypotheses and a goal. Which goal can `omega` prove?$$,
         $$`omega` handles linear arithmetic over `Nat` and `Int`: sums, comparisons and multiplication by fixed numbers. Products of variables, variable exponents and the rationals are outside that fragment.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.omega',
         ARRAY['tactics', 'omega']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a b : Nat`, `h : a < b` ⊢ `a * a < b * b`$$, false),
  (1, $$`a b : Nat`, `h : a < b` ⊢ `2 ^ a < 2 ^ b`$$, false),
  (2, $$`a b : Rat`, `h : a < b`, `h' : 0 < a` ⊢ `a < b + 1`$$, false),
  (3, $$`a b : Nat`, `h : a < b` ⊢ `2 * a + 1 < 2 * b`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decide-finite-check', 'medium',
         $$Which of these goals can the plain `decide` tactic prove?$$,
         $$`decide` needs an algorithm, given by a `Decidable` instance, that settles the closed statement by evaluation. Ten cases can be checked one by one, but there is no such procedure for a quantifier over all of `Nat` or for a goal with unknown variables.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C05_Elementary_Number_Theory.html#infinitely-many-primes',
         ARRAY['tactics', 'decide']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∀ n : Nat, n < n + 1`$$, false),
  (1, $$`∃ n : Nat, n * n = 49`$$, false),
  (2, $$`∀ x : Fin 10, x.val * x.val < 100`$$, true),
  (3, $$`a + b = b + a`, where `a b : Nat` are variables in the context$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'calc-combines-relations', 'medium',
         $$You have `h₁ : a ≤ b` and `h₂ : b < c`. A `calc` block has the first step `a ≤ b := h₁` and the second step `_ < c := h₂`. What does the whole block prove?$$,
         $$The `_` stands for the right side of the previous step, so the chain reads `a ≤ b < c`. `calc` combines the steps by transitivity, and one strict step makes the result strict.$$,
         'https://leanprover-community.github.io/extras/calc.html#using-more-than-one-operator',
         ARRAY['calc', 'transitivity']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`b < c`$$, false),
  (1, $$`a ≤ b ∧ a = c`$$, false),
  (2, $$`a < b`$$, false),
  (3, $$`a < c`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'simp-lemma-direction', 'medium',
         $$You tag `theorem foo : f x = g x` with `@[simp]`. How does a plain `simp` call use it?$$,
         $$The simplifier uses each lemma in one direction only, from left to right, and repeats until nothing applies. That is why a good `simp` lemma has the simpler expression on its right side.$$,
         'https://leanprover-community.github.io/extras/simp.html#simp-lemmas',
         ARRAY['tactics', 'simp']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It replaces `f x` by `g x`, never the reverse$$, true),
  (1, $$It rewrites in whichever direction makes the goal shorter$$, false),
  (2, $$It ignores `foo` unless you also name it, as in `simp [foo]`$$, false),
  (3, $$It uses `foo` only to close goals that are exactly `f x = g x`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'native-decide-extra-trust', 'hard',
         $$A proof by `decide` is too slow, so someone replaces it with `native_decide` and the build passes. What does the theorem now depend on that it did not before?$$,
         $$`native_decide` compiles the check, runs it and records the answer as an axiom, so the kernel never sees the computation. A bug in the compiler or in a native replacement function could then make a false statement look proved.$$,
         'https://lean-lang.org/doc/reference/latest/Tactic-Proofs/Tactic-Reference/#native_decide',
         ARRAY['trust', 'native-decide']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The Lean compiler and native code giving the right answer$$, true),
  (1, $$Nothing new, because the kernel repeats the native computation afterwards$$, false),
  (2, $$The axiom of choice, because compiled code needs classical reasoning$$, false),
  (3, $$The `Decidable` instance, which `decide` does not need to use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'vacuous-hypotheses', 'hard',
         $$Lean accepts `theorem main (n : Nat) (h₁ : n < 5) (h₂ : 5 < n) : n * n = 7`, and `#print axioms` shows only standard axioms. What should you conclude?$$,
         $$The two hypotheses contradict each other, and anything follows from a contradiction. The proof is valid but the theorem never applies, which is a fault in the statement that the kernel cannot see.$$,
         'https://arxiv.org/html/2606.29493v1#S3.SS1.SSS0.Px6',
         ARRAY['trust', 'statements']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Lean's logic is inconsistent, because no natural number has square 7$$, false),
  (1, $$The proof is valid but says nothing, as no `n` meets both hypotheses$$, true),
  (2, $$The proof must contain a hidden `sorry`, because the conclusion is false$$, false),
  (3, $$The kernel checked only the hypotheses and skipped the false conclusion$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'induction-generalizing', 'hard',
         $$`sumAux (x :: xs) acc` is defined as `sumAux xs (acc + x)`. Proving `sumAux l acc = acc + sumAux l 0` with `induction l`, you get `ih : sumAux xs acc = acc + sumAux xs 0`, but the goal mentions `sumAux xs (acc + x)`. What fixes this?$$,
         $$`acc` was fixed before the induction began, so `ih` speaks only about that one value. Generalising it makes the hypothesis `∀ acc, ...`, which can then be used at `acc + x`.$$,
         'https://leanprover-community.github.io/mathlib4_docs/Init/Tactics.html#Lean.Parser.Tactic.induction',
         ARRAY['tactics', 'induction']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Use `cases l` instead, which gives a stronger induction hypothesis for the tail$$, false),
  (1, $$Use `rw [ih]`, which fills in `acc + x` for `acc` when it rewrites$$, false),
  (2, $$Use `have : acc = acc + x := rfl` first, so that `ih` matches the goal$$, false),
  (3, $$Use `induction l generalizing acc`, so `ih` covers every accumulator$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-data-from-exists', 'hard',
         $$Lean rejects `def f (h : ∃ n : Nat, P n) : Nat := match h with | ⟨n, _⟩ => n`, although the same match is fine inside a proof. Why?$$,
         $$All proofs of a proposition count as equal, so a proof of `∃ n, P n` does not record which `n` was used. If `f` could read the witness, two equal proofs could give different numbers. `Classical.choose` can pick some witness, but the definition is then `noncomputable`.$$,
         'https://leanprover-community.github.io/extras/pitfalls.html#trying-to-extract-data-from-proofs-of-propositions',
         ARRAY['proof-irrelevance', 'exists']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`P` has no `Decidable` instance, and a match on `∃` has to test `P n` at each step first$$, false),
  (1, $$The match is incomplete, because it does not cover the case where no `n` exists$$, false),
  (2, $$Proofs of a `Prop` are interchangeable, so data cannot be computed from them$$, true),
  (3, $$`h` is only assumed, and definitions may use only hypotheses that are proved$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-to-review-in-ai-proof', 'hard',
         $$An AI returns a 10,000 line Lean proof. Independent checkers accept it and it uses only the standard axioms. Which question still needs human judgement?$$,
         $$Checking makes the origin and length of the proof irrelevant: every step has been verified. No checker can know what you intended, so people must still audit the statement and its definitions, which is far less work than reading the proof.$$,
         'https://terrytao.wordpress.com/2026/10/09/what-mathematicians-should-know-about-the-lean-theorem-proverquestions-of-reliability-and-ai/',
         ARRAY['trust', 'ai-provers']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Do the theorem statement and its definitions say what we mean?$$, true),
  (1, $$Does each of the 10,000 lines follow logically from the lines before it?$$, false),
  (2, $$Are the helper lemmas that the AI invented along the way actually true?$$, false),
  (3, $$Did the AI's own tactics contain bugs that made a false step look valid?$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recheck-outside-untrusted-file', 'hard',
         $$An untrusted Lean file runs its own metaprograms, and `#print axioms` inside it looks clean. Why is it still worth comparing the theorem with your own copy of the statement and rechecking the exported proof separately?$$,
         $$Metaprograms run inside Lean and can add declarations that skipped the kernel or mislead the reader. A tool such as `comparator` starts from a statement you trust and replays the proof through a kernel, so the file's own code cannot affect the verdict.$$,
         'https://lean-lang.org/doc/reference/latest/ValidatingProofs/#validating-comparator',
         ARRAY['trust', 'comparator']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`#print axioms` covers only term proofs, so it prints nothing for any theorem proved by tactics$$, false),
  (1, $$The kernel never checks theorems from files that define their own tactics$$, false),
  (2, $$Code in the file can tamper with the environment that produced that clean report$$, true),
  (3, $$`#print axioms` lists only axioms declared in the same file as the theorem$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prove-not-and', 'hard',
         $$You have `h : p → ¬q` and must prove `¬(p ∧ q)`. Which term works?$$,
         $$The goal unfolds to `p ∧ q → False`, so the proof is a function that receives one pair. Taking the pair apart gives `hp` and `hq`; `h hp` is a proof of `¬q`, and applying that to `hq` gives `False`.$$,
         'https://leanprover-community.github.io/mathematics_in_lean/C03_Logic.html#negation',
         ARRAY['proof-terms', 'negation']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`fun hp hq => h hp hq`$$, false),
  (1, $$`fun ⟨hp, hq⟩ => h hp hq`$$, true),
  (2, $$`fun ⟨hp, hq⟩ => ⟨hp, h hp⟩`$$, false),
  (3, $$`h`, because the two statements unfold to the same type$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-forall-order', 'hard',
         $$The goal is `⊢ ∃ m : Nat, ∀ n : Nat, m ≤ n`. Which tactic block proves it?$$,
         $$The `∃` comes first, so one `m` must be fixed before any `n` is known, and it must be followed by a proof for every `n`. Choosing `m` after introducing `n` would prove the weaker statement `∀ n, ∃ m, m ≤ n`.$$,
         'https://hrmacbeth.github.io/math2001/04_Proofs_with_Structure_II.html#for-all-and-implication',
         ARRAY['quantifiers', 'goal-state']
  FROM topics WHERE slug = 'lean-proofs-tactics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`exact ⟨0, fun n => Nat.zero_le n⟩`$$, true),
  (1, $$`intro n; exact ⟨n, Nat.le_refl n⟩`$$, false),
  (2, $$`exact fun n => ⟨n, Nat.le_refl n⟩`$$, false),
  (3, $$`exact ⟨0, Nat.zero_le 0⟩`$$, false)
) AS v(position, text, is_correct);
