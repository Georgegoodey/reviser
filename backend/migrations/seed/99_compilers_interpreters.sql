INSERT INTO topics (slug, title, path, description) VALUES ('compilers-interpreters', $$Compilers and interpreters$$, ARRAY['Computer science', 'Compilers and verification'], $$How programs are translated and run: compilers, interpreters and just-in-time compilation, lexing and parsing, scope and type checking, intermediate representations, optimisation and what limits it, register allocation, calling conventions, linking, garbage collection, bootstrapping and macros.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lexer-output-is-tokens', 'easy',
         $$A compiler starts with a lexer, also called a scanner, and then a parser. What does the lexer hand to the parser?$$,
         $$The lexer groups characters into tokens, such as `min`, `123` or `(`, and usually drops spaces and comments. Working out how the tokens nest is the parser's job.$$,
         'https://craftinginterpreters.com/a-map-of-the-territory.html#parsing',
         ARRAY['lexing', 'parsing']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A tree that shows which expressions are inside which others$$, false),
  (1, $$A table that gives the type of every variable$$, false),
  (2, $$A flat sequence of tokens, such as names and operators$$, true),
  (3, $$A list of simple instructions for the processor$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'syntax-tree-drops-detail', 'easy',
         $$A parse tree has a node for every grammar rule that was used. How does an abstract syntax tree (AST) for the same code differ?$$,
         $$Many grammar rules exist only to make parsing work, for example to give `*` a higher precedence than `+`. Once the tree has the right shape, nodes for those rules add nothing.$$,
         'https://craftinginterpreters.com/representing-code.html#implementing-syntax-trees',
         ARRAY['parsing', 'syntax-trees']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It leaves out nodes that later stages do not need$$, true),
  (1, $$It adds a node for each space and comment$$, false),
  (2, $$It lists the tokens in order, without any nesting$$, false),
  (3, $$It holds the result of running each expression$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'compiler-inside-an-interpreter', 'easy',
         $$Compiling means translating code into another form. An interpreter takes source code and runs it at once. A tool takes source code, turns it into bytecode without showing it to the user, and runs that at once. What is the tool?$$,
         $$The two words do not exclude each other. The user runs a program straight from its source, which makes the tool an interpreter, and the step from source to bytecode is compiling. Many scripting languages work this way.$$,
         'https://craftinginterpreters.com/a-map-of-the-territory.html#compilers-and-interpreters',
         ARRAY['compilers', 'interpreters', 'bytecode']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only a compiler, as it translates the code first$$, false),
  (1, $$Only an interpreter, as it makes no machine code$$, false),
  (2, $$Neither of the two, as the bytecode stays hidden$$, false),
  (3, $$An interpreter that has a compiler inside it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constant-folding', 'easy',
         $$The source code says `day = 60 * 60 * 24`. The compiled program contains no multiplication and simply stores 86400. Which optimisation did this?$$,
         $$All the parts are known while compiling, so the compiler does the sum once and puts the result in the program. The program then has less to do each time it runs.$$,
         'https://craftinginterpreters.com/a-map-of-the-territory.html#optimization',
         ARRAY['optimisation', 'constant-folding']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Function inlining$$, false),
  (1, $$Constant folding$$, true),
  (2, $$Dead code elimination$$, false),
  (3, $$Register allocation$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'shared-intermediate-representation', 'easy',
         $$A front end reads one source language, and a back end writes code for one type of processor. Four languages must run on five types of processor, and all the compilers share one intermediate form of the code. How many of each part are needed?$$,
         $$Any front end can then be joined to any back end. Without the shared form, each of the 20 pairs of language and processor would need a compiler of its own.$$,
         'https://craftinginterpreters.com/a-map-of-the-territory.html#intermediate-representations',
         ARRAY['intermediate-representation', 'compiler-structure']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$4 front ends and 5 back ends$$, true),
  (1, $$20 front ends and 20 back ends$$, false),
  (2, $$1 front end and 5 back ends$$, false),
  (3, $$4 front ends and 1 back end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'basic-block-definition', 'easy',
         $$Compilers often split a function into basic blocks before they analyse it. What makes a sequence of instructions a basic block?$$,
         $$If the first instruction runs, the rest follow in order, which makes a block easy to analyse. The blocks are the nodes of the control flow graph, and the possible jumps between them are its edges.$$,
         'https://web.stanford.edu/class/archive/cs/cs143/cs143.1128/lectures/14/Slides14.pdf#page=37',
         ARRAY['basic-blocks', 'control-flow-graph']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The instructions can run in any order and give the same result$$, false),
  (1, $$The instructions are all inside the same loop of the function$$, false),
  (2, $$Control can enter only at the top and leave only at the bottom$$, true),
  (3, $$Each instruction uses only constants and local variables$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'static-versus-dynamic-type-checking', 'easy',
         $$What is the difference between static and dynamic type checking?$$,
         $$A static checker can report a type error on a line that has never been run. A dynamic one reports it only when that line runs with a value of the wrong type.$$,
         'https://craftinginterpreters.com/a-map-of-the-territory.html#static-analysis',
         ARRAY['type-checking', 'static-typing', 'dynamic-typing']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Static checks need every type to be written out, dynamic ones do not$$, false),
  (1, $$Static checks look at constants, dynamic ones look at variables$$, false),
  (2, $$Static checks cover numbers and text, dynamic ones cover objects$$, false),
  (3, $$Static checks happen before the program runs, dynamic ones as it runs$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'associativity-of-repeated-minus', 'easy',
         $$In most languages `10 - 4 - 3` means `(10 - 4) - 3`, not `10 - (4 - 3)`. Which property of the operator `-` says this?$$,
         $$Associativity settles how a row of the same operator is grouped. Precedence settles which of two different operators, such as `-` and `*`, is grouped first.$$,
         'https://craftinginterpreters.com/parsing-expressions.html#ambiguity-and-the-parsing-game',
         ARRAY['associativity', 'precedence', 'parsing']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is right-associative$$, false),
  (1, $$It is left-associative$$, true),
  (2, $$It has a low precedence$$, false),
  (3, $$It is commutative$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'longest-match-wins', 'medium',
         $$In some language `or` is a keyword. How does a lexer normally read the variable name `orchid`?$$,
         $$This rule is called longest match, or maximal munch. It is also why `<=` is read as one token and not as `<` followed by `=`.$$,
         'https://craftinginterpreters.com/scanning.html#reserved-words-and-identifiers',
         ARRAY['lexing', 'longest-match']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As the keyword `or`, and then the name `chid`$$, false),
  (1, $$As one name, as the longest possible match wins$$, true),
  (2, $$As an error, as a name may not begin with a keyword$$, false),
  (3, $$As both, and the parser keeps the reading that fits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dangling-else', 'medium',
         $$In a language with C-like syntax, `if (a) if (b) x(); else y();` could be read in two ways. Which reading do most languages choose?$$,
         $$So `y()` runs when `a` is true and `b` is false. This is known as the dangling else. Braces around the inner `if` give the other reading, but indentation makes no difference in such a language.$$,
         'https://craftinginterpreters.com/control-flow.html#conditional-execution',
         ARRAY['parsing', 'ambiguity', 'dangling-else']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The `else` belongs to the first `if`, which tests `a`$$, false),
  (1, $$The `else` belongs to both, so `y()` runs if either test fails$$, false),
  (2, $$The code is an error until braces are added$$, false),
  (3, $$The `else` belongs to the nearest `if`, which tests `b`$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'left-recursion-in-recursive-descent', 'medium',
         $$A simple recursive descent parser turns each grammar rule into a function that tries the rule's options in order, and calls the function of each rule it meets. What goes wrong with the rule `sum → sum "+" number | number`?$$,
         $$The first thing the rule mentions is itself, so the function calls itself before it has read any token, until the program runs out of stack. The usual cure is to write the rule as `number ( "+" number )*`, which becomes a loop.$$,
         'https://craftinginterpreters.com/parsing-expressions.html#the-parser-class',
         ARRAY['parsing', 'recursive-descent', 'left-recursion']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function for `sum` calls itself for ever and reads nothing$$, true),
  (1, $$The function for `sum` reads the `+` before the first number$$, false),
  (2, $$The parser accepts a `+` that has no number after it$$, false),
  (3, $$The parser needs a separate function for each number$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'lexical-scope-uses-the-definition', 'medium',
         $$A global variable `x` is 1. The function `g`, written outside any other function, prints `x`. The function `f` sets a local variable `x` to 3 and then calls `g`. With lexical (static) scope, what does `g` print?$$,
         $$With lexical scope, a function looks up names in the place where it is defined, so the program text alone settles which `x` is meant. With dynamic scope, which a few languages use, it looks at its caller, and `g` would print 3.$$,
         'https://web.stanford.edu/class/archive/cs/cs143/cs143.1128/handouts/180%20Semantic%20Analysis.pdf#page=13',
         ARRAY['scope', 'name-resolution']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$3, as names are looked up from where `g` is called$$, false),
  (1, $$3, as a local variable always hides a global one$$, false),
  (2, $$1, as names are looked up from where `g` is written$$, true),
  (3, $$1, as a function can use only global variables$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'inlining-opens-other-optimisations', 'medium',
         $$Inlining replaces a function call with a copy of the function's body. What does this often make possible, beyond saving the cost of the call?$$,
         $$For example, a constant passed as an argument is now visible inside the body, so sums can be done in advance and whole branches may disappear. Inlining is still not sure to make a program faster, as the copies can make the code larger.$$,
         'https://diveintosystems.org/book/C12-CodeOpt/loops_functions.html#_function_inlining',
         ARRAY['optimisation', 'inlining']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function can be changed later without compiling its callers again$$, false),
  (1, $$The body stays in one place in memory, so it is loaded only once$$, false),
  (2, $$The arguments no longer need to have the right types$$, false),
  (3, $$The body can now be optimised together with the code around it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'calling-convention-is-a-contract', 'medium',
         $$Two files are compiled separately, perhaps by different compilers, and then linked. A function in one calls a function in the other. Why must both sides follow the same calling convention?$$,
         $$The two files are compiled apart, so neither side can see where the other puts things. The calling convention is part of a wider agreement, the application binary interface (ABI), which also covers matters such as the size and layout of data.$$,
         'https://gcc.gnu.org/onlinedocs/gcc/Compatibility.html',
         ARRAY['calling-conventions', 'stack-frames']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They must agree on where arguments and results are placed$$, true),
  (1, $$They must agree on the names of the local variables$$, false),
  (2, $$They must agree on the optimisations that were applied to each file$$, false),
  (3, $$They must agree on the order in which the files are linked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reuse-a-repeated-calculation', 'medium',
         $$A program works out `a * b`, keeps the result, and later works out `a * b` again. When may a compiler use the kept result and skip the second multiplication?$$,
         $$This is called common subexpression elimination. If `a` or `b` has a new value, the kept result is out of date. A write through a pointer also counts, unless the compiler can prove that it does not touch them.$$,
         'https://web.stanford.edu/class/archive/cs/cs143/cs143.1128/lectures/14/Slides14.pdf#page=62',
         ARRAY['optimisation', 'common-subexpressions']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When both calculations are in the same function$$, false),
  (1, $$When `a` and `b` cannot have changed in between$$, true),
  (2, $$When `a` and `b` are variables of the same type$$, false),
  (3, $$When both results go into the same variable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fixing-a-linked-library', 'medium',
         $$A security bug is fixed in a library that many programs use, and nothing else about the library changes. Which programs must be rebuilt to get the fix?$$,
         $$Static linking puts the library code into the program's own file when it is built. A dynamically linked program loads the library when it runs, so replacing the one shared library file is enough.$$,
         'https://learn.microsoft.com/en-us/windows/win32/dlls/advantages-of-dynamic-linking',
         ARRAY['linking', 'static-linking', 'dynamic-linking']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Dynamically linked ones, as each holds its own copy of the library code$$, false),
  (1, $$Both kinds, as linking always copies the library code$$, false),
  (2, $$Statically linked ones, as each holds its own copy of the library code$$, true),
  (3, $$Neither kind, as library code is always loaded at run time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'moving-a-self-compiled-compiler', 'medium',
         $$A compiler is written in the language that it compiles, and it runs on processor A. Processor B has no compiler for the language and cannot run A's machine code. Which plan gets the compiler running on B?$$,
         $$On A, the changed compiler acts as a cross-compiler: it runs on one machine and makes code for another. Given its own source code, it makes a compiler that runs on B and makes code for B.$$,
         'https://www.cl.cam.ac.uk/teaching/2526/CompConstr/lecture-16-slides.pdf#page=19',
         ARRAY['bootstrapping', 'cross-compilation']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Teach it to make code for B, then use it on A to compile itself$$, true),
  (1, $$Send its source code to B, and let it compile itself there$$, false),
  (2, $$Compile it on A as usual, then link the result again on B$$, false),
  (3, $$Copy its machine code from A to B, then compile it again there$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'phi-node-merges-values', 'hard',
         $$In static single assignment (SSA) form, each variable is assigned at only one place in the code. An `if` sets `x` to 1 in one branch and to 2 in the other. How does SSA form give the value of `x` after the branches join?$$,
         $$The two assignments become two variables, such as `x1` and `x2`, and the phi node defines a third, `x3`. The benefit is that every use of a variable points to exactly one definition.$$,
         'https://www.cs.cornell.edu/courses/cs6120/2020fa/lesson/5/#ph-nodes',
         ARRAY['ssa', 'intermediate-representation']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The assignment that comes last in the text replaces the other$$, false),
  (1, $$A phi node takes the value from the branch that was run$$, true),
  (2, $$Both branches write to one shared variable, which SSA allows at joins$$, false),
  (3, $$The `if` is run a second time to find out which value to use$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hoisting-out-of-a-loop-can-be-unsafe', 'hard',
         $$In a loop, `a / b` has the same value on every pass, so a compiler wants to compute it once, just before the loop. Dividing by zero stops the program. When could this change what the program does?$$,
         $$The original program would skip the loop and never divide, but the new one would crash. Before moving code, a compiler must know that it would have run anyway or that running it can do no harm.$$,
         'https://www.cs.cornell.edu/courses/cs6120/2020fa/lesson/5/#loop-invariant-code-motion-licm',
         ARRAY['optimisation', 'loop-invariant-code']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When the loop runs twice or more and `b` is not 0$$, false),
  (1, $$When the result is used more than once in each pass$$, false),
  (2, $$When the loop counter is not used in the division$$, false),
  (3, $$When the loop may run zero times and `b` may be 0$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'aliasing-blocks-optimisation', 'hard',
         $$A function gets two pointers to integers, `p` and `q`. It runs `*p = 1; *q = 2; return *p;`. Why can a compiler that knows nothing else about the pointers not replace the last step with `return 1`?$$,
         $$Two pointers to the same place are called aliases. Compilers do alias analysis to prove that pointers differ, and when they cannot prove it they must assume the worst.$$,
         'https://www.cs.cornell.edu/courses/cs6120/2020fa/lesson/9/#motivation',
         ARRAY['optimisation', 'aliasing', 'pointers']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The write to `*q` may make `p` point somewhere else$$, false),
  (1, $$Writes through pointers may be carried out in any order$$, false),
  (2, $$`p` and `q` may point to the same place, which now holds 2$$, true),
  (3, $$A value read through a pointer is not known until the function ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undefined-behaviour-removes-a-check', 'hard',
         $$In C, reading through a null pointer is undefined behaviour, which means that the language promises nothing about the program. A function reads `*p` and then tests whether `p` is null. Why may a compiler delete the test?$$,
         $$Compilers may assume that undefined behaviour never happens. Here that assumption makes the test always false, so a safety check that comes too late can vanish.$$,
         'https://blog.llvm.org/2011/05/what-every-c-programmer-should-know_14.html',
         ARRAY['undefined-behaviour', 'optimisation']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$After the read, it may assume that `p` is not null, so the test is false$$, true),
  (1, $$After the read, a null `p` is sure to have stopped the program$$, false),
  (2, $$The test has no effect, as C cannot compare a pointer with null$$, false),
  (3, $$The test costs time, and C lets compilers drop any check that is slow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'old-objects-pointing-to-young', 'hard',
         $$A generational garbage collector often examines only the young objects, as most of those soon become garbage. Why must it also know which old objects point to young ones?$$,
         $$The collector treats those pointers as extra starting points. It keeps a list of them, often called a remembered set, so that it need not search all the old objects each time.$$,
         'https://dev.realworldocaml.org/garbage-collector.html#inter-generational-pointers',
         ARRAY['garbage-collection', 'generational-collection']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An old object must be freed as soon as a young one it points to is freed$$, false),
  (1, $$A young object counts as old once an old one points to it$$, false),
  (2, $$An old object is copied each time the young ones are examined$$, false),
  (3, $$A young object may be reachable only through an old one$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'jit-guard-fails-and-deoptimises', 'hard',
         $$A just-in-time (JIT) compiler has seen only whole numbers passed to a function, so it makes fast machine code that works only for whole numbers. In a well-designed JIT, what happens when text is passed later?$$,
         $$The compiler may bet on what it has seen so far, as long as cheap checks, called guards, catch the cases where the bet is wrong. Going back to the general code, often an interpreter, is called deoptimisation.$$,
         'https://www.cs.cornell.edu/courses/cs6120/2020fa/lesson/11/#anatomy-of-a-jit',
         ARRAY['jit-compilation', 'deoptimisation']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The program stops with a type error, as the function is now fixed$$, false),
  (1, $$A check in the fast code fails, and slower general code takes over$$, true),
  (2, $$The fast code runs and treats the bits of the text as a whole number$$, false),
  (3, $$The text is first turned into a whole number, so that the fast code fits$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hygienic-macros-avoid-capture', 'hard',
         $$A macro is replaced by other code before the program is compiled. The code for one macro declares its own variable `t`. A programmer passes it an expression that uses a different variable, also named `t`. What does a hygienic macro system ensure?$$,
         $$Without hygiene, the macro's `t` would capture the programmer's `t`, and the expression would silently use the wrong variable. Macros that only paste text, as in C, have this problem.$$,
         'https://docs.racket-lang.org/guide/pattern-macros.html#%28part._.Lexical_.Scope%29',
         ARRAY['macros', 'hygiene', 'scope']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The macro is refused, as the name `t` is already in use$$, false),
  (1, $$The two become one, so that they always have the same value$$, false),
  (2, $$The two stay separate, as if they had different names$$, true),
  (3, $$The programmer's `t` is hidden until the macro's code ends$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sharing-a-register', 'hard',
         $$A function has more local variables than the processor has registers. When can two of its variables use the same register, with neither ever being saved to memory?$$,
         $$A register can hold one value after another. What counts is the stretch of code in which a variable's value is still needed, not where the variable is declared.$$,
         'https://web.stanford.edu/class/archive/cs/cs143/cs143.1128/lectures/17/Slides17.pdf#page=131',
         ARRAY['register-allocation', 'liveness']
  FROM topics WHERE slug = 'compilers-interpreters'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When they never appear in the same expression$$, false),
  (1, $$When their values are never needed at the same time$$, true),
  (2, $$When they have the same type and the same size$$, false),
  (3, $$When they are declared in the same block of code$$, false)
) AS v(position, text, is_correct);
