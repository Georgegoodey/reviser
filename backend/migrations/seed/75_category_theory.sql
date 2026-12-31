INSERT INTO topics (slug, title, path, description) VALUES ('category-theory', $$Category theory: the basics$$, ARRAY['Mathematics', 'Sets, algebra and categories'], $$The language of objects and arrows: composition and identities, isomorphisms, functors, natural transformations, initial and terminal objects, products and coproducts, universal properties, duality, monoids and preorders as categories, adjunctions, monads and the idea behind the Yoneda lemma, with examples from sets and from programming.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'when-arrows-compose', 'easy',
         $$A category has arrows `f: A → B` and `g: C → D`. When does the composite `g ∘ f` exist?$$,
         $$First `f` goes from `A` to `B`, then `g` must start where `f` ended. The composite then goes from `A` to `D`.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=23',
         ARRAY['categories', 'composition']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When `A` and `D` are the same object$$, false),
  (1, $$When `B` and `C` are the same object$$, true),
  (2, $$When `A` and `C` are the same object$$, false),
  (3, $$Always, whatever the four objects are$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'identity-arrow-role', 'easy',
         $$Every object of a category has an identity arrow. What does it do?$$,
         $$For `f: A → B`, following the identity of `A` with `f`, or `f` with the identity of `B`, gives `f` again. It plays the part that 1 plays in multiplication.$$,
         'https://arxiv.org/pdf/1612.09375#page=18',
         ARRAY['categories', 'identities']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Composing an arrow with it reverses that arrow$$, false),
  (1, $$It connects its object to every other object$$, false),
  (2, $$It undoes any arrow that starts at its object$$, false),
  (3, $$Composing an arrow with it leaves that arrow unchanged$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'isomorphism-in-a-category', 'easy',
         $$When is an arrow `f: A → B` of a category an isomorphism?$$,
         $$An isomorphism is an arrow that can be undone from both sides. The definition uses only composition and identities, so it makes sense in every category.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=28',
         ARRAY['categories', 'isomorphisms']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When there is some arrow `g: B → A`, whatever the composites are$$, false),
  (1, $$When `f` is the only arrow from `A` to `B` in the category$$, false),
  (2, $$When some `g: B → A` makes both `g ∘ f` and `f ∘ g` identities$$, true),
  (3, $$When `A` and `B` are one and the same object of the category$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'functor-keeps', 'easy',
         $$A functor sends the objects and arrows of one category to objects and arrows of another. What must it preserve?$$,
         $$A functor sends an identity to an identity and a composite to the composite of the images. It may send different objects or arrows to the same one.$$,
         'https://arxiv.org/pdf/1612.09375#page=25',
         ARRAY['functors', 'definitions']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The number of objects and arrows$$, false),
  (1, $$The difference between two objects$$, false),
  (2, $$Identities and composites$$, true),
  (3, $$Identities, but not composites$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'terminal-object-meaning', 'easy',
         $$What makes an object `T` of a category terminal?$$,
         $$In the category of sets, any one-element set is terminal: a function into it has no choice about where to send things. With the arrows reversed, the object is called initial.$$,
         'https://arxiv.org/pdf/1612.09375#page=56',
         ARRAY['universal-properties', 'terminal-objects']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each object has at least one arrow to `T`$$, false),
  (1, $$`T` has exactly one arrow to each object$$, false),
  (2, $$`T` has no arrow to any other object$$, false),
  (3, $$Each object has exactly one arrow to `T`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'opposite-category', 'easy',
         $$How do you get the opposite category of a category `C`?$$,
         $$The arrows are only read backwards. They do not need inverses for this: an arrow from `A` to `B` simply counts as an arrow from `B` to `A`.$$,
         'https://arxiv.org/pdf/1612.09375#page=24',
         ARRAY['categories', 'duality']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep the objects and drop all the arrows$$, false),
  (1, $$Keep the objects and turn every arrow round$$, true),
  (2, $$Keep only the arrows that have an inverse$$, false),
  (3, $$Replace each arrow by its inverse arrow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'product-of-types', 'easy',
         $$Take types as objects and functions between them as arrows. What is the product of the types `A` and `B`?$$,
         $$A pair comes with two functions that read off its parts. A function into the pair type is the same as one function into `A` together with one into `B`.$$,
         'https://arxiv.org/pdf/1612.09375#page=117',
         ARRAY['products', 'types']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The type of pairs of an `A` and a `B`$$, true),
  (1, $$The type of values that are an `A` or a `B`$$, false),
  (2, $$The type of functions from `A` to `B`$$, false),
  (3, $$The type of values that are in both types$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'natural-transformation-parts', 'easy',
         $$`F` and `G` are functors from a category `C` to a category `D`. What is a natural transformation from `F` to `G` made of?$$,
         $$Each of these arrows of `D` is called a component. They must also fit together with the arrows of `C`, which is the naturality condition.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=45',
         ARRAY['natural-transformations', 'definitions']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An arrow `X → F(X)` for each object `X` of `C`$$, false),
  (1, $$A single arrow of `D` that serves every object of `C`$$, false),
  (2, $$A third functor, which goes from `D` back to `C`$$, false),
  (3, $$An arrow `F(X) → G(X)` for each object `X` of `C`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'monoid-as-category', 'medium',
         $$A monoid is a set with an associative operation and an identity element. How can you see it as a category with one object?$$,
         $$All arrows go from the one object to itself, so any two can be composed. The identity element is the identity arrow. If every arrow also has an inverse, the monoid is a group.$$,
         'https://arxiv.org/pdf/1612.09375#page=23',
         ARRAY['categories', 'monoids']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its elements are the arrows, and each of them has an inverse$$, false),
  (1, $$Its elements are the arrows, and its operation is composition$$, true),
  (2, $$Its elements lie inside the object, and the only arrow is the identity$$, false),
  (3, $$Its operation is the object, and its elements are the identities$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preorder-as-category', 'medium',
         $$View a set with a relation `≤` as a category, with one arrow from `a` to `b` exactly when `a ≤ b`. Which property of `≤` do composite arrows need?$$,
         $$Composing `a → b` with `b → c` must give an arrow `a → c`, so `≤` is transitive. Identity arrows need `a ≤ a`. Together these two properties make `≤` a preorder.$$,
         'https://arxiv.org/pdf/1612.09375#page=23',
         ARRAY['categories', 'preorders']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If `a ≤ b` and `b ≤ c`, then `a ≤ c`$$, true),
  (1, $$If `a ≤ b` and `b ≤ a`, then `a = b`$$, false),
  (2, $$For any two elements, `a ≤ b` or `b ≤ a`$$, false),
  (3, $$For every single element, `a ≤ a`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'initial-set', 'medium',
         $$An initial object has exactly one arrow to each object. In the category of sets and functions, which sets are initial?$$,
         $$A function from the empty set has no inputs to deal with, so there is exactly one to any set. A one-element set has a function to the set `B` for every element of `B`.$$,
         'https://arxiv.org/pdf/1612.09375#page=56',
         ARRAY['universal-properties', 'initial-objects']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All one-element sets$$, false),
  (1, $$All infinite sets$$, false),
  (2, $$None of them$$, false),
  (3, $$Only the empty set$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'terminal-objects-isomorphic', 'medium',
         $$A category has two terminal objects, `S` and `T`. What must be true?$$,
         $$There is exactly one arrow each way. Their composites are arrows from a terminal object to itself, so they must be the identities. This is what "unique up to unique isomorphism" means.$$,
         'https://arxiv.org/pdf/1612.09375#page=57',
         ARRAY['universal-properties', 'terminal-objects', 'isomorphisms']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There may be several isomorphisms from `S` to `T`$$, false),
  (1, $$There is an arrow from `S` to `T`, but maybe none back$$, false),
  (2, $$There is exactly one isomorphism from `S` to `T`$$, true),
  (3, $$The objects `S` and `T` are the same object$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'functors-preserve-isomorphisms', 'medium',
         $$`F` is a functor, and `f` is an isomorphism with inverse `g`. Why is `F(f)` an isomorphism too?$$,
         $$`F(g) ∘ F(f) = F(g ∘ f)`, which is `F` of an identity and so an identity itself. The other order works in the same way.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=39',
         ARRAY['functors', 'isomorphisms']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`F(g)` undoes it, as `F` keeps composites and identities$$, true),
  (1, $$`F` sends different arrows to different arrows$$, false),
  (2, $$`F` changes the objects but leaves each arrow as it is$$, false),
  (3, $$`F(f)` is an identity arrow, like every `F(g)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mapping-twice', 'medium',
         $$The list functor `F` sends a function `f` to the function `F(f)` that applies `f` to each item of a list. Which law lets you replace two passes over a list by one?$$,
         $$The law says that applying `g ∘ f` to each item in one pass gives the same list as a pass with `f` followed by a pass with `g`.$$,
         'https://arxiv.org/pdf/1612.09375#page=25',
         ARRAY['functors', 'composition', 'lists']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`F(g ∘ f) = F(g) ∘ F(f)`$$, true),
  (1, $$`F(g ∘ f) = F(f) ∘ F(g)`$$, false),
  (2, $$`F(F(f)) = F(f)`$$, false),
  (3, $$`F(f) ∘ F(f) = F(f)`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reversing-is-natural', 'medium',
         $$Reversing lists is a natural transformation from the list functor to itself. What does naturality say about a function `f` that is applied to each item?$$,
         $$Reversing moves items around without looking at them, so it does not matter whether they are changed before or after. The condition must hold for every function `f`.$$,
         'https://www.cl.cam.ac.uk/teaching/0910/L12/CTCS-lect11.pdf#page=1',
         ARRAY['natural-transformations', 'lists']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reversing the list twice gives back the original list$$, false),
  (1, $$Applying `f` to the items keeps the length of the list$$, false),
  (2, $$Reversing the list also turns `f` into its inverse$$, false),
  (3, $$Reversing before or after applying `f` gives the same list$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-theorems-for-one', 'medium',
         $$You have proved a theorem that holds in every category. What does the principle of duality give you?$$,
         $$Each category has an opposite, and your theorem holds there too. Read back in the original category, it is the theorem with all arrows reversed.$$,
         'https://arxiv.org/pdf/1612.09375#page=24',
         ARRAY['duality']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A second theorem with all arrows reversed, already proved$$, true),
  (1, $$A second theorem with all arrows reversed, still to be proved$$, false),
  (2, $$A proof that all arrows in the theorem have inverses$$, false),
  (3, $$A proof that every category equals its opposite$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'list-monad', 'medium',
         $$A monad is a functor `T` with natural arrows `A → T(A)` and `T(T(A)) → T(A)` that obey some laws. What do the two arrows do if `T(A)` is the type of lists of items from `A`?$$,
         $$The first puts a plain value into the simplest list, and the second removes one layer of nesting. The laws say, for example, that wrapping a list in another list and then flattening changes nothing.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=206',
         ARRAY['monads', 'lists']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Make an empty list, and keep only the first of the inner lists$$, false),
  (1, $$Take the first item of a list, and add an item to a list$$, false),
  (2, $$Repeat an item without end, and remove all repeated items$$, false),
  (3, $$Make a one-item list, and join a list of lists into one list$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'coproduct-not-plain-union', 'hard',
         $$The coproduct of the sets `A` and `B` is their disjoint union, in which each element is marked with the set it came from. Why does the plain union not do when `A` and `B` overlap?$$,
         $$A coproduct must turn any function from `A` and any function from `B` into one function on the whole. The marks keep two copies of a shared element, so each copy can go its own way.$$,
         'https://arxiv.org/pdf/1612.09375#page=135',
         ARRAY['coproducts', 'universal-properties']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is no function from `A` or from `B` into their plain union$$, false),
  (1, $$The plain union has more elements than the disjoint union$$, false),
  (2, $$Functions from `A` and from `B` may treat a shared element differently$$, true),
  (3, $$The plain union of two sets that overlap need not be a set$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'product-under-divisibility', 'hard',
         $$The objects are the positive integers, with one arrow from `a` to `b` exactly when `a` divides `b`. What is the product of two objects in this category?$$,
         $$The product must have arrows to both numbers, so it divides both. Every other common divisor must have an arrow to it. That describes the greatest common divisor.$$,
         'https://arxiv.org/pdf/1612.09375#page=118',
         ARRAY['products', 'preorders']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Their greatest common divisor$$, true),
  (1, $$Their lowest common multiple$$, false),
  (2, $$The smaller of the two numbers$$, false),
  (3, $$The two numbers multiplied$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bijective-but-not-isomorphism', 'hard',
         $$Take partially ordered sets as objects and order-preserving functions as arrows. Why can a bijective arrow fail to be an isomorphism?$$,
         $$Two elements that cannot be compared may be sent to two that can. The function preserves order, but going back loses the comparison. So a bijection is not always an isomorphism.$$,
         'https://en.wikipedia.org/wiki/Order_isomorphism#Definition',
         ARRAY['isomorphisms', 'partial-orders']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its inverse function may not exist at all$$, false),
  (1, $$Its inverse function may not preserve the order$$, true),
  (2, $$Its inverse function may give one input two outputs$$, false),
  (3, $$It may leave some element of the target without an input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sorting-is-not-natural', 'hard',
         $$Sorting turns a list of numbers into a list in increasing order. Why does sorting not commute with every function `f` that is applied to each number?$$,
         $$Take `f` to be negation. Sorting first and then negating leaves the list in decreasing order. Sorting commutes only with functions that never reverse the order of two numbers.$$,
         'https://ccs.neu.edu/~cmartens/Courses/7400-f24/readings/theorems-for-free.pdf#page=6',
         ARRAY['natural-transformations', 'lists']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`f` may change how many numbers are in the list$$, false),
  (1, $$`f` may change which of two numbers is the smaller$$, true),
  (2, $$Sorting a list twice is the same as sorting it once$$, false),
  (3, $$Sorting may drop a number that occurs more than once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'free-monoid-property', 'hard',
         $$A monoid homomorphism is a function that respects the operation and the identity. Lists of symbols from a set `X`, with joining as the operation, form the free monoid on `X`. What does "free" promise for every monoid `M`?$$,
         $$Once you choose where the symbols go, a list must go to the product of the images of its symbols. This matching of functions and homomorphisms is an example of an adjunction.$$,
         'https://en.wikipedia.org/wiki/Free_monoid#Morphisms',
         ARRAY['adjunctions', 'universal-properties', 'monoids']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each function `X → M` extends to a homomorphism, often in several ways$$, false),
  (1, $$Each homomorphism from the lists to `M` is one-to-one$$, false),
  (2, $$Each function `X → M` extends to exactly one homomorphism on the lists$$, true),
  (3, $$Each element of `M` is the image of exactly one list over `X`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'currying-adjunction', 'hard',
         $$Fix a set `B`. One functor sends a set `A` to `A × B`, and another sends a set `C` to the set of all functions `B → C`. These two functors are adjoint. What does this say?$$,
         $$Fix the first input of a function of two inputs, and a function of the second input is left. So both forms hold the same information, and programmers call the change of form currying. Adjoint functors need not undo each other.$$,
         'https://arxiv.org/pdf/1612.09375#page=55',
         ARRAY['adjunctions', 'functions']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Applying one functor and then the other gives back the set you started with$$, false),
  (1, $$The two functors turn any set into two sets with equally many elements$$, false),
  (2, $$Functions `A × B → C` match functions from `A` to the set of functions `B → C`$$, true),
  (3, $$Functions `A × B → C` match functions from the set of functions `B → C` to `A`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'yoneda-idea', 'hard',
         $$For an object `X`, suppose you know only the set of arrows `Y → X` for each object `Y`, and how composing with arrows `Z → Y` acts on these sets. What does the Yoneda lemma imply?$$,
         $$If two objects look the same from every object, in a way that respects composition, then they are isomorphic. So an object is known by its relations to the others.$$,
         'https://arxiv.org/pdf/1612.09375#page=112',
         ARRAY['yoneda', 'isomorphisms']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$This fixes `X` only if `X` is a set$$, false),
  (1, $$This fixes `X` only if `X` is terminal$$, false),
  (2, $$This says nothing about `X` itself$$, false),
  (3, $$This fixes `X` up to isomorphism$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'composing-monadic-arrows', 'hard',
         $$A monad `T` has an arrow `T(T(C)) → T(C)` that flattens two layers into one. You have `f: A → T(B)` and `g: B → T(C)`. How do you get one arrow `A → T(C)`?$$,
         $$`T(g)` goes from `T(B)` to `T(T(C))`, so it fits after `f`. In programming, this chains steps that may, for example, fail or return several results.$$,
         'https://emilyriehl.github.io/files/context.pdf#page=214',
         ARRAY['monads', 'composition']
  FROM topics WHERE slug = 'category-theory'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Apply `f`, then `g`, then flatten$$, false),
  (1, $$Apply `f`, then `T(g)`, then flatten$$, true),
  (2, $$Apply `T(f)`, then `g`, then flatten$$, false),
  (3, $$Apply `f`, then `T(g)`, and stop there$$, false)
) AS v(position, text, is_correct);
