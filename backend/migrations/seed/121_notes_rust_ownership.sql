INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'rust-ownership';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'ownership-moves', 0, $$Ownership, moves and copies$$, $note$A running program keeps its data in memory, and has to give the memory back when the data is no longer needed. In some languages a **garbage collector** looks for unused data while the program runs. In others, the programmer has to free each piece by hand, exactly once. Rust uses a third way: rules about who owns each value. [1] [2] The **compiler**, which turns the text of a program into something a computer can run, refuses a program that breaks one of these rules. [2] [3]

### A first program

```rust
fn add_ten(level: u8) -> u8 {
    level + 10
}

fn main() {
    let mut level = 20;
    level = add_ten(level);
    println!("Level {level}");
    println!("Level {}", add_ten(250));
}
```

- `fn` starts a function. The program begins at `main`. [4]
- `add_ten` takes one value of type `u8` and, after the arrow, gives back a `u8`. Its last line has no semicolon and is the result. [5]
- `let` makes a variable. Only a variable marked `mut` can be given a new value later. [6]
- `println!` prints a line, and puts a value in place of `{level}` or `{}`. [4] [7]

### A number that does not fit

A `u8` holds the whole numbers from 0 to 255. The program prints `Level 30`, but 250 + 10 is 260, which does not fit. This is called **overflow**. By default, the result depends on the kind of build:

- A **debug build**, the normal one during development, checks for overflow. Here the program **panics**: it stops with an error message.
- A **release build**, the faster one for users, does not check. Counting goes on from 255 to 0, so the last line is `Level 4`, because 260 − 256 = 4. [8] [9]

Relying on that restart is still a mistake. If you want it, write `level.wrapping_add(10)`. If the sum does not fit, `level.checked_add(10)` gives `None`, meaning "no value". [8]

### One owner

Every value has an **owner**, usually a variable, and only one owner at a time. [10] The **scope** of a variable made in a function runs from its `let` to the closing brace of the block around it. [19] At that brace, Rust **drops** the value if the variable still owns it: the memory is freed. The place of the last use does not matter, and you do not call anything. [1]

### Moving

A `String` is a text that can grow. `String::from` makes one from the text in quotation marks, and asks for memory while the program runs. [1]

```rust
fn show(text: String) {
    println!("{text}");
}

fn main() {
    let title = String::from("Minutes");
    show(title);
    println!("{title}");
}
```

```text
error[E0382]: borrow of moved value: `title`
```

Giving a `String` to a function, assigning it to another variable or returning it **moves** it: the receiver becomes the owner. [11] [12] From then on, the compiler rejects every attempt to read the old variable, unless a `mut` variable has been given a new value first. [13] [20] So the program above is never built, and never runs.

Why not keep two owners? The `String` itself is small: it holds a **pointer**, which is the address of the text in memory, and the length. A move copies these small parts and leaves the text where it is. Two owners would hold the same address, and each would free the same memory. Freeing it twice can damage other data. [13]

### Copying

A number has no separate memory to free. Assigning it makes a full copy, and both variables stay usable. Such types, for example `u8`, are called `Copy`. [14] A **struct**, a type of your own that groups several named values, can be `Copy` only if every part of it is. [15] [16] One part that has memory to free, such as a `String`, rules it out, for the reason above. [16]

`show(title.clone())` makes a second `String` with its own copy of the text, so each owner frees its own memory. [17]

**The usual mistake** is to add `clone` wherever the compiler complains, although copying a long text takes time. [17] A function that only reads a value can borrow it instead. [18]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: Memory and allocation$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#memory-and-allocation'),
    (2, $$The Rust Programming Language: What is ownership?$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#what-is-ownership'),
    (3, $$The Rust Programming Language: Compilation and execution$$, 'https://doc.rust-lang.org/book/ch01-02-hello-world.html#compilation-and-execution'),
    (4, $$The Rust Programming Language: The anatomy of a Rust program$$, 'https://doc.rust-lang.org/book/ch01-02-hello-world.html#the-anatomy-of-a-rust-program'),
    (5, $$The Rust Programming Language: Functions$$, 'https://doc.rust-lang.org/book/ch03-03-how-functions-work.html'),
    (6, $$The Rust Programming Language: Variables and mutability$$, 'https://doc.rust-lang.org/book/ch03-01-variables-and-mutability.html'),
    (7, $$The Rust Programming Language: Printing values with println! placeholders$$, 'https://doc.rust-lang.org/book/ch02-00-guessing-game-tutorial.html#printing-values-with-println-placeholders'),
    (8, $$The Rust Programming Language: Integer overflow$$, 'https://doc.rust-lang.org/book/ch03-02-data-types.html#integer-overflow'),
    (9, $$The Rust Programming Language: Building for release$$, 'https://doc.rust-lang.org/book/ch01-03-hello-cargo.html#building-for-release'),
    (10, $$The Rust Programming Language: Ownership rules$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#ownership-rules'),
    (11, $$The Rust Programming Language: Return values and scope$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#return-values-and-scope'),
    (12, $$Comprehensive Rust: Move semantics$$, 'https://google.github.io/comprehensive-rust/memory-management/move.html'),
    (13, $$The Rust Programming Language: Variables and data interacting with move$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variables-and-data-interacting-with-move'),
    (14, $$The Rust Programming Language: Stack-only data: Copy$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#stack-only-data-copy'),
    (15, $$The Rust Programming Language: Defining and instantiating structs$$, 'https://doc.rust-lang.org/book/ch05-01-defining-structs.html'),
    (16, $$Rust standard library: When can't my type be Copy?$$, 'https://doc.rust-lang.org/std/marker/trait.Copy.html#when-cant-my-type-be-copy'),
    (17, $$The Rust Programming Language: Variables and data interacting with clone$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variables-and-data-interacting-with-clone'),
    (18, $$The Rust Programming Language: References and borrowing$$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#references-and-borrowing'),
    (19, $$The Rust Programming Language: Variable scope$$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variable-scope'),
    (20, $$The Rust Reference: Moved and copied types$$, 'https://doc.rust-lang.org/reference/expressions.html#moved-and-copied-types')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('owners-at-one-time', $card$By Rust's ownership rules, how many owners can a value have at one time?$card$, $card$One.$card$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#ownership-rules'),
    ('ways-to-move', $card$Which three actions move a `String` to a new owner in Rust?$card$, $card$Assigning it to another variable, passing it to a function, and returning it.$card$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#return-values-and-scope'),
    ('what-a-move-copies', $card$When a Rust `String` moves, what happens to its text in memory?$card$, $card$It stays where it is. Only the small parts, such as the pointer and the length, are copied.$card$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variables-and-data-interacting-with-move'),
    ('clone-a-string', $card$What does `clone` do with a Rust `String`?$card$, $card$It makes a second `String` with its own copy of the text.$card$, 'https://doc.rust-lang.org/book/ch04-01-what-is-ownership.html#variables-and-data-interacting-with-clone'),
    ('checked-add', $card$In Rust, what does `checked_add` give when the sum does not fit the type?$card$, $card$`None`, which means that there is no value.$card$, 'https://doc.rust-lang.org/book/ch03-02-data-types.html#integer-overflow')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('drop-at-scope-end', 'move-ends-old-variable', 'string-is-not-copy', 'overflow-in-debug-and-release');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'borrowing', 1, $$Borrowing$$, $note$A function that takes a `String` becomes its owner, so the caller loses it. Many functions only need to read a value or to change it a little. They can borrow it. [1]

### References

A **reference** points to a value that something else owns. Making one is called **borrowing**. When a reference is no longer used, the value is not dropped, because the reference never owned it. [1] There are two kinds:

| Written | Name | Lets you |
| --- | --- | --- |
| `&task` | shared reference | read the value |
| `&mut task` | mutable reference | read and change the value |

```rust
fn finish(task: &mut String) {
    task.push_str(", done");
}

fn main() {
    let mut task = String::from("Paint the door");
    finish(&mut task);
    let one = &task;
    let two = &task;
    println!("{one} / {two}");
}
```

```text
Paint the door, done / Paint the door, done
```

`push_str` adds text to the end of a `String`. The function changes the text, and `main` still owns it. [2]

### The rule

At any point in a program, a value can have **either** any number of shared references in use, **or** one mutable reference and no other. [2] Readers cannot disturb one another. A writer could change the value while a reader relies on it, or while another writer is at work. The compiler checks the rule before the program runs. [2]

A borrow starts where the reference is made and ends where the reference is **used for the last time**. It does not go on to the closing brace. [2] If another reference was made from the first, such as a view of a part of the text, using that one counts as well. [7] Two borrows that follow one another in the same block are therefore no problem. In the example, the mutable borrow is over when `finish` returns, and only then do `one` and `two` begin. [2]

### What the rule prevents

A **vector**, written `Vec<u8>` for a list of `u8` numbers, keeps its elements side by side in one block of memory. A `Vec<i32>` holds whole numbers that can also be negative. `v[0]` is the first element of a vector `v`, and `&v[0]` borrows it. Suppose that the block is full, and you add an element. The vector may have to move all its elements to a larger block and free the old one. A reference to any element would then point to freed memory, even though nobody changed that element. [3] A reference to memory that has been freed is called **dangling**. [4] Adding an element needs a mutable borrow of the whole vector. So the compiler refuses it while a reference to an element is still going to be used. [3]

A `String` that runs out of room also has to ask for a larger piece of memory. [5] The same rule protects it:

```rust
fn main() {
    let mut path = String::from("photos");
    let folder = &path;
    path.push_str("/2024");
    println!("{folder}");
}
```

```text
error[E0502]: cannot borrow `path` as mutable because it is also borrowed as immutable
```

`folder` is used in the `println!`, so its borrow covers the line with `push_str`. If you print `folder` first and add the text afterwards, the borrow has ended in time, and the program compiles. [2]

**The usual mistake** is to look only at the line that the error names first. The cause is often a later line, where the older reference is used again. [2]

### Borrowing text

A text in quotation marks inside a program is called a **literal**. Its type is not `String` but `&str`, a **string slice**: a view of some text that is stored elsewhere. [6] [7] A `&str` can also be a view of a `String`, or of a part of one. [7]

Suppose that a function starts with `fn shout(text: &str)`. Then both calls work:

- `shout("go")` passes a literal.
- `shout(&path)` borrows a `String`, and Rust turns the `&String` into a `&str` by itself.

It does not work the other way round. A parameter of type `&String` refuses a literal. So for text that is only read, `&str` is the better parameter: more callers can use the function, and nothing is lost. [8] A `&str` is a shared reference. The function does not get a copy, and it cannot change the text through it. [6]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: References and borrowing$$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#references-and-borrowing'),
    (2, $$The Rust Programming Language: Mutable references$$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#mutable-references'),
    (3, $$The Rust Programming Language: Reading elements of vectors$$, 'https://doc.rust-lang.org/book/ch08-01-vectors.html#reading-elements-of-vectors'),
    (4, $$The Rust Programming Language: Dangling references$$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#dangling-references'),
    (5, $$Rust standard library: How a String grows$$, 'https://doc.rust-lang.org/std/string/struct.String.html#representation'),
    (6, $$The Rust Programming Language: String literals as slices$$, 'https://doc.rust-lang.org/book/ch04-03-slices.html#string-literals-as-slices'),
    (7, $$The Rust Programming Language: String slices$$, 'https://doc.rust-lang.org/book/ch04-03-slices.html#string-slices'),
    (8, $$The Rust Programming Language: String slices as parameters$$, 'https://doc.rust-lang.org/book/ch04-03-slices.html#string-slices-as-parameters')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('borrowing-and-dropping', $card$In Rust, why is a value not dropped when a reference to it is no longer used?$card$, $card$The reference only borrows the value. Something else owns it.$card$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#references-and-borrowing'),
    ('mutable-reference', $card$In Rust, what does a `&mut` reference allow that a `&` reference normally does not?$card$, $card$Changing the value.$card$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#mutable-references'),
    ('dangling-reference', $card$What is a dangling reference?$card$, $card$A reference to memory that has already been freed.$card$, 'https://doc.rust-lang.org/book/ch04-02-references-and-borrowing.html#dangling-references'),
    ('string-slice', $card$In Rust, what is a `&str`?$card$, $card$A string slice: a view of some text that is stored elsewhere.$card$, 'https://doc.rust-lang.org/book/ch04-03-slices.html#string-slices')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('shared-or-mutable', 'borrow-ends-at-last-use', 'push-while-borrowed', 'str-parameter-accepts-more');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'enums-errors', 2, $$Enums, missing values and errors$$, $note$Programs often fail in the cases that nobody thought of: the value that is missing, or the step that did not work. Rust makes such cases part of a value's type, so that the compiler can point them out. [1] [2]

### A fixed list of cases

An **enum** is a type with a list of possible values, called **variants**. [3] `match` compares a value with one pattern after another, and runs the code of the first one that fits. A pattern, the arrow `=>` and the code after it form an **arm**. [4] `Light::Red` below means the variant `Red` of `Light`. [3] A `u32` is a whole number like a `u8`, but it goes up to about 4 billion. [15]

```rust
enum Light {
    Red,
    Amber,
    Green,
}

fn seconds(light: Light) -> u32 {
    match light {
        Light::Red => 30,
        Light::Amber => 3,
    }
}

fn main() {
    println!("{}", seconds(Light::Red));
}
```

```text
error[E0004]: non-exhaustive patterns: `Light::Green` not covered
```

The arms of a `match` must cover every value that the type allows. If one is left out, the program does not compile, even if that value never occurs in it. [5] The rule holds for numbers as well as for enums. Nobody wants to list every number, so the pattern `_` fits everything: a last arm such as `_ => 0` takes all the values that are left. [6]

### A value that may be missing

In many languages, a variable can hold **null**, which means "nothing here", in place of a value. Code that forgets to check for it can fail. Rust has no null. It has the enum `Option<T>`, where `T` stands for any type. An `Option<u32>` is either `Some`, with a `u32` inside, or `None`. [1]

```rust
fn discount(age: u32) -> Option<u32> {
    if age < 18 { Some(50) } else { None }
}

fn main() {
    match discount(12) {
        Some(percent) => println!("{percent} per cent off"),
        None => println!("Full price"),
    }
}
```

```text
50 per cent off
```

The pattern `Some(percent)` takes the number out of the `Some` and names it `percent`. [7]

`Option<u32>` and `u32` are different types, so `discount(12) + 1` does not compile. You have to say what happens for `None` before you can use the number. The opposite is just as useful: where a type is **not** an `Option`, a value is always there, and no check is needed. [1]

### A step that may fail

The enum `Result<T, E>` is either `Ok`, with the value, or `Err`, with a description of the error. `T` and `E` are the types of these two. [2]

```rust
fn half(n: u32) -> Result<u32, String> {
    if n % 2 == 0 { Ok(n / 2) } else { Err(format!("{n} is odd")) }
}

fn quarter(n: u32) -> Result<u32, String> {
    let first = half(n)?;
    let second = half(first)?;
    Ok(second)
}

fn main() {
    println!("{:?}", quarter(12));
    println!("{:?}", quarter(10));
}
```

```text
Ok(3)
Err("5 is odd")
```

`n % 2` is the remainder after dividing by 2. [8] `format!` builds a `String`, [9] and `{:?}` prints a value in a form meant for programmers. [10]

The `?` after a call does one of two things:

- On `Ok`, it takes the value out, and the function goes on.
- On `Err`, it ends the whole function at once and returns the error to the caller. If the function's error type is a different one, `?` converts the error to it where a conversion exists. [11]

With 10, `half(10)` gives 5, and `half(5)` is an `Err`. So `quarter` stops there and never reaches `Ok(second)`. The program itself does not stop: `main` receives the error as an ordinary value. You can write `?` after a `Result` only in a function whose own return type can carry the error, such as another `Result`. [11] [12]

### Result or panic?

Return a `Result` when a failure is to be expected now and then, such as a server that refuses a request. The caller can then decide what to do. Let the program panic when something that must be true is not, which means that the program has a bug. [13]

**The usual mistake** is to call `unwrap()` where a failure is to be expected. It takes the value out of an `Ok`, but panics on an `Err`, so the caller gets no choice. [14]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: The Option enum$$, 'https://doc.rust-lang.org/book/ch06-01-defining-an-enum.html#the-option-enum'),
    (2, $$The Rust Programming Language: Recoverable errors with Result$$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html'),
    (3, $$The Rust Programming Language: Defining an enum$$, 'https://doc.rust-lang.org/book/ch06-01-defining-an-enum.html'),
    (4, $$The Rust Programming Language: The match control flow construct$$, 'https://doc.rust-lang.org/book/ch06-02-match.html#the-match-control-flow-construct'),
    (5, $$The Rust Programming Language: Matches are exhaustive$$, 'https://doc.rust-lang.org/book/ch06-02-match.html#matches-are-exhaustive'),
    (6, $$The Rust Programming Language: Catch-all patterns and the _ placeholder$$, 'https://doc.rust-lang.org/book/ch06-02-match.html#catch-all-patterns-and-the-_-placeholder'),
    (7, $$The Rust Programming Language: Patterns that bind to values$$, 'https://doc.rust-lang.org/book/ch06-02-match.html#patterns-that-bind-to-values'),
    (8, $$The Rust Programming Language: Numeric operations$$, 'https://doc.rust-lang.org/book/ch03-02-data-types.html#numeric-operations'),
    (9, $$The Rust Programming Language: Concatenating with + or format!$$, 'https://doc.rust-lang.org/book/ch08-02-strings.html#concatenating-with--or-format'),
    (10, $$The Rust Programming Language: Adding functionality with derived traits$$, 'https://doc.rust-lang.org/book/ch05-02-example-structs.html#adding-functionality-with-derived-traits'),
    (11, $$The Rust Programming Language: The ? operator shortcut$$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#the--operator-shortcut'),
    (12, $$The Rust Programming Language: Where to use the ? operator$$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#where-to-use-the--operator'),
    (13, $$The Rust Programming Language: Guidelines for error handling$$, 'https://doc.rust-lang.org/book/ch09-03-to-panic-or-not-to-panic.html#guidelines-for-error-handling'),
    (14, $$The Rust Programming Language: Shortcuts for panic on error$$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#shortcuts-for-panic-on-error'),
    (15, $$The Rust Programming Language: Integer types$$, 'https://doc.rust-lang.org/book/ch03-02-data-types.html#integer-types')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('option-variants', $card$What are the two variants of Rust's `Option`?$card$, $card$`Some`, which holds a value, and `None`, which holds nothing.$card$, 'https://doc.rust-lang.org/book/ch06-01-defining-an-enum.html#the-option-enum'),
    ('result-variants', $card$What are the two variants of Rust's `Result`?$card$, $card$`Ok`, which holds the value, and `Err`, which holds the error.$card$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html'),
    ('unwrap-on-error', $card$What does `unwrap()` do in Rust when it is called on an `Err`?$card$, $card$It panics.$card$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#shortcuts-for-panic-on-error'),
    ('where-question-mark', $card$In which Rust functions may you write `?` after a `Result`?$card$, $card$Only in those whose own return type can carry the error, such as another `Result`.$card$, 'https://doc.rust-lang.org/book/ch09-02-recoverable-errors-with-result.html#where-to-use-the--operator'),
    ('underscore-pattern', $card$In a Rust `match`, what does the pattern `_` fit?$card$, $card$Any value that no earlier arm has taken.$card$, 'https://doc.rust-lang.org/book/ch06-02-match.html#catch-all-patterns-and-the-_-placeholder')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('match-covers-every-value', 'absence-in-the-type', 'question-mark-returns-early', 'result-for-expected-failure');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'traits-closures-boxes', 3, $$Traits, boxes and closures$$, $note$Code becomes more useful when it works for many types, or when a caller can hand it a piece of behaviour. Rust has traits for the first and closures for the second. [1] [2]

### Traits

A **trait** lists functions that a type promises to have. [1] `impl Price for Ticket` keeps the promise for the type `Ticket`. [3] A function that is called on a value with a dot, as in `item.pence()`, is a **method**. Where it is defined, `&self` stands for a reference to that value. [4] The named values inside a struct are its **fields**: `Ticket` below has one, `zones`, which `self.zones` reads, and `Snack` has none. [19]

```rust
trait Price {
    fn pence(&self) -> u32;
}

struct Ticket { zones: u32 }
struct Snack;

impl Price for Ticket {
    fn pence(&self) -> u32 { self.zones * 150 }
}

impl Price for Snack {
    fn pence(&self) -> u32 { 120 }
}

fn main() {
    let basket: Vec<Box<dyn Price>> =
        vec![Box::new(Ticket { zones: 2 }), Box::new(Snack)];
    for item in &basket {
        println!("{}", item.pence());
    }
}
```

```text
300
120
```

`vec![...]` makes a vector from the values listed, [5] and `for` takes its elements one by one. [6]

### One type at a time, or a mixture

`fn pair<T: Price>(item: T)` is a **generic** function: `T` can be any type that has the trait `Price`. [7] The compiler makes a separate version for each type that is used. It therefore knows in advance which `pence` to call. [8] [9] But `T` is one type at a time, so all elements of a `Vec<T>` have the same type. [10]

`dyn Price` means "a value of some type that has `Price`". Such a value is a **trait object**, and it has to sit behind a pointer. [10] The usual one is a **box**: `Box<T>` owns a value that is stored elsewhere in memory, and the box itself is only the pointer to it. `Box::new` puts a value into a box. [11] A vector of such boxes can mix tickets and snacks. The price is paid at each method call: the running program has to look up which function belongs to this item. That the method exists is still checked by the compiler. [9] [10]

### Types that contain themselves

Rust has to know the size of each type while it compiles. Suppose that a struct `Folder` held its parent, another `Folder`, directly. Its size would include the size of a `Folder`, which includes another one, and so on without end. The compiler rejects such a type, whether it is a struct or an enum. With `Box<Folder>`, the field needs only the room for a pointer, and that is the same however much lies behind it. [12] A complete field would be `Option<Box<Folder>>`. The `Option` lets the chain end, [13] but it is the box that settles the size.

### Closures and iterators

A **closure** is a function without a name. Its inputs stand between two bars. Unlike a function made with `fn`, it can use the variables around it, which is called **capturing** them. [2] An **iterator** hands out items one after another. Below, `hours.iter()` makes one for the numbers in `hours`, and `sum` adds up what it gets. [14] An `i32` is a whole number that can also be negative. [20]

```rust
fn main() {
    let rate = 3;
    let hours = vec![2, 5];
    let wages = hours.iter().map(|n| {
        println!("Working out {n}");
        n * rate
    });
    println!("Ready");
    let total: i32 = wages.sum();
    println!("Total {total}");
}
```

```text
Ready
Working out 2
Working out 5
Total 21
```

`map` makes a new iterator that will apply the closure to each item. It does no work yet, which is why `Ready` comes first. Iterators are **lazy**: the closure runs only when something asks for the items, as `sum` or a `for` loop does. If nothing ever asks, it never runs. [15] [16]

How often a closure can be called depends on what a call does with the captured values: [17]

- It only reads them: any number of times. The closure has the trait `Fn`.
- It changes them: also many times. The closure has the trait `FnMut`, but not `Fn`.
- It **moves** one out, by passing it on or returning it: only once, because afterwards the closure no longer has the value. Of the three traits, the closure has only `FnOnce`. (A `Copy` value is copied, not moved, so it sets no limit.)

**The usual mistake** is to read the word `move` in front of a closure as "only once". `move` makes the closure the owner of what it captures. [18] Only giving such a value away limits the calls. [17]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: Defining a trait$$, 'https://doc.rust-lang.org/book/ch10-02-traits.html#defining-a-trait'),
    (2, $$The Rust Programming Language: Closures$$, 'https://doc.rust-lang.org/book/ch13-01-closures.html#closures'),
    (3, $$The Rust Programming Language: Implementing a trait on a type$$, 'https://doc.rust-lang.org/book/ch10-02-traits.html#implementing-a-trait-on-a-type'),
    (4, $$The Rust Programming Language: Methods$$, 'https://doc.rust-lang.org/book/ch05-03-method-syntax.html'),
    (5, $$The Rust Programming Language: Creating a new vector$$, 'https://doc.rust-lang.org/book/ch08-01-vectors.html#creating-a-new-vector'),
    (6, $$The Rust Programming Language: Iterating over the values in a vector$$, 'https://doc.rust-lang.org/book/ch08-01-vectors.html#iterating-over-the-values-in-a-vector'),
    (7, $$The Rust Programming Language: Trait bound syntax$$, 'https://doc.rust-lang.org/book/ch10-02-traits.html#trait-bound-syntax'),
    (8, $$The Rust Programming Language: Performance of code using generics$$, 'https://doc.rust-lang.org/book/ch10-01-syntax.html#performance-of-code-using-generics'),
    (9, $$The Rust Programming Language: Performing dynamic dispatch$$, 'https://doc.rust-lang.org/book/ch18-02-trait-objects.html#performing-dynamic-dispatch'),
    (10, $$The Rust Programming Language: Defining a trait for common behavior$$, 'https://doc.rust-lang.org/book/ch18-02-trait-objects.html#defining-a-trait-for-common-behavior'),
    (11, $$The Rust Programming Language: Using Box to point to data on the heap$$, 'https://doc.rust-lang.org/book/ch15-01-box.html'),
    (12, $$The Rust Programming Language: Getting a recursive type with a known size$$, 'https://doc.rust-lang.org/book/ch15-01-box.html#getting-a-recursive-type-with-a-known-size'),
    (13, $$The Rust Programming Language: The Option enum$$, 'https://doc.rust-lang.org/book/ch06-01-defining-an-enum.html#the-option-enum'),
    (14, $$The Rust Programming Language: Processing a series of items with iterators$$, 'https://doc.rust-lang.org/book/ch13-02-iterators.html'),
    (15, $$The Rust Programming Language: Methods that produce other iterators$$, 'https://doc.rust-lang.org/book/ch13-02-iterators.html#methods-that-produce-other-iterators'),
    (16, $$Rust standard library: Laziness of iterators$$, 'https://doc.rust-lang.org/std/iter/index.html#laziness'),
    (17, $$The Rust Programming Language: Moving captured values out of closures$$, 'https://doc.rust-lang.org/book/ch13-01-closures.html#moving-captured-values-out-of-closures'),
    (18, $$The Rust Programming Language: Capturing references or moving ownership$$, 'https://doc.rust-lang.org/book/ch13-01-closures.html#capturing-references-or-moving-ownership'),
    (19, $$The Rust Programming Language: Defining and instantiating structs$$, 'https://doc.rust-lang.org/book/ch05-01-defining-structs.html'),
    (20, $$The Rust Programming Language: Integer types$$, 'https://doc.rust-lang.org/book/ch03-02-data-types.html#integer-types')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('what-a-trait-is', $card$What is a trait in Rust?$card$, $card$A list of functions that a type promises to have.$card$, 'https://doc.rust-lang.org/book/ch10-02-traits.html#defining-a-trait'),
    ('generic-code-per-type', $card$What does the Rust compiler produce from a generic function that is used with three types?$card$, $card$A separate version for each of the three types.$card$, 'https://doc.rust-lang.org/book/ch10-01-syntax.html#performance-of-code-using-generics'),
    ('what-a-box-is', $card$In Rust, what does a `Box<T>` hold, and where is the value?$card$, $card$The box holds only a pointer. The value, which the box owns, is stored elsewhere in memory.$card$, 'https://doc.rust-lang.org/book/ch15-01-box.html'),
    ('move-closure', $card$What does the word `move` in front of a Rust closure do?$card$, $card$It makes the closure the owner of the values that it captures.$card$, 'https://doc.rust-lang.org/book/ch13-01-closures.html#capturing-references-or-moving-ownership')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('trait-object-gain-and-price', 'recursive-type-needs-a-box', 'iterator-does-nothing-unasked', 'closure-that-gives-away');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'lifetimes', 4, $$Lifetimes and checks at run time$$, $note$A reference must not be used after the value behind it has been dropped. The part of the compiler that makes sure of that is the **borrow checker**. [1] Within one function it can work everything out. A function that returns a reference sometimes has to tell it more. [2]

### What a signature promises

The **lifetime** of a reference is the part of the program in which it is valid. [2] A name such as `'a` stands for a lifetime, and is introduced between angle brackets. [3]

```rust
fn without<'a>(name: &'a str, ending: &str) -> &'a str {
    name.trim_end_matches(ending)
}

fn main() {
    let name = String::from("notes.txt");
    let short;
    {
        let ending = String::from(".txt");
        short = without(&name, &ending);
    }
    println!("{short}");
}
```

```text
notes
```

`let short;` makes a variable that gets its first value later. [17] `trim_end_matches` gives a view of the text without the ending, even if the ending is repeated. [4] The first line of the function is its **signature**. [5] `'a` stands on `name` and on the result, so the signature says: the result is valid as long as `name` is. Nothing ties it to `ending`. [6] That text is dropped at the inner closing brace, and `short` can still be used.

Now write `ending: &'a str` as well, and change nothing else:

```text
error[E0597]: `ending` does not live long enough
```

The result would still point into `name` whenever the program runs. That does not help. The compiler judges a call by the signature alone, not by what the function does inside. [5] If several inputs carry the same `'a` as the result, the result may be used only while **all** of them are still valid. [5]

With a single reference among the inputs, you can leave the names out: the compiler assumes that the result comes from it. [7]

### A lifetime is a description

Writing a lifetime does not change how long anything lives. It only describes how the references are related. [3] So no annotation can rescue a reference to a local variable of the function that returns it. The variable's value is dropped when the function ends, whatever the signature says. Even `'static`, the longest lifetime, explained next, does not change that. Return the value itself, and the caller becomes its owner. [6]

### Two meanings of 'static

- `&'static str` is a reference that stays valid for the rest of the program. Every string literal has this type. [8]
- `T: 'static` is a condition on a type `T` in a generic function. It means that a `T` contains no reference that could expire. Anything that owns all its data passes, for example a vector of numbers made a moment ago. It can still be dropped at any time. A reference to that vector normally does not pass. [9]

**The usual mistake** is to read the second as "must live for ever". It is about what the type contains, not about how long one value is kept. [9]

### Checking while the program runs

The borrow checker refuses whatever it cannot prove to be safe, so it also refuses some correct programs. A `RefCell<T>` holds a value and keeps the same borrowing rules for it, but checks them while the program runs. [10]

```rust
use std::cell::RefCell;

fn main() {
    let log = RefCell::new(vec![1, 2]);
    log.borrow_mut().push(3);
    let reader = log.borrow();
    println!("{reader:?}");
    log.borrow_mut().push(4);
    println!("{reader:?}");
}
```

```text
[1, 2, 3]
```

`use` makes a name from the library available, [11] `push` adds an element to a vector, [12] and `{reader:?}` prints the vector in a form meant for programmers. [13] `borrow()` asks to read, and `borrow_mut()` asks to change. The program compiles. It prints one line and then panics in the line with `push(4)`, because `reader` is still borrowing the vector. [14] `RefCell` does not wait for the other borrow to end, and it does not let the change through. A borrow from a `RefCell` lasts until what `borrow()` or `borrow_mut()` returned is dropped, not just until its last use. [15] For `push(3)`, that happens at the end of the line, as no variable keeps it. [16]

So broken borrowing rules give a compile error for ordinary references, and a panic for a `RefCell`. [14]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: The borrow checker$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#the-borrow-checker'),
    (2, $$The Rust Programming Language: Validating references with lifetimes$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#validating-references-with-lifetimes'),
    (3, $$The Rust Programming Language: Lifetime annotation syntax$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#lifetime-annotation-syntax'),
    (4, $$Rust standard library: trim_end_matches$$, 'https://doc.rust-lang.org/std/primitive.str.html#method.trim_end_matches'),
    (5, $$The Rust Programming Language: Lifetimes in function signatures$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#in-function-signatures'),
    (6, $$The Rust Programming Language: Relationships between lifetimes$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#relationships'),
    (7, $$The Rust Programming Language: Lifetime elision$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#lifetime-elision'),
    (8, $$Rust by Example: 'static as a reference lifetime$$, 'https://doc.rust-lang.org/rust-by-example/scope/lifetime/static_lifetime.html#reference-lifetime'),
    (9, $$Rust by Example: 'static as a trait bound$$, 'https://doc.rust-lang.org/rust-by-example/scope/lifetime/static_lifetime.html#trait-bound'),
    (10, $$The Rust Programming Language: Enforcing borrowing rules at runtime$$, 'https://doc.rust-lang.org/book/ch15-05-interior-mutability.html#enforcing-borrowing-rules-at-runtime'),
    (11, $$The Rust Programming Language: Bringing paths into scope with the use keyword$$, 'https://doc.rust-lang.org/book/ch07-04-bringing-paths-into-scope-with-the-use-keyword.html'),
    (12, $$The Rust Programming Language: Updating a vector$$, 'https://doc.rust-lang.org/book/ch08-01-vectors.html#updating-a-vector'),
    (13, $$The Rust Programming Language: Adding functionality with derived traits$$, 'https://doc.rust-lang.org/book/ch05-02-example-structs.html#adding-functionality-with-derived-traits'),
    (14, $$The Rust Programming Language: Tracking borrows at runtime$$, 'https://doc.rust-lang.org/book/ch15-05-interior-mutability.html#tracking-borrows-at-runtime'),
    (15, $$Rust standard library: RefCell::borrow_mut$$, 'https://doc.rust-lang.org/std/cell/struct.RefCell.html#method.borrow_mut'),
    (16, $$The Rust Reference: Temporary scopes$$, 'https://doc.rust-lang.org/reference/destructors.html#temporary-scopes'),
    (17, $$The Rust Programming Language: Dangling references and lifetimes$$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#dangling-references')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('lifetime-meaning', $card$What is the lifetime of a reference in Rust?$card$, $card$The part of the program in which the reference is valid.$card$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#validating-references-with-lifetimes'),
    ('lifetime-left-out', $card$A Rust function takes one reference and returns one. If no lifetimes are written, what does the compiler assume?$card$, $card$That the result is valid as long as that input is.$card$, 'https://doc.rust-lang.org/book/ch10-03-lifetime-syntax.html#lifetime-elision'),
    ('string-literal-lifetime', $card$How long does the text of a string literal stay valid in Rust?$card$, $card$For the rest of the program. Its type is `&'static str`.$card$, 'https://doc.rust-lang.org/rust-by-example/scope/lifetime/static_lifetime.html#reference-lifetime'),
    ('refcell-borrow-length', $card$How long does a borrow from a Rust `RefCell` last?$card$, $card$Until what `borrow()` or `borrow_mut()` returned is dropped.$card$, 'https://doc.rust-lang.org/std/cell/struct.RefCell.html#method.borrow_mut')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('signature-ties-the-result', 'lifetime-does-not-extend', 'owned-data-meets-static-bound', 'refcell-checks-at-run-time');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'sharing-threads-safety', 5, $$Sharing, threads and the limits of safe Rust$$, $note$Some values have no single natural owner. Several parts of a program need the value, and nobody knows in advance which of them will finish last. [1]

### Counting the owners

```rust
use std::rc::Rc;

fn main() {
    let route = Rc::new(String::from("Coast road"));
    {
        let other = Rc::clone(&route);
        println!("{other}: {}", Rc::strong_count(&route));
    }
    println!("{route}: {}", Rc::strong_count(&route));
}
```

```text
Coast road: 2
Coast road: 1
```

An `Rc` is a pointer to a value that is kept together with a count of its owners. `Rc::clone` does not copy the text. It makes another owner and adds 1 to the count, which `Rc::strong_count` reads. When an owner is dropped, here `other` at the inner brace, the count goes down by 1. At 0, the value is dropped. [1] [2]

Now suppose that values hold `Rc`s to one another in a ring. Each keeps the count of the next one above 0, even when nothing outside refers to the ring. None of them is ever dropped: memory is **leaked**. Rust calls a leak safe. Memory is wasted, but no reference points to memory that has been freed. [3] [4] A `Weak` points to the value of an `Rc` without counting as an owner, so one `Weak` link in the ring prevents the leak. [5]

### Threads

**Threads** are parts of a program that run at the same time. [6]

```rust
use std::sync::{Arc, Mutex};
use std::thread;

fn main() {
    let stock = Arc::new(Mutex::new(10));
    let shared = Arc::clone(&stock);
    let worker = thread::spawn(move || {
        *shared.lock().unwrap() -= 4;
    });
    worker.join().unwrap();
    println!("{}", stock.lock().unwrap());
}
```

```text
6
```

`thread::spawn` runs a closure on a new thread, and `join` waits until it has finished. [6] `move` makes the closure the owner of what it uses, because the new thread might outlast the variables of `main`. [7]

An `Arc` counts owners as an `Rc` does, but is made for threads. The compiler refuses to send an `Rc` to another thread. The reason is the count, not the value: cloning or dropping an `Rc` changes the count, even if the value is only ever read. Two threads that did so at the same moment could leave a wrong count. [8] [9] An `Arc` changes its count with **atomic** operations, which another thread cannot interrupt. They take more time, so `Rc` is kept for a single thread. [8] [10]

### Data behind a lock

A `Mutex` lets one thread at a time use the data inside it. `lock()` waits for its turn and then gives access to the data. `unwrap()` is there because `lock()` returns a `Result`: an `Err` if another thread panicked while it held the lock. The `*` reaches the number itself, and `-= 4` takes 4 from it. [11]

In many languages, a lock and its data are separate, and nothing stops you from forgetting the lock. In Rust the data is **inside** the `Mutex`. `stock` is not a number, and threads that share it can reach the number only by taking the lock. So safe code cannot forget the lock. The lock is released by itself when what `lock()` returned is dropped. [11]

### What is promised, and what is not

Code without the word `unsafe` is called **safe Rust**. If the compiler and the libraries are correct, it is memory safe. [12] That excludes these two kinds of bug, among others:

- using memory that has been freed; [13]
- a **data race**: two threads use the same memory at the same time, at least one of them writes, and nothing coordinates them. [14]

Other bugs remain possible. A program can leak memory. It can do things in an unlucky order. It can also **deadlock**: each of two threads holds a lock and waits for ever for the one that the other holds. [14] [15]

An `unsafe` block allows five extra actions that the compiler cannot check, such as reading through a **raw pointer**, an address without any guarantee. For these, the programmer is responsible. [16]

**The usual mistake** is to think that `unsafe` switches the checks off. It does not. References inside the block are checked by the borrow checker as everywhere else, and code that breaks the borrowing rules still does not compile. [16]$note$
  FROM topics WHERE slug = 'rust-ownership'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Rust Programming Language: Rc, the reference-counted smart pointer$$, 'https://doc.rust-lang.org/book/ch15-04-rc.html'),
    (2, $$The Rust Programming Language: Cloning to increase the reference count$$, 'https://doc.rust-lang.org/book/ch15-04-rc.html#cloning-to-increase-the-reference-count'),
    (3, $$The Rust Programming Language: Reference cycles can leak memory$$, 'https://doc.rust-lang.org/book/ch15-06-reference-cycles.html#reference-cycles-can-leak-memory'),
    (4, $$The Rust Reference: Behavior not considered unsafe$$, 'https://doc.rust-lang.org/reference/behavior-not-considered-unsafe.html'),
    (5, $$The Rust Programming Language: Preventing reference cycles using Weak$$, 'https://doc.rust-lang.org/book/ch15-06-reference-cycles.html#preventing-reference-cycles-using-weakt'),
    (6, $$The Rust Programming Language: Using threads to run code simultaneously$$, 'https://doc.rust-lang.org/book/ch16-01-threads.html'),
    (7, $$The Rust Programming Language: Using move closures with threads$$, 'https://doc.rust-lang.org/book/ch16-01-threads.html#using-move-closures-with-threads'),
    (8, $$The Rust Programming Language: Multiple ownership with multiple threads$$, 'https://doc.rust-lang.org/book/ch16-03-shared-state.html#multiple-ownership-with-multiple-threads'),
    (9, $$The Rust Programming Language: Transferring ownership between threads$$, 'https://doc.rust-lang.org/book/ch16-04-extensible-concurrency-sync-and-send.html#transferring-ownership-between-threads'),
    (10, $$The Rust Programming Language: Atomic reference counting with Arc$$, 'https://doc.rust-lang.org/book/ch16-03-shared-state.html#atomic-reference-counting-with-arct'),
    (11, $$The Rust Programming Language: The API of Mutex$$, 'https://doc.rust-lang.org/book/ch16-03-shared-state.html#the-api-of-mutext'),
    (12, $$Comprehensive Rust: Unsafe Rust$$, 'https://google.github.io/comprehensive-rust/unsafe-rust/unsafe.html'),
    (13, $$The Rust Reference: Behavior considered undefined$$, 'https://doc.rust-lang.org/reference/behavior-considered-undefined.html'),
    (14, $$The Rustonomicon: Data races and race conditions$$, 'https://doc.rust-lang.org/nomicon/races.html#data-races-and-race-conditions'),
    (15, $$The Rust Programming Language: Comparing RefCell/Rc and Mutex/Arc$$, 'https://doc.rust-lang.org/book/ch16-03-shared-state.html#comparing-refcelltrct-and-mutextarct'),
    (16, $$The Rust Programming Language: Performing unsafe superpowers$$, 'https://doc.rust-lang.org/book/ch20-01-unsafe-rust.html#performing-unsafe-superpowers')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('rc-drops-value', $card$When does Rust drop a value that is owned through `Rc`?$card$, $card$When the count of its owners reaches 0.$card$, 'https://doc.rust-lang.org/book/ch15-04-rc.html#cloning-to-increase-the-reference-count'),
    ('weak-pointer', $card$How does a Rust `Weak` differ from an `Rc`?$card$, $card$It points to the value without counting as an owner.$card$, 'https://doc.rust-lang.org/book/ch15-06-reference-cycles.html#preventing-reference-cycles-using-weakt'),
    ('data-race-meaning', $card$What is a data race?$card$, $card$Two threads use the same memory at the same time, at least one of them writes, and nothing coordinates them.$card$, 'https://doc.rust-lang.org/nomicon/races.html#data-races-and-race-conditions'),
    ('mutex-release', $card$When is the lock of a Rust `Mutex` released?$card$, $card$When what `lock()` returned is dropped.$card$, 'https://doc.rust-lang.org/book/ch16-03-shared-state.html#the-api-of-mutext'),
    ('move-into-thread', $card$Why does a closure for a new Rust thread usually need `move`?$card$, $card$The thread might outlast the variables around it, so the closure has to own what it uses.$card$, 'https://doc.rust-lang.org/book/ch16-01-threads.html#using-move-closures-with-threads')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('leak-counts-as-safe', 'rc-count-is-not-atomic', 'mutex-owns-its-data', 'bugs-left-in-safe-rust', 'unsafe-keeps-the-borrow-checker');
