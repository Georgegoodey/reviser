INSERT INTO topics (slug, title, path, description) VALUES ('computability-complexity', $$Computability and complexity classes$$, ARRAY['Computer science', 'Theory of computation'], $$Turing machines, universal machines and the Church-Turing thesis, deciding and recognising, enumerators, countability, Rice's theorem, P, NP, coNP and PSPACE, NP-hard and NP-complete problems, what P = NP would mean, randomised algorithms, time hierarchies, and coping with hard problems.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tape-gives-unlimited-memory', 'easy',
         $$A Turing machine has only a fixed number of states. How can it still remember an unlimited amount of information?$$,
         $$The tape can always be extended, and the machine can move both ways along it to read or change what it wrote. At any moment only a finite part of the tape is in use.$$,
         'https://en.wikipedia.org/wiki/Turing_machine#Description',
         ARRAY['turing-machines', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It adds a new state whenever it needs to store more$$, false),
  (1, $$It uses an alphabet with infinitely many symbols$$, false),
  (2, $$It writes symbols on a tape that never runs out$$, true),
  (3, $$It reads its input again whenever it needs a reminder$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'church-turing-thesis-claim', 'easy',
         $$What does the Church-Turing thesis claim?$$,
         $$The thesis links an informal idea, following exact instructions step by step, to one precise model. It says what can be computed in principle, not how fast.$$,
         'https://plato.stanford.edu/entries/church-turing/#MakiInfoConcEffeMethPrec',
         ARRAY['church-turing-thesis', 'computability']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A Turing machine can compute whatever can be defined in mathematics$$, false),
  (1, $$A Turing machine can compute whatever any step-by-step method can$$, true),
  (2, $$A Turing machine can compute in a practical time whatever a person can$$, false),
  (3, $$A Turing machine can compute no more than a finite automaton can$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'universal-machine-runs-any-program', 'easy',
         $$What does a universal Turing machine do?$$,
         $$The program to be run is just more data on the tape. This is why one computer can run any software, and an interpreter is an everyday example of the idea.$$,
         'https://plato.stanford.edu/entries/computability/#UniMac',
         ARRAY['universal-machine', 'turing-machines']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It reads any precisely stated problem and always finds the right answer to it$$, false),
  (1, $$It reads a description of any Turing machine and says whether it has any faults$$, false),
  (2, $$It runs every possible Turing machine at once and gives the first answer it gets$$, false),
  (3, $$It reads a description of any Turing machine and an input, and imitates that machine$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deciding-versus-recognising', 'easy',
         $$One Turing machine decides a language, and another only recognises it. What does deciding promise that recognising does not?$$,
         $$Both machines accept every string in the language and nothing else. On a string outside the language, a recogniser may run for ever and never say no.$$,
         'https://en.wikipedia.org/wiki/Recursively_enumerable_language#Definitions',
         ARRAY['decidable', 'recognisable', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The machine accepts every string that is in the language, missing none$$, false),
  (1, $$The machine gives each of its answers within a polynomial number of steps$$, false),
  (2, $$The machine never accepts a string that is not in the language$$, false),
  (3, $$The machine stops on every input, even one that is not in the language$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undecidable-means-no-single-program', 'easy',
         $$What does it mean to say that a yes/no problem is undecidable?$$,
         $$Every input still has a right answer, and many inputs may be easy. What cannot exist is one program that always stops with the right answer. This has been proved, so it is not a gap in our knowledge.$$,
         'https://en.wikipedia.org/wiki/Undecidable_problem',
         ARRAY['undecidable', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No program gives the right answer for any input$$, false),
  (1, $$No program is known yet, but one may still be found$$, false),
  (2, $$No program gives the right answer for every input$$, true),
  (3, $$Some inputs have no right answer, neither yes nor no$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'class-p-definition', 'easy',
         $$How is the class P of decision (yes/no) problems defined?$$,
         $$Deterministic means that the algorithm makes no guesses or random choices. P is often used as a rough model of the problems that can be solved efficiently.$$,
         'https://en.wikipedia.org/wiki/P_(complexity)',
         ARRAY['p', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Those that a deterministic algorithm solves in polynomial time$$, true),
  (1, $$Those whose yes answers can be checked in polynomial time$$, false),
  (2, $$Those that can be solved with a polynomial amount of memory$$, false),
  (3, $$Those that no algorithm can solve in less than polynomial time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'np-means-checkable-proofs', 'easy',
         $$What must be true of a decision (yes/no) problem for it to be in the class NP?$$,
         $$Short and quickly both refer to polynomial size and time. A filled-in Sudoku grid is easy to check, even if it was hard to find. NP stands for nondeterministic polynomial time, not for "non-polynomial".$$,
         'https://introtcs.org/public/lec_13_Cook_Levin.html#the-class-mathbfnp',
         ARRAY['np', 'certificates', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whenever the answer is no, there is a short proof that can be checked quickly$$, false),
  (1, $$Whenever the answer is yes, there is a short proof that can be checked quickly$$, true),
  (2, $$It has been shown that no algorithm can solve it in polynomial time$$, false),
  (3, $$It has a randomised algorithm that quickly finds the answer by guessing$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'np-complete-definition', 'easy',
         $$What makes a decision problem NP-complete?$$,
         $$Reducing `A` to `B` means turning each question of `A` into a question of `B` with the same answer. So an NP-complete problem is at least as hard as everything in NP. Whether any of them has a polynomial-time algorithm is an open question.$$,
         'https://plato.stanford.edu/entries/computational-complexity/#RedNPCom',
         ARRAY['np-complete', 'reductions', 'definitions']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is in NP, and every problem in NP reduces to it in polynomial time$$, true),
  (1, $$It is in NP, and it reduces to every problem in NP in polynomial time$$, false),
  (2, $$It is in NP, and it is known to have no polynomial-time algorithm$$, false),
  (3, $$It is outside NP, and every problem in NP reduces to it in polynomial time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'more-languages-than-programs', 'medium',
         $$Every program is a finite string, so all programs can be put in one numbered list. The languages over `{0, 1}` cannot all be put in such a list. What follows?$$,
         $$Each program decides at most one language, so there are too few programs to go round. In this sense nearly every language is undecidable, although the argument does not name a single example.$$,
         'https://en.wikipedia.org/wiki/Computable_function#Uncomputable_functions_and_unsolvable_problems',
         ARRAY['countability', 'undecidable']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Some languages are not decided by any program$$, true),
  (1, $$Some programs decide more than one language$$, false),
  (2, $$Some languages contain strings of infinite length$$, false),
  (3, $$Some programs cannot be written as finite strings$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'np-hard-outside-np', 'medium',
         $$Can a problem be NP-hard without being NP-complete?$$,
         $$NP-hard means at least as hard as every problem in NP, with no upper limit. NP-complete also requires the problem to be in NP. Every problem in NP is decidable, and the halting problem is not.$$,
         'https://en.wikipedia.org/wiki/NP-hardness#Examples',
         ARRAY['np-hard', 'np-complete']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes: a problem in NP is NP-hard until a fast algorithm is found$$, false),
  (1, $$Yes: the halting problem is NP-hard, but it is not in NP$$, true),
  (2, $$No: every NP-hard problem has yes answers that are easy to check$$, false),
  (3, $$No: the two terms are different names for the same set of problems$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'p-is-inside-np', 'medium',
         $$NP contains the decision problems whose yes answers have short proofs that can be checked in polynomial time. Why is every problem in P also in NP?$$,
         $$NP asks only that yes answers are easy to check. If the whole problem is easy to solve, that is true at once. So being in NP does not mean being hard.$$,
         'https://introtcs.org/public/lec_13_Cook_Levin.html#basic-facts-about-mathbfnp',
         ARRAY['p', 'np', 'certificates']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The checker can ignore the proof and solve the problem itself$$, true),
  (1, $$The checker can try every possible proof in polynomial time$$, false),
  (2, $$Any problem in P becomes a hard one when its input is large enough$$, false),
  (3, $$Any problem in NP can be turned into a problem in P by a reduction$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-recognisers-in-turn', 'medium',
         $$Machine `A` halts and accepts exactly the strings in the language `L`. Machine `B` halts and accepts exactly the strings not in `L`. On other strings, each may run for ever. How can you decide whether `x` is in `L`?$$,
         $$Every string is accepted by exactly one of the two machines, so one of them must stop and accept `x`. If you wait for `A` to finish first, you may wait for ever.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/models/07-undecidable.pdf#page=3',
         ARRAY['decidable', 'recognisable']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Run `A` on `x` until it stops, and run `B` on `x` only after that$$, false),
  (1, $$Run `A` on `x` for a long time, and answer no if it has not stopped$$, false),
  (2, $$Run both on `x`, one step each in turn, until one of them accepts$$, true),
  (3, $$There is no way to do it, as either of the machines may run for ever$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nondeterminism-adds-no-computability', 'medium',
         $$A nondeterministic Turing machine can choose between several moves at a step. It accepts if some sequence of choices leads to acceptance. How does its power compare with that of an ordinary Turing machine?$$,
         $$An ordinary machine can try all the sequences of choices, shortest first. The known ways to do this can take exponentially longer. Whether that much extra time is ever really needed is closely tied to P versus NP.$$,
         'https://en.wikipedia.org/wiki/Nondeterministic_Turing_machine#Time_complexity_and_P_versus_NP',
         ARRAY['nondeterminism', 'turing-machines']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It recognises the same languages, and always in as many steps$$, false),
  (1, $$It recognises the same languages, and possibly in far fewer steps$$, true),
  (2, $$It recognises more languages, as it always makes a lucky choice$$, false),
  (3, $$It recognises fewer languages, as some of its choices are wrong$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rice-theorem-statement', 'medium',
         $$Rice's theorem is about yes/no questions on what programs compute, such as "does it return 0 on every input?". What does it say about them?$$,
         $$It covers any question whose answer depends only on which output, if any, the program gives for each input. The halting problem is not a rare exception: the same holds for every question of this kind whose answer varies from program to program.$$,
         'https://en.wikipedia.org/wiki/Rice%27s_theorem',
         ARRAY['rice-theorem', 'undecidable']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All are undecidable, except those about programs that contain no bugs$$, false),
  (1, $$All are decidable, except those that ask whether the program halts$$, false),
  (2, $$All are decidable, except those about programs that use unlimited memory$$, false),
  (3, $$All are undecidable, except those with the same answer for all programs$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-fast-algorithm-settles-np', 'medium',
         $$Suppose someone finds a correct polynomial-time algorithm for one NP-complete problem. What follows?$$,
         $$Every problem in NP can be turned into that problem in polynomial time, and then solved. NP-hard problems outside NP, such as the halting problem, would not become easy.$$,
         'https://en.wikipedia.org/wiki/NP-completeness',
         ARRAY['np-complete', 'p-versus-np']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every NP-hard problem can be solved in polynomial time, even outside NP$$, false),
  (1, $$Every problem in NP can be solved in polynomial time, so P = NP$$, true),
  (2, $$Only the NP-complete problems become easy, not the rest of NP$$, false),
  (3, $$Only that problem becomes easy, so it was never NP-complete$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'what-np-hardness-rules-out', 'medium',
         $$An optimisation problem is NP-hard. If P ≠ NP, what does this fact alone rule out?$$,
         $$There is still plenty of room: methods that do well on some inputs, and approximations with a guarantee. How closely an NP-hard problem can be approximated differs from one problem to another.$$,
         'https://en.wikipedia.org/wiki/Approximation_algorithm',
         ARRAY['np-hard', 'approximation', 'coping']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A polynomial-time algorithm that finds the best answer for every input$$, true),
  (1, $$A polynomial-time algorithm that finds the best answer for many inputs$$, false),
  (2, $$A polynomial-time algorithm that is always within 1% of the best answer$$, false),
  (3, $$An algorithm of any speed that finds the best answer for every input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'repeat-and-take-the-majority', 'medium',
         $$BPP is the class of decision problems that a randomised algorithm can solve in polynomial time, with a chance of error of at most 1/3 on every input. Why does the exact figure of 1/3 not matter?$$,
         $$Each run uses fresh random choices and is right more often than wrong, so the majority of many runs is almost certainly right. Any fixed limit above 0 and below 1/2 gives the same class.$$,
         'https://en.wikipedia.org/wiki/BPP_(complexity)#Definition',
         ARRAY['randomised', 'bpp']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Running it a second time always corrects an error made by the first run$$, false),
  (1, $$Running it many times and taking the majority answer makes errors very rare$$, true),
  (2, $$Errors happen only on small inputs, which can be put in a table instead$$, false),
  (3, $$The algorithm can tell when it has made an error, and then it starts again$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'listing-in-length-order-decides', 'hard',
         $$A program lists all the strings of an infinite language `L` over `{0, 1}`, each once, with shorter strings before longer ones. How can you use it to decide whether `x` is in `L`?$$,
         $$Once a longer string has appeared, `x` can no longer come. A longer string must appear, as only finitely many strings are as short as `x`. If the list were in no special order, `x` might always still be on its way, so `L` might not be decidable.$$,
         'https://courses.grainger.illinois.edu/cs475/sp2022/ALL-lectures/Lectures/Day10Sol.pdf#page=2',
         ARRAY['enumerators', 'decidable']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Wait until the program has listed all of `L`$$, false),
  (1, $$Wait for as many steps as `x` has symbols$$, false),
  (2, $$You cannot, as `x` might be listed at any later time$$, false),
  (3, $$Wait until `x` or any longer string is listed$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'single-question-is-always-decidable', 'hard',
         $$Nobody knows whether one particular program `P`, which takes no input, ever halts. In the sense of computability theory, is the single question "does `P` halt?" decidable?$$,
         $$One of the two programs "print yes" and "print no" is correct. Being undecidable is about infinitely many inputs that one program must handle, not about what people know.$$,
         'https://en.wikipedia.org/wiki/Halting_problem#Common_pitfalls',
         ARRAY['decidable', 'halting-problem']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes: running `P` for long enough is certain to show in the end whether or not it halts$$, false),
  (1, $$Yes: a program that prints the right answer exists, even if we cannot tell which it is$$, true),
  (2, $$No: the halting problem is undecidable, and so it is undecidable for each program$$, false),
  (3, $$No: a question becomes decidable only when somebody has worked out its answer$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'time-limited-halting-is-decidable', 'hard',
         $$Many questions about programs are undecidable. Which of these can one program answer correctly for every program `P`?$$,
         $$Run `P` on input 0 for 1,000 steps and look: this always comes to an end. The other three put no limit on how long you may have to wait.$$,
         'https://cs.uwaterloo.ca/~watrous/ToC-notes/ToC-notes.16.pdf#page=6',
         ARRAY['halting-problem', 'decidable']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Does `P` halt on input 0 at some point?$$, false),
  (1, $$Does `P` halt on every input it can be given?$$, false),
  (2, $$Does `P` give the same outputs as program `Q`?$$, false),
  (3, $$Does `P` halt on input 0 within 1,000 steps?$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'p-equals-np-may-not-help', 'hard',
         $$Suppose someone proves that P = NP. Why might this still give no practical way to solve NP-complete problems?$$,
         $$A power such as `n^100`, or a huge constant factor, still counts as polynomial. A proof can also show that an algorithm must exist without producing one.$$,
         'https://en.wikipedia.org/wiki/P_versus_NP_problem#P_=_NP',
         ARRAY['p-versus-np', 'polynomial-time']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The proof would cover only typical inputs, so the worst ones would stay hard$$, false),
  (1, $$The proof would cover only problems in P, and NP-complete ones are outside it$$, false),
  (2, $$The proof might give no algorithm, or one with an enormous polynomial$$, true),
  (3, $$The proof would apply only to nondeterministic machines, which cannot be built$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deciding-gives-finding', 'hard',
         $$NP is about yes/no questions. If P = NP, could you also find values that make a satisfiable logical formula true in polynomial time, and not just learn that they exist?$$,
         $$With `n` variables, about `n` yes/no questions build a complete solution. The same idea works for every problem in NP, so P = NP would make finding solutions easy too.$$,
         'https://introtcs.org/public/lec_14_PvsNP.html#search-to-decision-reduction',
         ARRAY['p-versus-np', 'search-problems']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes: there are only polynomially many ways to set the variables, so try them all$$, false),
  (1, $$No: each yes/no answer is a single bit, which is too little to build a solution$$, false),
  (2, $$No: finding a solution is not a yes/no question, so P = NP has no effect on it$$, false),
  (3, $$Yes: fix one variable at a time, asking if the rest can still be made to work$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'np-conp-gap-separates-p', 'hard',
         $$coNP is like NP, but it is the no answers that have short proofs that can be checked quickly. Suppose someone proves that NP ≠ coNP. What would follow about P?$$,
         $$To solve the opposite problem, a polynomial-time algorithm just flips its answer. So if P were equal to NP, it would be equal to coNP as well, and NP and coNP would be the same. Whether they are the same is an open question.$$,
         'https://en.wikipedia.org/wiki/Co-NP#Relationship_to_other_classes',
         ARRAY['conp', 'p-versus-np']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$P = NP, because coNP is then the only class that differs from P$$, false),
  (1, $$Nothing, because NP and coNP are about checking and P is about solving$$, false),
  (2, $$P ≠ NP, because P stays the same when yes and no are swapped$$, true),
  (3, $$P is empty, because a problem cannot be in both NP and coNP$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'np-fits-in-polynomial-space', 'hard',
         $$PSPACE is the class of decision problems that can be solved with a polynomial amount of memory. Why is every problem in NP also in PSPACE?$$,
         $$There can be exponentially many possible proofs, so this may take exponential time. But each one is short, and memory can be reused while time cannot. Whether PSPACE is larger than NP is an open question.$$,
         'https://en.wikipedia.org/wiki/NP_(complexity)#Relationship_to_other_classes',
         ARRAY['pspace', 'np']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All the possible proofs can be stored at once, as there are few of them$$, false),
  (1, $$Every problem in NP is known to have a polynomial-time algorithm$$, false),
  (2, $$All the possible proofs can be tried one by one in the same piece of memory$$, true),
  (3, $$Checking a proof uses no memory, as the proof has already been written down$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'time-hierarchy-separates-p-and-exptime', 'hard',
         $$The time hierarchy theorem says, roughly, that enough extra time lets the same kind of machine solve more problems. PSPACE is the class of decision problems that can be solved with a polynomial amount of memory, and EXPTIME of those that can be solved in exponential time. Which of these has been proved?$$,
         $$P and EXPTIME differ only in the time allowed, so the theorem applies. It does not compare solving with checking, or time with memory. The other three statements are widely believed, but they are open questions.$$,
         'https://en.wikipedia.org/wiki/Time_hierarchy_theorem#Consequences',
         ARRAY['time-hierarchy', 'complexity-classes']
  FROM topics WHERE slug = 'computability-complexity'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$P and EXPTIME are different$$, true),
  (1, $$P and NP are different$$, false),
  (2, $$NP and PSPACE are different$$, false),
  (3, $$PSPACE and EXPTIME are different$$, false)
) AS v(position, text, is_correct);
