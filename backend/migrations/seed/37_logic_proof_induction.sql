INSERT INTO topics (slug, title, path, description)
VALUES ('logic-proof-induction', $$Proof systems and induction$$, ARRAY['Mathematics', 'Formal logic'], $$How proofs work as mathematical objects: derivability and natural deduction, discharging assumptions, classical and intuitionistic reasoning, constructive existence, weak, strong and structural induction, choosing the induction hypothesis, well-founded relations, invariants, independence and the axiom of choice.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spot-invalid-inference', 'easy',
         $$Which of these inferences is not valid?$$,
         $$When `p` is false and `q` is true, both premises hold and `p` does not, so the step is invalid. It is called affirming the consequent. The others are modus tollens, disjunctive syllogism and a plain weakening of `p`.$$,
         'https://en.wikipedia.org/wiki/Affirming_the_consequent',
         ARRAY['inference-rules', 'invalid-steps']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$From `p → q` and `¬q`, infer `¬p`$$, false),
  (1, $$From `p → q` and `q`, infer `p`$$, true),
  (2, $$From `p ∨ q` and `¬p`, infer `q`$$, false),
  (3, $$From `p ∧ q`, infer `p ∨ r`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'implication-introduction', 'easy',
         $$In natural deduction, how does the introduction rule for `→` prove `p → q`?$$,
         $$You reason under the temporary assumption `p` until you reach `q`. The rule then discharges `p`, so the conclusion `p → q` no longer depends on it.$$,
         'https://leanprover-community.github.io/logic_and_proof/propositional_logic.html#implication',
         ARRAY['natural-deduction', 'assumptions']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Assume `q`, derive `p`, then discharge the assumption `q`$$, false),
  (1, $$Derive `p` outright, derive `q` outright, then join them$$, false),
  (2, $$Assume `¬p`, derive a contradiction, then conclude `q`$$, false),
  (3, $$Assume `p`, derive `q`, then discharge the assumption `p`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'step-of-two', 'easy',
         $$You have proved `P(0)`, and `P(n) → P(n + 2)` for every natural number `n`, and nothing else. For which `n` have you proved `P(n)`?$$,
         $$Starting at 0 and moving in steps of 2 reaches 0, 2, 4 and so on, and never an odd number. To cover every `n` you would also need `P(1)`.$$,
         'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction',
         ARRAY['induction', 'base-case']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For every even `n`$$, true),
  (1, $$For every natural number `n`$$, false),
  (2, $$For every `n` except 1$$, false),
  (3, $$Only for `n = 0` and `n = 2`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strong-hypothesis-for-primes', 'easy',
         $$You prove by strong induction that every `n ≥ 2` is a product of primes. In one case `n = a · b` with `1 < a < n` and `1 < b < n`. Which induction hypothesis do you use?$$,
         $$The factors `a` and `b` can be anywhere between 2 and `n − 1`, so you need the claim for all smaller numbers. Knowing it for `n − 1` alone says nothing about `a` and `b`.$$,
         'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#variants-of-induction',
         ARRAY['strong-induction', 'induction-hypothesis']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number `n − 1` is a product of primes$$, false),
  (1, $$At least one `k` with `2 ≤ k < n` is a product of primes$$, false),
  (2, $$Every `k` with `2 ≤ k < n` is a product of primes$$, true),
  (3, $$The number `n` is a product of primes, for this fixed `n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adding-an-axiom', 'easy',
         $$`T ⊢ φ` means that `φ` has a finite derivation from the axioms in `T`, so `φ` is a theorem of `T`. You add a new axiom `A` to `T`. What is guaranteed?$$,
         $$A derivation from `T` uses only axioms that are still there, so it is also a derivation from the larger set. The larger set may prove more, and it may even be inconsistent, for example if `T` proves `¬A`.$$,
         'https://plato.stanford.edu/entries/logic-classical/#Ded',
         ARRAY['derivability', 'axioms']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new system is consistent if `T` was$$, false),
  (1, $$No theorem is gained unless `T` already proved `A`$$, false),
  (2, $$Every theorem of `T` is still a theorem$$, true),
  (3, $$Theorems whose proofs do not mention `A` must be proved again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'or-elimination', 'easy',
         $$You know `p ∨ q` and you want to prove `r`. What does the elimination rule for `∨` (proof by cases) ask for?$$,
         $$You do not know which of `p` and `q` holds, so `r` has to follow in either case. Handling only one case leaves the other open.$$,
         'https://forallx.openlogicproject.org/html/Ch17.html#S7',
         ARRAY['case-analysis', 'natural-deduction']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A proof of `r` from `p`, and a proof of `r` from `q`$$, true),
  (1, $$A proof of `r` from `p`, since you may choose the side$$, false),
  (2, $$A proof of `r` from `p ∧ q`, which covers both sides at once$$, false),
  (3, $$A proof of `¬p`, and a proof of `r` from `p`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structural-induction-tree', 'easy',
         $$A binary tree is either `leaf` or `node l r`, where `l` and `r` are binary trees. You prove `P(t)` for every tree `t` by structural induction. What do you have to show?$$,
         $$There is one case for each way of building a tree. `leaf` has no subtrees, so `P(leaf)` is shown directly, and the `node` case comes with a hypothesis for each of its two subtrees.$$,
         'https://builds.openlogicproject.org/content/methods/induction/structural-induction.pdf',
         ARRAY['structural-induction', 'trees']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`P(leaf)` and `P(node leaf leaf)`, since the pattern then repeats$$, false),
  (1, $$`P(leaf)`, and both `P(l)` and `P(r)` assuming `P(node l r)`$$, false),
  (2, $$Only `P(node l r)` assuming `P(l)` and `P(r)`, since `leaf` is trivial$$, false),
  (3, $$`P(leaf)`, and `P(node l r)` assuming `P(l)` and `P(r)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-choice-says', 'easy',
         $$`Aᵢ` is a non-empty set for each `i` in an index set `I`. What does the axiom of choice say about this family?$$,
         $$The axiom says that a choice function exists. It does not say how to compute one, and there can be many of them.$$,
         'https://plato.stanford.edu/entries/axiom-choice/#OriChrAxiCho',
         ARRAY['axiom-of-choice', 'axioms']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is an algorithm that computes an element of each `Aᵢ`$$, false),
  (1, $$There is a function `f` with `f(i) ∈ Aᵢ` for every `i` in `I`$$, true),
  (2, $$There is a single element that belongs to every `Aᵢ`$$, false),
  (3, $$There is exactly one function `f` with `f(i) ∈ Aᵢ` for every `i`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'refuting-a-negation', 'medium',
         $$In intuitionistic logic (no excluded middle), you assume `¬p` and derive a contradiction. What have you proved?$$,
         $$Deriving a contradiction from an assumption proves the negation of that assumption, here `¬¬p`. Going from `¬¬p` to `p` is double negation elimination, which intuitionistic logic does not accept in general.$$,
         'https://plato.stanford.edu/entries/mathematics-constructive/#ConsInteLogi',
         ARRAY['intuitionistic-logic', 'negation']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`¬¬p`, which does not in general give `p`$$, true),
  (1, $$`p`, because `¬p` has been ruled out$$, false),
  (2, $$`p ∨ ¬p`, because one of the two must hold$$, false),
  (3, $$Nothing, because you may not assume a negation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'discharged-assumption', 'medium',
         $$This "proof" claims to derive `p` from nothing. Line 1: assume `p`. Line 2: `p`, repeating line 1. Line 3: `p → p`, by `→` introduction on lines 1 to 2. Line 4: `p`, by modus ponens from lines 3 and 1. What is wrong?$$,
         $$`→` introduction discharges the assumption `p`, so after line 3 nothing derived under it may be used. Line 3 itself is fine, since `p → p` needs no assumptions.$$,
         'https://forallx.openlogicproject.org/html/Ch17.html#S5',
         ARRAY['assumptions', 'invalid-steps']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Line 2 repeats line 1, but a derivation may use each line only once$$, false),
  (1, $$Line 3 derives `p → p`, but `→` needs two different formulas$$, false),
  (2, $$Line 4 uses line 1, but that assumption was discharged at line 3$$, true),
  (3, $$Line 4 uses modus ponens, but line 3 is not an implication$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'needs-classical-logic', 'medium',
         $$Three of these can be proved in intuitionistic logic, and one needs a classical principle such as excluded middle. Which one needs it?$$,
         $$Knowing that `p` and `q` are not both true does not tell you which one fails, and an intuitionistic proof of an `∨` must establish one side. The other three can be proved by assuming the left side and deriving contradictions.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#examples-of-propositional-validities',
         ARRAY['intuitionistic-logic', 'de-morgan']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`¬(p ∨ q) → (¬p ∧ ¬q)`$$, false),
  (1, $$`¬(p ∧ q) → (¬p ∨ ¬q)`$$, true),
  (2, $$`(¬p ∨ ¬q) → ¬(p ∧ q)`$$, false),
  (3, $$`(p → q) → (¬q → ¬p)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'existence-without-witness', 'medium',
         $$A classical proof shows that some number has a certain property. If a statement `S` is true, the number `a` has it. If `S` is false, the number `b` has it. Nobody knows whether `S` is true. What does the proof not give you?$$,
         $$By excluded middle `S` is true or false, so `a` or `b` has the property, but the proof does not say which. A constructive proof of "there is" must name an example and show that it works.$$,
         'https://plato.stanford.edu/entries/mathematics-constructive/#Intr',
         ARRAY['constructive-proof', 'existence']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A valid classical proof, since it rests on a statement that nobody has settled$$, false),
  (1, $$Certainty that at least one of `a` and `b` has the property$$, false),
  (2, $$A reason why `b` has the property when `S` is false$$, false),
  (3, $$One particular number that is shown to have the property$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'step-without-base', 'medium',
         $$Let `P(n)` say that `n = n + 1`. If `P(n)` holds, adding 1 to both sides gives `P(n + 1)`, so the step holds for every natural number `n`. What can you conclude?$$,
         $$The step only passes `P` along from a number where it already holds. Here `P(n)` is false for every `n`, so no base case exists and the chain never starts.$$,
         'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#the-principle-of-induction',
         ARRAY['induction', 'base-case']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That `P(n)` is true for every `n`, because the step holds for every `n`$$, false),
  (1, $$Not that any `P(n)` is true, because no base case has been proved$$, true),
  (2, $$That `P(n)` is true for all large `n`, though perhaps not for small `n`$$, false),
  (3, $$That the step has a mistake, because a true step needs a true `P(n)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-an-invariant-gives', 'medium',
         $$A property is true at the start of a process, and every allowed move keeps it true. What does this prove?$$,
         $$This is induction on the number of moves. It is often used the other way round: a state without the property can never be reached.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=144',
         ARRAY['invariants', 'induction']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The property is true in every state that can be reached$$, true),
  (1, $$Every state with the property can be reached$$, false),
  (2, $$The process stops after a limited number of moves$$, false),
  (3, $$The process can always return to its starting state$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'least-counterexample-domain', 'medium',
         $$A proof that `P(x)` holds for every `x` in a set `S` begins: "Suppose not, and let `x` be the smallest element of `S` for which `P(x)` fails." For which `S`, with the usual order, is this step not justified?$$,
         $$The step needs every non-empty subset of `S` to have a least element. The positive rationals fail this, since for example the rationals greater than 1 have no least element. The other three are sets of integers with a lower bound.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=36',
         ARRAY['minimal-counterexample', 'well-ordering']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The natural numbers$$, false),
  (1, $$The integers greater than −10$$, false),
  (2, $$The positive rational numbers$$, true),
  (3, $$The positive multiples of 3$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'commutativity-independent', 'medium',
         $$The group axioms say that an operation is associative, has an identity element and has inverses. How do you show that `∀a ∀b (a · b = b · a)` cannot be derived from them?$$,
         $$Whatever is derivable from the axioms is true in every structure that satisfies them. One group where `a · b ≠ b · a` for some elements, such as the permutations of three objects, therefore rules out any derivation.$$,
         'https://builds.openlogicproject.org/content/first-order-logic/models-theories/introduction.pdf',
         ARRAY['independence', 'models']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give one group in which the operation is commutative$$, false),
  (1, $$Check all derivations up to some large length and find none$$, false),
  (2, $$Derive a contradiction from the group axioms and commutativity$$, false),
  (3, $$Give one group in which the operation is not commutative$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'choice-not-needed', 'medium',
         $$You want a function that picks one element from each set in an infinite family of non-empty sets. For which kind of family can you always define one without the axiom of choice?$$,
         $$"Take the least element" is a single rule that works for every non-empty set of natural numbers, so it defines the function. The other families come with no such rule in general, and the usual axioms without choice do not guarantee a function for them.$$,
         'https://en.wikipedia.org/wiki/Axiom_of_choice#Cases_where_the_axiom_of_choice_is_not_needed',
         ARRAY['axiom-of-choice', 'well-ordering']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When every set in it is a set of natural numbers$$, true),
  (1, $$When every set in it is a set of real numbers$$, false),
  (2, $$When every set in it has exactly two elements$$, false),
  (3, $$When the family is a sequence `A₀, A₁, A₂, …`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'same-colour-horses', 'hard',
         $$"Proof" that all horses have one colour: one horse is fine. For `n + 1` horses, leave out the first, then the last. Each group of `n` has one colour, and the two groups overlap, so all match. Where does it fail?$$,
         $$With 2 horses, leaving out the first and then the last gives two separate groups of one. The step must work for every `n`, and this one failure breaks the whole chain.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=133',
         ARRAY['faulty-induction', 'induction-hypothesis']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At 1 horse, where the claim is not yet proved$$, false),
  (1, $$At large groups, where the overlap gets too small$$, false),
  (2, $$At 2 horses, where the two groups share no horse$$, true),
  (3, $$Nowhere in the step, only the conclusion is wrong$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-strengthen-hypothesis', 'hard',
         $$A proof by induction gets stuck in the step. Why can it help to prove a stronger claim instead?$$,
         $$You have to prove more, but you are also given more to start from. If that trade works out, the original claim follows from the stronger one.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=130',
         ARRAY['strengthening', 'induction-hypothesis']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The step then has less to prove than it had before$$, false),
  (1, $$The step may then assume more, as its hypothesis is stronger too$$, true),
  (2, $$A stronger claim does not need a base case$$, false),
  (3, $$A stronger claim is true for fewer numbers, so there are fewer cases$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'double-negated-excluded-middle', 'hard',
         $$`p ∨ ¬p` is not provable in intuitionistic logic for an arbitrary `p`. Which of these is provable there?$$,
         $$Assume `¬(p ∨ ¬p)`. Then `p` would give `p ∨ ¬p`, a contradiction, so `¬p` holds, which gives `p ∨ ¬p` again and a second contradiction. The other three each go beyond intuitionistic logic.$$,
         'https://plato.stanford.edu/entries/logic-intuitionistic/#RejeTertNonDatu',
         ARRAY['intuitionistic-logic', 'excluded-middle']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`¬¬p → p`$$, false),
  (1, $$`¬p ∨ ¬¬p`$$, false),
  (2, $$`((p → q) → p) → p`$$, false),
  (3, $$`¬¬(p ∨ ¬p)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lexicographic-termination', 'hard',
         $$You hold some red and some blue tokens, with at least one red. On each turn you give up one blue token, or you give up one red token and take any finite number of blue ones. The game ends when you have no tokens. What is true?$$,
         $$You never gain red tokens, so you can only restock on blue as many times as you have red ones, and between restocks the blue ones run out. But a restock can be as large as you like, so no limit holds for every game.$$,
         'https://en.wikipedia.org/wiki/Well-founded_relation#Other_properties',
         ARRAY['well-founded', 'termination']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every game ends, but no limit on its length can be given in advance$$, true),
  (1, $$Every game ends, and the starting tokens alone fix a limit on its length$$, false),
  (2, $$Some games never end, because the blue tokens can grow again and again$$, false),
  (3, $$Some games never end, but only if you take more blue tokens each time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'which-relation-is-well-founded', 'hard',
         $$A recursive function on input `x` only calls itself on inputs `y` with `y ≺ x`. If `≺` allows no infinite descending sequence, the recursion must stop. Which choice of `≺` guarantees that?$$,
         $$`|x|` is a natural number and gets smaller at every call, so the calls must stop. The others allow `0, −1, −2, …`, then `1, 1/2, 1/4, …`, then `b, ab, aab, …`, which all go down forever.$$,
         'https://en.wikipedia.org/wiki/Well-founded_relation#Examples',
         ARRAY['well-founded', 'termination']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On the integers, `y ≺ x` when `y < x`$$, false),
  (1, $$On the integers, `y ≺ x` when `|y| < |x|`$$, true),
  (2, $$On the non-negative rationals, `y ≺ x` when `y < x`$$, false),
  (3, $$On strings of `a` and `b`, `y ≺ x` when `y` is earlier in dictionary order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'witness-name-reused', 'hard',
         $$Someone reasons about the integers: "Some number is even. Call it `c`. Some number is odd. Call it `c`. So `c` is both even and odd." Which rule did they break?$$,
         $$A name for a witness must be new, with nothing else assumed about it. `c` already stands for an even number, so the odd one needs another name such as `d`, and then the conclusion no longer follows.$$,
         'https://forallx.openlogicproject.org/html/Ch36.html#S5',
         ARRAY['existential-elimination', 'invalid-steps']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$You may not name an even number without saying which one it is$$, false),
  (1, $$You may not join two facts about the same number with "and"$$, false),
  (2, $$The second number needs a new name, as `c` is already in use$$, true),
  (3, $$You may not use two "there is" statements in the same proof$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'how-many-base-cases', 'hard',
         $$You prove that every whole number `n ≥ 8` is a sum of 3s and 5s. The step for `n` takes a sum for `n − 3` and adds a 3. Which values of `n` must be checked separately, because the step does not cover them?$$,
         $$The step uses the claim for `n − 3`, which is only available when `n − 3 ≥ 8`, that is when `n ≥ 11`. So 8 = 3 + 5, 9 = 3 + 3 + 3 and 10 = 5 + 5 are checked by hand.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=135',
         ARRAY['strong-induction', 'base-case']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$8, 9 and 10$$, true),
  (1, $$Only 8$$, false),
  (2, $$8 and 9$$, false),
  (3, $$8, 9, 10, 11 and 12$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'successor-fixed-point', 'hard',
         $$Two axioms: 0 is not a successor, and different numbers have different successors. Take the natural numbers plus one extra element `c` that is its own successor. Both axioms still hold. What does this show?$$,
         $$Whatever the axioms prove is true in every structure where they hold, and in this one `c` is its own successor. To prove that no number is its own successor you need a further principle, such as induction.$$,
         'https://leanprover-community.github.io/logic_and_proof/the_natural_numbers_and_induction.html#defining-arithmetic-operations',
         ARRAY['independence', 'induction']
  FROM topics WHERE slug = 'logic-proof-induction'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The two axioms contradict each other, so they prove everything$$, false),
  (1, $$One of the ordinary natural numbers must be its own successor$$, false),
  (2, $$The two axioms prove that no number is its own successor$$, false),
  (3, $$The two axioms do not prove that no number is its own successor$$, true)
) AS v(position, text, is_correct);
