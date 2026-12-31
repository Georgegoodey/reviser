INSERT INTO topics (slug, title, path, description) VALUES ('formal-verification', $$Formal verification: specifications, models and proofs$$, ARRAY['Computer science', 'Compilers and verification'], $$Showing that software does what it should: testing and proof, specifications and refinement, preconditions and postconditions, loop invariants and termination, model checking, safety, liveness and fairness, temporal logic, static analysis and false alarms, symbolic execution, SMT solvers, separation logic and verified compilers.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'testing-cannot-show-absence', 'easy',
         $$A program has far too many possible inputs to try them all. What can testing it on some of them show?$$,
         $$One failing test proves that there is a bug. Passing tests say nothing certain about the inputs that were not tried, while a proof can cover every input.$$,
         'https://cs.au.dk/~amoeller/spa/spa.pdf#page=11',
         ARRAY['testing', 'proof']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That it has no bugs, but not that it has some$$, false),
  (1, $$That it has bugs, but not that it has none$$, true),
  (2, $$That it has no bugs, once every line has been run$$, false),
  (3, $$Neither that it has bugs nor that it has none$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'who-ensures-which-condition', 'easy',
         $$A function has a precondition, which must be true when it is called, and a postcondition, which must be true when it returns. Whose job is each one?$$,
         $$It works like a contract. The code of the function may rely on the precondition, and the caller may rely on the postcondition, so each side can be checked without looking inside the other.$$,
         'https://dafny.org/dafny/OnlineTutorial/guide#pre--and-postconditions',
         ARRAY['contracts', 'preconditions', 'postconditions']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function ensures the precondition, the caller the postcondition$$, false),
  (1, $$The function ensures both, by checking its inputs and its result$$, false),
  (2, $$The caller ensures both, by checking before and after the call$$, false),
  (3, $$The caller ensures the precondition, the function the postcondition$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'total-correctness-adds-termination', 'easy',
         $$A program is partially correct if its result is right whenever it finishes. What does total correctness add?$$,
         $$Partial correctness makes no promise that the program ever finishes, so a program that runs for ever on some inputs can still be partially correct. Total correctness rules this out.$$,
         'https://cmu-program-analysis.github.io/2024/resources/program-analysis.pdf#page=70',
         ARRAY['partial-correctness', 'total-correctness', 'termination']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It always finishes within a time that was fixed beforehand$$, false),
  (1, $$Its result is right for every input, not just for some$$, false),
  (2, $$It always finishes, for every input that is allowed$$, true),
  (3, $$Its result is right even for inputs that are not allowed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'invariant-may-break-inside-the-body', 'easy',
         $$To prove a loop correct, you find a loop invariant that is true before the loop starts. What must then be shown about each pass through the loop body?$$,
         $$The steps of the body may break the invariant for a moment, for example when two variables must change together. If each pass restores it, it is still true when the loop finishes.$$,
         'https://softwarefoundations.cis.upenn.edu/plf-current/Hoare.html#hoare_while',
         ARRAY['loop-invariants', 'hoare-logic']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If it is true when the pass begins, it is true when the pass ends$$, true),
  (1, $$If it is true when the pass begins, it stays true after every statement$$, false),
  (2, $$If it is false when the pass begins, it is true when the pass ends$$, false),
  (3, $$If it is false when the pass ends, the loop runs for one more pass$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-checker-gives-a-trace', 'easy',
         $$A model checker explores the states that a system can reach. It finds that a rule, such as "two processes never use the printer at once", can be broken. What does it normally give you?$$,
         $$The sequence is called a counterexample or an error trace. You can follow it step by step to see what went wrong, which is a large part of why model checkers are useful.$$,
         'https://www.cs.cmu.edu/~emc/papers/Books%20and%20Edited%20Volumes/Bounded%20Model%20Checking.pdf#page=2',
         ARRAY['model-checking', 'counterexamples']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A proof that the rule is broken in every possible run$$, false),
  (1, $$An estimate of how often the rule will be broken$$, false),
  (2, $$A sequence of steps that ends with the rule broken$$, true),
  (3, $$A changed design in which the rule cannot be broken$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'liveness-property-of-a-lift', 'easy',
         $$A safety property says that something bad never happens. A liveness property says that something good happens in the end. Which of these statements about a lift is a liveness property?$$,
         $$The other three each forbid a bad situation. A lift that never moved at all could satisfy all three of them, which is why liveness properties are needed as well.$$,
         'https://www.cs.cmu.edu/~emc/papers/Books%20and%20Edited%20Volumes/Bounded%20Model%20Checking.pdf#page=2',
         ARRAY['safety', 'liveness']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The lift never moves while its door is open$$, false),
  (1, $$Every call from a floor is answered sooner or later$$, true),
  (2, $$The lift never carries more than its safe load$$, false),
  (3, $$The door never opens when the lift is between floors$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'smt-solver-adds-theories', 'easy',
         $$A SAT solver looks for true or false values that make a logical formula true. Many verifiers use an SMT solver instead. What can it deal with as well?$$,
         $$SMT stands for satisfiability modulo theories. An SMT solver joins a SAT solver to special solvers for theories, such as arithmetic and arrays. It can see, for example, that `x > 3` and `x < 1` cannot both be true.$$,
         'https://cmu-program-analysis.github.io/2024/resources/program-analysis.pdf#page=77',
         ARRAY['smt', 'sat', 'solvers']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Statements about numbers, arrays and similar data$$, true),
  (1, $$Formulas that no choice of values can make true$$, false),
  (2, $$Formulas with more than a few hundred variables$$, false),
  (3, $$Specifications written in everyday language$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'property-based-testing', 'easy',
         $$How does property-based testing usually work?$$,
         $$A property might be "after `x` is removed from a list, `x` is not in it". Many tools also shrink a failing input to a small one that is easier to understand. No failure is still not a proof.$$,
         'https://softwarefoundations.cis.upenn.edu/qc-current/Introduction.html#removeP',
         ARRAY['property-based-testing', 'testing']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$You state a rule, and the tool proves that it holds for every input$$, false),
  (1, $$You give some inputs, and the tool works out the right result for each$$, false),
  (2, $$You give some results, and the tool finds the inputs that lead to them$$, false),
  (3, $$You state a rule, and the tool looks for generated inputs that break it$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'proof-is-only-as-good-as-the-specification', 'medium',
         $$A function should return the absolute value of `x`. The specification says only that its result is never negative, and a verifier proves that the code meets it. What do you now know?$$,
         $$A proof connects code to a specification, not to what you had in mind. Here the specification should also say that the result is either `x` or `-x`.$$,
         'https://dafny.org/dafny/OnlineTutorial/guide#assertions',
         ARRAY['specifications', 'postconditions']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The result is the absolute value of `x`, as the proof covers every input$$, false),
  (1, $$The result is right when `x` is positive, but nothing is known for negative `x`$$, false),
  (2, $$The result may still be negative for an input that was never tested$$, false),
  (3, $$The result may be wrong, as a function that always returns 1 would pass too$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-is-known-after-a-loop', 'medium',
         $$The variables are whole numbers of any size, and `i` starts at 0, below `n`. A verifier checks `while (i < n) i = i + 1;` using only the invariant `i >= 0`. Why can it not conclude that `i == n` after the loop?$$,
         $$After a loop, a verifier knows just two things: the invariant is true and the loop condition is false. The invariant `0 <= i <= n` is also kept by each pass, and together with `i >= n` it gives `i == n`.$$,
         'https://dafny.org/dafny/OnlineTutorial/guide#loop-invariants',
         ARRAY['loop-invariants', 'verification']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The invariant is not kept, as `i` changes on every pass$$, false),
  (1, $$The invariant does not rule out that `i` has gone past `n`$$, true),
  (2, $$The condition `i < n` may still be true when the loop ends$$, false),
  (3, $$The invariant has to be `i == n` itself, true from the start$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'termination-measure-needs-a-floor-and-steps', 'medium',
         $$On each pass of a loop some quantity gets smaller, and it never goes below 0. Which further fact is enough to prove that the loop ends?$$,
         $$Whole numbers from 0 up cannot go down for ever. Real numbers can: 1, 1/2, 1/4 and so on get smaller without end and never go below 0.$$,
         'https://en.wikipedia.org/wiki/Hoare_logic#While_rule_for_total_correctness',
         ARRAY['termination', 'loop-variants']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The quantity is always a whole number$$, true),
  (1, $$The quantity starts at less than 100$$, false),
  (2, $$The quantity is only read by the loop condition$$, false),
  (3, $$Nothing more, as nothing can shrink for ever$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'strengthen-before-weaken-after', 'medium',
         $$It has been proved that whenever `x > 0` before a call, the result is greater than 10. Which claim follows from this alone?$$,
         $$You may always demand more before the call (a stronger precondition) and promise less after it (a weaker postcondition). The other way round needs a new proof.$$,
         'https://softwarefoundations.cis.upenn.edu/plf-current/Hoare.html#lab72',
         ARRAY['preconditions', 'postconditions', 'hoare-logic']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whenever `x > 5`, the result is greater than 20$$, false),
  (1, $$Whenever `x > -5`, the result is greater than 10$$, false),
  (2, $$Whenever `x > 5`, the result is greater than 0$$, true),
  (3, $$Whenever `x > -5`, the result is greater than 0$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weakest-precondition-meaning', 'medium',
         $$After `x = y + 1` we want `x <= 5`. Starting with `y <= 0` would guarantee this, but the weakest precondition is `y <= 4`. What makes it the weakest?$$,
         $$Weakest means easiest to satisfy. Any other precondition that works, such as `y <= 0`, implies this one, so no usable starting state is left out.$$,
         'https://softwarefoundations.cis.upenn.edu/plf-current/Hoare2.html#is_wp',
         ARRAY['weakest-precondition', 'hoare-logic']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It allows every starting state that leads to the goal$$, true),
  (1, $$It allows the fewest starting states that lead to the goal$$, false),
  (2, $$It allows some starting states that miss the goal$$, false),
  (3, $$It allows only the starting state that just reaches the goal$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'refinement-may-narrow-the-choice', 'medium',
         $$A program refines a specification if the specification allows everything that the program can do. A specification says that `pick` returns some member of a set that is not empty. A program always returns the smallest member. Does it refine the specification?$$,
         $$What the program can do is a subset of what the specification allows. A refinement may settle a choice that the specification leaves open, but it may not do anything that the specification rules out.$$,
         'https://sel4.systems/About/seL4-whitepaper.pdf#page=14',
         ARRAY['refinement', 'specifications']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, as it must be able to return every member of the set$$, false),
  (1, $$No, as the specification does not mention the smallest member$$, false),
  (2, $$Yes, as any program that finishes refines every specification$$, false),
  (3, $$Yes, as it returns only what the specification allows$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sound-analyser-warns-about-one-line', 'medium',
         $$A program analyser is sound for division by zero: it never misses a possible one, but it may give false alarms. For one program it warns only about line 12. What do you know?$$,
         $$From a sound tool, silence is a guarantee and a warning is only a "maybe". A tool that reports only real errors, but may miss some, gives the opposite: its warnings are certain and its silence is not.$$,
         'https://cs.au.dk/~amoeller/spa/spa.pdf#page=13',
         ARRAY['static-analysis', 'soundness', 'false-alarms']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Line 12 can divide by zero, and the other lines cannot$$, false),
  (1, $$Line 12 can divide by zero, and the other lines may or may not$$, false),
  (2, $$Other lines cannot divide by zero, and line 12 may or may not$$, true),
  (3, $$Any line may or may not divide by zero, line 12 included$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'verified-compiler-keeps-source-bugs', 'medium',
         $$A compiler comes with a proof that it is correct. You use it on a valid program that, by mistake, adds a fee twice. What should you expect from the compiled program?$$,
         $$The proof says that the compiled program behaves as the source code says. This does mean that anything proved about the source code's behaviour also holds for the program that runs.$$,
         'https://compcert.org/man/manual001.html#sec3',
         ARRAY['verified-compilers', 'specifications']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It adds the fee once, as the proof rules out such bugs$$, false),
  (1, $$It adds the fee twice, just as the source code tells it to$$, true),
  (2, $$It does not exist, as the compiler rejects programs with bugs$$, false),
  (3, $$It may do anything, as the proof covers only programs without bugs$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'path-explosion', 'medium',
         $$Symbolic execution runs a program on symbols that stand for any input. At a branch where both ways are possible, it follows both. Why does this often fail to cover a large program?$$,
         $$Ten such branches in a row can already give 1024 paths, and a loop with no fixed limit can give endlessly many. Tools choose which paths to try first, or merge paths that are alike.$$,
         'https://people.eecs.berkeley.edu/~ksen/papers/cacm13.pdf#page=4',
         ARRAY['symbolic-execution', 'path-explosion']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each symbol must in the end be replaced by every possible value$$, false),
  (1, $$Each path can be followed only if a test for it already exists$$, false),
  (2, $$The number of paths can grow exponentially with the branches$$, true),
  (3, $$The number of symbols must be the same on every path$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'endless-loop-satisfies-any-postcondition', 'hard',
         $$In standard Hoare logic, `{P} C {Q}` says that if `C` starts with `P` true and finishes, then `Q` is true at the end. `C` is a loop that never finishes. For which `Q` does the statement hold?$$,
         $$The claim is only about runs that finish, and there are none, so nothing can break it. This is why a proof of partial correctness should come with a proof that the program ends.$$,
         'https://softwarefoundations.cis.upenn.edu/plf-current/Hoare.html#always_loop_hoare',
         ARRAY['hoare-logic', 'partial-correctness', 'termination']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every `Q`, even one that is always false$$, true),
  (1, $$Only a `Q` that is already true at the start$$, false),
  (2, $$Only a `Q` that is always true$$, false),
  (3, $$No `Q`, as there is no end state$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'true-but-not-inductive-invariant', 'hard',
         $$A rule holds in every state that a system can ever reach. You try to prove it by showing that every step from a state that obeys the rule leads to another that obeys it. The check fails for one step. How can that be?$$,
         $$The check looks at all states that obey the rule, including impossible ones. The cure is to strengthen the rule with further facts that exclude those states, until each step keeps it. It is then called an inductive invariant.$$,
         'https://microsoft.github.io/ivy/examples/client_server_example.html#proving-the-invariant',
         ARRAY['invariants', 'inductive-invariants']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The step happens in real runs of the system, but very rarely$$, false),
  (1, $$The rule is false in the state in which the system starts$$, false),
  (2, $$The rule is true only in runs that come to an end$$, false),
  (3, $$The step begins in a state that the system can never reach$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deadline-turns-liveness-into-safety', 'hard',
         $$"Every request is answered in the end" is a liveness property: something good must happen some day. What kind of property is "every request is answered within 5 seconds"?$$,
         $$The bad event is reaching 5 seconds with no answer, and nothing later can undo it. Without a deadline, no finite part of a run can show that the answer will never come.$$,
         'https://en.wikipedia.org/wiki/Safety_and_liveness_properties#Liveness',
         ARRAY['safety', 'liveness']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A liveness property, as something good still has to happen$$, false),
  (1, $$A safety property, as breaking it happens at a definite moment$$, true),
  (2, $$A liveness property, as only an endless run could break it$$, false),
  (3, $$Neither kind, as such properties cannot speak about time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'weak-fairness-is-not-enough-for-a-lock', 'hard',
         $$Weak fairness promises that a process that can always take its next step will take it in the end. Some processes keep taking and releasing a lock. Why might one of them, waiting for the lock, still wait for ever?$$,
         $$Each time another process holds the lock, the waiting one is blocked, so the promise does not apply. Strong fairness also covers a process that is able to go on again and again, but not all the time.$$,
         'https://learntla.com/core/temporal-logic.html#fairness',
         ARRAY['fairness', 'liveness', 'concurrency']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can take the lock only now and then, not at all times$$, true),
  (1, $$It can take the lock at all times, but others have priority$$, false),
  (2, $$It has already held the lock once, and the promise is used up$$, false),
  (3, $$It is covered by the promise only while it holds the lock$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'eventually-always', 'hard',
         $$In temporal logic, `□P` says that `P` is true from now on for ever, and `◇P` says that `P` is true now or at some later point. What does `◇□P` say?$$,
         $$This suits a system that must settle down, whatever happens first. The other order, `□◇P`, is weaker: it says that `P` comes true again and again, but it may fail in between.$$,
         'https://learntla.com/core/temporal-logic.html#eventually-diamond',
         ARRAY['temporal-logic', 'liveness']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At some point `P` becomes true, but it may then fail$$, false),
  (1, $$`P` becomes true again and again, without end$$, false),
  (2, $$`P` is true at every point, from the start$$, false),
  (3, $$At some point `P` becomes true and then stays true$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'counterexample-in-a-simplified-model', 'hard',
         $$A model checker works on a simplified model, which allows everything that the real system can do and possibly more. It finds a run of the model that breaks a safety rule. What should happen next?$$,
         $$The run may use a step that exists only in the simplified model. It is then called spurious, and the usual answer is to add the missing detail to the model and check again.$$,
         'https://www.cs.cmu.edu/~emc/papers/Conference%20Papers/Counterexample-guided%20Abstraction%20Refinement.pdf#page=2',
         ARRAY['abstraction', 'counterexamples', 'model-checking']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Report a bug, as the model includes all real runs$$, false),
  (1, $$Ignore the run, as a simplified model cannot show real bugs$$, false),
  (2, $$Check whether the real system can follow the same run$$, true),
  (3, $$Simplify the model further, until the run is gone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'framing-with-separate-memory', 'hard',
         $$In separation logic, `P * Q` says that memory can be split into two parts that do not overlap, one described by `P` and one by `Q`. A function is proved correct using only the part `P` describes. Why is `Q` still true after the call?$$,
         $$This is the frame rule. With ordinary "and" instead of `*`, the two descriptions could be about the same place in memory, and a change to one could break the other.$$,
         'https://softwarefoundations.cis.upenn.edu/slf-current/Preface.html#lab2',
         ARRAY['separation-logic', 'framing', 'aliasing']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The function restores all the memory it used before it returns$$, false),
  (1, $$The function cannot have changed the part that `Q` describes$$, true),
  (2, $$`Q` speaks only of memory that no other function can ever change$$, false),
  (3, $$`Q` is proved again each time the function returns$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ranges-forget-that-variables-are-equal', 'hard',
         $$An analyser keeps only a range of possible values for each variable. It knows that `x` lies between 0 and 1. After `y = x; z = x - y;` it reports that `z` lies between -1 and 1. Why does it not find that `z` is 0?$$,
         $$It treats the two values as if each could be anything in its range. The answer is safe but not exact. An analysis that also tracks how variables relate can do better, at a higher cost.$$,
         'https://en.wikipedia.org/wiki/Abstract_interpretation#Numerical_abstract_domains',
         ARRAY['abstract-interpretation', 'static-analysis', 'precision']
  FROM topics WHERE slug = 'formal-verification'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It does not record that `x` and `y` are equal$$, true),
  (1, $$It does not know a range for `y`$$, false),
  (2, $$It cannot work out a range for a difference$$, false),
  (3, $$It takes the smallest range that contains `x` and `y`$$, false)
) AS v(position, text, is_correct);
