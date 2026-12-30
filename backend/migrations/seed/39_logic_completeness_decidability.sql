INSERT INTO topics (slug, title, path, description) VALUES ('logic-completeness-decidability', $$Completeness, decidability and incompleteness$$, ARRAY['Mathematics', 'Formal logic'], $$Derivability and truth, soundness and completeness, consistency, compactness and unexpected models, complete theories, enumerating proofs, halting and reductions, decidable and undecidable theories, satisfiability and resolution, the incompleteness theorems and common misreadings, relative consistency and the undefinability of truth.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'countermodel-rules-out-derivation', 'easy',
         $$`Γ ⊢ φ` means `φ` can be derived from `Γ`, and `Γ ⊨ φ` means `φ` is true in every model of `Γ`. The proof system is sound. You find a model in which all of `Γ` is true and `φ` is false. What follows?$$,
         $$The model shows `Γ ⊭ φ`. Soundness says `Γ ⊢ φ` implies `Γ ⊨ φ`, so by contraposition there is no derivation. `¬φ` need not be derivable, since `φ` may be true in some other model of `Γ`.$$,
         'https://plato.stanford.edu/entries/logic-classical/#MetThe',
         ARRAY['soundness', 'countermodels']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Γ ⊢ ¬φ`: the negation of `φ` can be derived from `Γ`$$, false),
  (1, $$`Γ ⊬ φ`: no derivation of `φ` from `Γ` exists$$, true),
  (2, $$Nothing about derivations, unless the system is also complete$$, false),
  (3, $$`Γ` is inconsistent, since it fails to settle `φ`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inconsistent-theory-proves-everything', 'easy',
         $$A theory `T` in classical first-order logic proves both `φ` and `¬φ`. Which sentences of its language does `T` prove?$$,
         $$From `φ` and `¬φ` you can derive any sentence `ψ`, a rule known as explosion. So one contradiction anywhere makes every sentence provable, and proofs from `T` no longer tell you anything.$$,
         'https://plato.stanford.edu/entries/logic-classical/#Ded',
         ARRAY['consistency', 'explosion']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only those built from `φ`$$, false),
  (1, $$Only those true in every structure$$, false),
  (2, $$None, since its proofs are no longer valid$$, false),
  (3, $$Every sentence$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'linear-order-theory-not-complete', 'easy',
         $$A theory is complete if, for every sentence of its language, it proves the sentence or proves its negation. Are the axioms for a linear order, which say that `<` puts all elements in a line, complete? Think of the sentence "there is a smallest element".$$,
         $$Anything provable from the axioms holds in every linear order. The natural numbers have a smallest element and the integers do not, so the axioms prove neither the sentence nor its negation.$$,
         'https://en.wikipedia.org/wiki/G%C3%B6del%27s_incompleteness_theorems#Completeness',
         ARRAY['complete-theories', 'independence']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No: some linear orders satisfy it and others do not$$, true),
  (1, $$No: a theory with infinitely many different models is never complete$$, false),
  (2, $$Yes: first-order logic is complete, so every sentence is settled$$, false),
  (3, $$Yes: some linear order fails to satisfy it, so its negation is provable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'semi-decision-no-answer-yet', 'easy',
         $$A procedure for a set `S` stops and says yes on every member of `S`, and runs for ever on everything else. You run it on `x` and after an hour it has not stopped. What do you know about `x`?$$,
         $$Members get an answer after some finite time, but there is no bound on how long that takes. A procedure like this makes `S` semi-decidable. To decide `S` you would also need a procedure that stops on the non-members.$$,
         'https://plato.stanford.edu/entries/computability/#ComFunEnu',
         ARRAY['semi-decidable', 'computability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`x ∉ S`, since the procedure answers yes on members$$, false),
  (1, $$`x ∈ S`, since the procedure would have rejected it by now$$, false),
  (2, $$Nothing yet: `x` may be outside `S`, or may need more time$$, true),
  (3, $$`S` is undecidable, since a decidable set always gives an answer quickly$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'resolution-single-step', 'easy',
         $$Resolution takes two clauses, one with a variable and one with its negation, and joins what is left of them with `∨`. What does it give for `p ∨ ¬q` and `q ∨ r`?$$,
         $$Remove `¬q` from the first clause and `q` from the second, then join the rest. If `q` is true the first clause gives `p`, and if `q` is false the second gives `r`, but you cannot tell which.$$,
         'https://plato.stanford.edu/entries/reasoning-automated/#Res',
         ARRAY['resolution', 'clauses']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`p`$$, false),
  (1, $$`p ∨ r`$$, true),
  (2, $$`p ∧ r`$$, false),
  (3, $$`r`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'satisfiable-versus-valid', 'easy',
         $$In propositional logic, what is the difference between a satisfiable formula and a valid one?$$,
         $$An assignment gives each variable the value true or false. A formula is valid exactly when its negation is not satisfiable.$$,
         'https://plato.stanford.edu/entries/computational-complexity/#SatValModChe',
         ARRAY['satisfiability', 'validity']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Satisfiable: true for at least one assignment. Valid: true for all$$, true),
  (1, $$Satisfiable: true for most assignments. Valid: true for all$$, false),
  (2, $$Satisfiable: it has a proof. Valid: it has an assignment$$, false),
  (3, $$Satisfiable: it contains no contradiction. Valid: it contains no `¬`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compactness-statement-use', 'easy',
         $$`T` is an infinite set of first-order sentences, and every finite subset of `T` has a model. What does the compactness theorem tell you?$$,
         $$A contradiction derived from `T` would use only finitely many sentences of `T`, and every finite subset is satisfiable. So `T` is consistent and has a model, which may have to be infinite and may differ from the models of the finite parts.$$,
         'https://builds.openlogicproject.org/content/first-order-logic/completeness/compactness.pdf',
         ARRAY['compactness', 'models']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`T` as a whole has a finite model$$, false),
  (1, $$Some finite subset of `T` implies all of `T`$$, false),
  (2, $$A model of any finite subset is a model of `T`$$, false),
  (3, $$`T` as a whole has a model$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trust-checked-refutation', 'easy',
         $$A solver you do not trust says that a set of clauses in 300 variables is unsatisfiable, and gives a resolution proof (a list of clauses). What is enough to check?$$,
         $$Each resolution step preserves truth, and no assignment makes the empty clause true, so a correct list proves unsatisfiability however it was found. Only the simple step-by-step check has to be trusted, not the search.$$,
         'https://plato.stanford.edu/entries/reasoning-automated/#Res',
         ARRAY['resolution', 'proof-checking']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All `2^300` assignments, since an unsatisfiability claim is about every assignment$$, false),
  (1, $$The source code of the solver, since a bug in it could make the listed steps wrong$$, false),
  (2, $$Every clause is given or follows from earlier ones by resolution, and the last is the empty clause$$, true),
  (3, $$A second solver, written independently, also reports that the clauses are unsatisfiable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nonstandard-element-from-compactness', 'medium',
         $$Let `T` be all first-order sentences true in `ℕ` with `+`, `·` and `<`, together with a new constant `c` and the axioms `c > 0`, `c > 1`, `c > 2` and so on. What is true of `T`?$$,
         $$Any finite part of `T` mentions only finitely many of the new axioms, so `ℕ` with a large enough `c` is a model of it. By compactness `T` has a model. There `c < c + 1` still holds, so `c` is not a largest element.$$,
         'https://builds.openlogicproject.org/content/model-theory/models-of-arithmetic/non-standard-models.pdf',
         ARRAY['compactness', 'nonstandard-models']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has a model, in which `c` is above every numeral `0, 1, 2, …`$$, true),
  (1, $$It has a model, in which `c` is the largest element$$, false),
  (2, $$It has no model, although each finite part of it has one$$, false),
  (3, $$It has no model, since no natural number is above all the others$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'complete-logic-incomplete-theory', 'medium',
         $$First-order logic is complete, yet Peano arithmetic (PA), a first-order theory, is incomplete if it is consistent. Why do these two facts not clash?$$,
         $$Completeness of the logic says that whatever is true in all models of a theory is provable from it. Completeness of a theory says that it settles every sentence. A sentence PA leaves open is true in some models of PA and false in others.$$,
         'https://plato.stanford.edu/entries/goedel-incompleteness/#IncNonStaMod',
         ARRAY['completeness', 'complete-theories']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The completeness of the logic applies only to finite sets of axioms, and PA has infinitely many axioms$$, false),
  (1, $$A sentence PA leaves open holds in all models of PA, but its shortest proof is infinitely long$$, false),
  (2, $$The logic proves what holds in all models of PA, and a sentence PA leaves open does not hold in all of them$$, true),
  (3, $$The completeness of the logic concerns only sentences without numbers, such as `p ∨ ¬p`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'complete-axiomatised-theory-decidable', 'medium',
         $$`T` is consistent and complete (it proves `φ` or `¬φ` for every sentence `φ`), and a program can list its axioms. How can a program decide whether `T` proves `φ`?$$,
         $$All proofs from `T` can be listed one by one. Completeness guarantees that a proof of `φ` or of `¬φ` turns up, and consistency means only one of them can. Searching for `φ` alone would never stop when `φ` is not provable.$$,
         'https://builds.openlogicproject.org/content/incompleteness/theories-computability/complete-decidable.pdf',
         ARRAY['decidability', 'complete-theories', 'enumeration']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$List all proofs from `T` until one ends in `φ`, and answer no otherwise$$, false),
  (1, $$List all proofs from `T` until one ends in `φ` or in `¬φ`$$, true),
  (2, $$Check whether `φ` is true in each of the models of `T` in turn$$, false),
  (3, $$It cannot, since a complete theory is always undecidable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'halting-diagonal-program', 'medium',
         $$Suppose `H(p, x)` always stops and says correctly whether program `p` halts on input `x`. Define `D(p)`: if `H(p, p)` says yes, loop for ever, otherwise stop. What happens when `D` is run on its own code?$$,
         $$If `D` halts on `D`, then `H(D, D)` says yes and `D` loops. If it does not halt, `H(D, D)` says no and `D` stops. Both cases are contradictory, and the only assumption was that `H` exists.$$,
         'https://plato.stanford.edu/entries/computability/#UnsHalPro',
         ARRAY['halting-problem', 'diagonalisation']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It loops for ever, and `H(D, D)` correctly says no$$, false),
  (1, $$It halts, since `H` always stops and `D` adds only one test$$, false),
  (2, $$It depends on how `H` is written, so only some versions of `H` are ruled out$$, false),
  (3, $$It halts exactly when it does not halt, so no such `H` exists$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reduction-direction', 'medium',
         $$You know that the halting problem is undecidable. You want to show that it is undecidable whether a program ever prints `hello`. Which computable construction proves this?$$,
         $$With this construction, a decider for printing `hello` would decide halting, which is impossible. The reverse constructions only show that printing `hello` is no harder than halting, which is no evidence that it is undecidable.$$,
         'https://builds.openlogicproject.org/content/computability/computability-theory/reducibility.pdf',
         ARRAY['reductions', 'undecidability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Turn each program `p` and input `x` into a program that prints `hello` exactly when `p` halts on `x`$$, true),
  (1, $$Turn each program `q` into a program `p` and input `x` such that `p` halts on `x` exactly when `q` prints `hello`$$, false),
  (2, $$Show that a program that decides halting could be used to decide whether `q` ever prints `hello`$$, false),
  (3, $$Find one program for which no known method can tell whether it will ever print `hello`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sentence-in-linear-arithmetic', 'medium',
         $$There is an algorithm that decides the truth in `ℕ` of any first-order sentence built from `0`, `1`, `+`, `<` and `=`. Multiplying two variables is not allowed. To which sentence does it apply?$$,
         $$`2 · y` is short for `y + y`, so the even or odd sentence uses only `+`. The others multiply two variables. With both `+` and `·` available, no algorithm decides the truth of all sentences about `ℕ`.$$,
         'https://en.wikipedia.org/wiki/Presburger_arithmetic#Properties',
         ARRAY['decidable-theories', 'linear-arithmetic']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∀x ∃y ∃z (x < y ∧ y = z · z)`$$, false),
  (1, $$`∃x ∃y (0 < y ∧ x · x = 2 · y · y)`$$, false),
  (2, $$`∀x ∃y (x = 2 · y ∨ x = 2 · y + 1)`$$, true),
  (3, $$`∀x ∀y ∃z (z = x · y)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sat-certificates-asymmetry', 'medium',
         $$A propositional formula has 100 variables. One person claims it is satisfiable and another claims it is unsatisfiable. What is known about evidence for these claims?$$,
         $$For satisfiability, give an assignment and evaluate the formula once. Unsatisfiability is a claim about all `2^100` assignments, and whether short proofs of it always exist is the open question of whether NP equals coNP.$$,
         'https://plato.stanford.edu/entries/computational-complexity/#NPcoNP',
         ARRAY['satisfiability', 'complexity', 'certificates']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Both claims are quick to check, since a single assignment is enough to confirm either of them$$, false),
  (1, $$Checking a satisfying assignment takes about `2^100` steps, as many as finding one by trying them all$$, false),
  (2, $$Unsatisfiability always has short evidence, and it is satisfiability that has none$$, false),
  (3, $$A satisfying assignment is quick to check, but no evidence for unsatisfiability is known to be always short$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'interpretation-relative-consistency', 'medium',
         $$The basic notions of a theory `S` can be defined inside a theory `T` so that every theorem of `S` translates into a theorem of `T`, with `¬` translated as `¬`. What follows?$$,
         $$A proof of `φ` and `¬φ` in `S` would translate into a proof of a contradiction in `T`. So if `T` is consistent, `S` is too. This is a relative result: it does not show that `T` is consistent.$$,
         'https://plato.stanford.edu/entries/goedel-incompleteness/#SomForThe',
         ARRAY['relative-consistency', 'interpretation']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `S` is consistent, then `T` is consistent$$, false),
  (1, $$If `T` is consistent, then `S` is consistent$$, true),
  (2, $$Both theories are consistent$$, false),
  (3, $$If `S` is consistent, then `S` is complete$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adding-the-godel-sentence', 'medium',
         $$`T` extends Peano arithmetic, its axioms can be listed by a program, and they are all true in `ℕ`. The first incompleteness theorem gives a sentence `G`, true in `ℕ`, that `T` does not prove. What is true of the theory `T + G`?$$,
         $$`T + G` proves `G` at once, since it is an axiom. But it meets the same conditions as `T`, so the theorem applies again and gives a new sentence. Unprovable always means unprovable in one given theory.$$,
         'https://en.wikipedia.org/wiki/G%C3%B6del%27s_incompleteness_theorems#First_incompleteness_theorem',
         ARRAY['incompleteness', 'misreadings']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It proves `G`, but leaves some other sentence unsettled$$, true),
  (1, $$It is complete, since the one gap in `T` has been filled$$, false),
  (2, $$It is inconsistent, since `G` cannot be proved in any theory$$, false),
  (3, $$It proves the same sentences as `T`, since `G` was already true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'finiteness-not-first-order', 'hard',
         $$Someone wants a set `T` of first-order sentences whose models are exactly the finite graphs. Now add to `T`, for every `n`, the sentence "there are at least `n` vertices". What does compactness show about this larger set?$$,
         $$A finite part of the larger set asks only for at least some fixed number of vertices, and a large enough finite graph is a model of it. By compactness the whole set has a model, which is an infinite graph that satisfies `T`.$$,
         'https://builds.openlogicproject.org/content/first-order-logic/completeness/compactness.pdf',
         ARRAY['compactness', 'definability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has no model, so the models of `T` are all finite and the plan can succeed$$, false),
  (1, $$It has a model, so `T` also has an infinite model and the plan fails for every `T`$$, true),
  (2, $$It has a model, so the plan fails for a finite `T`, but can succeed for an infinite `T`$$, false),
  (3, $$It has no model, although each finite part has one, so compactness does not apply to graphs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'countable-model-of-set-theory', 'hard',
         $$Set theory (ZFC) proves that the set `ℝ` is uncountable. If ZFC is consistent, it also has a model `M` with only countably many elements. Why is this not a contradiction?$$,
         $$Uncountable means that no function lists all the reals, and inside `M` this is read as: no function that is an element of `M` does. A listing of the reals of `M` exists outside `M`, but it is not one of the elements of `M`.$$,
         'https://plato.stanford.edu/entries/paradox-skolem/#2.2',
         ARRAY['countable-models', 'skolem-paradox']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`M` is countable as seen from inside, but uncountable as seen from outside$$, false),
  (1, $$The sentence that says `ℝ` is uncountable is false in `M`$$, false),
  (2, $$`M` satisfies only finitely many of the theorems of ZFC$$, false),
  (3, $$A list of all the reals of `M` exists, but it is not an element of `M`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'satisfiable-not-semi-decidable', 'hard',
         $$Whether a first-order sentence is valid (true in all structures) is semi-decidable, by searching for a proof, but not decidable. `φ` is satisfiable exactly when `¬φ` is not valid. What does this give for the set of satisfiable sentences?$$,
         $$If satisfiability were semi-decidable, you could test whether `φ` is valid by running two searches side by side, one for a proof of `φ` and one confirming that `¬φ` is satisfiable. One of them must stop, so validity would be decidable.$$,
         'https://builds.openlogicproject.org/content/computability/computability-theory/complement-ce.pdf',
         ARRAY['semi-decidable', 'undecidability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is semi-decidable, by trying larger and larger finite structures$$, false),
  (1, $$It is semi-decidable but not decidable, just like validity$$, false),
  (2, $$It is not semi-decidable, or validity would be decidable$$, true),
  (3, $$It is decidable, since `φ` always has either a proof or a finite countermodel$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'integers-not-definable-in-reals', 'hard',
         $$There is an algorithm that decides all first-order sentences about `ℝ` with `+`, `·` and `<`, but none for sentences about `ℤ` with `+` and `·`. What does this imply about first-order formulas `Z(x)` over `ℝ`?$$,
         $$If `Z(x)` picked out the integers, any sentence about `ℤ` could be rewritten as one about `ℝ` by limiting its quantifiers to `Z`, and the algorithm for `ℝ` would decide it. Infinite sets such as `x > 0` are definable, so size is not the reason.$$,
         'https://en.wikipedia.org/wiki/Real_closed_field#Decidability_and_quantifier_elimination',
         ARRAY['decidable-theories', 'definability', 'real-closed-fields']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No `Z(x)` is true of exactly the integers, since a formula can define only a finite set of reals$$, false),
  (1, $$No `Z(x)` is true of exactly the integers, or sentences about `ℤ` would be decidable too$$, true),
  (2, $$Some `Z(x)` is true of exactly the integers, since `ℤ` is a subset of `ℝ` closed under `+` and `·`$$, false),
  (3, $$Some `Z(x)` is true of exactly the integers, but that has no effect on decidability$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-clause-meaning', 'hard',
         $$Resolution combines clauses until it derives the empty clause, which has nothing in it that could be true. Why does this show that the starting clauses cannot all be true together?$$,
         $$Each step only draws consequences, so an assignment that satisfied the start would have to satisfy the empty clause too. No assignment can.$$,
         'https://plato.stanford.edu/entries/reasoning-automated/#Res',
         ARRAY['resolution', 'satisfiability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whatever makes them all true also makes every derived clause true$$, true),
  (1, $$Every clause has now been used, so none of them is left to be true$$, false),
  (2, $$The empty clause is true for every assignment of the variables$$, false),
  (3, $$The clauses must have contained the same clause twice$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'true-arithmetic-escapes-incompleteness', 'hard',
         $$Let `TA` be the set of all first-order sentences that are true in `ℕ` with `+` and `·`. It is consistent, and it is complete, since each sentence or its negation is true. Which condition of the first incompleteness theorem does it fail?$$,
         $$The theorem is about theories whose axioms can be listed by a program. If `TA` had such axioms it would be decidable, because it is complete, but a consistent theory with this much arithmetic is not decidable.$$,
         'https://builds.openlogicproject.org/content/incompleteness/theories-computability/first-incompleteness.pdf',
         ARRAY['incompleteness', 'axiomatisability']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot express enough arithmetic about computations$$, false),
  (1, $$It is not first-order, since truth in `ℕ` is mentioned$$, false),
  (2, $$It cannot be consistent, since it settles its own Gödel sentence$$, false),
  (3, $$No program can list a set of axioms for it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pa-plus-its-own-inconsistency', 'hard',
         $$Assume that Peano arithmetic (PA) is consistent. Add to PA a sentence of arithmetic that says "PA is inconsistent" as a new axiom. What is the new theory like?$$,
         $$PA cannot prove its own consistency, by the second incompleteness theorem, so adding the denial causes no contradiction. The new axiom is still false in `ℕ`, and it holds only in models with extra, nonstandard numbers.$$,
         'https://en.wikipedia.org/wiki/%CE%A9-consistent_theory#Examples',
         ARRAY['incompleteness', 'consistency', 'nonstandard-models']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Inconsistent, since it says that PA is inconsistent$$, false),
  (1, $$Consistent, so PA does prove a contradiction after all$$, false),
  (2, $$Consistent, although its new axiom is false in `ℕ`$$, true),
  (3, $$Consistent, and `ℕ` is one of its models$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'truth-undefinable-provability-definable', 'hard',
         $$Everything that a theory `T` proves is true in `ℕ`. An arithmetic formula can pick out the sentences that `T` proves, but no arithmetic formula can pick out the sentences that are true in `ℕ`. What follows?$$,
         $$One set can be picked out by a formula and the other cannot, so they are different sets. Everything provable is true, so the difference must be a sentence that is true and not provable.$$,
         'https://builds.openlogicproject.org/content/incompleteness/incompleteness-provability/tarski-thm.pdf',
         ARRAY['undefinability-of-truth', 'incompleteness']
  FROM topics WHERE slug = 'logic-completeness-decidability'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some sentence is true in `ℕ` but not provable in `T`$$, true),
  (1, $$Some sentence is provable in `T` but not true in `ℕ`$$, false),
  (2, $$The two sets are equal, but `T` cannot prove that they are$$, false),
  (3, $$Some sentence is neither true nor false in `ℕ`$$, false)
) AS v(position, text, is_correct);
