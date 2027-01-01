INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'lean-language';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'values-types-functions', 0, $$Values, types and functions$$, $note$**Lean** is a programming language in which you can also write mathematical proofs, and Lean checks them. These notes are about the language itself: definitions, types and programs. They describe Lean 4, and the textbook that they mostly follow is tested with release 4.37.1. [1]

### Definitions and the two questions

A Lean file consists mostly of definitions. `def` gives a name to a value: [2]

```lean
def price : Nat := 12
#eval price * 4
#check price * 4
```

Read the first line as "`price`, of type `Nat`, is 12". A **type** says what kind of value something is. `Nat` is the type of the **natural numbers** 0, 1, 2 and so on, with no largest one. [3] The sign for a definition is `:=`, because `=` is kept for statements that two things are equal. [2]

Lines that start with `#` ask Lean something. `#eval` computes the value of an expression and shows it. [4] `#check` shows its type and computes nothing. [3]

```text
48
price * 4 : Nat
```

Names do not change their value later. Once `price` is 12, it stays 12. [4]

### Functions

A function takes its arguments before the colon, and the type of its result stands after it. To use it, write the arguments after the name, separated by spaces. [5]

```lean
def perimeter (width height : Nat) : Nat := 2 * (width + height)
#eval perimeter 3 4
#check (perimeter)
#check perimeter 10
```

```text
14
perimeter : Nat → Nat → Nat
perimeter 10 : Nat → Nat
```

The brackets in `#check (perimeter)` make Lean show the type with arrows. Without them, it lists the arguments by name. [5]

`A → B` is the type of the functions from `A` to `B`. In truth every Lean function takes **one** argument. `Nat → Nat → Nat` means `Nat → (Nat → Nat)`: give the function one number, and you get a function that waits for the next number. So leaving out the last argument is no error. It gives a smaller function, in which the first argument is already fixed. This is called **currying**. [5]

### Subtraction that stops at 0

`Nat` has no negative numbers. When the true result of a subtraction would be below zero, `Nat` gives 0 instead. `Int`, the type of the whole numbers, has the negative ones too. [3] `(e : T)` tells Lean which type to use for `e`. [3]

```lean
#eval (6 - 10 : Nat)
#eval (6 - 10 : Int)
```

```text
0
-4
```

**The usual mistake** is to convert too late. Lean accepts a `Nat` where an `Int` is expected, and converts it for you. [6] The conversion changes a finished number. It cannot bring back what an earlier subtraction has cut off.

```lean
def budget : Nat := 20
def spent : Nat := 26
#eval ((budget - spent : Nat) : Int)
#eval (budget : Int) - (spent : Int)
```

```text
0
-6
```

In the first `#eval`, the inner `: Nat` makes the subtraction happen in `Nat`, and then its result 0 becomes the `Int` 0. [9] In the second, both numbers are converted before the subtraction. The same holds for any function whose result type is `Nat`: what it returns is already cut off at 0.

### Structures

A **structure** is a new type that puts several values, its **fields**, into one. To build a value, write its fields in curly brackets. To read a field, write a dot and its name. [7]

```lean
structure Ticket where
  seat : Nat
  price : Nat

def early : Ticket := { seat := 14, price := 30 }
def late : Ticket := { early with price := 45 }
#eval late
#eval early.price
```

```text
{ seat := 14, price := 45 }
30
```

`{ early with … }` builds a **new** ticket. The fields named after `with` get the new values, and all others are taken from `early`. The ticket `early` itself does not change. [8]$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Functional Programming in Lean: About the book$$, 'https://lean-lang.org/functional_programming_in_lean/'),
    (2, $$Functional Programming in Lean: Functions and Definitions$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/#functions-and-definitions'),
    (3, $$Functional Programming in Lean: Types$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/#getting-to-know-types'),
    (4, $$Functional Programming in Lean: Evaluating Expressions$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Evaluating-Expressions/#evaluating'),
    (5, $$Functional Programming in Lean: Defining Functions$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/#defining-functions'),
    (6, $$The Lean Language Reference: Coercions$$, 'https://lean-lang.org/doc/reference/latest/Coercions/#coercions'),
    (7, $$Functional Programming in Lean: Structures$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/#structures'),
    (8, $$Functional Programming in Lean: Updating Structures$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/#updating-structures'),
    (9, $$The Lean Language Reference: Coercion Insertion$$, 'https://lean-lang.org/doc/reference/latest/Coercions/Coercion-Insertion/#coercion-insertion')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('type-annotation', $card$In Lean 4, what does `(e : T)` do?$card$, $card$It tells Lean to give the expression `e` the type `T`.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/#getting-to-know-types'),
    ('arrows-group-right', $card$In Lean 4, how are brackets understood in the type `A → B → C`?$card$, $card$As `A → (B → C)`: a function that returns a function.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/#defining-functions'),
    ('nat-and-int', $card$In Lean 4, which values does `Int` have that `Nat` does not have?$card$, $card$The negative whole numbers.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Types/#getting-to-know-types'),
    ('definition-sign', $card$In Lean 4, what is the difference between `:=` and `=`?$card$, $card$`:=` gives a name its definition. `=` states that two things are equal.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Functions-and-Definitions/#functions-and-definitions'),
    ('lean-structure', $card$What is a structure in Lean 4?$card$, $card$A type whose values group several named fields.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Structures/#structures')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('eval-versus-check', 'nat-subtraction-truncates', 'nat-subtraction-then-int', 'partial-application-type', 'structure-update-makes-new-value');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'choices-and-actions', 1, $$Choices, missing values and actions$$, $note$A structure holds several things together. Many types are a choice instead: a traffic light is red **or** amber **or** green. Lean describes both kinds with very few tools, and it checks that you have thought of every case.

### Inductive types and `match`

An **inductive type** lists all the ways to build its values. Each way is a **constructor**. [1]

```lean
inductive Light where
  | red
  | amber
  | green

def mayGo (l : Light) : Bool :=
  match l with
  | Light.red => false
  | Light.amber => false
  | Light.green => true

#eval mayGo Light.amber
```

```text
false
```

`Bool` is the type with the two values `true` and `false`. The full name of a constructor starts with its type: `Light.red`. [1] `match` looks at which constructor built the value, and takes the line for that constructor. [2]

A Lean function must give a result for every argument of its type. [3] So if you leave out the line for `amber`, Lean does not wait for the program to run: it rejects the definition, and its error message lists the missing cases. [4]

`Nat` is an inductive type with two constructors: zero, and "one more than `n`". [1] In a `match` they are written `0` and `n + 1`. A constructor can carry data, and the pattern gives that data a name. For the number 8, the pattern `n + 1` fits with `n` as 7. [2]

### `Option`: a value that may be missing

What is the number before 0? There is none in `Nat`. Returning 0 would hide the problem, because 0 is also the correct answer for 1. The type `Option Nat` has room for "no answer". Its values are `none`, and `some x` for each natural number `x`. [5]

```lean
def before (n : Nat) : Option Nat :=
  match n with
  | 0 => none
  | k + 1 => some k

#eval before 8
#eval before 0
```

```text
some 7
none
```

`Option Nat` and `Nat` are different types. So nobody can use the result as a number by accident: the caller has to say what happens with `none`. [5] [6] The library does the same. `List Nat` is the type of the lists of natural numbers, such as `[5, 8]`. For a list `xs`, `xs[i]?` is `some` of the entry at position `i`, counted from 0, or `none` if the list has no such position. [6]

### `do`: one step after another

Checking every step for `none` with `match` gets long. A `do` block does it for you: [7] [11]

```lean
def twoBefore (n : Nat) : Option Nat := do
  let a ← before n
  let b ← before a
  return b

#eval twoBefore 5
#eval twoBefore 1
```

```text
some 3
none
```

`let a ← before n` takes the value out of `some` and calls it `a`. If a step gives `none`, the block stops there, and the whole result is `none`. [7] At the end, `return b` gives the result `some b`. [12] For 1, the first step gives 0, and the second step gives `none`.

### Programs that act

An expression in Lean only has a value. It cannot print or read anything by itself. Instead there are **actions**: a value of type `IO T` describes something to do that, when it is run, gives a `T` or stops with an error. `Unit` is the type with just one value, used when there is nothing interesting to return. [8]

```lean
def takeReading : IO Nat := do
  IO.println "measuring"
  return 20

def report : IO Unit := do
  let reading ← takeReading
  IO.println s!"got {reading}"

#eval report
```

```text
measuring
got 20
```

`IO.println` makes an action that prints a line. [8] Given an action, `#eval` runs it. [13] The arrow `←` runs the action and names its result, so `reading` is the `Nat` 20. [9] With an `s` before the quotation marks, the value of `reading` appears in place of `{reading}`.

**The usual mistake** is to write `:=` here. `let reading := takeReading` computes the expression on the right, but runs nothing. [10] `reading` would then be another name for the action, with the type `IO Nat`, and this line would measure nothing.$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Functional Programming in Lean: Datatypes and Patterns$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/#datatypes-and-patterns'),
    (2, $$Functional Programming in Lean: Pattern Matching$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/#pattern-matching'),
    (3, $$The Lean Language Reference: Totality and Termination$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Functions/#totality'),
    (4, $$Theorem Proving in Lean 4: Wildcards and Overlapping Patterns$$, 'https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/#wildcards-and-overlapping-patterns'),
    (5, $$Functional Programming in Lean: Option$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#Option'),
    (6, $$The Lean Language Reference: Optional Values$$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Optional-Values/#option'),
    (7, $$Functional Programming in Lean: The Monad Type Class$$, 'https://lean-lang.org/functional_programming_in_lean/Monads/The-Monad-Type-Class/#monad-type-class'),
    (8, $$Functional Programming in Lean: Anatomy of a Greeting$$, 'https://lean-lang.org/functional_programming_in_lean/Hello___-World___/Running-a-Program/#hello-world-parts'),
    (9, $$Functional Programming in Lean: Combining IO Actions$$, 'https://lean-lang.org/functional_programming_in_lean/Hello___-World___/Running-a-Program/#combining-io-actions'),
    (10, $$Functional Programming in Lean: Asking a Question$$, 'https://lean-lang.org/functional_programming_in_lean/Hello___-World___/Step-By-Step/#asking-a-question'),
    (11, $$Functional Programming in Lean: do-Notation for Monads$$, 'https://lean-lang.org/functional_programming_in_lean/Monads/do--Notation-for-Monads/#monad-do-notation'),
    (12, $$Functional Programming in Lean: Early Return$$, 'https://lean-lang.org/functional_programming_in_lean/Monad-Transformers/More-do-Features/#early-return'),
    (13, $$The Lean Language Reference: Evaluating Terms$$, 'https://lean-lang.org/doc/reference/latest/Interacting-with-Lean/#hash-eval')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('inductive-type-lists', $card$What does the definition of an inductive type list?$card$, $card$Its constructors: all the ways to build a value of the type.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/#datatypes-and-patterns'),
    ('option-constructors', $card$Which two constructors does Lean 4's `Option` type have?$card$, $card$`none`, and `some`, which holds a value.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#Option'),
    ('match-chooses', $card$How does `match` in Lean 4 choose which line to take?$card$, $card$By the constructor that built the value.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/#pattern-matching'),
    ('io-type-meaning', $card$In Lean 4, what does a value of type `IO Nat` describe?$card$, $card$An action that gives a `Nat` when it is run.$card$, 'https://lean-lang.org/functional_programming_in_lean/Hello___-World___/Running-a-Program/#hello-world-parts'),
    ('nat-constructors', $card$What are the two constructors of `Nat` in Lean 4?$card$, $card$Zero, and the successor: one more than another natural number.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Datatypes-and-Patterns/#datatypes-and-patterns')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('missing-pattern-case', 'option-for-missing-value', 'option-do-short-circuits', 'io-arrow-versus-assign');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'type-arguments', 2, $$Functions over many types$$, $note$Turning a value into a pair of two copies works in the same way for numbers, strings and lists. Writing one function for each type would be a waste. In Lean a type can be an argument like any other, so that one function serves them all.

### A type as an argument

`A × B` is the type of the **pairs** `(a, b)` with `a` from `A` and `b` from `B`. [1]

```lean
def pairOf (α : Type) (x : α) : α × α := (x, x)
#eval pairOf String "hi"
```

```text
("hi", "hi")
```

`α` is a name for a type that the caller chooses. By custom, such names are Greek letters. Here `α` is `String`, the type of pieces of text, so `x` must be a string. [2]

Saying `String` is a waste too, because `"hi"` already shows it. Curly brackets make an argument **implicit**: the caller leaves it out, and Lean works it out from the other arguments. [3]

```lean
def pairUp {α : Type} (x : α) : α × α := (x, x)
#eval pairUp "hi"
```

```text
("hi", "hi")
```

**The usual mistake** is to pass the type all the same. In `pairUp String "hi"`, Lean takes `String` as `x`, since `x` is the first argument that the caller writes, and the line is an error. If Lean cannot find an implicit argument, name it: `pairUp (α := String) "hi"`. [3]

### Square brackets: an operation that the type must have

`pairUp` works for every type because it does nothing with `x` except copy it. A function that adds or compares needs more: the type must have that operation. A **type class** names one or more operations, and an **instance** supplies them for one type. [4]

```lean
class HasArea (α : Type) where
  area : α → Nat

structure Square where
  side : Nat

instance : HasArea Square where
  area s := s.side * s.side

def paint {α : Type} [HasArea α] (shape : α) : Nat :=
  2 * HasArea.area shape

def tile : Square := { side := 3 }
#eval paint tile
```

```text
18
```

The square brackets in `paint` ask for an instance. The caller does not write it. First Lean works out that `α` is `Square`. Then it searches the instances that have been declared, finds the one for `Square`, and passes it on. An instance can need other instances, and then Lean searches for those as well. [5] All of this happens before the program runs. For a string there is no such instance, so Lean rejects `paint "tile"` with an error.

### When the result type depends on a value

`Vector Nat n` is the type of the sequences of exactly `n` natural numbers. So a type can contain a number. [6] `Fin n` is another such type: its values are the natural numbers below `n`. [7]

```lean
def zeros (n : Nat) : Vector Nat n := Vector.replicate n 0
#check zeros 3
#check (zeros)
```

```text
zeros 3 : Vector Nat 3
zeros : (n : Nat) → Vector Nat n
```

`Vector.replicate n 0` consists of `n` zeros. The result for 3 has another type than the result for 5. The type `Nat → Vector Nat n` cannot say that, because nothing in it tells what `n` is. So the argument gets a name inside the type: `(n : Nat) → …`. This is a **dependent function type**: the type of the result depends on the value of the argument. [6] The plain arrow `A → B` is for functions whose result type is always the same. With `×` in place of the arrow, the type would describe pairs, not functions. [6]

### Types have types

Every expression in Lean has a type, and types are expressions. `Nat`, `String` and `Nat → Nat` have the type `Type`. [8] And `Type`? Its type must be something larger, because no type of types contains itself: [8] [9]

```lean
#check Type 1
```

```text
Type 1 : Type 2
```

`Type` is short for `Type 0`. Each of these types of types is called a **universe**, and each one is an element of the next: `Type 0` of `Type 1`, `Type 1` of `Type 2`, without end. [8] [9]$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Functional Programming in Lean: Prod$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#prod'),
    (2, $$Functional Programming in Lean: Polymorphism$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#polymorphism'),
    (3, $$Functional Programming in Lean: Implicit Arguments$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#implicit-parameters'),
    (4, $$Functional Programming in Lean: Classes and Instances$$, 'https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Positive-Numbers/#classes-and-instances'),
    (5, $$Functional Programming in Lean: Defining Polymorphic Functions with Instance Implicits$$, 'https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Type-Classes-and-Polymorphism/#defining-polymorphic-functions-with-instance-implicits'),
    (6, $$Theorem Proving in Lean 4: What makes dependent type theory dependent?$$, 'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#what-makes-dependent-type-theory-dependent'),
    (7, $$The Lean Language Reference: Finite Natural Numbers$$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/#Fin'),
    (8, $$Theorem Proving in Lean 4: Types as objects$$, 'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#types-as-objects'),
    (9, $$The Lean Language Reference: Universes$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/#The-Lean-Language-Reference--The-Type-System--Universes')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('curly-bracket-argument', $card$In a Lean 4 definition, what do curly brackets around an argument mean?$card$, $card$The argument is implicit: the caller leaves it out, and Lean works it out.$card$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#implicit-parameters'),
    ('type-class-and-instance', $card$In Lean 4, what is the difference between a type class and an instance of it?$card$, $card$The class names operations. An instance supplies them for one type.$card$, 'https://lean-lang.org/functional_programming_in_lean/Overloading-and-Type-Classes/Positive-Numbers/#classes-and-instances'),
    ('dependent-function-type', $card$What is a dependent function type?$card$, $card$A function type in which the type of the result depends on the value of the argument.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Dependent-Type-Theory/#what-makes-dependent-type-theory-dependent'),
    ('fin-meaning', $card$In Lean 4, which values does the type `Fin n` have?$card$, $card$The natural numbers below `n`.$card$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Finite-Natural-Numbers/#Fin'),
    ('universe-meaning', $card$What is a universe in Lean 4?$card$, $card$A type whose elements are types, such as `Type`.$card$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/#The-Lean-Language-Reference--The-Type-System--Universes')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('implicit-argument-braces', 'instance-argument-synthesis', 'dependent-function-codomain', 'type-of-type');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'statements-and-computation', 3, $$Statements and checking by computation$$, $note$A test shows that a program is right for a few inputs. In Lean you can also write down a statement about a program, and have Lean check a proof of it. The statements and the proofs are written in the same language as the programs.

### Statements have the type `Prop`

A **proposition** is a statement that makes sense, so that one can ask for a proof of it. Its type in Lean is `Prop`. False statements are propositions too; only nonsense is not. [1]

```lean
#check 7 < 3
```

```text
7 < 3 : Prop
```

Lean has not judged the statement. `#check` only says what kind of thing it is. What a false proposition lacks is a proof: nobody can build one. [2]

Do not mix up `Prop` and `Bool`. `true` and `false` are data, which a program computes. A `Prop` is a claim. Since a claim is an ordinary expression, `def` can give it a name, and this does not say that the claim holds: [2]

```lean
def claim : Prop := 7 < 3
```

### A proof is a value

In Lean a proposition is itself a type, and its values are its proofs. [2] So a proof goes where the value of a definition goes:

```lean
theorem dozen : 6 * 2 = 12 := rfl
```

After the colon stands the statement, and after `:=` the proof. `theorem` is for proofs only: what stands after its colon must be a proposition. [3] A definition that gives a number, a string or any other data needs `def`, which allows every type. [3]

### `rfl`: both sides compute to the same

`rfl` is a proof that something equals itself. It also proves `6 * 2 = 12`, because Lean computes the left side and gets 12. [4] Two expressions that become the same when Lean unfolds the definitions and computes are called **definitionally equal**, and `rfl` works only for these. [5] For `6 * 2 = 13` Lean would reject it.

### `example`: check and forget

```lean
example : [5, 8].length = 2 := rfl
```

`[5, 8]` is a list. Its type is `List Nat`, the lists of natural numbers, and `.length` counts the entries. [10] An `example` is a definition or a proof without a name. Lean checks it as strictly as any other, and then throws it away. [6] A wrong one gives an error. A correct one leaves nothing behind, so the rest of the file has no way to use it. It is good for small tests beside a function.

### `decide`: let a procedure answer

Not every claim is an equation. For some claims there is a method that always ends and answers yes or no. Such a proposition is **decidable**. [7]

```lean
example : 17 % 5 < 3 := by decide
```

`%` gives the remainder, which is 2 here. `by` starts a proof that is made by a **tactic**, a small program that builds the proof. [8] The tactic `decide` works in two steps: [7]

1. It searches for an instance of the type class `Decidable` for this proposition. Such an instance holds the method. The search works as for any other class: Lean looks through the declared instances.
2. It runs the method. If the answer is yes, that gives the proof. If it is no, `decide` fails.

Comparing two given natural numbers has an instance, and so have "and", "or" and "not" when their parts have one. [9]

**The usual mistake** is to expect `decide` to prove everything that is true. `∀` means "for every". A claim such as `∀ n : Nat, n < n + 1` is about infinitely many numbers, and trying them one after another never ends. By default, Lean has no instance for a claim about every `Nat`, so `decide` fails in step 1. [7] It fails although the claim is true, and it says nothing about whether a proof exists. Such a claim needs a proof by another way.$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Lean Language Reference: Propositions$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions'),
    (2, $$Functional Programming in Lean: Propositions and Proofs$$, 'https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/#propositions-and-proofs'),
    (3, $$The Lean Language Reference: Theorems$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Theorems/#The-Lean-Language-Reference--Definitions--Theorems'),
    (4, $$Theorem Proving in Lean 4: Equality$$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#equality'),
    (5, $$Functional Programming in Lean: Definitional Equality$$, 'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#definitional-equality'),
    (6, $$The Lean Language Reference: Example Declarations$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Example-Declarations/#The-Lean-Language-Reference--Definitions--Example-Declarations'),
    (7, $$The Lean Language Reference: Decidability$$, 'https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/#decidable-propositions'),
    (8, $$Functional Programming in Lean: Tactics$$, 'https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/#tactics'),
    (9, $$Theorem Proving in Lean 4: Decidable Propositions$$, 'https://lean-lang.org/theorem_proving_in_lean4/Type-Classes/#decidable-propositions'),
    (10, $$Functional Programming in Lean: Implicit Arguments$$, 'https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Polymorphism/#implicit-parameters')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('what-prop-is', $card$What does the Lean 4 type `Prop` contain?$card$, $card$The propositions: statements that one can ask a proof of.$card$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Propositions/#propositions'),
    ('rfl-proves', $card$Which equations does `rfl` prove in Lean 4?$card$, $card$Those whose two sides are definitionally equal: they become the same by unfolding definitions and computing.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Quantifiers-and-Equality/#equality'),
    ('decidable-meaning', $card$When is a proposition decidable?$card$, $card$When a method exists that always ends and says whether it holds.$card$, 'https://lean-lang.org/doc/reference/latest/Type-Classes/Basic-Classes/#decidable-propositions'),
    ('tactic-meaning', $card$What is a tactic in Lean 4?$card$, $card$A small program that builds a proof. Tactics follow the word `by`.$card$, 'https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/#tactics'),
    ('proof-is-value', $card$In Lean 4, what are the values of a proposition?$card$, $card$Its proofs, because a proposition is a type.$card$, 'https://lean-lang.org/functional_programming_in_lean/Interlude___-Propositions___-Proofs___-and-Indexing/#propositions-and-proofs')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('false-statement-is-a-prop', 'theorem-needs-proposition', 'example-is-anonymous', 'decide-needs-instance');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'recursion-and-termination', 4, $$Recursion that must end$$, $note$A function may call itself. This is called **recursion**, and it is Lean's basic way to repeat something. In most languages a mistake in it can make a program that never stops. Lean wants to know that the function ends, because its logic relies on it: with endless recursion one could prove anything, even a false statement, by going round in a circle. [1]

### Calling itself on a smaller part

```lean
def sumTo (n : Nat) : Nat :=
  match n with
  | 0 => 0
  | k + 1 => (k + 1) + sumTo k

#eval sumTo 4
```

```text
10
```

For 4 this computes 4 + 3 + 2 + 1 + 0. In the line for `k + 1`, the function calls itself on `k`, which is a part of the argument: `k + 1` was built from `k`. Each call takes one step off the number, so the calls must reach 0. Recursion on a part that the pattern has taken out is **structural recursion**. Lean accepts it without any help. [2]

With `sumTo (k + 1)` in that line, the argument would stay the same, and the function would never end. Here, an argument that grows is no better, because nothing stops it. Lean rejects both with an error. [1]

### Giving a measure

Sometimes the new argument is smaller, but is not a part that a pattern took out:

```lean
def boxes (eggs : Nat) : Nat :=
  if eggs < 6 then 0 else 1 + boxes (eggs - 6)
termination_by eggs

#eval boxes 20
```

```text
3
```

`if` chooses between two results by a condition, so this counts the full boxes of 6. The calls have the arguments 20, 14, 8 and 2. After `termination_by` comes a **measure**: an expression that must become smaller at every recursive call. [3] A natural number cannot go down for ever, so the calls end. Lean has to prove that the measure goes down, and it may use the condition of the `if`: here `eggs` is at least 6 when the call happens. Often Lean finds a measure by itself. [1]

`#eval` runs such a function as usual. But while checking a proof, Lean typically does not compute it. So do not expect `rfl` to prove `boxes 20 = 3`, although the equation is true and has other proofs. [3]

The measure need not be one of the arguments. [3] Suppose that an argument counts **up** to a limit that stays fixed: 4, 5, 6, up to 9. Neither the argument nor the limit becomes smaller. The **distance to the limit** does: 5, 4, 3. So the measure is the limit minus the argument. [4]

### Giving up the proof

Sometimes a proof that a function ends is hard to find, or nobody has one. The word `partial` before `def` switches the check off. The result type must be known to have a value, as `Nat` does: [5]

```lean
partial def collatz (n : Nat) : Nat :=
  if n ≤ 1 then 0
  else if n % 2 = 0 then 1 + collatz (n / 2)
  else 1 + collatz (3 * n + 1)

#eval collatz 6
```

```text
8
```

The function halves an even number, turns an odd `n` into `3 * n + 1`, and counts the steps until 1. From 6 it goes through 3, 10, 5, 16, 8, 4, 2 and 1. The program runs as usual. The price is paid in proofs. Lean's logic keeps only the name `collatz` and its type, and never looks inside the definition. [5] So no proof can compute with it. Even `collatz 1 = 0`, which any run confirms, cannot be proved by `rfl`.

### Where computing gets stuck

`rfl` proves an equation when both sides compute to the same. With a variable in place of a number, a `match` may not know which line to take. Then it is **stuck**, and the computation stops there. [6]

Addition on `Nat` is a case to remember. It is defined by recursion on its **second** argument: [7]

- `m + 0` is `m`.
- `m + (k + 1)` is `(m + k) + 1`.

```lean
example (m : Nat) : m + 3 = (m + 2) + 1 := rfl
```

The brackets say that `m` is any natural number. Lean accepts this, because the second argument is 3, and the second rule applies. What the first argument is does not matter. The equation `3 + m = m + 3` is true as well, but `rfl` cannot prove it. In `3 + m` the second argument is the variable `m`, so no rule applies, and the left side is stuck. Such an equation needs a real proof, for example by induction: first for 0, and then from each number to the next. [8]

**The usual mistake** is to read a failed `rfl` as "this is false". It only says that computing alone does not settle the equation.$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Lean Language Reference: Recursive Definitions$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#recursive-definitions'),
    (2, $$The Lean Language Reference: Structural Recursion$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#structural-recursion'),
    (3, $$The Lean Language Reference: Well-Founded Recursion$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#well-founded-recursion'),
    (4, $$Theorem Proving in Lean 4: Well-Founded Recursion and Induction$$, 'https://lean-lang.org/theorem_proving_in_lean4/Induction-and-Recursion/#well-founded-recursion-and-induction'),
    (5, $$The Lean Language Reference: Partial and Unsafe Definitions$$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#partial-unsafe'),
    (6, $$Functional Programming in Lean: Definitional Equality$$, 'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#definitional-equality'),
    (7, $$Functional Programming in Lean: Getting Stuck on Addition$$, 'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#stuck-addition'),
    (8, $$Functional Programming in Lean: Propositional Equality$$, 'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#propositional-equality')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('structural-recursion-meaning', $card$What is structural recursion?$card$, $card$Recursion in which every call is made on a part that a pattern took out of the argument.$card$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#structural-recursion'),
    ('termination-measure-rule', $card$What must the expression after `termination_by` do in Lean 4?$card$, $card$Become smaller at every recursive call.$card$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#well-founded-recursion'),
    ('why-lean-needs-termination', $card$Why does Lean not allow endless recursion in its logic?$card$, $card$One could then prove any statement, even a false one.$card$, 'https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/#recursive-definitions'),
    ('stuck-computation', $card$When does a `match` get stuck while Lean checks an equation?$card$, $card$When the value it looks at is a variable, so that no line can be chosen.$card$, 'https://lean-lang.org/functional_programming_in_lean/Programming-with-Dependent-Types/Pitfalls-of-Programming-with-Dependent-Types/#definitional-equality')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('structural-recursion-accepted', 'termination-measure-choice', 'partial-is-opaque', 'add-zero-definitional');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'proofs-are-not-data', 5, $$Why proofs are not data$$, $note$Proofs and programs share one language in Lean, but they do different work. Of a proof, only its existence counts. For data, it matters which value it is. Some rules keep the two apart, and others keep the logic free of contradictions. They explain errors that are puzzling at first.

### A value together with a proof

`{ n : Nat // n < 10 }` is a **subtype**: the natural numbers that are below 10. An element of it is a number together with a proof that the number is below 10, written between angle brackets. [1]

```lean
def four : { n : Nat // n < 10 } := ⟨4, by decide⟩
#eval four.val
```

```text
4
```

`.val` takes the number out again.

### All proofs of one statement are equal

Suppose someone else has built an element of this subtype from the same 4, with a proof found in another way. Is it the same element? Yes. Lean treats any two proofs of the same proposition as definitionally equal. This rule is called **proof irrelevance**. [2] It also holds for proofs that are only variables, because Lean never needs to compute them. So `rfl` proves this equation:

```lean
example (h : 4 < 10) : four = ⟨4, h⟩ := rfl
```

Two elements of a subtype are therefore definitionally equal as soon as their values are. [1]

### A proof cannot give you data

`∃ k : Nat, k * k < 50` says "there is a natural number `k` with `k * k < 50`". A proof of it contains such a number, the **witness**, with a proof that it fits. Yet the whole thing is a proposition, not data. [3]

So two proofs of this statement count as equal, even if one contains 3 and the other 5. A function that handed out the witness would give different results for equal inputs. For this reason Lean forbids it: you may not take a proof of an `∃` statement apart to build a number, or any other data. [3] [4]

Inside another proof, the witness may be used, because a proof comes out again:

```lean
example (n : Nat) (h : ∃ k : Nat, n = 6 * k) : ∃ m : Nat, n = 2 * m :=
  match h with
  | ⟨k, e⟩ => ⟨3 * k, by omega⟩
```

This says that a multiple of 6 is a multiple of 2. The `match` opens `h`, and the new witness is `3 * k`. The tactic `omega` does the arithmetic. If a program needs the number itself, use a subtype instead of `∃`. It is a type of data, so the number can be taken out. [1]

### Which universe a function type is in

Function types are types, so they live in a universe such as `Type` or `Type 1`. For data, the universe must be large enough for the argument type and for the result type: it is the larger of the two. If the result type is itself a proposition, such as `2 < 3`, the whole type is a proposition too, however large the types are that it speaks about. [5]

```lean
#check Type → Bool
#check ∀ (α : Type) (xs : List α), xs.length = 0
```

```text
Type → Bool : Type 1
∀ (α : Type) (xs : List α), xs.length = 0 : Prop
```

In the first line, the argument type is `Type`, and that is an element of `Type 1`. The second line is a claim about all lists of all types, and its result type is the proposition `xs.length = 0`. It is a false one, but a claim all the same. `∀ x, …` is a function type too: a proof of it turns each `x` into a proof. [3]

### Types that Lean refuses

Constructors may take values of the type that is being defined. They may even take a function that **returns** such values:

```lean
inductive Tree where
  | leaf : Tree
  | node : (Bool → Tree) → Tree
```

But a constructor may not take a function that has the new type among its **arguments**. Lean rejects this one:

```lean
inductive Rule where
  | mk : (Rule → Bool) → Rule
```

The requirement is called **strict positivity**. Look at each argument of a constructor: if it is a function, the new type may stand after its last arrow, but not before an arrow. [6] Without this requirement, one could write circular definitions that prove a false statement. [6]$note$
  FROM topics WHERE slug = 'lean-language'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$The Lean Language Reference: Subtypes$$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/#Subtype'),
    (2, $$Theorem Proving in Lean 4: Propositions as Types$$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types'),
    (3, $$The Lean Language Reference: Quantifiers$$, 'https://lean-lang.org/doc/reference/latest/Basic-Propositions/Quantifiers/#The-Lean-Language-Reference--Basic-Propositions--Quantifiers'),
    (4, $$The Lean Language Reference: Large Elimination$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#subsingleton-elimination'),
    (5, $$The Lean Language Reference: Predicativity$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/#The-Lean-Language-Reference--The-Type-System--Universes--Predicativity'),
    (6, $$The Lean Language Reference: Strict Positivity$$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#strict-positivity')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('proof-irrelevance', $card$What does proof irrelevance mean in Lean 4?$card$, $card$Lean never distinguishes two proofs of one proposition. Only the fact that there is a proof counts.$card$, 'https://lean-lang.org/theorem_proving_in_lean4/Propositions-and-Proofs/#propositions-as-types'),
    ('subtype-element', $card$In Lean 4, what does an element of the subtype `{ x : A // p x }` consist of?$card$, $card$A value `x` of type `A`, and a proof of `p x`.$card$, 'https://lean-lang.org/doc/reference/latest/Basic-Types/Subtypes/#Subtype'),
    ('witness-meaning', $card$What is the witness in a proof of an `∃` statement?$card$, $card$The value in the proof that has the stated property.$card$, 'https://lean-lang.org/doc/reference/latest/Basic-Propositions/Quantifiers/#The-Lean-Language-Reference--Basic-Propositions--Quantifiers'),
    ('function-type-universe', $card$In Lean 4, in which universe is a function type between two types of data?$card$, $card$In the larger of the universes of its argument type and its result type.$card$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Universes/#The-Lean-Language-Reference--The-Type-System--Universes--Predicativity'),
    ('why-strict-positivity', $card$Why does Lean require strict positivity of inductive types?$card$, $card$Without it, circular definitions could prove a false statement.$card$, 'https://lean-lang.org/doc/reference/latest/The-Type-System/Inductive-Types/#strict-positivity')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('prop-is-impredicative', 'exists-witness-not-data', 'proof-irrelevance-subtype', 'strict-positivity-rejection');
