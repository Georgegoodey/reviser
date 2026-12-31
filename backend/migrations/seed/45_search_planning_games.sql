INSERT INTO topics (slug, title, path, description) VALUES ('search-planning-games', $$Search, planning and games$$, ARRAY['Artificial Intelligence', 'Reasoning and decisions'], $$How a program can reason its way to a decision: states, actions and goals, kinds of environment, heuristics, local search and simulated annealing, constraint satisfaction, minimax and alpha-beta pruning, chance nodes, Monte Carlo tree search, planning with preconditions and effects, and forward and backward chaining.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'solution-is-a-path', 'easy',
         $$In a search problem with one start state and predictable actions, what does a search algorithm such as breadth-first search return as its solution?$$,
         $$The search explores partial plans from the start state. When one of them reaches a goal state, its actions are a plan that can be carried out from the start.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/uninformed.html#13-uninformed-search',
         ARRAY['search', 'states']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The set of actions allowed in the start state$$, false),
  (1, $$A list of every state that can be reached$$, false),
  (2, $$The state that has the most actions available$$, false),
  (3, $$A series of actions from the start to a goal$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stochastic-environment', 'easy',
         $$What makes an environment stochastic from an agent's point of view?$$,
         $$In a stochastic environment an action has several possible outcomes, each with some probability. Limited sight, a changing world and other agents are separate properties.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/agents.html#11-agents',
         ARRAY['environments', 'agents']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The agent can see only a part of the current state$$, false),
  (1, $$The same action in the same state can turn out differently$$, true),
  (2, $$The world keeps changing while the agent is still thinking$$, false),
  (3, $$Other agents act in it and follow goals of their own$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'heuristic-estimate', 'easy',
         $$What does an informed search use that an uninformed search does not?$$,
         $$A heuristic estimates how far each state is from a goal, which lets the search try promising states first. It is only an estimate, so it does not by itself promise the best path.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/informed.html#141-heuristics',
         ARRAY['search', 'heuristics']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A record of the states that were already visited$$, false),
  (1, $$A proof that the first path found is the best one$$, false),
  (2, $$An estimate of how far each state is from a goal$$, true),
  (3, $$A full map of every state, drawn up in advance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hill-climbing-local-maximum', 'easy',
         $$Hill climbing always moves to the best neighbouring state and stops when no neighbour is better. What is its main weakness?$$,
         $$It never accepts a worse state, so it cannot leave a point that beats all its neighbours, even if a far better state exists elsewhere. Restarting from random states helps.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/local.html#151-hill-climbing-search',
         ARRAY['local-search']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can stop at a state that is only the best nearby$$, true),
  (1, $$It can keep switching between the same two states for ever$$, false),
  (2, $$It can be used only if there is exactly one best state$$, false),
  (3, $$It has to remember every state that it has visited$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'evaluation-function', 'easy',
         $$A chess program cannot search to the end of the game. What does it use an evaluation function for?$$,
         $$The search stops at some depth. The evaluation function gives an estimate for the positions there, in place of the true result of the game, which is unknown.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/minimax.html#322-evaluation-functions',
         ARRAY['games', 'evaluation-functions']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To choose how many moves ahead the opponent can see$$, false),
  (1, $$To decide which moves are legal in the current position$$, false),
  (2, $$To prove that the chosen move leads to a certain win$$, false),
  (3, $$To estimate how good a position is where the search stops$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'minimax-opponent', 'easy',
         $$In a two-player game, one side's gain is the other side's loss. What does minimax assume about the opponent?$$,
         $$Minimax takes the lowest value at the opponent's turns, which is what a perfect opponent would pick. Against a weaker opponent this can be too cautious.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/minimax.html#32-minimax',
         ARRAY['games', 'minimax']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They repeat the mistakes of their earlier games$$, false),
  (1, $$They look only one move ahead when they choose$$, false),
  (2, $$They always pick the move that is worst for us$$, true),
  (3, $$They pick each legal move with the same chance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'action-preconditions', 'easy',
         $$In planning, an action is described by its preconditions and its effects. What are the preconditions?$$,
         $$Preconditions must hold before the action can be carried out. The effects say what the action then changes.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch6.S1.html#SS2',
         ARRAY['planning']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$What becomes true once the action has been taken$$, false),
  (1, $$What must stay true until the whole plan has ended$$, false),
  (2, $$What the agent wants to be true at the very end$$, false),
  (3, $$What must be true before the action can be taken$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'forward-chaining', 'easy',
         $$A knowledge base holds facts and if-then rules. How does forward chaining work?$$,
         $$Forward chaining applies any rule whose conditions are all known and adds its conclusion, until nothing new follows. Starting from the question instead is called backward chaining.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch5.S3.html#SS2.SSSx1',
         ARRAY['knowledge-bases', 'inference']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It guesses an answer and drops the rules that disagree with it$$, false),
  (1, $$It tries every mix of true and false for all the statements$$, false),
  (2, $$It starts from the facts and adds whatever the rules allow$$, true),
  (3, $$It starts from the question and looks for rules that prove it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'relaxed-problem-heuristic', 'medium',
         $$You drop some of a puzzle's restrictions, solve the easier puzzle exactly, and use its lowest cost as a heuristic. Why does this never overestimate the cost of the real puzzle?$$,
         $$Any solution that respects all the restrictions is also allowed in the easier puzzle. The cheapest solution of the easier puzzle therefore costs the same or less.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch3.S6.html#SS3',
         ARRAY['heuristics']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The easier puzzle always needs half as many moves$$, false),
  (1, $$The dropped restrictions matter only in rare states$$, false),
  (2, $$The easier puzzle has fewer states to be searched$$, false),
  (3, $$Every real solution also solves the easier puzzle$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'iterative-deepening-repeats', 'medium',
         $$Iterative deepening runs a depth-first search with a depth limit of 1, then 2, then 3, and so on. When each state has many successors, why does repeating the shallow levels cost little?$$,
         $$When the tree branches a lot, each level is far larger than all the levels above it together. Repeating the small upper levels adds little to the work on the deepest one.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch3.S5.html#SS3',
         ARRAY['search', 'iterative-deepening']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each run starts at the depth where the last one ended$$, false),
  (1, $$Nearly all of the nodes lie in the deepest level$$, true),
  (2, $$The shallow levels are stored and then read back$$, false),
  (3, $$Shallow nodes have fewer successors than deep ones$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'annealing-temperature', 'medium',
         $$Simulated annealing sometimes accepts a move to a worse state. How does this change as its temperature is lowered?$$,
         $$A high temperature lets the search roam and leave poor regions. As the temperature falls, worse moves become less likely and the search settles down.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/local.html#152-simulated-annealing-search',
         ARRAY['local-search', 'simulated-annealing']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Worse moves are accepted less and less often$$, true),
  (1, $$Worse moves stay as likely, but become shorter$$, false),
  (2, $$Better moves are refused more and more often$$, false),
  (3, $$Worse moves are accepted more and more often$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'arc-consistency', 'medium',
         $$A rule links two variables, `X` and `Y`. Each has a list of values that are still possible. What does arc consistency from `X` to `Y` guarantee?$$,
         $$A value of `X` with no allowed partner in `Y` can never be part of a solution, so it is removed. The values that stay each have at least one partner.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/csp/filtering.html#23-filtering',
         ARRAY['constraint-satisfaction']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each value left for `X` fits at least one value left for `Y`$$, true),
  (1, $$Both `X` and `Y` have only a single possible value left$$, false),
  (2, $$The lists of values left for `X` and for `Y` are exactly the same$$, false),
  (3, $$Each value left for `X` fits every one of the values left for `Y`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fewest-remaining-values', 'medium',
         $$A program gives values to variables one at a time and backtracks when it gets stuck. Why choose next the variable with the fewest possible values left?$$,
         $$This variable is the most likely to run out of values. Trying it early exposes a dead end before much work is spent below it.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/csp/ordering.html#24-ordering',
         ARRAY['constraint-satisfaction', 'backtracking']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That variable is bound by the fewest constraints$$, false),
  (1, $$If this branch must fail, it tends to fail sooner$$, true),
  (2, $$It leaves the most choices to the other variables$$, false),
  (3, $$It makes sure that backtracking is never needed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alpha-beta-result', 'medium',
         $$Alpha-beta pruning is added to a minimax search that keeps the same depth and evaluation function. What happens to the value found for the current position?$$,
         $$Alpha-beta skips only branches that cannot affect the choice above them. The value of the current position is therefore exactly the minimax value, usually found with less work.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/minimax.html#321-alpha-beta-pruning',
         ARRAY['games', 'alpha-beta']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is a close estimate of the old value$$, false),
  (1, $$It always stays exactly the same as before$$, true),
  (2, $$It is the same only if good moves come first$$, false),
  (3, $$It is higher, as weak replies are skipped$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'actions-as-features', 'medium',
         $$Why do planners describe an action by its preconditions and effects, and not by a table that gives the next state for every state?$$,
         $$A state combines many features, and every added feature multiplies the number of states. A short description of what an action needs and changes covers all of them at once.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch6.S1.html#SS1',
         ARRAY['planning', 'representation']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A table cannot show that an action changes the state$$, false),
  (1, $$The effects of an action are not known before it runs$$, false),
  (2, $$The number of states grows far too quickly for a table$$, true),
  (3, $$A table can be used only when no goal has been set$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chance-node-value', 'medium',
         $$A game tree for a dice game has chance nodes for the rolls. How is the value of a chance node worked out?$$,
         $$A chance node takes the expected value: each outcome counts in proportion to its probability. Taking the worst outcome would treat the dice as an enemy.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/expectimax.html#33-expectimax',
         ARRAY['games', 'chance']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As the average of its outcomes, weighted by probability$$, true),
  (1, $$As the lowest value among all of its possible outcomes$$, false),
  (2, $$As the midpoint between its best and its worst outcome$$, false),
  (3, $$As the value of whichever outcome is the most probable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tree-search-rollout', 'medium',
         $$In basic Monte Carlo tree search, how does the program judge a newly added position?$$,
         $$It plays games on from the position to the end, for example with random moves, and counts how they turn out. No hand-written evaluation function is needed.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/monte-carlo.html#35-monte-carlo-tree-search',
         ARRAY['games', 'monte-carlo-tree-search']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It looks the position up in a table made by experts$$, false),
  (1, $$It plays games on from there and records the results$$, true),
  (2, $$It counts how many legal moves the position offers$$, false),
  (3, $$It searches every line of play from there to the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'combine-heuristics', 'hard',
         $$You have two heuristics that never overestimate the remaining cost. You want one that also never overestimates and is as close to the true cost as you can make it. What should it return for each state?$$,
         $$Both numbers are at or below the true cost, so the larger one is too, and it is the closer of the two. Their sum could go above the true cost.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/informed.html#145-dominance',
         ARRAY['heuristics']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The average of the two estimates$$, false),
  (1, $$The smaller of the two estimates$$, false),
  (2, $$The larger of the two estimates$$, true),
  (3, $$The sum of the two estimates$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'arc-consistent-unsolvable', 'hard',
         $$A program has made every arc of a constraint problem consistent, so each value fits some value of each linked variable. Several values are left for each variable. What does this show?$$,
         $$Arc consistency checks one constraint at a time. Three variables may each fit in pairs while no choice satisfies all the constraints together.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch4.S3.html',
         ARRAY['constraint-satisfaction']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There may still be no valid solution at all$$, true),
  (1, $$Any choice among the values left is a solution$$, false),
  (2, $$There are at least two different solutions$$, false),
  (3, $$There is a solution, but it must be searched for$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'beam-search-pooling', 'hard',
         $$Local beam search keeps `k` states at a time. How does it differ from `k` separate hill-climbing runs?$$,
         $$The next `k` states are the best of all the successors together. A state with several good successors can therefore push out the successors of weaker states, which separate runs never do.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/search/local.html#153-local-beam-search',
         ARRAY['local-search', 'beam-search']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It moves each of the `k` states to its own best successor$$, false),
  (1, $$It runs the `k` searches in turn and stops at the first result$$, false),
  (2, $$It holds each of the `k` states in its own part of the space$$, false),
  (3, $$It keeps the best `k` of all the successors pooled together$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'alpha-beta-move-order', 'hard',
         $$Why does alpha-beta pruning skip the most when strong moves are examined first?$$,
         $$A branch is skipped once it is known to be no better than something already found. The sooner a strong move is found, the sooner later branches fail that comparison.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch14.S3.html#SS1',
         ARRAY['games', 'alpha-beta']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The search always ends as soon as one strong move is found$$, false),
  (1, $$A strong move can be scored without any search below it$$, false),
  (2, $$A strong move leaves the opponent with fewer legal replies$$, false),
  (3, $$A good early result makes it easier to rule out other moves$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'pruning-chance-nodes', 'hard',
         $$A program has looked at some outcomes of a chance node, but not at all of them. Values in this game have no known limits. Why can it not skip the rest?$$,
         $$The value of the node is a weighted average of all its outcomes. Without limits on the values, one unseen outcome could move that average to anything. Known limits make some pruning possible.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/expectimax.html#33-expectimax',
         ARRAY['games', 'chance', 'pruning']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The order in which the outcomes were listed is not known$$, false),
  (1, $$Every outcome of a chance node has the same probability$$, false),
  (2, $$An unseen outcome could still move the average by any amount$$, true),
  (3, $$Skipping one outcome would change what the player may do$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tree-search-exploration-bonus', 'hard',
         $$Monte Carlo tree search often picks the next move to explore by its win rate plus a bonus that is large for moves tried only a few times. What is the bonus for?$$,
         $$A win rate from a few games is unreliable, so a good move can look bad by chance. The bonus makes the search return to such moves until their results can be trusted.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/games/monte-carlo.html#35-monte-carlo-tree-search',
         ARRAY['monte-carlo-tree-search', 'exploration']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A few unlucky games may have hidden a good move$$, true),
  (1, $$Longer games need more trials than shorter games do$$, false),
  (2, $$Moves that are seldom tried are usually the best$$, false),
  (3, $$All moves have to be tried equally often in the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backward-chaining-loop', 'hard',
         $$A knowledge base has only two rules, "A if B" and "B if A", and no facts. A simple backward chainer that does not check for repeated goals is asked to prove A. What happens?$$,
         $$To prove A it tries to prove B, and to prove B it tries to prove A again, without end. Forward chaining would stop at once, because without facts no rule can add anything.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch5.S3.html#SS2.SSSx2',
         ARRAY['knowledge-bases', 'inference']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It reports that A cannot be proved, and then it stops$$, false),
  (1, $$It goes round in circles and never gives an answer$$, true),
  (2, $$It proves A, because the two rules support each other$$, false),
  (3, $$It adds both A and B to the knowledge base as facts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'defaults-can-be-withdrawn', 'hard',
         $$A timetable program answers "no" whenever a train is not listed. It said there was no 9:00 train. Then a 9:00 train is added to the list, and it says there is one. What does this show about its reasoning?$$,
         $$The program treats anything not listed as false. Such reasoning is called non-monotonic: a new fact can overturn a conclusion that was reasonable before.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch5.S7.html#SS1',
         ARRAY['knowledge-bases', 'closed-world']
  FROM topics WHERE slug = 'search-planning-games'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$New facts can only ever add more conclusions$$, false),
  (1, $$Its first answer did not follow from its own rules$$, false),
  (2, $$Its list of trains must now contradict itself$$, false),
  (3, $$A new fact can cancel an earlier conclusion$$, true)
) AS v(position, text, is_correct);
