INSERT INTO topics (slug, title, path, description) VALUES ('programming-basics', $$Programming basics: values, decisions, loops and functions$$, ARRAY['Programming', 'Programming basics'], $$The ideas that every program is built from: values, variables, decisions, loops, functions, lists and dictionaries. It uses Python 3 and starts from nothing.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'variable-is-a-name', 'easy',
         $$What is a variable in a program?$$,
         $$A variable is a name, and the value it refers to can be a number, some text or something else. The program uses the name to get the value.$$,
         'https://allendowney.github.io/ThinkPython/chap02.html#variables',
         ARRAY['variables']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A value that changes by itself over time$$, false),
  (1, $$A line that prints a value$$, false),
  (2, $$A name that refers to a value$$, true),
  (3, $$A kind of value, such as text or whole number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'digits-in-quotes', 'easy',
         $$A Python program contains both `42` and `'42'`. How do they differ?$$,
         $$Quotation marks make a string, which is text, even when every character is a digit. Python can do arithmetic with `42`, but `'42' / 2` is an error.$$,
         'https://allendowney.github.io/ThinkPython/chap01.html#values-and-types',
         ARRAY['types', 'strings']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`42` is a number, and `'42'` is text$$, true),
  (1, $$They are two ways to write one number$$, false),
  (2, $$`42` is exact, and `'42'` is rounded$$, false),
  (3, $$`42` is a value, and `'42'` is a variable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'assignment-is-not-equation', 'medium',
         $$`total` refers to a number. As an equation, `total = total + 1` could never be true. What does it tell the computer to do?$$,
         $$In Python, `=` is an instruction, not a claim. The right side is worked out first, with the current value of `total`, and then `total` is made to refer to the result.$$,
         'https://allendowney.github.io/ThinkPython/chap07.html#updating-variables',
         ARRAY['assignment', 'variables']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Check whether `total` and `total + 1` have the same value$$, false),
  (1, $$Add 1 to `total` every time that it is used from now on$$, false),
  (2, $$Look for a value of `total` that makes both sides equal$$, false),
  (3, $$Add 1 to the current value, and make `total` refer to the result$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'copied-value-stays', 'hard',
         $$A Python program runs these three lines in order: `price = 10`, `cost = price * 2`, `price = 50`. What is the value of `cost` afterwards?$$,
         $$`price * 2` is worked out once, when its line runs, and `cost` refers to the result, 20. Giving `price` a new value later does not run that line again.$$,
         'https://openbookproject.net/thinkcs/python/english3e/iteration.html#assignment',
         ARRAY['assignment', 'variables']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$100, because `cost` follows each change to `price`$$, false),
  (1, $$20, because `cost` was worked out when its line ran$$, true),
  (2, $$50, because the last line gives both the same value$$, false),
  (3, $$Nothing, because the price it was made from is gone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'decimal-fractions-approximate', 'hard',
         $$In Python, `0.1 + 0.2 == 0.3` asks whether the two sides are equal, and the answer is `False`. Why?$$,
         $$These numbers are stored in base 2 (only the digits 0 and 1), with a limited number of digits, and 0.1, 0.2 and 0.3 have no exact form there. The sum of two near values need not be the near value that is stored for 0.3.$$,
         'https://docs.python.org/3/tutorial/floatingpoint.html#tut-fp-issues',
         ARRAY['floating-point', 'types']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The stored numbers are only very close to 0.1, 0.2 and 0.3$$, true),
  (1, $$`==` compares how the numbers are written, not their values$$, false),
  (2, $$`==` can compare whole numbers, but not decimal numbers$$, false),
  (3, $$Python shortens the sum of two decimals to a whole number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'if-runs-when-true', 'easy',
         $$An `if` statement has a condition and an indented block of code, and no `else`. When does the block run?$$,
         $$The condition is checked when the program reaches the `if`. If it is true, the block runs once. If it is false, the program skips the block and goes on.$$,
         'https://allendowney.github.io/ThinkPython/chap05.html#if-statements',
         ARRAY['conditions', 'if']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Again and again, for as long as the condition stays true$$, false),
  (1, $$Later on, at the moment when the condition becomes true$$, false),
  (2, $$Once, if the condition is true when the program gets there$$, true),
  (3, $$Always, but it stops early if the condition is false$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'equals-sign-doubled', 'easy',
         $$What is the difference between `=` and `==` in Python?$$,
         $$`x = 5` makes `x` refer to 5. `x == 5` is a question about `x`, and its value is `True` or `False`.$$,
         'https://allendowney.github.io/ThinkPython/chap05.html#boolean-expressions',
         ARRAY['comparison', 'assignment']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`=` compares two values, and `==` stores a value in a variable$$, false),
  (1, $$`=` is used with numbers, and `==` is used with text$$, false),
  (2, $$`=` means nearly equal, and `==` means exactly equal$$, false),
  (3, $$`=` gives a variable a value, and `==` compares two values$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'first-true-branch', 'medium',
         $$One chain has an `if`, two `elif` branches and an `else`. The condition of the `if` is false, and the conditions of both `elif` branches are true. What runs?$$,
         $$The conditions are checked in order. The first one that is true decides: its branch runs and the chain ends, so the second `elif` is not even checked.$$,
         'https://allendowney.github.io/ThinkPython/chap05.html#chained-conditionals',
         ARRAY['elif', 'conditions']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the second `elif` branch$$, false),
  (1, $$Only the first `elif` branch$$, true),
  (2, $$Both `elif` branches$$, false),
  (3, $$Both `elif` branches, and then the `else`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'refuse-when-either-fails', 'hard',
         $$A ride lets a visitor on only when `height >= 120 and age >= 8`. Which condition is true for exactly the visitors that it turns away?$$,
         $$`and` needs both parts to be true, so one failure is enough to be turned away. The opposite of `A and B` is therefore `not A or not B`, and the opposite of `>=` is `<`.$$,
         'https://openbookproject.net/thinkcs/python/english3e/conditionals.html#logical-opposites',
         ARRAY['logical-operators', 'conditions']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`height < 120 or age < 8`$$, true),
  (1, $$`height < 120 and age < 8`$$, false),
  (2, $$`height <= 120 or age <= 8`$$, false),
  (3, $$`height <= 120 and age <= 8`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'branch-order-hides', 'hard',
         $$A chain starts with `if score >= 50`, which prints 'pass'. Its next branch is `elif score >= 80`, which prints 'distinction'. What does it print for a score of 80 or more?$$,
         $$Every score that is at least 80 is also at least 50, so the first branch always takes it and the chain ends. The narrower check has to come first.$$,
         'https://openbookproject.net/thinkcs/python/english3e/conditionals.html#chained-conditionals',
         ARRAY['elif', 'order']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only 'distinction', because the stricter check wins$$, false),
  (1, $$Only 'pass', because the first check already accepts it$$, true),
  (2, $$Both words, because both of the conditions are true$$, false),
  (3, $$Nothing, because the two true conditions conflict$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'loop-repeats', 'easy',
         $$What does a loop let a program do?$$,
         $$A loop goes back to its start and runs its body again, usually with a new value each time. You write the lines once, however often they run.$$,
         'https://allendowney.github.io/ThinkPython/chap03.html#repetition',
         ARRAY['loops']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Choose which one of several blocks to run$$, false),
  (1, $$Give some lines of code a name for later use$$, false),
  (2, $$Run the same lines of code several times$$, true),
  (3, $$Skip lines of code with mistakes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'range-stops-before-end', 'medium',
         $$In Python, the loop `for i in range(6)` runs its body once for each number that `range(6)` gives. Which numbers does `i` go through?$$,
         $$`range(6)` starts at 0 and stops before 6. That makes six numbers, and 6 itself is not one of them.$$,
         'https://docs.python.org/3/tutorial/controlflow.html#tut-range',
         ARRAY['loops', 'range']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$1, 2, 3, 4, 5, 6$$, false),
  (1, $$0, 1, 2, 3, 4, 5, 6$$, false),
  (2, $$1, 2, 3, 4, 5$$, false),
  (3, $$0, 1, 2, 3, 4, 5$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'for-or-while', 'medium',
         $$Which of these tasks suits a `while` loop better than a `for` loop?$$,
         $$Nobody can say beforehand how many tries the user will need, so the loop has to go on for as long as a condition holds. In the other tasks, the number of passes is known before the loop starts.$$,
         'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-collatz-3n-1-sequence',
         ARRAY['loops', 'while']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Printing every name on a list of guests$$, false),
  (1, $$Asking for a password until it is correct$$, true),
  (2, $$Adding up the numbers from 1 to 100$$, false),
  (3, $$Drawing the same star exactly ten times$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'start-total-before-loop', 'medium',
         $$A loop goes through a list of prices. By mistake, `total = 0` is the first line inside the loop, not a line before it. The next line adds the price to `total`. The list is not empty. What is `total` after the loop?$$,
         $$Each pass sets `total` back to 0 before it adds a price, so everything from earlier passes is lost. Only the price from the last pass is left. The starting value belongs before the loop.$$,
         'https://allendowney.github.io/ThinkPython/chap07.html#looping-and-counting',
         ARRAY['loops', 'accumulator']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The last price$$, true),
  (1, $$The first price$$, false),
  (2, $$The sum of all the prices$$, false),
  (3, $$0, whatever the prices are$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'condition-checked-between-passes', 'hard',
         $$`n` starts at 7. The body of `while n < 10` first adds 4 to `n` and then prints `n`. What is printed?$$,
         $$7 is less than 10, so the body runs to its end: `n` becomes 11 and is printed. The condition is checked again only before the next pass, and then the loop ends.$$,
         'https://openbookproject.net/thinkcs/python/english3e/iteration.html#the-while-statement',
         ARRAY['loops', 'while']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, because the loop stops when `n` passes 10$$, false),
  (1, $$7, because it is the last value that is less than 10$$, false),
  (2, $$11 and 15, because one more pass runs after the limit$$, false),
  (3, $$11, because a pass that has started runs to its end$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'why-functions', 'easy',
         $$A program needs the same ten lines of code in five places. What do you gain by putting them in a function and calling it five times?$$,
         $$The lines exist once, so a correction or a change is made once. With five copies, you have to find and change each of them.$$,
         'https://allendowney.github.io/ThinkPython/chap03.html#why-functions',
         ARRAY['functions']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The ten lines run five times faster$$, false),
  (1, $$The ten lines can no longer hold mistakes$$, false),
  (2, $$A later change is made in one place$$, true),
  (3, $$The five places run at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'defining-does-not-run', 'easy',
         $$The body of a Python function prints a message. The program defines the function with `def`, but never calls it. What does the program show?$$,
         $$A definition only creates the function. The lines in its body do not run until the function is called, and here that never happens.$$,
         'https://openbookproject.net/thinkcs/python/english3e/functions.html#flow-of-execution',
         ARRAY['functions', 'calls']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Nothing, because only a call runs the body$$, true),
  (1, $$The message, when Python reads the definition$$, false),
  (2, $$The message, when the program ends$$, false),
  (3, $$An error, because a function has to be called$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parameter-and-argument', 'medium',
         $$A function starts with `def greet(name):` and is used with `greet('Ada')`. Which part is the parameter, and which is the argument?$$,
         $$A parameter is a name in the definition of a function. An argument is the value that a call passes to it. During this call, `name` refers to `'Ada'`.$$,
         'https://docs.python.org/3/faq/programming.html#faq-argument-vs-parameter',
         ARRAY['functions', 'parameters']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`'Ada'` is the parameter, and `name` is the argument$$, false),
  (1, $$`name` is the parameter, and `'Ada'` is the argument$$, true),
  (2, $$`greet` is the parameter, and `name` is the argument$$, false),
  (3, $$Both `name` and `'Ada'` are parameters$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'print-is-not-return', 'hard',
         $$The body of a Python function `area(w, h)` is only `print(w * h)`. The program runs `a = area(3, 4)`. `None` is Python's word for 'no value'. What happens?$$,
         $$`print` shows a value on the screen, but does not hand it back to the caller. A function that ends without `return` gives back `None`. With `return w * h`, `a` would be 12.$$,
         'https://allendowney.github.io/ThinkPython/chap06.html#and-some-have-none',
         ARRAY['functions', 'return']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$12 is shown, and `a` is 12$$, false),
  (1, $$Nothing is shown, and `a` is 12$$, false),
  (2, $$12 is shown, and `a` is `None`$$, true),
  (3, $$Nothing is shown, and `a` is `None`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'local-variable', 'hard',
         $$A Python program sets `total = 5`. Then it calls a function whose whole body is `total = 100`. Then it prints `total`. What is printed?$$,
         $$A variable that is assigned inside a function is local to it. The function sets its own `total`, which is gone when the function ends, and the outer `total` still refers to 5.$$,
         'https://docs.python.org/3/faq/programming.html#what-are-the-rules-for-local-and-global-variables-in-python',
         ARRAY['functions', 'scope']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$100, because the function ran after `total = 5`$$, false),
  (1, $$105, because the function adds to the outer value$$, false),
  (2, $$An error, because the names clash$$, false),
  (3, $$5, because the function has its own `total`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'index-from-zero', 'easy',
         $$In Python, `days = ['Mon', 'Tue', 'Wed']`. What is `days[1]`?$$,
         $$Positions in a list are counted from 0. `days[0]` is `'Mon'`, so `days[1]` is the second item.$$,
         'https://allendowney.github.io/ThinkPython/chap09.html#lists-are-mutable',
         ARRAY['lists', 'index']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`'Mon'`$$, false),
  (1, $$`'Tue'`$$, true),
  (2, $$`'Wed'`$$, false),
  (3, $$`['Mon']`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'list-or-dictionary', 'medium',
         $$A program keeps the phone numbers of 200 people. Which way of storing them lets it go straight from a name to that person's number?$$,
         $$A dictionary leads from a key to its value, so the names must be the keys. A list leads only from a position to an item, and the program does not know a person's position.$$,
         'https://allendowney.github.io/ThinkPython/chap10.html#a-dictionary-is-a-mapping',
         ARRAY['dictionaries', 'lists']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A dictionary with the names as keys$$, true),
  (1, $$A dictionary with the numbers as keys$$, false),
  (2, $$An alphabetical list of the names$$, false),
  (3, $$A list of the numbers, in order of name$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'last-position', 'medium',
         $$A Python list `xs` holds `n` items, and `n` is at least 1. Which index gives its last item?$$,
         $$The first index is 0, so `n` items have the indices 0 to `n - 1`. `xs[n]` is one step past the end and gives an error.$$,
         'https://docs.python.org/3/tutorial/controlflow.html#tut-range',
         ARRAY['lists', 'index']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`n`$$, false),
  (1, $$`n + 1`$$, false),
  (2, $$`n - 1`$$, true),
  (3, $$`n - 2`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'change-list-or-text', 'medium',
         $$In Python, `letters` is the list `['c', 'a', 't']` and `word` is the string `'cat'`. You try `letters[0] = 'b'` and, separately, `word[0] = 'b'`. What happens?$$,
         $$A list can be changed in place, but a string cannot. To get `'bat'`, you make a new string.$$,
         'https://docs.python.org/3/tutorial/introduction.html#tut-lists',
         ARRAY['lists', 'strings']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The string changes, and the list gives an error$$, false),
  (1, $$Both of them change, because both hold letters$$, false),
  (2, $$Both give an error, because neither can change$$, false),
  (3, $$The list changes, and the string gives an error$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-names-one-list', 'hard',
         $$In Python, `a` refers to a list of two items. The program runs `b = a` and then `b.append(5)`, which adds 5 to the end of the list. How many items does `a` have now?$$,
         $$`b = a` does not copy the list. It gives the same list a second name, so a change made through `b` is also seen through `a`.$$,
         'https://allendowney.github.io/ThinkPython/chap09.html#aliasing',
         ARRAY['lists', 'aliasing']
  FROM topics WHERE slug = 'programming-basics'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Three, because both names refer to one list$$, true),
  (1, $$Two, because `b` is a separate copy$$, false),
  (2, $$Two, because `append` was used on `b`, not on `a`$$, false),
  (3, $$None, because `b = a` moved the list over to `b`$$, false)
) AS v(position, text, is_correct);
