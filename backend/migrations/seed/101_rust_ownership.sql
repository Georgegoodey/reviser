INSERT INTO topics (slug, title, path, description) VALUES ('rust-ownership', $$Rust: ownership and borrowing$$, ARRAY['Programming', 'Rust'], $$How Rust keeps memory safe without a garbage collector: one owner for each value, moves and copies, shared and mutable borrows, and lifetimes. It also covers `Option` and `Result`, closures, boxes, counted and checked pointers, traits, threads, and what `unsafe` changes.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'drop-at-scope-end', 'easy',
         $$A function creates a `String` in a local variable, and does not return it or give it away. When is the memory that holds the text freed?$$,
         $$Each value has one owner. When the owner goes out of scope, Rust drops the value and frees its memory, so there is no garbage collector and no manual call to free it.$$,
         'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#memory-and-allocation',
         ARRAY['ownership', 'drop']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When a garbage collector next runs$$, false),
  (1, $$When the program calls a `free` function$$, false),
  (2, $$When the variable goes out of scope$$, true),
  (3, $$Straight after the last use of the string$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'move-ends-old-variable', 'easy',
         $$The code is `let a = String::from("hi"); let b = a;`, and the next line prints `a`. What happens?$$,
         $$The assignment moves the string to `b`, which becomes its only owner. The compiler no longer lets you use `a`, so the text cannot be freed twice. `a.clone()` would make a second string.$$,
         'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variables-and-data-interacting-with-move',
         ARRAY['ownership', 'move']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The compiler rejects it, as `a` has been moved$$, true),
  (1, $$It prints `hi`, as both names share the same text$$, false),
  (2, $$It prints `hi`, as `b` got its own copy of the text$$, false),
  (3, $$It compiles, and then fails when `a` is read$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shared-or-mutable', 'easy',
         $$At one point in a program, which references to the same value may be in use together?$$,
         $$Many readers do no harm, but a writer needs the value to itself. This rule stops data races and references to data that has changed underneath them, and it is checked while compiling.$$,
         'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#the-rules-of-references',
         ARRAY['borrowing', 'references']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Many shared (`&`) ones and one mutable (`&mut`) one$$, false),
  (1, $$Many mutable (`&mut`) ones, if only one of them writes$$, false),
  (2, $$One shared (`&`) one and one mutable (`&mut`) one$$, false),
  (3, $$Many shared (`&`) ones, or one mutable (`&mut`) one$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'absence-in-the-type', 'easy',
         $$A function has the parameter `name: String`, and uses it without checking that a value is there. Why is this safe in Rust?$$,
         $$Rust has no null. A value that may be missing has the type `Option<String>`, which is either `Some(text)` or `None`, and you must deal with `None` before you can reach the text.$$,
         'https://doc.rust-lang.org/book/ch06-01-defining-an-enum.html#the-option-enum-and-its-advantages-over-null-values',
         ARRAY['option', 'null']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A missing `String` is replaced by an empty one$$, false),
  (1, $$If it could be absent, its type would be `Option<String>`$$, true),
  (2, $$The program stops before the call if `name` is null$$, false),
  (3, $$The compiler adds a null check at every use of `name`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'question-mark-returns-early', 'easy',
         $$A function returns a `Result`. Inside it, the line `let n = read()?;` calls `read`, which returns an `Err`. What happens?$$,
         $$On an `Err`, `?` returns the error from the whole function, and converts it to the error type of the function if needed. On an `Ok`, it takes out the value and goes on.$$,
         'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#the--operator-shortcut',
         ARRAY['result', 'errors']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The program panics and prints the error$$, false),
  (1, $$`n` holds the error, to be checked later$$, false),
  (2, $$The function returns at once with the error$$, true),
  (3, $$`read` is called again until it succeeds$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'match-covers-every-value', 'easy',
         $$`n` has the type `u8`, which holds 0 to 255. A `match n` has arms for 0 and 1, and no others. What happens?$$,
         $$A `match` must cover every value that the type allows. An arm with `_` would handle all the rest.$$,
         'https://doc.rust-lang.org/book/ch06-02-match.html#matches-are-exhaustive',
         ARRAY['match', 'enums']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The compiler rejects it, as some values have no arm$$, true),
  (1, $$It compiles, and does nothing for the other values$$, false),
  (2, $$It compiles, and panics if `n` has another value$$, false),
  (3, $$It compiles, and uses the last arm for other values$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'str-parameter-accepts-more', 'easy',
         $$A function only reads some text. Why is `text: &str` usually a better parameter than `text: &String`?$$,
         $$`&str` is a view of some text, wherever it is stored. A `&String` turns into a `&str` by itself when you pass it, but a literal such as `"hi"` cannot be passed as a `&String`.$$,
         'https://doc.rust-lang.org/book/ch04-03-slices.html#string-slices-as-parameters',
         ARRAY['strings', 'slices']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It copies the text, so the original stays safe$$, false),
  (1, $$It accepts literals as well as a borrowed `String`$$, true),
  (2, $$It lets the function change the text it was given$$, false),
  (3, $$It lets the function keep the text after the call$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'result-for-expected-failure', 'easy',
         $$Text typed by a user may turn out not to be a number. By Rust's usual guideline, how should a function that parses it report this?$$,
         $$A failure that you expect now and then belongs in the return type, where the caller must deal with it. A panic is for bugs, such as a broken promise about the arguments.$$,
         'https://doc.rust-lang.org/book/ch09-03-to-panic-or-not-to-panic.html#guidelines-for-error-handling',
         ARRAY['result', 'panic']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Panic, and let the program stop with a message$$, false),
  (1, $$Return a special number, such as -1, for an error$$, false),
  (2, $$Print a message, and carry on with the number 0$$, false),
  (3, $$Return a `Result`, and let the caller decide$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'push-while-borrowed', 'medium',
         $$`v` is a mutable `Vec<i32>`. The code takes `let first = &v[0];`, then calls `v.push(4)`, and then prints `first`. The compiler rejects this. Which danger does that avoid?$$,
         $$A vector that is full moves its elements to a larger block of memory. A reference to the old block would then point to freed memory. The push needs a mutable borrow, which cannot overlap with `first`.$$,
         'https://doc.rust-lang.org/book/ch08-01-vectors.html#reading-elements-of-vectors',
         ARRAY['borrowing', 'vectors']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The push may move the elements and leave `first` dangling$$, true),
  (1, $$The push may put the new element in front of the first one$$, false),
  (2, $$The push may overwrite the element that `first` refers to$$, false),
  (3, $$The print may start before the push has finished its work$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'borrow-ends-at-last-use', 'medium',
         $$`s` is a mutable `String`. The code takes `let r = &s;`, prints `r`, and never uses `r` again. The next line, in the same scope, takes `let m = &mut s;`. Does this compile?$$,
         $$A borrow lasts from where it is made to the last place where the reference is used. It does not go on until the closing brace, so the two borrows do not overlap.$$,
         'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#mutable-references',
         ARRAY['borrowing', 'scope']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because `r` stays in scope until the closing brace$$, false),
  (1, $$No, because a value can be borrowed only once in a scope$$, false),
  (2, $$Yes, because shared and mutable borrows may overlap$$, false),
  (3, $$Yes, because the borrow `r` ended at its last use$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'string-is-not-copy', 'medium',
         $$Assigning a `Copy` value duplicates its bytes and leaves both variables usable. Why can a struct that holds a `String` not be `Copy`?$$,
         $$The bytes of a `String` include a pointer to its text. After a plain copy, two owners would point to the same text, and each would free it. `clone` avoids this by copying the text as well.$$,
         'https://doc.rust-lang.org/std/marker/trait.Copy.html#when-cant-my-type-be-copy',
         ARRAY['copy', 'clone']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A `String` may be too long to copy in one step$$, false),
  (1, $$Both copies would try to free the same memory$$, true),
  (2, $$A struct can be `Copy` only if it has no fields$$, false),
  (3, $$The two copies could later hold different texts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'closure-that-gives-away', 'medium',
         $$`name` is a `String`. What is special about the closure `move || name`, which returns the `String` that it captured?$$,
         $$The call moves `name` out of the closure, so nothing is left for a second call. Such a closure implements only `FnOnce`. Closures that change captured values are also `FnMut`, and those that only read them are also `Fn`.$$,
         'https://doc.rust-lang.org/book/ch13-01-closures.html#moving-captured-values-out-of-closures',
         ARRAY['closures', 'fnonce']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can be called many times, and returns a new copy each time$$, false),
  (1, $$It can be called many times, but only from a single thread$$, false),
  (2, $$It can be called only once, as the call gives `name` away$$, true),
  (3, $$It can be called only while the variable `name` is in scope$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'recursive-type-needs-a-box', 'medium',
         $$`enum List { Cons(i32, List), Nil }` does not compile, but it does if the inner `List` becomes `Box<List>`. Why does the box help?$$,
         $$Rust has to know the size of each type. A `List` that directly contains a `List` would have no limit, while a box is only a pointer to a value elsewhere.$$,
         'https://doc.rust-lang.org/book/ch15-01-box.html#getting-a-recursive-type-with-a-known-size',
         ARRAY['box', 'types']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A box is a pointer, so its size is known$$, true),
  (1, $$A box may be empty, so the list can end$$, false),
  (2, $$A box is filled only when it is first read$$, false),
  (3, $$A box can have two owners at the same time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'refcell-checks-at-run-time', 'medium',
         $$A value in a `RefCell` is mutably borrowed, and that borrow is still active. The same thread calls `borrow_mut()` on it again. What happens?$$,
         $$`RefCell` keeps the borrowing rules, but checks them while the program runs. That allows some correct programs which the compiler cannot verify, and a mistake becomes a panic instead of a compile error.$$,
         'https://doc.rust-lang.org/book/ch15-05-interior-mutability.html#tracking-borrows-at-runtime',
         ARRAY['refcell', 'borrowing']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not compile, as in any double borrow$$, false),
  (1, $$It compiles, and the second call waits for the first$$, false),
  (2, $$It compiles, and both borrows can change the value$$, false),
  (3, $$It compiles, and the second call panics$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'overflow-in-debug-and-release', 'medium',
         $$A `u8` holds 255, and the program adds 1 to it with `+` at run time. With Rust's default settings, what happens in a debug build and in a release build?$$,
         $$Debug builds check for overflow and release builds do not. Relying on the wrap is still a mistake: if you want it, say so with `wrapping_add`, or use `checked_add` to be told about it.$$,
         'https://doc.rust-lang.org/book/ch03-02-data-types.html#integer-overflow',
         ARRAY['integers', 'overflow']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Debug wraps round to 0, and release panics$$, false),
  (1, $$Debug panics, and release wraps round to 0$$, true),
  (2, $$Debug and release both wrap round to 0$$, false),
  (3, $$Debug panics, and release is undefined behaviour$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'iterator-does-nothing-unasked', 'medium',
         $$`let it = v.iter().map(f);` is the only line that uses `v` or `f`, and `it` is never used. How often does `f` run?$$,
         $$Iterators are lazy. `map` only describes the work, and `f` runs when something asks for items, such as a `for` loop, `sum` or `collect`.$$,
         'https://doc.rust-lang.org/book/ch13-02-iterators.html#methods-that-produce-other-iterators',
         ARRAY['iterators', 'laziness']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Once for each item, when `map` is called$$, false),
  (1, $$Once for each item, when `it` goes out of scope$$, false),
  (2, $$Never, because nothing asks `it` for an item$$, true),
  (3, $$Once, to find out the type of the results$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mutex-owns-its-data', 'medium',
         $$In Rust, a `Mutex<i32>` contains the number that it protects. Which mistake does this rule out in safe code?$$,
         $$Threads that share the mutex have to lock it to reach the number, so the type system does not let you forget the lock. Deadlocks are still possible.$$,
         'https://doc.rust-lang.org/book/ch16-03-shared-state.html#the-api-of-mutext',
         ARRAY['mutex', 'concurrency']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Waiting for ever for a lock that is never released$$, false),
  (1, $$Using the number without taking the lock first$$, true),
  (2, $$Holding the lock for much longer than is needed$$, false),
  (3, $$Relying on an old copy after releasing the lock$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'signature-ties-the-result', 'hard',
         $$`fn longest<'a>(x: &'a str, y: &'a str) -> &'a str` returns the longer text. The result is used after the string behind `y` has been dropped. The longer text was `x`, which still exists. Does this compile?$$,
         $$The compiler checks a call against the signature, not against what the function body does. This signature says that the result is valid only as long as both inputs are.$$,
         'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#listing-10-23',
         ARRAY['lifetimes', 'signatures']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, because the result really does point into `x`$$, false),
  (1, $$Yes, because `'a` keeps both strings alive until then$$, false),
  (2, $$No, because the signature ties the result to both inputs$$, true),
  (3, $$No, because a function may never return a reference$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lifetime-does-not-extend', 'hard',
         $$A function creates a `String` and returns a reference to it. The compiler rejects this. Can you fix it by changing the lifetime in the return type?$$,
         $$The string is dropped when the function ends, so any reference to it would dangle. No annotation changes when a value is dropped. Return the `String` itself, and the caller becomes its owner.$$,
         'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#thinking-in-terms-of-lifetimes',
         ARRAY['lifetimes', 'dangling-references']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, a lifetime only describes how long a reference is valid$$, true),
  (1, $$No, only the caller can choose how long the string will live$$, false),
  (2, $$Yes, a longer lifetime delays the moment when it is dropped$$, false),
  (3, $$Yes, but only `'static` keeps it alive after the function$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'owned-data-meets-static-bound', 'hard',
         $$A generic function requires `T: 'static`. Can you pass it a `String` that was built at run time?$$,
         $$As a bound on a type, `'static` means that the type contains no references that could expire. An owned value meets it, and may still be dropped at any time. A reference to a local `String` would not meet it.$$,
         'https://doc.rust-lang.org/rust-by-example/scope/lifetime/static_lifetime.html#trait-bound',
         ARRAY['lifetimes', 'static']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, but the `String` can then never be freed$$, false),
  (1, $$Yes, because a `String` contains no borrowed data$$, true),
  (2, $$No, because only literals live for the whole program$$, false),
  (3, $$No, because the `String` may be dropped too early$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bugs-left-in-safe-rust', 'hard',
         $$Which of these bugs can a program written only in safe Rust still have, even if the compiler and all its libraries are correct?$$,
         $$Safe Rust rules out data races and invalid memory access. It does not rule out deadlocks or other mistakes in the order of events, because these depend on how the threads happen to be scheduled.$$,
         'https://doc.rust-lang.org/nomicon/races.html#data-races-and-race-conditions',
         ARRAY['data-races', 'safety']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two threads that change a plain `i32` without any lock$$, false),
  (1, $$A thread that reads memory which another has freed$$, false),
  (2, $$A reference that is used after its value has been dropped$$, false),
  (3, $$Two threads that wait for ever for each other's lock$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unsafe-keeps-the-borrow-checker', 'hard',
         $$Inside an `unsafe` block, the code takes two `&mut` references to the same variable and then uses both. What happens?$$,
         $$`unsafe` allows a few extra actions, such as following a raw pointer or calling an unsafe function. It does not switch off the borrow checker or the other checks.$$,
         'https://doc.rust-lang.org/book/ch20-01-unsafe-rust.html#performing-unsafe-superpowers',
         ARRAY['unsafe', 'borrowing']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It compiles, but the behaviour is undefined$$, false),
  (1, $$It compiles, and panics at the second borrow$$, false),
  (2, $$The compiler rejects it, as it would elsewhere$$, true),
  (3, $$It compiles, and only the first one can write$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rc-count-is-not-atomic', 'hard',
         $$An `Rc<i32>` holds a number that never changes. Why does the compiler still refuse to let you move a clone of it to another thread?$$,
         $$All clones share one count of the owners, and two threads could change it at the same moment and get it wrong. `Arc` changes its count with atomic operations, which are safe between threads but cost more.$$,
         'https://doc.rust-lang.org/book/ch16-04-extensible-concurrency-sync-and-send.html#transferring-ownership-between-threads',
         ARRAY['rc', 'send']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Threads could update its count of owners at the same time$$, true),
  (1, $$The other thread could change the number through its clone$$, false),
  (2, $$The number is on the stack of the thread that created it$$, false),
  (3, $$The clone would own the number, which allows only one owner$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'leak-counts-as-safe', 'hard',
         $$In a program without any `unsafe` code, two values each hold an `Rc` to the other. Nothing else refers to them, and they are never freed. Does this break Rust's promise of memory safety?$$,
         $$Each value keeps the other's count of owners above 0, so neither is dropped. That wastes memory, but no reference points to freed memory. Making one of the two links a `Weak` avoids the leak.$$,
         'https://doc.rust-lang.org/book/ch15-06-reference-cycles.html#reference-cycles-can-leak-memory',
         ARRAY['rc', 'weak', 'memory-leaks']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, as safe code is promised to free all its memory$$, false),
  (1, $$No, as Rust counts a leak of memory as safe$$, true),
  (2, $$No, as the promise does not cover code that uses `Rc`$$, false),
  (3, $$Yes, as each value now holds a dangling pointer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'trait-object-gain-and-price', 'hard',
         $$`Draw` is a trait. What does a `Vec<Box<dyn Draw>>` allow that a `Vec<T>` with one type `T: Draw` does not, and at what price?$$,
         $$A generic is compiled separately for each concrete type, so the method to call is known in advance. With `dyn Draw`, the program looks up the method of each item while it runs.$$,
         'https://doc.rust-lang.org/book/ch18-02-trait-objects.html#performing-dynamic-dispatch',
         ARRAY['trait-objects', 'generics']
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Items of different types, for method calls that may be missing$$, false),
  (1, $$Items shared by several threads, for a lock at each method call$$, false),
  (2, $$Faster method calls, for a separate copy of the code per type$$, false),
  (3, $$Items of different types, for a lookup at each method call$$, true)
) AS v(position, text, is_correct);
