INSERT INTO topics (slug, title, path, description) VALUES ('functional-programming', $$Functional programming: core ideas$$, ARRAY['Programming', 'Functional programming'], $$The ideas behind functional programming in any language: pure functions and immutable data, functions as values, `map` and folds, algebraic data types and pattern matching, options and results, lazy evaluation, and what type classes, functors, applicatives and monads are for.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-makes-a-function-pure', 'easy',
         $$What makes a function pure?$$,
         $$The same arguments always give the same result, and calling the function changes nothing else. That makes it easy to test, to reuse, and to run in any order or in parallel with others.$$,
         'https://learn.microsoft.com/en-us/dotnet/fsharp/tutorials/functional-programming-concepts#pure-functions',
         ARRAY['pure-functions', 'side-effects']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its result never changes, because it is not allowed any arguments$$, false),
  (1, $$Its result depends only on its arguments, and it has no side effects$$, true),
  (2, $$Its body has no local names, so everything it uses is passed in$$, false),
  (3, $$Its body calls no other functions, so it can be tested by itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'higher-order-example', 'easy',
         $$Which of these is a higher-order function?$$,
         $$A higher-order function takes a function as an argument or returns one. This is possible when functions are first-class: they can be stored and passed around like any other value.$$,
         'https://cs3110.github.io/textbook/chapters/hop/higher_order.html#higher-order-functions',
         ARRAY['higher-order-functions']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`square(n)`, which returns `n * n`$$, false),
  (1, $$`fact(n)`, which calls itself with `n - 1`$$, false),
  (2, $$`clamp(a, b, c)`, which takes three numbers$$, false),
  (3, $$`twice(f, x)`, which returns `f(f(x))`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'predicate-selects-items', 'easy',
         $$A predicate is a function that answers `true` or `false` for an item. For which task on a list of orders do you pass a predicate?$$,
         $$`filter` calls the predicate on each item and keeps those for which it gives `true`, like `Where` in LINQ. Getting each price is a `map`, and adding up the prices is a fold.$$,
         'https://learnyouahaskell.github.io/higher-order-functions.html#maps-and-filters',
         ARRAY['filter', 'higher-order-functions']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keeping only the unpaid orders$$, true),
  (1, $$Getting the price of each order$$, false),
  (2, $$Adding up the prices of all orders$$, false),
  (3, $$Turning the list back to front$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'map-keeps-the-shape', 'easy',
         $$`map f xs` applies the function `f` to each item of the list `xs`, like `Select` in LINQ. What is true of the result, whatever `f` is?$$,
         $$`map` changes the items but not the shape around them, and any type with a `map` that behaves in this way is called a functor. To drop items you need `filter`, and to combine them you need a fold.$$,
         'https://wiki.haskell.org/Typeclassopedia#Laws',
         ARRAY['map', 'functors']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It has the same items as `xs`, but maybe in another order$$, false),
  (1, $$It is shorter than `xs`, because some items are left out$$, false),
  (2, $$It has the same length as `xs`, with matching positions$$, true),
  (3, $$It has the same type as `xs`, so numbers always stay numbers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prepend-shares-the-tail', 'easy',
         $$`xs` is an immutable linked list. You make a new list `ys` by putting 0 in front of `xs`. What happens to `xs` in memory?$$,
         $$Nobody can change the shared part, so sharing it is safe and saves copying. With lists that can be changed, an edit made through one name could be seen through the other.$$,
         'https://cs3110.github.io/textbook/chapters/data/lists.html#not-mutating-lists',
         ARRAY['immutability', 'structural-sharing']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is copied in full, and the copy becomes the tail$$, false),
  (1, $$It stays as it is, and `ys` uses it as its own tail$$, true),
  (2, $$It gets the 0 as well, as both of the names mean one list$$, false),
  (3, $$It is emptied, as its items are moved over to `ys`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'result-instead-of-option', 'easy',
         $$An option is `Some(value)` or `None`, and a result is `Ok(value)` or `Error(reason)`. When should a function return a result instead of an option?$$,
         $$`None` says only that there is no value. `Error` carries a reason, such as "the name is empty". Unlike an exception, both appear in the return type, so the caller can see that the function may fail.$$,
         'https://dev.realworldocaml.org/error-handling.html#encoding-errors-with-result',
         ARRAY['result-types', 'option-types']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the function is certain to return a value$$, false),
  (1, $$When a missing value should end the whole program at once$$, false),
  (2, $$When a missing value is normal and needs no reason$$, false),
  (3, $$When the caller needs to know why there is no value$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'value-of-a-sum-type', 'easy',
         $$`Shape = Circle(radius) | Rectangle(width, height)` defines a type with two cases. What does one value of the type `Shape` contain?$$,
         $$A choice between cases is called a sum type, and several fields side by side form a product type. An algebraic data type combines the two, and pattern matching asks which case a value has.$$,
         'https://cs3110.github.io/textbook/chapters/data/algebraic_data_types.html#variants-that-carry-data',
         ARRAY['algebraic-data-types']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One of the two cases, with only the fields of that case$$, true),
  (1, $$The fields of both cases, with the unused ones set to zero$$, false),
  (2, $$One of the three fields, with a note of which one it is$$, false),
  (3, $$Both of the cases, with the first one used by default$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'closure-keeps-its-environment', 'easy',
         $$`makeAdder(n)` returns the function `x -> x + n`. You write `add5 = makeAdder(5)`. The call of `makeAdder` is over, so how can `add5(2)` still give 7?$$,
         $$A closure is a function together with the values that surrounded it when it was created. Each call of `makeAdder` gives a separate closure with an `n` of its own.$$,
         'https://cs3110.github.io/textbook/chapters/interp/environment.html#a-second-attempt-at-evaluating-the-lambda-calculus-in-the-environment-model',
         ARRAY['closures']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The returned function looks for an `n` where it is called$$, false),
  (1, $$The call `add5(2)` first runs `makeAdder(5)` once again$$, false),
  (2, $$The returned function keeps the `n` that it was created with$$, true),
  (3, $$The value 5 is written into a global variable with the name `n`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'path-copying-in-a-tree', 'medium',
         $$A large, balanced search tree is immutable. Inserting a key gives a new tree, and the old tree stays valid. Roughly what has to be copied?$$,
         $$Each node on that path needs a new version that points to the changed node below it. All other branches are shared by both trees. In a balanced tree the path is short, so the copying is cheap.$$,
         'https://en.wikipedia.org/wiki/Persistent_data_structure#Path_copying',
         ARRAY['structural-sharing', 'trees']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The whole tree, or the old one would change too$$, false),
  (1, $$The nodes on the path from the root to the change$$, true),
  (2, $$Nothing, as the old nodes can point to the new one$$, false),
  (3, $$The leaves, as they are where the keys are compared$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'point-of-currying', 'medium',
         $$`add` can take both numbers at once, as `add(a, b)`. In its curried form, it takes `a` and returns a function that takes `b`. What does the curried form make easy?$$,
         $$Giving a function only some of its arguments is called partial application: `add(5)` is a new function that adds 5. Such functions are handy to pass to `map` or to put into a composition.$$,
         'https://cs3110.github.io/textbook/chapters/hop/currying.html#currying',
         ARRAY['currying', 'partial-application']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Fixing the first number now and supplying the second later$$, true),
  (1, $$Passing the two numbers in either order with the same result$$, false),
  (2, $$Leaving out the second number, which then becomes zero$$, false),
  (3, $$Working out both of the numbers at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pass-the-time-in', 'medium',
         $$`isExpired(card)` reads the system clock and compares the time with the date on the card. How do you turn it into a pure function?$$,
         $$The result then depends only on the arguments, so a test can use any date. The code that calls it reads the clock. Keeping the logic pure and the side effects at the edges is known as "functional core, imperative shell".$$,
         'https://testing.googleblog.com/2025/10/simplify-your-code-functional-core.html',
         ARRAY['pure-functions', 'side-effects']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Read the clock once and keep the time in a global variable$$, false),
  (1, $$Move the reading of the clock into a private helper function$$, false),
  (2, $$Return an option, in case the clock cannot be read$$, false),
  (3, $$Pass the current time to the function as an argument$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'illegal-states-contact', 'medium',
         $$A contact must have an email address `E`, a postal address `P`, or both. Which type allows exactly these possibilities?$$,
         $$The type has one case for each allowed state, and none for a contact with neither. An invalid contact cannot even be built, so no code has to check for it. This is called making illegal states unrepresentable.$$,
         'https://fsharpforfunandprofit.com/posts/designing-with-types-making-illegal-states-unrepresentable/#making-illegal-states-unrepresentable',
         ARRAY['algebraic-data-types', 'domain-modelling']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`{ email: Option<E>, post: Option<P> }`$$, false),
  (1, $$`{ email: E, post: P, isEmailUsed: Bool }`$$, false),
  (2, $$`EmailOnly(E) | PostOnly(P) | EmailAndPost(E, P)`$$, true),
  (3, $$`NoContact | EmailOnly(E) | PostOnly(P)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'catch-all-hides-new-case', 'medium',
         $$The type `Colour` has the cases `Red` and `Blue`. A function matches `Red` to "red" and `_`, which stands for anything else, to "blue". Later, the case `Green` is added to the type. What happens to the function?$$,
         $$The `_` covers `Green` too, so the compiler has nothing to report. If each case is listed by name, a compiler that checks for missing cases points to every match that has to be extended.$$,
         'https://cs3110.github.io/textbook/chapters/data/algebraic_data_types.html#catch-all-cases',
         ARRAY['pattern-matching', 'exhaustiveness']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It no longer compiles, as `Green` has no case$$, false),
  (1, $$It still compiles, and it calls `Green` "blue"$$, true),
  (2, $$It compiles, but stops with an error on `Green`$$, false),
  (3, $$It compiles, and it gives "green" for `Green`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'map-gives-nested-option', 'medium',
         $$`parse(text)` returns an `Option<Int>`. `half(n)` also returns an `Option<Int>`, which is `None` for an odd number. What type do you get if you `map` the function `half` over the option that `parse` returned?$$,
         $$`map` leaves the outer option in place and puts the result of `half` inside it. `bind`, also called `flatMap` or, in LINQ, `SelectMany`, applies the function without adding a layer. That is the operation that makes a type a monad.$$,
         'https://fsharpforfunandprofit.com/posts/elevated-world-2/#the-bind-function',
         ARRAY['option-types', 'monads']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`Option<Option<Int>>`, with one option inside another$$, true),
  (1, $$`Option<Int>`, as `map` joins the two layers into one$$, false),
  (2, $$`Int`, as `map` takes the number out of the option$$, false),
  (3, $$`List<Option<Int>>`, as `map` always gives back a list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instance-for-a-foreign-type', 'medium',
         $$A type class, as in Haskell or Lean, names a set of operations, and an instance says how one type provides them. What can you do with an instance that you cannot do with an ordinary C# interface?$$,
         $$A C# class lists its interfaces in its own definition, while an instance is a separate declaration. Generic code can ask for the type class, and the compiler then finds the right instance for each type.$$,
         'https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/#type-classes',
         ARRAY['type-classes', 'polymorphism']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Choose it at run time from the name of the type$$, false),
  (1, $$Require several operations instead of only one$$, false),
  (2, $$Use the same operation on values of different types$$, false),
  (3, $$Add it to a type whose definition you cannot change$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'left-fold-that-prepends', 'medium',
         $$A left fold goes through a list from first to last and updates a running result with each item. The running result starts as an empty list, and each step puts the item at its front. What comes out?$$,
         $$The first item is placed first, and every later item goes in front of it. A right fold with the same step works from the last item back and gives a copy in the original order.$$,
         'https://learnyouahaskell.github.io/higher-order-functions.html#folds',
         ARRAY['folds', 'lists']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The items in the same order$$, false),
  (1, $$Only the last item of the list$$, false),
  (2, $$The items in reverse order$$, true),
  (3, $$Only the first item of the list$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'if-is-not-a-function', 'medium',
         $$In a strict language, the arguments of a function are computed before the call. You write a function `choose(test, a, b)` that returns `a` if `test` is true, and otherwise `b`. Dividing by zero is an error. Why can `choose(n == 0, 0, 10 / n)` not replace an `if`?$$,
         $$The function gets its arguments only after all of them have been computed, so it is too late to skip one. A built-in `if` computes only the branch that it needs. In a lazy language, `choose` would work, because `10 / n` is not needed when `n` is 0.$$,
         'https://sarabander.github.io/sicp/html/4_002e2.xhtml#Normal-Order-and-Applicative-Order',
         ARRAY['strict-evaluation', 'lazy-evaluation']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`10 / n` is computed only after `choose` has returned its result$$, false),
  (1, $$`10 / n` is computed even when `n` is 0, which causes the error$$, true),
  (2, $$`choose` can return only `true` or `false`, and never a number$$, false),
  (3, $$`choose` computes the test twice, and gets two different answers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'replacing-a-call-by-its-value', 'hard',
         $$`next()` returns the value of a counter and then raises the counter by one. Someone simplifies `next() + next()` to `let n = next() in n + n`, and the result changes. Why would this be safe with a pure function?$$,
         $$An expression that can always be swapped for its value is called referentially transparent. It lets you reason about code as in algebra, by replacing equals with equals. Here the second call was left out, and with it a change to the counter.$$,
         'https://wiki.haskell.org/Referential_transparency',
         ARRAY['referential-transparency', 'equational-reasoning']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A pure call gives only its value, so one result can be used in both places$$, true),
  (1, $$A pure call is always fast, so it does not matter how often it is made$$, false),
  (2, $$A pure call cannot be given a name, so the compiler puts it back twice$$, false),
  (3, $$A pure call returns a new object each time, so the two never affect each other$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hidden-local-mutation', 'hard',
         $$A function builds its result in a local array, which it changes step by step in a loop. It returns only a number computed from its argument, and nothing outside ever sees the array. Is the function pure?$$,
         $$Purity is about what callers can observe: the result depends only on the argument, and nothing outside changes. Fast code with changing variables can therefore sit inside a pure function.$$,
         'https://learn.microsoft.com/en-us/dotnet/standard/linq/refactor-pure-functions#example-implement-a-pure-function',
         ARRAY['pure-functions', 'mutation']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because a pure function never changes a value$$, false),
  (1, $$No, because a loop needs a side effect to end$$, false),
  (2, $$Yes, because arrays are always copied when changed$$, false),
  (3, $$Yes, because no caller can notice the changes$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'right-fold-can-stop-early', 'hard',
         $$In a lazy language, an argument is computed only when it is needed. A right fold on a list computes `f(first, rest)`, where `rest` stands for the fold of the remaining items. How can such a fold finish on an infinite list?$$,
         $$If `f` checks whether an item is greater than 100, it can answer "yes" at the first such item without looking at `rest`. A left fold gives its answer only after the last item, so it never finishes on an infinite list.$$,
         'https://learnyouahaskell.github.io/higher-order-functions.html#why-foldr-works-on-infinite-lists-while-foldl-doesnt',
         ARRAY['lazy-evaluation', 'folds', 'infinite-lists']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The fold starts at the last item and works back$$, false),
  (1, $$`f` may give its answer without using `rest`$$, true),
  (2, $$The fold gives up after a fixed number of items$$, false),
  (3, $$`f` is applied to all of the items at one time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'property-for-parallel-fold', 'hard',
         $$To fold a long list in parallel, you split it into chunks, fold each chunk from a neutral start such as 0 for `+`, and combine the results in the order of the chunks. What must hold for the operation `∘` to give the same answer as an ordinary fold?$$,
         $$Splitting only changes how the steps are grouped, so the operation must be associative. The order of the items stays the same, so joining strings works although `a ∘ b` and `b ∘ a` differ. Subtraction does not work.$$,
         'https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/util/stream/package-summary.html#Associativity',
         ARRAY['folds', 'associativity', 'parallelism']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`a ∘ b` always equals `b ∘ a`, for all values$$, false),
  (1, $$`a ∘ a` always equals `a`, for every value$$, false),
  (2, $$`(a ∘ b) ∘ c` always equals `a ∘ (b ∘ c)`$$, true),
  (3, $$`a ∘ b` always differs from both `a` and `b`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-a-polymorphic-type-reveals', 'hard',
         $$A pure function takes a list and returns a list of the same type, and works for every item type `a`. It cannot find out what `a` is, and it always finishes without an error. What can it do with the items?$$,
         $$It has no operations for values of an unknown type, so it cannot compare them, change them or make new ones. Its choices can depend only on positions and on the length. The type alone tells you this, and the idea is called parametricity.$$,
         'https://www2.cs.sfu.ca/CourseCentral/831/burton/Notes/July14/free.pdf#page=1',
         ARRAY['parametric-polymorphism', 'parametricity']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reorder, repeat or drop them, going only by position$$, true),
  (1, $$Sort them, as long as they are numbers or strings$$, false),
  (2, $$Replace them by others, as long as the type is the same$$, false),
  (3, $$Nothing at all, so it must return the list unchanged$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'collecting-all-errors', 'hard',
         $$Three fields of a form are checked, and each check returns `Ok(value)` or `Error(reason)`. The checks are chained with `bind`, also called `flatMap`. A user who gets all three fields wrong sees only one error. Why?$$,
         $$`bind` is made for steps that need the value of the step before, and an `Error` has no value to pass on. Independent checks fit an applicative, which combines separate results and can therefore collect all the errors.$$,
         'https://fsharpforfunandprofit.com/posts/elevated-world-3/#comparing-the-two-styles',
         ARRAY['applicatives', 'monads', 'validation']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`bind` runs all of the checks, but keeps only the last error$$, false),
  (1, $$`bind` can chain two checks, so the third one is left out$$, false),
  (2, $$`bind` runs the checks at once, and the fastest error wins$$, false),
  (3, $$`bind` skips the checks that come after the first error$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'non-empty-list-argument', 'hard',
         $$`first(list)` has no answer for an empty list. It could return an option, or it could accept only a value of the type `NonEmptyList`. Both make it a total function, one with an answer for every allowed argument. What is the advantage of the second way?$$,
         $$Turning a list into a `NonEmptyList` is the one place where the empty case is handled, and the type then remembers the outcome. With an option, every caller has to deal with `None`, even where it cannot occur.$$,
         'https://lexi-lambda.github.io/blog/2019/11/05/parse-don-t-validate/',
         ARRAY['total-functions', 'types']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No check is needed, as the compiler knows every input$$, false),
  (1, $$The check moves into `first`, which makes it at each call$$, false),
  (2, $$One check is enough, as the type records that it was made$$, true),
  (3, $$The check can wait until the first item is really used$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'height-as-a-tree-fold', 'hard',
         $$A binary tree is either `Leaf` or `Node(left, value, right)`. A fold turns `Leaf` into 0 and each node into `f(l, v, r)`, where `l` and `r` are the results for its left and right subtree. Which `f` gives the height, the number of nodes on the longest path down from the root?$$,
         $$A fold replaces each constructor of the type by a function, so the same idea works for lists, trees and other data. With `1 + l + r`, the same fold counts all the nodes instead.$$,
         'https://cs3110.github.io/textbook/chapters/hop/beyond_lists.html#fold-on-trees',
         ARRAY['folds', 'trees']
  FROM topics WHERE slug = 'functional-programming'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`1 + l + r`$$, false),
  (1, $$`1 + max(l, r)`$$, true),
  (2, $$`v + max(l, r)`$$, false),
  (3, $$`max(l, v, r)`$$, false)
) AS v(position, text, is_correct);
