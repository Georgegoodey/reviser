INSERT INTO topics (slug, title, path, description) VALUES ('automata-formal-languages', $$Automata and formal languages$$, ARRAY['Computer science', 'Theory of computation'], $$Languages as sets of strings, deterministic and nondeterministic finite automata, regular expressions, closure properties, why some languages are not regular, minimal automata, context-free grammars, ambiguity and parsing, pushdown automata, and how the classes of languages fit together.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'formal-language-definition', 'easy',
         $$In automata theory, what is a language over an alphabet?$$,
         $$The set may be finite, infinite or even empty, and nobody has to give a rule for it. A grammar or an automaton is one way to describe a language, not the language itself.$$,
         'https://en.wikipedia.org/wiki/Formal_language#Definition',
         ARRAY['languages', 'definitions']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Any set of grammar rules that use symbols from the alphabet$$, false),
  (1, $$Any single string of symbols from the alphabet$$, false),
  (2, $$Any set of symbols chosen from the alphabet$$, false),
  (3, $$Any set of finite strings of symbols from the alphabet$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dfa-accepts-by-last-state', 'easy',
         $$A deterministic finite automaton (DFA) has a fixed number of states, some of them marked as accepting. It reads a string one symbol at a time. When does it accept the string?$$,
         $$Only the state at the end of the string counts. Passing through an accepting state on the way means nothing if the machine then leaves it.$$,
         'https://en.wikipedia.org/wiki/Deterministic_finite_automaton#Formal_definition',
         ARRAY['dfa', 'definitions']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It passes through an accepting state at least once$$, false),
  (1, $$It is in an accepting state after the last symbol$$, true),
  (2, $$It has visited every accepting state by the end$$, false),
  (3, $$It is back in its start state after the last symbol$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nfa-accepts-on-one-run', 'easy',
         $$A nondeterministic finite automaton (NFA) can have several possible runs on the same string. When does it accept the string?$$,
         $$One successful run is enough, however many others fail. Nondeterminism is not chance: no probabilities are involved.$$,
         'https://en.wikipedia.org/wiki/Nondeterministic_finite_automaton#Recognized_language',
         ARRAY['nfa', 'definitions']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every one of its runs reads the whole string and ends in an accepting state$$, false),
  (1, $$More than half of its runs read the whole string and end in an accepting state$$, false),
  (2, $$At least one run reads the whole string and ends in an accepting state$$, true),
  (3, $$A run chosen at random is more likely than not to end in an accepting state$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-string-versus-empty-language', 'easy',
         $$`ε` is the empty string, which has no symbols. How does the language `{ε}` differ from the empty language `∅`?$$,
         $$A machine for `{ε}` accepts when it is given an empty input, and at no other time. A machine for `∅` never accepts.$$,
         'https://en.wikipedia.org/wiki/Empty_string#Formal_theory',
         ARRAY['languages', 'empty-string']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`{ε}` contains one string, and `∅` contains none$$, true),
  (1, $$`{ε}` contains no strings, and `∅` contains one$$, false),
  (2, $$`{ε}` is a language, but `∅` does not count as one$$, false),
  (3, $$They do not differ, as both contain nothing$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regular-expressions-match-finite-automata', 'easy',
         $$Textbook regular expressions use only single symbols, `ε` (the empty string), `∅` (no strings), choice, joining and `*` (repetition). Which languages can they describe?$$,
         $$These are called the regular languages. The regular expressions in many programming libraries have extra features, such as backreferences, that can go beyond them.$$,
         'https://en.wikipedia.org/wiki/Regular_language#Equivalent_formalisms',
         ARRAY['regular-expressions', 'regular-languages']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Exactly the languages that finite automata accept$$, true),
  (1, $$All the languages that finite automata accept, and some others$$, false),
  (2, $$Only some of the languages that finite automata accept$$, false),
  (3, $$Every language that a computer program can recognise$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'derivation-ends-with-terminals', 'easy',
         $$A context-free grammar has terminal symbols, such as `a`, and nonterminal symbols, such as `S`. A derivation begins with the start symbol and applies rules. When has it produced a string of the language?$$,
         $$Each step replaces one nonterminal using a rule. Terminals are never replaced, so once no nonterminals are left the string is finished.$$,
         'https://en.wikipedia.org/wiki/Context-free_grammar',
         ARRAY['grammars', 'definitions']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When only nonterminal symbols are left$$, false),
  (1, $$When only terminal symbols are left$$, true),
  (2, $$When every rule has been used at least once$$, false),
  (3, $$When the start symbol has been replaced$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pushdown-automaton-adds-a-stack', 'easy',
         $$What does a pushdown automaton have that a finite automaton does not?$$,
         $$The stack can grow without limit, so the machine can keep track of nested structure, such as brackets still open. To see a symbol further down, it must first remove those above it.$$,
         'https://en.wikipedia.org/wiki/Pushdown_automaton#Informal_description',
         ARRAY['pushdown-automata', 'definitions']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A stack, of which it can see only the top$$, true),
  (1, $$A tape, on which it can move both ways and write$$, false),
  (2, $$A queue, from which it takes the oldest item first$$, false),
  (3, $$A set of registers, which it can read in any order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'regular-inside-context-free', 'easy',
         $$How are the regular languages and the context-free languages related?$$,
         $$A context-free grammar can imitate any finite automaton, so every regular language is context-free. Balanced brackets, nested to any depth, are context-free but not regular.$$,
         'https://en.wikipedia.org/wiki/Regular_language#Location_in_the_Chomsky_hierarchy',
         ARRAY['language-hierarchy', 'regular-languages']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every context-free language is regular, but not every regular one is context-free$$, false),
  (1, $$Every regular language is context-free, but not every context-free one is regular$$, true),
  (2, $$They are two names for the same set of languages, described in different ways$$, false),
  (3, $$They are two separate sets of languages, with no language that belongs to both$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subset-construction-idea', 'medium',
         $$An NFA can be turned into a DFA for the same language with the subset construction. What does each state of the DFA stand for?$$,
         $$A finite set of states has only finitely many subsets, so the DFA is finite too. The price is size: an NFA with `n` states can need a DFA with up to `2^n`.$$,
         'https://en.wikipedia.org/wiki/Powerset_construction#Intuition',
         ARRAY['nfa', 'dfa', 'subset-construction']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The one state that the NFA is most likely to be in now$$, false),
  (1, $$All the symbols that the NFA has read up to this point$$, false),
  (2, $$All the states that the NFA could be in at this point$$, true),
  (3, $$One complete run of the NFA, from its first state to its last$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'product-runs-both-machines', 'medium',
         $$DFA `A` accepts one language and DFA `B` accepts another, over the same alphabet. How can a single DFA accept just the strings that are in both languages?$$,
         $$This is the product construction. The new machine accepts when both states in the pair are accepting. A DFA reads its input only once, so it cannot go back for a second pass.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/models/03-automata.pdf#page=10',
         ARRAY['dfa', 'closure', 'product-construction']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It runs `A` on the whole string, then goes back to the start and runs `B`$$, false),
  (1, $$Its states are pairs, so that it follows `A` and `B` side by side$$, true),
  (2, $$It joins the accepting states of `A` to the start state of `B`$$, false),
  (3, $$It picks one of `A` and `B` at the start, and then follows only that one$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unlimited-count-needs-memory', 'medium',
         $$`a^n b^n` means `n` copies of `a` followed by `n` copies of `b`. Why can no finite automaton accept exactly these strings, for all `n`?$$,
         $$With enough `a`s, two different counts must lead to the same state. From then on the machine treats them alike, so it gets one of them wrong. Checking only the order, all `a`s before all `b`s, is easy.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/models/03-automata.pdf#page=14',
         ARRAY['non-regular', 'finite-memory']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot check that all of the `a`s come before all of the `b`s$$, false),
  (1, $$It can accept only finite languages, but this one is infinite$$, false),
  (2, $$It reads from left to right, but the `b`s have to be counted first$$, false),
  (3, $$It has a fixed number of states, but the count of `a`s has no limit$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'long-string-visits-a-state-twice', 'medium',
         $$A DFA with `k` states accepts a string of `k` or more symbols. What must be true of its run on that string?$$,
         $$Counting the start, the run is a list of more than `k` states, so some state comes up again. The symbols read between the two visits form a loop, which can be left out or repeated without changing the result. This is the idea behind the pumping lemma.$$,
         'https://en.wikipedia.org/wiki/Pumping_lemma_for_regular_languages#Proof_of_the_pumping_lemma',
         ARRAY['pumping-lemma', 'dfa']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It visits every state, so no state could be removed from the machine$$, false),
  (1, $$It visits some accepting state early, so a shorter prefix is accepted too$$, false),
  (2, $$It visits no state twice, so the machine accepts no longer strings$$, false),
  (3, $$It visits some state twice, so one part of the string can be repeated$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'distinguishable-prefixes', 'medium',
         $$Adding the ending `z` to the string `x` gives a string in the language `L`. Adding the same `z` to the string `y` gives one that is not in `L`. What does this tell you about every DFA for `L`?$$,
         $$From one shared state, `z` would lead to the same result for both strings. If infinitely many strings can be told apart from each other in this way, no DFA has enough states, so `L` is not regular.$$,
         'https://jeffe.cs.illinois.edu/teaching/algorithms/models/03-automata.pdf#page=14',
         ARRAY['myhill-nerode', 'non-regular']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It accepts the string `x` itself and rejects the string `y` itself$$, false),
  (1, $$It needs more steps to read the string `y` than the string `x`$$, false),
  (2, $$It is in different states after reading `x` and after reading `y`$$, true),
  (3, $$It has one state that is used only for reading the ending `z`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'ambiguity-gives-two-meanings', 'medium',
         $$A grammar is ambiguous if some string has two different parse trees. Why is this a problem in a grammar for a programming language?$$,
         $$Read as `(8 - 4) - 2`, the result is 2, but read as `8 - (4 - 2)`, it is 6. Language designers avoid this by changing the grammar or by adding rules, such as grouping subtraction from the left.$$,
         'https://craftinginterpreters.com/parsing-expressions.html#ambiguity-and-the-parsing-game',
         ARRAY['ambiguity', 'parsing']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One meaning can be written as two texts, such as `1 + 2` and `2 + 1`$$, false),
  (1, $$One text can be accepted by the parser on one run and rejected on the next$$, false),
  (2, $$One text can have two meanings, such as two ways to group `8 - 4 - 2`$$, true),
  (3, $$One text can have infinitely many symbols, so that the parser never stops$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'minimal-dfa-is-unique', 'medium',
         $$Two people each build a DFA with the fewest possible states for the same regular language. How do their machines compare?$$,
         $$Each state of a smallest DFA stands for a group of prefixes that no ending can tell apart. The language itself fixes these groups and the moves between them. Smallest NFAs can really differ.$$,
         'https://en.wikipedia.org/wiki/DFA_minimization#Minimal_DFA',
         ARRAY['minimal-dfa', 'myhill-nerode']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They are the same, apart from the names of the states$$, true),
  (1, $$They have equally many states, but the moves can differ$$, false),
  (2, $$They can have different numbers of states, as each is the best of its kind$$, false),
  (3, $$They are the same only if the language is finite$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-derivations-one-tree', 'medium',
         $$In a context-free grammar, the same string can be derived by applying rules in two different orders. Does this prove that the grammar is ambiguous?$$,
         $$If a rule gives `S → A B`, you can expand `A` first or `B` first and still end up with the same tree. Ambiguity means that some string has two different parse trees.$$,
         'https://en.wikipedia.org/wiki/Ambiguous_grammar#An_unambiguous_grammar_with_multiple_derivations',
         ARRAY['ambiguity', 'parse-trees']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$No, because both orders may give the same parse tree$$, true),
  (1, $$No, because ambiguity means that every string has two parse trees$$, false),
  (2, $$Yes, because each order of steps gives its own parse tree$$, false),
  (3, $$Yes, because an unambiguous grammar allows only one order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subset-of-regular-may-not-be-regular', 'medium',
         $$The language `L` is regular. What can you say about the languages that are subsets of `L`?$$,
         $$The set of all strings over an alphabet is regular, and every language over it is a subset. Regular means simple to describe, not small: picking out certain strings can take a more powerful machine.$$,
         'https://cs.uwaterloo.ca/~s4bendav/CS360/CS360Lec2.pdf#page=5',
         ARRAY['regular-languages', 'closure']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All of them are regular, as they are smaller than `L`$$, false),
  (1, $$Only the infinite ones are sure to be regular$$, false),
  (2, $$Some of them may be languages that are not regular$$, true),
  (3, $$None of them is regular, apart from `L` itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nfa-complement-by-swapping-fails', 'hard',
         $$Swapping the accepting and non-accepting states of a DFA gives a machine for exactly the strings that the DFA rejects. Why can this fail for an NFA?$$,
         $$An NFA accepts if any one run succeeds, and after the swap the failed run becomes a successful one. The safe way is to turn the NFA into a DFA first, and then swap.$$,
         'https://cs.uwaterloo.ca/~watrous/ToC-notes/ToC-notes.04.pdf#page=8',
         ARRAY['nfa', 'closure', 'complement']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One string can have both a successful run and a failed run, so both machines accept it$$, true),
  (1, $$The strings that an NFA rejects can form a language that no finite automaton accepts$$, false),
  (2, $$The start state of an NFA is always accepting, so after the swap no string is accepted$$, false),
  (3, $$The swap also reverses the direction of the moves, so each string is read backwards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pumping-lemma-works-one-way', 'hard',
         $$By the pumping lemma, every long enough string in a regular language has a non-empty part near its start that can be repeated any number of times without leaving the language. You find that `L` has this property too. What follows?$$,
         $$The lemma says that regular languages have the property, not that only regular languages do. It can show that a language is not regular. To show that one is regular, give an automaton or a regular expression.$$,
         'https://en.wikipedia.org/wiki/Pumping_lemma_for_regular_languages#Invalidity_of_the_lemma_converse',
         ARRAY['pumping-lemma', 'non-regular']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`L` must be regular, as the property holds for regular languages only$$, false),
  (1, $$`L` may or may not be regular, as some non-regular languages have it too$$, true),
  (2, $$`L` must be regular if it is infinite, but may not be if it is finite$$, false),
  (3, $$`L` must be context-free, but it cannot be regular as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bounded-nesting-is-regular', 'hard',
         $$No finite automaton can check whether brackets `(` and `)` are balanced in every string. Could one do it if strings with brackets nested more than 10 deep are simply to be rejected?$$,
         $$What defeats a finite automaton is a need for unlimited memory, not a long input. A limit on depth is a limit on what must be remembered, even though the strings can still be of any length.$$,
         'https://arxiv.org/pdf/2010.07515#page=5',
         ARRAY['non-regular', 'finite-memory', 'nesting']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes: limited depth means limited length, so there are only finitely many strings$$, false),
  (1, $$No: the strings can still be of any length, so there is no limit to the count$$, false),
  (2, $$No: matching brackets always takes a stack, even when the depth is limited$$, false),
  (3, $$Yes: one state for each depth from 0 to 10, and one for failure, are enough$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'infinite-union-need-not-be-regular', 'hard',
         $$The union of two regular languages is always regular. Why is the union of infinitely many regular languages not always regular?$$,
         $$A language with one string is always regular. If infinite unions kept languages regular, every language would be regular, which is false. Joining two languages at a time only ever covers finitely many.$$,
         'https://cs.uwaterloo.ca/~s4bendav/CS360/CS360Lec2.pdf#page=5',
         ARRAY['closure', 'regular-languages']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An infinite union has infinitely many strings, and regular languages are finite$$, false),
  (1, $$An infinite union needs an infinite alphabet, which no automaton can read$$, false),
  (2, $$Any union of languages is context-free, and so it cannot be regular as well$$, false),
  (3, $$Any language at all is a union of languages with just one string each$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'nondeterminism-helps-pushdown-automata', 'hard',
         $$Nondeterminism does not let finite automata accept any new languages. Does it let pushdown automata, which have a stack, accept new ones?$$,
         $$To check a palindrome of even length, the machine can stack the first half, guess where the middle is, and compare the rest. A deterministic one has no way to know when it has reached the middle.$$,
         'https://en.wikipedia.org/wiki/Deterministic_context-free_language#Description',
         ARRAY['pushdown-automata', 'nondeterminism']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes: for example, it can read symbols that are deep in the stack$$, false),
  (1, $$No: the subset construction removes the guesses, just as it does for an NFA$$, false),
  (2, $$Yes: for example, it can guess where the middle of a palindrome is$$, true),
  (3, $$No: each guess can be replaced by pushing one more symbol onto the stack$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'two-stacks-make-a-tape', 'hard',
         $$A pushdown automaton is given a second stack. How does this change its power?$$,
         $$One stack holds what is to the left of the reading position on a tape, and the other holds the rest. Moving along the tape pops a symbol from one stack and pushes it onto the other. A single stack loses whatever it pops.$$,
         'https://en.wikipedia.org/wiki/Pushdown_automaton#Turing_machines',
         ARRAY['pushdown-automata', 'turing-machines', 'language-hierarchy']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It gains no new languages, as two stacks can always be merged into one$$, false),
  (1, $$It becomes as powerful as a Turing machine, a model of a general computer$$, true),
  (2, $$It gains only languages with two kinds of brackets, one kind for each stack$$, false),
  (3, $$It becomes less powerful, as it must keep both stacks at the same height$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'comparing-automata-and-grammars', 'hard',
         $$A program is to be given two descriptions of languages, and must always say correctly whether they describe the same language. For which kind of description is this possible?$$,
         $$From two DFAs you can build one that accepts just the strings on which they disagree, and then check whether it accepts anything. For context-free grammars, the problem is undecidable: no program is right for every pair.$$,
         'https://introtcs.org/public/lec_08a_restricted_models.html#summary-of-semantic-properties-for-regular-expressions-and-context-free-grammars',
         ARRAY['equivalence', 'decidability', 'grammars']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$For two DFAs, but not for two context-free grammars$$, true),
  (1, $$For two context-free grammars, but not for two DFAs$$, false),
  (2, $$For both kinds, as each description is finite$$, false),
  (3, $$For neither kind, as the languages can be infinite$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'one-stack-matches-only-once', 'hard',
         $$A machine with one stack can check `a^n b^n`: `n` copies of `a`, then `n` copies of `b`. What goes wrong with `a^n b^n c^n`, which adds `n` copies of `c`?$$,
         $$Comparing the `a`s with the `b`s pops the count off the stack. This is only the intuition: the proof that the language is not context-free uses a version of the pumping lemma.$$,
         'https://arxiv.org/pdf/2102.10094#page=9',
         ARRAY['pushdown-automata', 'context-free', 'non-context-free']
  FROM topics WHERE slug = 'automata-formal-languages'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The stack has a fixed height, so it overflows when there are three long blocks$$, false),
  (1, $$The stack can hold only two kinds of symbol, but this language has three$$, false),
  (2, $$The machine cannot tell where the `b`s end, so it cannot find the first `c`$$, false),
  (3, $$Checking the `b`s uses up the stored count, so nothing is left to check the `c`s$$, true)
) AS v(position, text, is_correct);
