INSERT INTO decks (slug, title, description, managed, topic_id)
SELECT 'learn-' || slug, title, 'The flashcards from the notes in Learn.', true, id FROM topics WHERE slug = 'programming-basics';

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'values-variables', 0, $$Values, types and variables$$, $note$A **program** tells a computer, step by step, how to do a piece of work, such as solving an equation or replacing a word in a text. Programs are written in many languages. They look different, but nearly all of them can do the same few things: take in data, show results, calculate, choose between steps, and repeat steps. [1] These notes teach them in one language, Python 3. You can follow them without running anything.

### One line at a time

The computer starts at the first line and runs one instruction at a time, from top to bottom. [2] Here is a program of two lines:

```python
print(8 + 4)
print('Good morning')
```

It shows this on the screen:

```text
12
Good morning
```

`print` shows the value of whatever stands between its brackets. [3] In the first line, Python works out `8 + 4` and shows the result. In the second line, the quotation marks say that the letters are text. They are not part of the text, so they are not shown. [5] [10]

### Values and types

The pieces of data that a program works with are called **values**. Every value has a **type**, which is the kind of value it is. [4]

| Type | What it holds | Example |
| --- | --- | --- |
| `int` | a whole number | `12` |
| `float` | a number with a decimal point | `2.5` |
| `str`, called a **string** | text, between quotation marks | `'Good morning'` |

Digits between quotation marks are text too, not a number. [4] The type decides what an operation does. Between numbers, `+` adds, `-` subtracts, `*` multiplies and `/` divides. [11] Between strings, `+` joins them end to end. [5]

```python
print(7 + 5)
print('7' + '5')
```

```text
12
75
```

Dividing with `/` works for numbers, but `'75' / 5` stops the program with an error. `int('75')` turns the string into the number 75. [4]

### Variables

You can give a value a name, and use the name later to get the value back. Such a name is a **variable**, and it is said to **refer to** the value. You make one with `=`, which is called an **assignment**. [6] Python first works out the right side. Then it makes the name on the left refer to the result. [8]

```python
seats = 40
free = seats - 28
seats = 30
print(seats)
print(free)
```

```text
30
12
```

| After the line | `seats` | `free` |
| --- | --- | --- |
| `seats = 40` | 40 | not made yet |
| `free = seats - 28` | 40 | 12 |
| `seats = 30` | 30 | 12 |

The third line gives `seats` a new value, but `free` stays 12. It refers to the value 12, not to the calculation that produced it. Giving one variable a new value does not change the other. [7]

### The usual mistake: reading `=` as "equals"

An assignment is an instruction, not a statement of fact. `seats = seats - 3` would be nonsense as an equation. As an instruction, it means: take the current value of `seats`, subtract 3, and make `seats` refer to the result. If `seats` was 30, it is now 27. [7] [8]

### Decimal numbers are approximate

Two equals signs, `==`, ask whether two values are equal. The answer is `True` or `False`. [7]

```python
print(0.1 + 0.7)
print(0.1 + 0.7 == 0.8)
```

```text
0.7999999999999999
False
```

Python is not broken. The computer stores a `float` in base 2, which uses only the digits 0 and 1, and it keeps a limited number of them. Most decimal fractions have no exact form there, just as one third has no exact form as a decimal: 0.333… never ends. So the computer stores the nearest number that it can, and a sum of such numbers can be slightly off. Other languages that use the computer's built-in arithmetic for such numbers behave in the same way. To compare results, round them first, or check that they are close. [9]$note$
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$How to Think Like a Computer Scientist (Python 3): What is a program?$$, 'https://openbookproject.net/thinkcs/python/english3e/way_of_the_program.html#what-is-a-program'),
    (2, $$How to Think Like a Computer Scientist (Python 3): Flow of execution$$, 'https://openbookproject.net/thinkcs/python/english3e/functions.html#flow-of-execution'),
    (3, $$Think Python, 3rd edition: The print function$$, 'https://allendowney.github.io/ThinkPython/chap02.html#the-print-function'),
    (4, $$Think Python, 3rd edition: Values and types$$, 'https://allendowney.github.io/ThinkPython/chap01.html#values-and-types'),
    (5, $$Think Python, 3rd edition: Strings$$, 'https://allendowney.github.io/ThinkPython/chap01.html#strings'),
    (6, $$Think Python, 3rd edition: Variables$$, 'https://allendowney.github.io/ThinkPython/chap02.html#variables'),
    (7, $$How to Think Like a Computer Scientist (Python 3): Assignment$$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#assignment'),
    (8, $$Think Python, 3rd edition: Updating variables$$, 'https://allendowney.github.io/ThinkPython/chap07.html#updating-variables'),
    (9, $$Python documentation: Floating-point arithmetic, issues and limitations$$, 'https://docs.python.org/3/tutorial/floatingpoint.html#tut-fp-issues'),
    (10, $$Python documentation: First steps towards programming$$, 'https://docs.python.org/3/tutorial/introduction.html#tut-firststeps'),
    (11, $$Think Python, 3rd edition: Arithmetic operators$$, 'https://allendowney.github.io/ThinkPython/chap01.html#arithmetic-operators')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('what-a-program-is', $card$What is a program?$card$, $card$Instructions that tell a computer, step by step, how to do a piece of work.$card$, 'https://openbookproject.net/thinkcs/python/english3e/way_of_the_program.html#what-is-a-program'),
    ('type-of-a-value', $card$What does the type of a value tell you?$card$, $card$What kind of value it is, such as `int`, `float` or `str`.$card$, 'https://allendowney.github.io/ThinkPython/chap01.html#values-and-types'),
    ('assignment-order', $card$In which order does Python carry out an assignment?$card$, $card$It works out the right side first. Then it makes the name on the left refer to the result.$card$, 'https://allendowney.github.io/ThinkPython/chap07.html#updating-variables'),
    ('plus-with-strings', $card$What does `+` do with two strings?$card$, $card$It joins them end to end.$card$, 'https://allendowney.github.io/ThinkPython/chap01.html#strings'),
    ('compare-floats', $card$How should you compare two decimal results?$card$, $card$Round them first, or check that they are close. Do not rely on `==`.$card$, 'https://docs.python.org/3/tutorial/floatingpoint.html#tut-fp-issues')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('variable-is-a-name', 'digits-in-quotes', 'assignment-is-not-equation', 'copied-value-stays', 'decimal-fractions-approximate');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'decisions', 1, $$Making decisions$$, $note$A program that always runs the same lines cannot react to anything. Most useful programs check a condition and then change what they do. [2]

### Conditions

A **condition** is a question whose answer is `True` or `False`. These two values have a type of their own, `bool`. Most conditions compare two values. [1]

| Written | True when the left side is |
| --- | --- |
| `==` | equal to the right side |
| `!=` | not equal to it |
| `<` and `>` | less than it, greater than it |
| `<=` and `>=` | less than or equal, greater than or equal |

```python
temperature = 18
print(temperature == 20)
print(temperature < 20)
```

```text
False
True
```

The first line has one equals sign: it makes `temperature` refer to 18. The second line has two: it only asks a question, and `temperature` is still 18 afterwards. Writing `=` where `==` is meant is a common mistake. [1]

### Doing something only if

```python
temperature = 18
if temperature < 20:
    print('Take a coat')
print('Have a good day')
```

```text
Take a coat
Have a good day
```

The line with `if` holds the condition and ends with a colon. The lines below it start further to the right, here by four spaces. They are **indented**, and together they are the **block** of the `if`. At the `if` line, the program tests the condition. `True` means that the block is carried out one time, and `False` means that it is left out. [2] Either way, the program goes on with the next line that is not indented. [3] With a temperature of 25, only `Have a good day` would appear.

An `if` does not keep watch. After it, the program goes on to the lines below. [3] If `temperature` changed there, this program would not come back to the block.

Add `else:` and a second block to say what happens when the condition is false. Exactly one of the two blocks runs. [4]

### More than two choices

`elif` is short for "else if", and it adds another condition. An `if` with one or more `elif` parts is called a **chain**. [5] Each block in it is a **branch**. [4]

```python
weight = 1
if weight < 2:
    print('small')
elif weight < 10:
    print('medium')
elif weight < 30:
    print('large')
else:
    print('too heavy')
```

```text
small
```

The program works down the chain until it meets a condition that is true. It runs that block and leaves the chain, without looking at the conditions below. Here 1 is less than 2, and it is also less than 10 and less than 30, but only `small` appears. With a weight of 12, the first two conditions are false, so `large` appears. The `else` block runs only when every condition above it is false. [5]

**The usual mistake** is the wrong order. Suppose `weight < 30` came first. A parcel of 1 would then be called `large`, and so would every other parcel below 30. The branches for `small` and `medium` could never run, because the first branch has already taken every parcel that fits them. When one condition covers every case of another, as `weight < 30` covers `weight < 2`, put the narrower one first. This follows from the rule above. [5]

### Joining conditions

`A and B` is true only when both parts are true. `A or B` is true when at least one part is. `not A` is true when `A` is false. [6]

Suppose a printer accepts a job when `pages <= 20 and copies <= 5`. When does it refuse one?

1. `and` needs both parts, so one failure is enough. The job is refused when the first part fails **or** the second part fails.
2. The first part fails when `pages > 20`. The opposite of `<=` is `>`, not `>=`: a job of exactly 20 pages is accepted.
3. In the same way, the second part fails when `copies > 5`.

So the printer refuses when `pages > 20 or copies > 5`. In general, the opposite of `A and B` is `not A or not B`, and the opposite of `A or B` is `not A and not B`. [7]

It is easy to keep the `and` by mistake. `pages > 20 and copies > 5` misses a job of 30 pages and 1 copy, which the printer also refuses.$note$
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Think Python, 3rd edition: Boolean expressions$$, 'https://allendowney.github.io/ThinkPython/chap05.html#boolean-expressions'),
    (2, $$Think Python, 3rd edition: if statements$$, 'https://allendowney.github.io/ThinkPython/chap05.html#if-statements'),
    (3, $$How to Think Like a Computer Scientist (Python 3): Conditional execution without else$$, 'https://openbookproject.net/thinkcs/python/english3e/conditionals.html#omitting-the-else-clause'),
    (4, $$Think Python, 3rd edition: The else clause$$, 'https://allendowney.github.io/ThinkPython/chap05.html#the-else-clause'),
    (5, $$Think Python, 3rd edition: Chained conditionals$$, 'https://allendowney.github.io/ThinkPython/chap05.html#chained-conditionals'),
    (6, $$Think Python, 3rd edition: Logical operators$$, 'https://allendowney.github.io/ThinkPython/chap05.html#logical-operators'),
    (7, $$How to Think Like a Computer Scientist (Python 3): Logical opposites$$, 'https://openbookproject.net/thinkcs/python/english3e/conditionals.html#logical-opposites')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('bool-values', $card$Which two values can a condition have?$card$, $card$`True` and `False`.$card$, 'https://allendowney.github.io/ThinkPython/chap05.html#boolean-expressions'),
    ('else-branch', $card$When does the `else` block of a chain run?$card$, $card$Only when every condition above it is false.$card$, 'https://allendowney.github.io/ThinkPython/chap05.html#chained-conditionals'),
    ('narrow-condition-first', $card$In a chain, why must a narrower condition come before a wider one that covers it?$card$, $card$The first true condition ends the chain, so the wider one would take all of its cases.$card$, 'https://allendowney.github.io/ThinkPython/chap05.html#chained-conditionals'),
    ('or-condition', $card$When is `A or B` true?$card$, $card$When at least one of them is true, and also when both are.$card$, 'https://allendowney.github.io/ThinkPython/chap05.html#logical-operators'),
    ('opposite-of-and', $card$What is the opposite of `A and B`?$card$, $card$`not A or not B`: one failure is enough.$card$, 'https://openbookproject.net/thinkcs/python/english3e/conditionals.html#logical-opposites')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('if-runs-when-true', 'equals-sign-doubled', 'first-true-branch', 'refuse-when-either-fails', 'branch-order-hides');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'loops', 2, $$Repeating with loops$$, $note$A computer can do the same job a thousand times without a slip, which people find hard. [1] To repeat some lines, you do not copy them. You write them once, inside a **loop**, and the loop runs them as often as needed. [2]

### The `for` loop

```python
for day in range(3):
    print('Day', day)
```

```text
Day 0
Day 1
Day 2
```

The indented line below `for` is the **body** of the loop. One run of the body is called a **pass**. `range(3)` gives the numbers 0, 1 and 2. At each pass, `day` refers to the next of them, and when none are left the loop ends. [2] `print` can take several values with commas between them, and shows them with a space in between. [3]

`range(3)` gives three numbers, but it starts at 0 and stops **before** 3. With two numbers in the brackets, the first says where to start: `range(2, 6)` gives 2, 3, 4 and 5. The end is never included. [4] Expecting it to be there is a common mistake.

### Building up a result

This program adds up the numbers from 2 to 5:

```python
total = 0
for n in range(2, 6):
    total = total + n
print(total)
```

```text
14
```

| Pass | `n` | `total` after the pass |
| --- | --- | --- |
| 1 | 2 | 0 + 2 = 2 |
| 2 | 3 | 2 + 3 = 5 |
| 3 | 4 | 5 + 4 = 9 |
| 4 | 5 | 9 + 5 = 14 |

There are three parts. Before the loop, `total` gets a starting value. Inside the loop, each pass updates it. After the loop, it holds the result. [5] The starting value is needed because the update reads the old value of `total` first. [6] The last line is not indented, so it is not part of the body and runs once.

The place of `total = 0` matters. If it were the first line of the body, every pass would begin by setting `total` back to 0. All earlier work would be lost, and the program would print 5: only what the last pass added.

### The `while` loop

A `while` loop has a condition, like an `if`, but it goes back and checks it again after each pass. In detail: [1] [7]

1. The program checks the condition.
2. If it is true, the whole body runs, and the program returns to step 1 for another check.
3. If it is false, the loop is over, and the program carries on below it.

```python
water = 50
while water > 20:
    water = water - 12
    print(water)
```

```text
38
26
14
```

Follow the steps. 50 is more than 20, so the body runs: `water` becomes 38, which is printed. 38 and then 26 are also more than 20, so there are two more passes. The third pass makes `water` 14.

By then the condition is no longer true, but 14 is still printed. The condition is checked only between passes, not in the middle of one. The condition turning false does not cut the pass short, so `print(water)` still runs. Then the program checks again, finds that 14 is not more than 20, and leaves the loop. [7]

If the condition is false at the very first check, the body never runs. [7]

**The usual mistake** is a body that changes nothing in the condition. Without the line `water = water - 12`, the condition would stay true and the loop would never end. This is called an **infinite loop**. [7]

### Which loop to use

- Use `for` when you know before the loop how many passes there will be: a fixed number of times, or once for each value in a list, such as a list of names.
- Use `while` when you repeat until something happens, and cannot know beforehand how long that takes: rolling a dice until it shows a six, for example. [8]$note$
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Think Python, 2nd edition: The while statement$$, 'https://greenteapress.com/thinkpython2/html/thinkpython2008.html#sec84'),
    (2, $$Think Python, 3rd edition: Repetition$$, 'https://allendowney.github.io/ThinkPython/chap03.html#repetition'),
    (3, $$Think Python, 3rd edition: The print function$$, 'https://allendowney.github.io/ThinkPython/chap02.html#the-print-function'),
    (4, $$Python documentation: The range() function$$, 'https://docs.python.org/3/tutorial/controlflow.html#tut-range'),
    (5, $$Think Python, 3rd edition: Looping and counting$$, 'https://allendowney.github.io/ThinkPython/chap07.html#looping-and-counting'),
    (6, $$Think Python, 3rd edition: Updating variables$$, 'https://allendowney.github.io/ThinkPython/chap07.html#updating-variables'),
    (7, $$How to Think Like a Computer Scientist (Python 3): The while statement$$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-while-statement'),
    (8, $$How to Think Like a Computer Scientist (Python 3): Choosing between for and while$$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-collatz-3n-1-sequence')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('range-two-numbers', $card$In Python, which numbers does `range(a, b)` give?$card$, $card$From `a` up to, but not including, `b`.$card$, 'https://docs.python.org/3/tutorial/controlflow.html#tut-range'),
    ('accumulator-parts', $card$What are the three parts of adding up a total with a loop?$card$, $card$A starting value before the loop, an update inside it, and the result after it.$card$, 'https://allendowney.github.io/ThinkPython/chap07.html#looping-and-counting'),
    ('while-check', $card$When does a `while` loop check its condition?$card$, $card$Before every pass, never in the middle of one.$card$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-while-statement'),
    ('infinite-loop', $card$What makes a `while` loop run for ever?$card$, $card$Its condition never becomes false, for example because the body changes nothing in it.$card$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-while-statement'),
    ('while-never-runs', $card$When does the body of a `while` loop never run?$card$, $card$When its condition is false at the first check.$card$, 'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-while-statement')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('loop-repeats', 'range-stops-before-end', 'for-or-while', 'start-total-before-loop', 'condition-checked-between-passes');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'functions', 3, $$Functions$$, $note$A **function** is a group of lines with a name. Giving a group of lines a name makes a program easier to read. It also means that the lines are written once, however often they are needed, so a change is made in one place. And you can test each function by itself before you put the program together. [1]

### Defining and calling

```python
def show_welcome():
    print('Welcome')
    print('Please take a seat')

print('Start')
show_welcome()
show_welcome()
```

```text
Start
Welcome
Please take a seat
Welcome
Please take a seat
```

`def` starts the **definition**. After it come the function's name, a pair of brackets and a colon. The indented lines below are the function's **body**. [2]

A definition does not run the body. It only makes the function known, which is why `Start` is printed first. The body runs when the function is **called**: its name is written with brackets after it. At a call, the program jumps to the body, runs it, and comes back to where it was. [3] Here that happens twice. Without the last two lines, only `Start` would appear. `print` is a function too, one that comes with Python, and you call it in the same way. [2]

### Passing values in

```python
def show_left(had, used):
    print(had - used)

show_left(20, 14)
show_left(10, 3)
```

```text
6
7
```

`had` and `used` are **parameters**: names in the definition that stand for values still to come. The values in a call, such as 20 and 14, are **arguments**. [5] During the first call, `had` refers to 20 and `used` to 14, as if the body began with two assignments. [4] So one function works for many values.

### Getting a value back

`print` only shows a value to a person. To hand a value back to the program, a function uses `return`. [6]

```python
def left(had, used):
    return had - used

boxes = left(20, 14)
print(boxes * 2)
```

```text
12
```

The call `left(20, 14)` has the value 6, so `boxes` refers to 6 and the rest of the program can use it. [6] A `return` also ends the function at once. [8]

**The usual mistake** is to print where you should return. Call the earlier function `show_left` in the same way:

```python
def show_left(had, used):
    print(had - used)

boxes = show_left(20, 14)
print(boxes)
```

```text
6
None
```

The 6 comes from the `print` inside the function. But the function has no `return`, so it hands back `None`, a special value that Python uses when there is no result. [7] The number 6 was shown and then lost: `boxes` refers to `None`, and `boxes * 2` would be an error.

### Names inside a function are its own

```python
count = 1

def change():
    count = 50
    print(count)

change()
print(count)
```

```text
50
1
```

A variable that is assigned inside a function is **local**. It belongs to that function, and it is gone when the function ends. [9] Parameters are local too. [9] So this program has two variables called `count`. The function made its own and set it to 50, and the one outside still refers to 1. In Python, an assignment inside a function makes a local variable unless you say otherwise with the word `global`. [10]

This protects you: giving a variable a value inside a function does not change a variable of the same name outside it. [10] If the rest of the program needs a result, return it.$note$
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Think Python, 3rd edition: Why functions?$$, 'https://allendowney.github.io/ThinkPython/chap03.html#why-functions'),
    (2, $$Think Python, 3rd edition: Defining new functions$$, 'https://allendowney.github.io/ThinkPython/chap03.html#defining-new-functions'),
    (3, $$How to Think Like a Computer Scientist (Python 3): Flow of execution$$, 'https://openbookproject.net/thinkcs/python/english3e/functions.html#flow-of-execution'),
    (4, $$Think Python, 3rd edition: Parameters$$, 'https://allendowney.github.io/ThinkPython/chap03.html#parameters'),
    (5, $$Python documentation: What is the difference between arguments and parameters?$$, 'https://docs.python.org/3/faq/programming.html#faq-argument-vs-parameter'),
    (6, $$Think Python, 3rd edition: Some functions have return values$$, 'https://allendowney.github.io/ThinkPython/chap06.html#some-functions-have-return-values'),
    (7, $$Think Python, 3rd edition: And some have None$$, 'https://allendowney.github.io/ThinkPython/chap06.html#and-some-have-none'),
    (8, $$Think Python, 3rd edition: Return values and conditionals$$, 'https://allendowney.github.io/ThinkPython/chap06.html#return-values-and-conditionals'),
    (9, $$Think Python, 3rd edition: Variables and parameters are local$$, 'https://allendowney.github.io/ThinkPython/chap03.html#variables-and-parameters-are-local'),
    (10, $$Python documentation: What are the rules for local and global variables in Python?$$, 'https://docs.python.org/3/faq/programming.html#what-are-the-rules-for-local-and-global-variables-in-python')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('calling-a-function', $card$What happens when a function is called?$card$, $card$The program jumps to its body, runs it, and comes back to where it was.$card$, 'https://openbookproject.net/thinkcs/python/english3e/functions.html#flow-of-execution'),
    ('parameter-during-call', $card$What does a parameter refer to during a call?$card$, $card$The value of the argument that was passed for it.$card$, 'https://allendowney.github.io/ThinkPython/chap03.html#parameters'),
    ('after-a-return', $card$What happens to the lines of a function after a `return` that has run?$card$, $card$They do not run, because the function ends at once.$card$, 'https://allendowney.github.io/ThinkPython/chap06.html#return-values-and-conditionals'),
    ('no-return', $card$What does a Python function give back if it has no `return`?$card$, $card$`None`.$card$, 'https://allendowney.github.io/ThinkPython/chap06.html#and-some-have-none'),
    ('life-of-local-variable', $card$How long does a local variable exist?$card$, $card$Only while its function runs.$card$, 'https://allendowney.github.io/ThinkPython/chap03.html#variables-and-parameters-are-local')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('why-functions', 'defining-does-not-run', 'parameter-and-argument', 'print-is-not-return', 'local-variable');

WITH s AS (
  INSERT INTO note_sections (topic_id, key, position, title, body)
  SELECT id, 'lists-dictionaries', 4, $$Lists and dictionaries$$, $note$A program often works with many values that belong together. A variable for each would be clumsy. Lists and dictionaries hold many values under one name.

### Lists

A **list** holds values in order, between square brackets. [1] To get one item, write its position, the **index**, in square brackets after the name.

```python
scores = [31, 45, 28, 50]
print(scores[0])
print(scores[3])
print(len(scores))
```

```text
31
50
4
```

The index says how far an item is from the start, so the first item has index 0. [2] [3]

| Index | 0 | 1 | 2 | 3 |
| --- | --- | --- | --- | --- |
| Item | 31 | 45 | 28 | 50 |

`len` gives the number of items. [1] There are 4, but the last index is 3, because the counting starts at 0. The last index is always one less than the length. **The usual mistake** is to write `scores[4]`, which stops the program with an error. `scores[-1]` also gives the last item, because negative indices count back from the end. [2] [3]

A `for` loop goes through the items in order: in `for s in scores:`, `s` refers to one item at each pass. [4]

### Changing a list

An index on the left of `=` replaces an item. [2] `append` adds an item at the end. It is written after the name of the list, with a dot. [5]

```python
scores = [31, 45, 28, 50]
scores[2] = 35
scores.append(60)
print(scores)
```

```text
[31, 45, 35, 50, 60]
```

You can read the **characters** of a string, such as its letters, digits and spaces, by index too: if `colour` is `'green'`, then `colour[0]` is `'g'`. [3] But a string cannot be changed. `colour[0] = 'G'` stops the program with an error. Instead, make a new string and assign it: `colour = 'Green'`. [6]

### Two names for one list

Assigning a list to a second variable does not make a second list. [7]

```python
monday = ['bread', 'milk']
tuesday = monday
tuesday[0] = 'rice'
print(monday)
```

```text
['rice', 'milk']
```

There is only one list here, with two names. `'rice'` was put into it under the name `tuesday`, and it is there when you read the list under the name `monday`. [8] This differs from giving a variable a new value: `tuesday = ['rice']` would make `tuesday` refer to another list and leave `monday` alone.

For a separate list, ask for a copy: `tuesday = list(monday)`. [9]

### Dictionaries

In a list, you find a value by its position. In a **dictionary**, you find it by a **key**, such as a string. A dictionary is written between curly brackets, with commas between its entries. [11] Each entry joins a key to a value, with a colon between them. [10]

```python
stock = {'apple': 12, 'pear': 5}
print(stock['pear'])
stock['plum'] = 9
stock['apple'] = 11
print(stock)
```

```text
5
{'apple': 11, 'pear': 5, 'plum': 9}
```

`stock['pear']` looks up the key `'pear'` and gives its value. Assigning to a new key adds an entry. Assigning to a key that is already there replaces its value, because each key occurs only once. Asking for a key that is not there is an error. [10] [11]

A lookup goes one way, from key to value. `stock[5]` does not find the pear, because 5 is a value here and not a key. So make the thing you will know into the key, and the thing you want to find into the value.

### Which one to use

- Use a list when you find items by position, or go through all of them. [2] [4]
- Use a dictionary when you look things up by name or by some other key. A list cannot take you from a word to its value. [10]

To practise, try the exercises at the end of the chapter on lists in *Think Python*, the book that these notes mostly follow. [12]$note$
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id, topic_id
), sources AS (
  INSERT INTO note_sources (section_id, number, title, url)
  SELECT s.id, v.number, v.title, v.url
  FROM s CROSS JOIN (VALUES
    (1, $$Think Python, 3rd edition: A list is a sequence$$, 'https://allendowney.github.io/ThinkPython/chap09.html#a-list-is-a-sequence'),
    (2, $$Think Python, 3rd edition: Lists are mutable$$, 'https://allendowney.github.io/ThinkPython/chap09.html#lists-are-mutable'),
    (3, $$Think Python, 3rd edition: A string is a sequence$$, 'https://allendowney.github.io/ThinkPython/chap08.html#a-string-is-a-sequence'),
    (4, $$Think Python, 3rd edition: Looping through a list$$, 'https://allendowney.github.io/ThinkPython/chap09.html#looping-through-a-list'),
    (5, $$Think Python, 3rd edition: List methods$$, 'https://allendowney.github.io/ThinkPython/chap09.html#list-methods'),
    (6, $$Think Python, 3rd edition: Strings are immutable$$, 'https://allendowney.github.io/ThinkPython/chap08.html#strings-are-immutable'),
    (7, $$Python documentation: Lists$$, 'https://docs.python.org/3/tutorial/introduction.html#tut-lists'),
    (8, $$Think Python, 3rd edition: Aliasing$$, 'https://allendowney.github.io/ThinkPython/chap09.html#aliasing'),
    (9, $$Think Python, 3rd edition: List slices$$, 'https://allendowney.github.io/ThinkPython/chap09.html#list-slices'),
    (10, $$Think Python, 3rd edition: A dictionary is a mapping$$, 'https://allendowney.github.io/ThinkPython/chap10.html#a-dictionary-is-a-mapping'),
    (11, $$Python documentation: Dictionaries$$, 'https://docs.python.org/3/tutorial/datastructures.html#tut-dictionaries'),
    (12, $$Think Python, 3rd edition: Exercises$$, 'https://allendowney.github.io/ThinkPython/chap09.html#exercises')
  ) AS v(number, title, url)
), cards AS (
  INSERT INTO flashcards (deck_id, section_id, key, managed, front, back, source, due_at)
  SELECT d.id, s.id, v.key, true, v.front, v.back, v.source, NULL
  FROM s JOIN decks d ON d.topic_id = s.topic_id CROSS JOIN (VALUES
    ('index-meaning', $card$Why does the first item of a Python list have index 0?$card$, $card$The index says how far an item is from the start.$card$, 'https://allendowney.github.io/ThinkPython/chap08.html#a-string-is-a-sequence'),
    ('negative-index', $card$In Python, what does the index -1 give?$card$, $card$The last item. Negative indices count back from the end.$card$, 'https://allendowney.github.io/ThinkPython/chap08.html#a-string-is-a-sequence'),
    ('replacing-a-dictionary-value', $card$What happens when you assign to a key that a dictionary already has?$card$, $card$The new value replaces the old one, because each key occurs only once.$card$, 'https://docs.python.org/3/tutorial/datastructures.html#tut-dictionaries'),
    ('copy-a-list', $card$In Python, how do you make a separate copy of the list `xs`?$card$, $card$`list(xs)`$card$, 'https://allendowney.github.io/ThinkPython/chap09.html#list-slices'),
    ('dictionary-lookup', $card$What does a dictionary lead from, and what does it lead to?$card$, $card$From a key to its value, not the other way round.$card$, 'https://allendowney.github.io/ThinkPython/chap10.html#a-dictionary-is-a-mapping')
  ) AS v(key, front, back, source)
)
UPDATE mc_questions q SET section_id = s.id FROM s
WHERE q.topic_id = s.topic_id AND q.key IN ('index-from-zero', 'list-or-dictionary', 'last-position', 'change-list-or-text', 'two-names-one-list');
