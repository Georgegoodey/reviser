INSERT INTO topics (slug, title, field, category, description)
VALUES ('lean-language', $$Lean: definitions, types and programs$$, 'Programming', 'Lean', $$Lean 4 as a language for writing mathematics: definitions and theorems, dependent types and universes, propositions as types, implicit and instance arguments, structures and inductive types, recursion and termination, `Option`, `do` notation, `IO`, equality and `decide`.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eval-versus-check', 'easy',
         $$What is the difference between `#eval e` and `#check e` in Lean 4?$$,
         $$`#check` works out the type of an expression without computing its value, which is useful for reading statements and signatures. `#eval` runs the expression and shows the result.$$,
         'https://lean-lang.org/doc/reference/latest/Interacting-with-Lean/#hash-check',
         ARRAY['commands']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`#eval` shows the type of `e`, while `#check` tests whether its value is `true`$$, false),
  (1, $$`#eval` proves that `e` is true, while `#check` looks for a counterexample$$, false),
  (2, $$`#eval` runs `e` and shows its value, while `#check` shows its type$$, true),
  (3, $$`#eval` runs `e` at compile time, while `#check` runs it in the finished program$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nat-subtraction-truncates', 'easy',
         $$What does `#eval (3 - 5 : Nat)` print in Lean 4?$$,
         $$Subtraction on `Nat` is truncated: when the true answer would be negative, the result is `0`. Write `(3 - 5 : Int)` to get `-2`.$$,
         'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/#getting-to-know-types',
         ARRAY['nat', 'arithmetic']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`0`$$, true),
  (1, $$`-2`$$, false),
  (2, $$`2`$$, false),
  (3, $$An error, because `Nat` has no negative numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'example-is-anonymous', 'easy',
         $$What does the `example` command do with the definition or proof that follows it?$$,
         $$An `example` is elaborated like a definition or theorem, so mistakes are reported, and then it is discarded. It has no name, so nothing later in the file can refer to it.$$,
         'https://lean-lang.org/doc/reference/latest/Definitions/Example-Declarations/#The-Lean-Language-Reference--Definitions--Example-Declarations',
         ARRAY['commands', 'example']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Checks its statement but skips its body, so that a wrong proof is accepted$$, false),
  (1, $$Saves it under an automatically chosen name, so that later proofs can use it$$, false),
  (2, $$Treats it as documentation, so that nothing in it is checked by Lean at all$$, false),
  (3, $$Checks it in full and then discards it, so it cannot be used later$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'option-for-missing-value', 'easy',
         $$A Lean 4 function returns the first element of a `List Nat`. Why is `Option Nat` a better return type than `Nat`?$$,
         $$An empty list has no first element, so the function returns `none` for it and `some x` otherwise. Because `Option Nat` and `Nat` are different types, the caller has to deal with the `none` case.$$,
         'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#Option',
         ARRAY['option']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Option Nat` lets the function modify the list while it reads the first element$$, false),
  (1, $$The list may be empty, and `none` makes that case visible in the type$$, true),
  (2, $$A function that takes a list is never allowed to return a plain `Nat`$$, false),
  (3, $$`Option Nat` is another name for `Nat` that also allows negative numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'implicit-argument-braces', 'easy',
         $$Given `def ident {α : Type} (x : α) : α := x`, how do you normally apply `ident` to the number 5?$$,
         $$Curly braces mark `α` as implicit, so Lean works it out from the type of `x`. Writing `ident Nat 5` would pass `Nat` as `x`, which is not what the definition expects.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#implicit-arguments',
         ARRAY['implicit-arguments']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`ident Nat 5`$$, false),
  (1, $$`ident 5`$$, true),
  (2, $$`ident {Nat} 5`$$, false),
  (3, $$`ident (Nat, 5)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'missing-pattern-case', 'easy',
         $$A definition by pattern matching on a `Nat` has a case for `0` but no case for `n + 1`. What does Lean 4 do?$$,
         $$Functions in Lean are total, so they must give a value for every argument of the right type. A pattern match that leaves out a constructor is rejected, and the error lists the missing cases.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/#wildcards-and-overlapping-patterns',
         ARRAY['pattern-matching', 'totality']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It accepts the definition and crashes at run time on other inputs$$, false),
  (1, $$It accepts the definition and returns `0` for every other input$$, false),
  (2, $$It changes the argument type so that only `0` can be passed$$, false),
  (3, $$It rejects the definition with an error$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'theorem-needs-proposition', 'easy',
         $$Which of these Lean 4 declarations is rejected?$$,
         $$The statement of a `theorem` must be a proposition, and `Nat` is a type of data. `def` has no such limit, and a false statement such as `2 + 3 = 6` can still be named, because naming it does not claim that it is true.$$,
         'https://lean-lang.org/doc/reference/latest/Definitions/Theorems/#The-Lean-Language-Reference--Definitions--Theorems',
         ARRAY['theorem', 'def', 'prop']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`theorem a : Nat := 5`$$, true),
  (1, $$`def b : Nat := 5`$$, false),
  (2, $$`theorem c : 2 + 3 = 5 := rfl`$$, false),
  (3, $$`def d : Prop := 2 + 3 = 6`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-application-type', 'easy',
         $$Given `def add (x y : Nat) : Nat := x + y`, what is `add 3` in Lean 4?$$,
         $$Functions are curried: `Nat → Nat → Nat` means `Nat → (Nat → Nat)`. Supplying one argument leaves a function that waits for the second.$$,
         'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/#functions-and-definitions',
         ARRAY['functions', 'currying']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An error, because the second argument is missing$$, false),
  (1, $$A `Nat`, with the second argument set to `0`$$, false),
  (2, $$A function of type `Nat → Nat`$$, true),
  (3, $$A pair of type `Nat × Nat`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structure-update-makes-new-value', 'medium',
         $$In Lean 4, `Point` is a structure with fields `x y : Nat`. Given `def p : Point := { x := 1, y := 2 }` and `def q : Point := { p with x := 5 }`, what does `#eval (p.x, q.x, q.y)` print?$$,
         $$The `with` syntax builds a new structure that takes its other fields from `p`. It never changes `p`, whose `x` is still 1, and `q` gets its `y` from `p`.$$,
         'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/#updating-structures',
         ARRAY['structures']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`(1, 5, 2)`$$, true),
  (1, $$`(5, 5, 2)`$$, false),
  (2, $$`(1, 5, 0)`$$, false),
  (3, $$`(5, 5, 0)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'false-statement-is-a-prop', 'medium',
         $$What does Lean 4 report as the type of the expression `2 + 2 = 5`?$$,
         $$An equation is a proposition whether or not it is true, so it has type `Prop`. Being false means that no proof of it exists, not that the statement fails to type check.$$,
         'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions',
         ARRAY['prop']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`False`$$, false),
  (1, $$`Bool`$$, false),
  (2, $$`Prop`$$, true),
  (3, $$No type, because a false equation is a type error$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dependent-function-codomain', 'medium',
         $$A function takes a natural number `n` and returns an element of `Fin (n + 1)`, the type of numbers below `n + 1`. Which Lean 4 type describes it?$$,
         $$The result type mentions the argument, so the argument needs a name in the type: this is a dependent function type. A plain arrow gives no name that the result type can refer to, and `×` describes a pair, not a function.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#what-makes-dependent-type-theory-dependent',
         ARRAY['dependent-types']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Nat → Fin (n + 1)`$$, false),
  (1, $$`(n : Nat) → Fin (n + 1)`$$, true),
  (2, $$`(n : Nat) × Fin (n + 1)`$$, false),
  (3, $$`Nat → Nat`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instance-argument-synthesis', 'medium',
         $$Given `def twice {α : Type} [Add α] (x : α) : α := x + x`, where does Lean 4 get the `[Add α]` argument when it elaborates `twice 5`?$$,
         $$Square brackets mark an instance argument. Once `α` is known, Lean looks for an instance of `Add α` among the declared instances, combining several if needed, and reports an error if there is none.$$,
         'https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Type-Classes-and-Polymorphism/#defining-polymorphic-functions-with-instance-implicits',
         ARRAY['type-classes', 'instance-arguments']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It reads the argument from the value 5 while the program runs$$, false),
  (1, $$It builds the argument by inspecting the body of `twice`$$, false),
  (2, $$It asks the caller to write the argument in square brackets$$, false),
  (3, $$It searches the declared instances of the type class$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'structural-recursion-accepted', 'medium',
         $$Four versions of a function `f : Nat → Nat` share the case `| 0 => 0` and differ in the case for `n + 1`. Which version does Lean 4 accept as it stands?$$,
         $$In the `n + 1` case, `n` is a smaller part of the argument, so `f n` is structural recursion and must reach `0`. The other calls use an argument that is the same size or larger, so they would never finish.$$,
         'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#structural-recursion',
         ARRAY['recursion', 'termination']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`| n + 1 => f (n + 1) + 2`$$, false),
  (1, $$`| n + 1 => f (n + 2)`$$, false),
  (2, $$`| n + 1 => f (2 * n + 2)`$$, false),
  (3, $$`| n + 1 => f n + 2`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'option-do-short-circuits', 'medium',
         $$In Lean 4, a function on `xs : List Nat` has the body `do let a ← xs[0]?; let b ← xs[1]?; return a + b` and returns `Option Nat`. What is its result for the list `[7]`?$$,
         $$`xs[1]?` is `none` because the list has only one element. In the `Option` monad, binding `none` with `←` stops the block and makes the whole result `none`.$$,
         'https://lean-lang.org/functional_programming_in_lean/Monads/The-Monad-Type-Class/#monad-type-class',
         ARRAY['option', 'monads', 'do-notation']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`some 7`$$, false),
  (1, $$`none`$$, true),
  (2, $$`some 0`$$, false),
  (3, $$A run-time error for the missing index$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'io-arrow-versus-assign', 'medium',
         $$In a Lean 4 `do` block of type `IO Unit`, `stdin.getLine` has type `IO String`. What does `line` hold after `let line := stdin.getLine`?$$,
         $$`:=` only gives a name to the value on the right, which here is an `IO` action. Writing `let line ← stdin.getLine` runs the action and names its result.$$,
         'https://lean-lang.org/functional_programming_in_lean/Hello___-World___/Step-By-Step/#asking-a-question',
         ARRAY['io', 'do-notation']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The line that the user typed, of type `String`$$, false),
  (1, $$An empty `String`, until the block finishes running$$, false),
  (2, $$An action that has not been run, of type `IO String`$$, true),
  (3, $$The line that the user typed, wrapped in an `Option`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nat-subtraction-then-int', 'medium',
         $$Given `def gap (a b : Nat) : Nat := a - b`, what does `#eval (gap 3 5 : Int)` print in Lean 4?$$,
         $$`gap` does its subtraction on `Nat`, where `3 - 5` is `0`, and only that result is converted to `Int`. To get `-2`, the numbers must be converted to `Int` before subtracting.$$,
         'https://lean-lang.org/doc/reference/latest/Coercions/#coercions',
         ARRAY['nat', 'coercions']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`0`$$, true),
  (1, $$`-2`$$, false),
  (2, $$`2`$$, false),
  (3, $$An error, because `gap 3 5` is a `Nat` and not an `Int`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'type-of-type', 'medium',
         $$In Lean 4, `Nat` has type `Type`. What is the type of `Type` itself?$$,
         $$Every universe is an element of the next larger one, so `Type : Type 1`, `Type 1 : Type 2`, and so on without end. No universe contains itself.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#types-as-objects',
         ARRAY['universes']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Type`$$, false),
  (1, $$`Prop`$$, false),
  (2, $$`Type 1`$$, true),
  (3, $$It has none, because `Type` is not an expression$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'add-zero-definitional', 'hard',
         $$For a variable `n : Nat`, Lean 4 accepts `example : n + 0 = n := rfl` but rejects `example : 0 + n = n := rfl`. Why?$$,
         $$`n + 0` reduces to `n` by the first case of the definition of addition. In `0 + n` the match is stuck on the variable `n`, so the sides are not definitionally equal. The equation is still true, but proving it takes induction.$$,
         'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#stuck-addition',
         ARRAY['definitional-equality', 'nat']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`0 + n = n` is not provable in Lean without an extra axiom$$, false),
  (1, $$`rfl` only proves equations that contain no variables at all$$, false),
  (2, $$Addition on `Nat` is not known to Lean to be commutative$$, false),
  (3, $$Addition on `Nat` is defined by recursion on its second argument$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decide-needs-instance', 'hard',
         $$`by decide` proves `10 * 20 = 200` in Lean 4 but fails on `∀ n : Nat, n + 0 = n`. What is the reason?$$,
         $$`decide` finds a `Decidable` instance, which is a procedure that computes whether the statement holds, and runs it. Equality of two given numbers has one, but there is no general procedure for checking all natural numbers.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Type-Classes/#decidable-propositions',
         ARRAY['decide', 'decidable']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Lean finds no `Decidable` instance for a claim about every `Nat`$$, true),
  (1, $$The second statement has type `Bool`, while `decide` needs a `Prop`$$, false),
  (2, $$The second statement is false for some values of `n`, so it has no proof$$, false),
  (3, $$`decide` proves equations between numbers but no other kind of statement$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prop-is-impredicative', 'hard',
         $$What are the types of `(α : Type) → α → α` and `∀ (α : Type) (x : α), x = x` in Lean 4?$$,
         $$A function type normally lives in a universe large enough for its argument and result types, and here the argument type `Type` is in `Type 1`. When the result is a proposition, the whole type is a proposition, however large the types it ranges over.$$,
         'https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/#The-Lean-Language-Reference--The-Type-System--Universes--Predicativity',
         ARRAY['universes', 'prop']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Type 1` for both, since both range over `Type`$$, false),
  (1, $$`Type 1` for the first and `Prop` for the second$$, true),
  (2, $$`Type` for the first and `Prop` for the second$$, false),
  (3, $$`Prop` for both, since both begin with a quantifier$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exists-witness-not-data', 'hard',
         $$Lean 4 rejects `def pick (h : ∃ n : Nat, n > 3) : Nat := match h with | ⟨n, _⟩ => n`. Why?$$,
         $$All proofs of the same proposition count as equal, so a function may not return different data for different proofs. Unpacking `h` is fine while proving another proposition, and a subtype `{n : Nat // n > 3}` keeps the number as data.$$,
         'https://lean-lang.org/doc/reference/latest/Basic-Propositions/Quantifiers/#The-Lean-Language-Reference--Basic-Propositions--Quantifiers',
         ARRAY['prop', 'exists']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The match is incomplete, because it has no case for when `h` is false$$, false),
  (1, $$A proof of an existential statement cannot be taken apart to produce data$$, true),
  (2, $$The number cannot be returned until Lean has decided whether `n > 3` holds$$, false),
  (3, $$A match on `h` is never allowed, not even when the goal is a proposition$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'partial-is-opaque', 'hard',
         $$A Lean 4 function is declared with `partial def f (n : Nat) : Nat := if n = 0 then 0 else f (n - 1)`. `#eval f 0` prints `0`. Why does `example : f 0 = 0 := rfl` still fail?$$,
         $$`partial` skips the termination proof, and in exchange the kernel treats `f` as an opaque constant that is never unfolded. Compiled code still runs it, but almost nothing about it can be proved.$$,
         'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#partial-unsafe',
         ARRAY['partial', 'termination']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The logic treats `f` as an unknown constant and never unfolds it$$, true),
  (1, $$The value of `f 0` depends on how long the program is allowed to run$$, false),
  (2, $$`rfl` cannot prove an equation whose left side is a function call$$, false),
  (3, $$`f 0` has type `Option Nat`, because a partial function may fail$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strict-positivity-rejection', 'hard',
         $$Four inductive types named `T` each have a constructor `mk`. Which type of `mk` makes Lean 4 reject the definition?$$,
         $$`T` may not appear in the argument type of a function that a constructor takes, as it does in `T → Nat`. Allowing this in general would make the logic inconsistent. In `Nat → T` it appears only as a result, which is allowed.$$,
         'https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#strict-positivity',
         ARRAY['inductive-types', 'positivity']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`(Nat → T) → T`$$, false),
  (1, $$`T → T → T`$$, false),
  (2, $$`List T → T`$$, false),
  (3, $$`(T → Nat) → T`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'proof-irrelevance-subtype', 'hard',
         $$In Lean 4, `h₁ h₂ : a > 3` are two hypotheses about the same `a : Nat`. Two elements `⟨a, h₁⟩` and `⟨a, h₂⟩` of the subtype `{n : Nat // n > 3}` are compared. Does `rfl` prove that they are equal?$$,
         $$Any two proofs of one proposition are definitionally equal in Lean, so the proof parts always match. Elements of a subtype are therefore equal as soon as their values are.$$,
         'https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/#Subtype',
         ARRAY['proof-irrelevance', 'subtypes']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because `h₁` and `h₂` are different variables and so cannot be definitionally equal$$, false),
  (1, $$Only when `a` is a concrete number, because the two proofs must first be computed$$, false),
  (2, $$Yes, because two proofs of the same proposition are always definitionally equal$$, true),
  (3, $$No, because a subtype forgets the value `a` and keeps nothing except the proof$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'termination-measure-choice', 'hard',
         $$A Lean 4 function is defined by `def total (i n : Nat) : Nat := if i < n then i + total (i + 1) n else 0`. Which measure works after `termination_by`?$$,
         $$The measure must get smaller at each recursive call. The call happens only when `i < n`, and then `n - (i + 1)` is less than `n - i`. The value of `i` grows and `n` stays the same, so neither they nor their sum decrease.$$,
         'https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/#well-founded-recursion-and-induction',
         ARRAY['termination', 'recursion']
  FROM topics WHERE slug = 'lean-language'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n - i`$$, true),
  (1, $$`i`$$, false),
  (2, $$`n`$$, false),
  (3, $$`i + n`$$, false)
) AS v(position, text, is_correct);
