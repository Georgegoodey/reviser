INSERT INTO topics (slug, title, path, description)
VALUES ('logic-propositional-predicate', $$Propositional and predicate logic$$, ARRAY['Mathematics', 'Formal logic'], $$The language of formal statements: connectives and truth tables, implication, equivalence and normal forms, quantifiers and their order, negation, free and bound variables, equality and uniqueness, interpretations, countermodels and entailment, and reading what a formula really says.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'or-implies-and', 'easy',
         $$`p` and `q` are each true or false. When is `(p ∨ q) → (p ∧ q)` false?$$,
         $$An implication is false only when its left side is true and its right side is false. `p ∨ q` is true while `p ∧ q` is false exactly when one of the two is true and the other is false.$$,
         'https://leanprover-community.github.io/logic_and_proof/semantics_of_propositional_logic.html#truth-values-and-assignments',
         ARRAY['truth-tables', 'implication']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When `p` and `q` are both false$$, false),
  (1, $$Only when `p` is true and `q` is false$$, false),
  (2, $$When exactly one of `p` and `q` is true$$, true),
  (3, $$Whenever at least one of `p` and `q` is false$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'vacuous-truth-empty-list', 'easy',
         $$The list `xs` is empty. Statement A is `∀x (x ∈ xs → x > 100)`. Statement B is `∃x (x ∈ xs ∧ x > 100)`. Which of them are true?$$,
         $$`x ∈ xs` is false for every `x`, so the implication in A is true for every `x`. This is called vacuous truth. B needs an actual element of `xs`, and there is none.$$,
         'https://forallx.openlogicproject.org/html/Ch24.html#S2',
         ARRAY['vacuous-truth', 'quantifiers']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A is true and B is false$$, true),
  (1, $$A is false and B is true$$, false),
  (2, $$Both are true$$, false),
  (3, $$Both are false, because `xs` is empty$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contrapositive-divisibility', 'easy',
         $$Take the statement about an integer `n`: if `n²` is divisible by 4, then `n` is even. Which statement is its contrapositive?$$,
         $$The contrapositive of `p → q` is `¬q → ¬p`, and in classical logic the two are equivalent. The converse `q → p` and the inverse `¬p → ¬q` are equivalent to each other but not, in general, to `p → q`.$$,
         'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#some-classical-principles',
         ARRAY['implication', 'contrapositive']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `n` is even, then `n²` is divisible by 4$$, false),
  (1, $$If `n²` is not divisible by 4, then `n` is odd$$, false),
  (2, $$If `n²` is divisible by 4, then `n` is odd$$, false),
  (3, $$If `n` is odd, then `n²` is not divisible by 4$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'de-morgan-mixed', 'easy',
         $$In classical logic, which formula is equivalent to `¬(p ∧ ¬q)`?$$,
         $$Pushing `¬` inwards turns `∧` into `∨` and negates each part, and `¬¬q` is `q`. This is also what `p → q` says.$$,
         'https://leanprover-community.github.io/logic_and_proof/classical_reasoning.html#some-classical-principles',
         ARRAY['de-morgan', 'equivalence']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`¬p ∧ q`$$, false),
  (1, $$`¬p ∨ q`$$, true),
  (2, $$`¬p ∨ ¬q`$$, false),
  (3, $$`p ∨ ¬q`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'necessary-or-sufficient', 'easy',
         $$For an integer `n`, how does "`n` is divisible by 6" relate to "`n` is divisible by 3"?$$,
         $$Divisible by 6 implies divisible by 3, so it is sufficient. It is not necessary, because 9 is divisible by 3 but not by 6.$$,
         'https://forallx.openlogicproject.org/html/Ch5.html#S4',
         ARRAY['necessary-sufficient', 'implication']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is sufficient but not necessary$$, true),
  (1, $$It is necessary but not sufficient$$, false),
  (2, $$It is both necessary and sufficient$$, false),
  (3, $$It is neither necessary nor sufficient$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'spot-the-tautology', 'easy',
         $$A tautology is a formula that is true for every choice of truth values. Which of these is a tautology?$$,
         $$If `p` is true then `q → p` is true, and if `p` is false the outer implication is true. The other three are all false when `p` is false and `q` is true.$$,
         'https://forallx.openlogicproject.org/html/Ch12.html#S1',
         ARRAY['tautology', 'truth-tables']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`p ∨ ¬q`$$, false),
  (1, $$`(p ∨ q) → p`$$, false),
  (2, $$`(p → q) → (q → p)`$$, false),
  (3, $$`p → (q → p)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-key-every-door', 'easy',
         $$`Opens(k, d)` means that key `k` opens door `d`. Which formula says that there is a single key that opens all the doors?$$,
         $$Choosing the key first, with `∃k` on the outside, forces the same key to work for every door. `∀d ∃k` lets the key depend on the door.$$,
         'https://forallx.openlogicproject.org/html/Ch25.html#S3',
         ARRAY['quantifier-order', 'translation']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∀d ∃k Opens(k, d)`$$, false),
  (1, $$`∃k ∀d Opens(k, d)`$$, true),
  (2, $$`∃d ∀k Opens(k, d)`$$, false),
  (3, $$`∀k ∃d Opens(k, d)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'find-the-free-variable', 'easy',
         $$An occurrence of a variable is free if no quantifier for that variable governs it. Which occurrences are free in `∀x (P(x, y) → ∃y Q(x, y))`?$$,
         $$`∀x` binds both uses of `x`. `∃y` governs only `Q(x, y)`, so the `y` in `P(x, y)` lies outside its scope and is free.$$,
         'https://leanprover-community.github.io/logic_and_proof/first_order_logic.html#the-universal-quantifier',
         ARRAY['free-variables', 'scope']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the `y` in `Q(x, y)`$$, false),
  (1, $$Both occurrences of `y` in the formula$$, false),
  (2, $$Only the `y` in `P(x, y)`$$, true),
  (3, $$None, because `∀x` and `∃y` bind everything$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-with-implies', 'medium',
         $$Someone formalises "some prime number is divisible by 10" over the natural numbers as `∃n (Prime(n) → 10 ∣ n)`, where `∣` means divides. What is wrong?$$,
         $$An implication with a false left side is true, so `n = 4` already makes the formula true although no prime is divisible by 10. A restricted `∃` needs `∧`, as in `∃n (Prime(n) ∧ 10 ∣ n)`.$$,
         'https://leanprover-community.github.io/logic_and_proof/first_order_logic.html#relativization-and-sorts',
         ARRAY['restricted-quantifiers', 'translation']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is too strong, because it says that every prime number is divisible by 10$$, false),
  (1, $$It is true for the wrong reason: any `n` that is not prime is a witness$$, true),
  (2, $$It is false, but only because `n = 0` has not been excluded from the domain$$, false),
  (3, $$Nothing, because after `∃` the symbols `→` and `∧` mean the same$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'negate-a-limit', 'medium',
         $$A sequence converges to `L` if, for every `ε > 0`, all terms from some point on are closer to `L` than `ε`. What does it mean, in classical logic, that a sequence does not converge to `L`?$$,
         $$Negating turns "for every" into "for some" and the other way round. So there is one fixed distance `ε` that is missed again and again, however far along the sequence you look.$$,
         'https://leanprover-community.github.io/logic_and_proof/natural_deduction_for_first_order_logic.html#counterexamples-and-relativized-quantifiers',
         ARRAY['negation', 'quantifiers']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For some `ε > 0`, all terms from some point on are at least `ε` away from `L`$$, false),
  (1, $$For every `ε > 0`, terms at least `ε` away from `L` keep turning up for ever$$, false),
  (2, $$For some `ε > 0`, no term at all is closer to `L` than `ε`$$, false),
  (3, $$For some `ε > 0`, terms at least `ε` away from `L` keep turning up for ever$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'entailment-by-unsatisfiability', 'medium',
         $$`φ₁, φ₂ ⊨ ψ` means that every assignment making `φ₁` and `φ₂` true also makes `ψ` true. You have a solver that only decides whether a propositional formula is satisfiable. How do you test the entailment?$$,
         $$The entailment fails exactly when some assignment makes both premises true and `ψ` false. So it holds exactly when no assignment satisfies `φ₁ ∧ φ₂ ∧ ¬ψ`.$$,
         'https://forallx.openlogicproject.org/html/Ch12.html#S4',
         ARRAY['entailment', 'satisfiability']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Give it `φ₁ ∧ φ₂ ∧ ¬ψ`: the entailment holds if this is unsatisfiable$$, true),
  (1, $$Give it `φ₁ ∧ φ₂ ∧ ψ`: the entailment holds if this is satisfiable$$, false),
  (2, $$Give it `(φ₁ ∧ φ₂) → ψ`: the entailment holds if this is satisfiable$$, false),
  (3, $$Give it `¬φ₁ ∨ ¬φ₂ ∨ ψ`: the entailment holds if this is unsatisfiable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'implication-to-cnf', 'medium',
         $$In conjunctive normal form (CNF) a formula is an `∧` of clauses, and a clause is an `∨` of variables or negated variables. The clause `¬p ∨ q` says `p → q`. Which formula is in CNF and says `p → (q ∧ r)`?$$,
         $$`p` implies both `q` and `r`, so there are two implications, and each is one clause. `¬p ∨ (q ∧ r)` says the same, but it is not in CNF, because it has an `∧` inside an `∨`.$$,
         'https://forallx.openlogicproject.org/html/Ch45.html#S3',
         ARRAY['cnf', 'normal-forms']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`¬p ∨ (q ∧ r)`$$, false),
  (1, $$`¬p ∧ q ∧ r`$$, false),
  (2, $$`(¬p ∨ q) ∧ (¬p ∨ r)`$$, true),
  (3, $$`¬p ∨ q ∨ r`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-negation-from-and-or-implies', 'medium',
         $$Why can no formula built from `p` using only `∧`, `∨` and `→` be equivalent to `¬p`?$$,
         $$`∧`, `∨` and `→` all give true when both inputs are true. So when `p` is true every such formula is true, while `¬p` is false.$$,
         'https://forallx.openlogicproject.org/html/Ch46.html#S2',
         ARRAY['functional-completeness', 'connectives']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When `p` is false, every such formula is false$$, false),
  (1, $$`→` cannot be written using `∧` and `∨`$$, false),
  (2, $$`¬` takes one input, and these connectives all take two$$, false),
  (3, $$When `p` is true, every such formula is true$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'countermodel-exists-and', 'medium',
         $$Some number satisfies `P`, and some number satisfies `Q`. Someone concludes that some number satisfies both. Which example, over the whole numbers, shows the mistake?$$,
         $$A countermodel must make the premises true and the conclusion false. Some number is even and some number is odd, but none is both. In the other examples either 4 or 2 satisfies both, or nothing satisfies `Q`.$$,
         'https://forallx.openlogicproject.org/html/Ch33.html#S3',
         ARRAY['countermodels', 'quantifiers']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`P`: is even. `Q`: is divisible by 4$$, false),
  (1, $$`P`: is even. `Q`: is odd$$, true),
  (2, $$`P`: is even. `Q`: is larger than every number$$, false),
  (3, $$`P`: is even. `Q`: is prime$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exactly-one', 'medium',
         $$Which formula says that exactly one thing satisfies `P`?$$,
         $$`P(x)` gives at least one, and `∀y (P(y) → y = x)` says that nothing else satisfies `P`. Without the first part the formula also allows none, and with `y = x → P(y)` it allows several.$$,
         'https://forallx.openlogicproject.org/html/Ch26.html#S5',
         ARRAY['uniqueness', 'equality']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∃x ∀y (P(y) → y = x)`$$, false),
  (1, $$`∃x (P(x) ∧ ∀y (y = x → P(y)))`$$, false),
  (2, $$`∃x (P(x) ∧ ∀y (P(y) → y = x))`$$, true),
  (3, $$`∀x ∀y ((P(x) ∧ P(y)) → x = y)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'substitution-capture', 'medium',
         $$Over the natural numbers, `φ(x)` is `∃y (y > x)`. What is the correct result of substituting the term `y + 1` for `x`?$$,
         $$The `y` in `y + 1` is free and must stay free, so the bound variable is renamed first. Plugging in blindly gives `∃y (y > y + 1)`, where `∃y` has captured it, and a true claim has turned into a false one.$$,
         'https://builds.openlogicproject.org/content/first-order-logic/syntax-and-semantics/substitution.pdf',
         ARRAY['substitution', 'bound-variables']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∃z (z > y + 1)`$$, true),
  (1, $$`∃y (y > y + 1)`$$, false),
  (2, $$`∃z (z > z + 1)`$$, false),
  (3, $$`∃y (x > y + 1)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-domain-inference', 'medium',
         $$Standard first-order logic assumes that the domain has at least one element. Which classical entailment stops being correct if the domain may be empty? (`⊨` means that the right side is true whenever the left side is.)$$,
         $$In an empty domain every `∀` statement is true and every `∃` statement is false. So `∀x P(x)` can be true while `∃x P(x)` is false, and the other three still hold.$$,
         'https://forallx.openlogicproject.org/html/Ch36.html#S3',
         ARRAY['empty-domain', 'quantifiers']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`∃x P(x) ⊨ ¬∀x ¬P(x)`$$, false),
  (1, $$`∀x P(x) ⊨ ¬∃x ¬P(x)`$$, false),
  (2, $$`∃x ∀y R(x, y) ⊨ ∀y ∃x R(x, y)`$$, false),
  (3, $$`∀x P(x) ⊨ ∃x P(x)`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-implies-forall', 'hard',
         $$Claim: in every bar with at least one person in it, there is somebody such that, if they are drinking, then everybody is drinking. What does classical logic say?$$,
         $$An implication with a false left side is true, so anybody who is not drinking will do. If there is no such person, everybody is drinking, and then anyone will do. "If" makes no claim about causes here.$$,
         'https://en.wikipedia.org/wiki/Drinker_paradox',
         ARRAY['validity', 'quantifiers']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is always true: pick a non-drinker, or anyone if there is none$$, true),
  (1, $$It is true only if everybody in the bar is drinking$$, false),
  (2, $$It is true only if everybody or nobody in the bar is drinking$$, false),
  (3, $$It is true only if one person's drinking makes all the others drink$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'symmetric-transitive-not-reflexive', 'hard',
         $$A relation `R` is symmetric and transitive. Someone argues that `R(x, x)` holds for every `x`: take `R(x, y)`, swap it to get `R(y, x)`, then combine the two. What is wrong?$$,
         $$The argument starts from some `y` with `R(x, y)`, but there may be none. The empty relation is symmetric and transitive, and relates nothing to itself.$$,
         'https://en.wikipedia.org/wiki/Partial_equivalence_relation#Examples',
         ARRAY['interpretations', 'relations']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Symmetry does not allow the swap$$, false),
  (1, $$Transitivity needs three different elements$$, false),
  (2, $$Some `x` may not be related to anything$$, true),
  (3, $$Nothing, the argument is correct$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'no-largest-means-infinite', 'hard',
         $$In a strict order nothing is below itself, and `x < y` with `y < z` gives `x < z`. Every element has a larger one, and there is at least one element. Why must there be infinitely many?$$,
         $$Coming back to an earlier element would put it below itself, which is not allowed. So three simple sentences can rule out every finite domain.$$,
         'https://en.wikipedia.org/wiki/Maximal_and_minimal_elements#Properties',
         ARRAY['models', 'relations']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Between any two elements there must always be another one$$, false),
  (1, $$You can keep going up and never meet the same element twice$$, true),
  (2, $$A finite order always has two elements that are not comparable$$, false),
  (3, $$A strict order can only be defined on the numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bound-depends-on-n', 'hard',
         $$`T(n)` is the running time of an algorithm on inputs of size `n ≥ 1`. Someone argues: "For every `n` there is a constant `c` with `T(n) ≤ c · n`, so every algorithm runs in linear time." What is wrong?$$,
         $$`∀n ∃c` lets the constant grow with `n`, so it is true of every algorithm and says nothing about its speed. Linear time is `∃c ∀n`, where `c` is fixed before `n`.$$,
         'https://ocw.mit.edu/courses/6-042j-mathematics-for-computer-science-spring-2015/mit6_042js15_textbook.pdf#page=541',
         ARRAY['quantifier-order', 'statements']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For a slow algorithm there are sizes `n` for which no such `c` exists$$, false),
  (1, $$Linear time means that `T(n)` is exactly `c · n`, and not just at most `c · n`$$, false),
  (2, $$The constant `c` has to be a whole number, and here it might be a fraction$$, false),
  (3, $$`c` may change with `n`, but linear time needs one fixed `c` that fits all `n`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'not-exactly-one-meaning', 'hard',
         $$"Exactly one thing satisfies `P`" is false. What do you know?$$,
         $$"Exactly one" combines "at least one" with "at most one". Its negation says that one of those two parts fails, without saying which.$$,
         'https://forallx.openlogicproject.org/html/Ch26.html#S5',
         ARRAY['uniqueness', 'negation']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing satisfies `P`$$, false),
  (1, $$At least two things satisfy `P`$$, false),
  (2, $$Either nothing satisfies `P`, or at least two things do$$, true),
  (3, $$Something does not satisfy `P`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'forall-over-or', 'hard',
         $$Every `x` satisfies `P` or `Q`. Why does it not follow that every `x` satisfies `P`, or every `x` satisfies `Q`?$$,
         $$Every whole number is even or odd, but it is not true that all are even or that all are odd. The choice of side may differ from one `x` to the next.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#Theorem-Proving-in-Lean-4--Quantifiers-and-Equality--Exercises',
         ARRAY['quantifiers', 'countermodels']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some may satisfy only `P` and others only `Q`$$, true),
  (1, $$Some may satisfy both `P` and `Q`$$, false),
  (2, $$Some may satisfy neither `P` nor `Q`$$, false),
  (3, $$The word "or" means that only one side is true$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stacked-assumptions', 'hard',
         $$Which formula says the same as `p → (q → r)`, "if `p`, then if `q`, then `r`"?$$,
         $$Both say that `r` follows once `p` and `q` are given. Assuming two things one after the other is the same as assuming them together.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#examples-of-propositional-validities',
         ARRAY['equivalence', 'implication']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`(p ∨ q) → r`$$, false),
  (1, $$`(p ∧ q) → r`$$, true),
  (2, $$`(p → q) → r`$$, false),
  (3, $$`p → (q ∧ r)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'even-rows-invariant', 'hard',
         $$Every formula built from `p` and `q` with only `¬` and `↔` is true in an even number of the four rows of its truth table. Which of these can such a formula therefore not express?$$,
         $$`p ∧ q` is true in exactly one row, and 1 is odd, so `¬` and `↔` alone cannot express every truth table. "Exactly one" and "`p` is false" are each true in two rows, and "always true" in all four.$$,
         'https://forallx.openlogicproject.org/html/Ch46.html#S2',
         ARRAY['functional-completeness', 'truth-tables']
  FROM topics WHERE slug = 'logic-propositional-predicate'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`p` and `q` are both true$$, true),
  (1, $$Exactly one of `p` and `q` is true$$, false),
  (2, $$`p` is false, whatever `q` is$$, false),
  (3, $$Always true, whatever `p` and `q` are$$, false)
) AS v(position, text, is_correct);
