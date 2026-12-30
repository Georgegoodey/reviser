INSERT INTO topics (slug, title, path, description) VALUES ('uncertainty-reinforcement-learning', $$Uncertainty and reinforcement learning$$, ARRAY['Artificial Intelligence', 'Reasoning and decisions'], $$Acting well without being certain: conditional probability, Bayes' rule, Bayesian networks, naive Bayes, hidden Markov models, utility, Markov decision processes, exploration, bandits, Q-learning, policy gradients and the design of rewards.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'conditional-probability', 'easy',
         $$What does `P(A | B)` mean?$$,
         $$The bar means "given". Only the cases in which B is true are considered, and the question is how often A is true among them.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/bayes-nets/probability.html#61-probability-rundown',
         ARRAY['probability']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The probability that A was what caused B to happen$$, false),
  (1, $$The probability that both A and B are true$$, false),
  (2, $$The probability that A is true, or B, or both$$, false),
  (3, $$The probability of A when B is known to be true$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prior-belief', 'easy',
         $$Bayes' rule updates a belief when new evidence arrives. What is the prior?$$,
         $$The prior is the belief before the evidence is taken into account. Combined with how likely the evidence is under each possibility, it gives the updated belief, called the posterior.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch9.S1.html#SS2.SSSx2',
         ARRAY['bayes-rule']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The belief after the evidence has been used$$, false),
  (1, $$How likely the evidence is if the belief is true$$, false),
  (2, $$How often this evidence is seen in general$$, false),
  (3, $$The belief held before the evidence is seen$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'markov-property', 'easy',
         $$What does the Markov property say about a sequence of states?$$,
         $$The present state holds everything about the past that matters for what comes next. The next state still depends on the present one, and it may still be random.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/hmms/markov.html#81-markov-models',
         ARRAY['markov-property']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$All the earlier states matter equally for predicting the next one$$, false),
  (1, $$Every state is independent of all the other states in the sequence$$, false),
  (2, $$Given the present state, the past does not help to predict the next$$, true),
  (3, $$The next state follows from the present one with complete certainty$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'policy-definition', 'easy',
         $$In a Markov decision process, what is a policy?$$,
         $$Actions can have random results, so a fixed list of steps is not enough. A policy covers every state that the agent may end up in.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/mdp/solve.html#42-solving-markov-decision-processes',
         ARRAY['markov-decision-processes', 'policies']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A rule that gives an action for each state$$, true),
  (1, $$A score that says how good each state is$$, false),
  (2, $$A model of how the actions change the state$$, false),
  (3, $$A fixed list of actions to be taken in order$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-choice-risk', 'easy',
         $$An agent always picks the action that has looked best so far. What is the main risk?$$,
         $$Its estimates come from limited experience. Without some exploration it never gathers the evidence that would show that a neglected action is better.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch13.S5.html',
         ARRAY['exploration']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It may change its action too often to learn anything$$, false),
  (1, $$It may forget how good its favourite action has been$$, false),
  (2, $$It may earn less at each step than by pure chance$$, false),
  (3, $$It may never find out that another action is better$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-discount-factor', 'easy',
         $$A reward is multiplied by a discount factor between 0 and 1 for each step that it lies in the future. How does an agent behave if the factor is close to 0?$$,
         $$With a factor near 0, later rewards shrink to almost nothing, so mainly the next reward counts. A factor near 1 makes the agent far-sighted.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch12.S5.html',
         ARRAY['discounting']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It avoids every action with a random result$$, false),
  (1, $$It cares about near and far rewards equally$$, false),
  (2, $$It cares almost only about the next reward$$, true),
  (3, $$It picks its actions almost purely at random$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'hidden-state', 'easy',
         $$What is hidden in a hidden Markov model?$$,
         $$The state changes from step to step but is never seen directly. Each step gives an observation that depends on the state, such as an umbrella that hints at rain.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/hmms/hmm.html#82-hidden-markov-models',
         ARRAY['hidden-markov-models']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The order in which the observations were in fact made$$, false),
  (1, $$The true state, which is seen only through observations$$, true),
  (2, $$The observations, which are thrown away after each step$$, false),
  (3, $$The rules of the model, which the designer never sees$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'value-and-reward', 'easy',
         $$In reinforcement learning, how does the value of a state differ from the reward received there?$$,
         $$Reward says what is good right now. Value adds up the rewards that can be expected from that state onwards, so a state with a low reward can still have a high value.$$,
         'https://www.andrew.cmu.edu/course/10-703/textbook/BartoSutton.pdf#page=28',
         ARRAY['value-functions', 'rewards']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Value also counts the rewards expected later$$, true),
  (1, $$Value is known at once, reward only at the end$$, false),
  (2, $$Value counts only the largest single reward$$, false),
  (3, $$Value is set by the designer, reward is learned$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rarer-disease-same-test', 'medium',
         $$The same medical test is used in a group in which the disease is much rarer. It sometimes gives a false positive, and its error rates have not changed. What happens to the chance that a person with a positive result has the disease?$$,
         $$Fewer people have the disease, so there are fewer true positives, while healthy people still give false ones at the same rate. False results therefore make up more of the positives.$$,
         'https://chrispiech.github.io/probabilityForComputerScientists/en/part1/bayes_theorem/',
         ARRAY['bayes-rule', 'base-rates']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It rises, as a positive result is now rarer$$, false),
  (1, $$It falls, as the test now misses more of the ill$$, false),
  (2, $$It stays the same, as the test has not changed$$, false),
  (3, $$It falls, as more of the positives are false$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'naive-bayes-assumption', 'medium',
         $$What is the "naive" assumption of a naive Bayes classifier?$$,
         $$It assumes that, within a class, knowing one feature says nothing about the others. This is rarely quite true, but it replaces one huge probability table with many small ones.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/ml/naive-bayes.html#92-naive-bayes',
         ARRAY['naive-bayes', 'independence']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Features are independent once the class is known$$, true),
  (1, $$All classes are equally likely before any data$$, false),
  (2, $$Features are independent of the class itself$$, false),
  (3, $$All features are equally useful for telling classes apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'unseen-word-smoothing', 'medium',
         $$A naive Bayes spam filter saw the word "invoice" in spam, but never in a normal email. Its probabilities are plain counts from the training data. A normal email with this word arrives. What happens?$$,
         $$The probabilities of the words are multiplied, so a single zero wipes out all the other evidence. Smoothing avoids this by giving unseen words a small probability.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/ml/naive-bayes.html#923-smoothing',
         ARRAY['naive-bayes', 'smoothing']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$"Normal" gets a small penalty that other words can outweigh$$, false),
  (1, $$"Normal" gets a score of zero, whatever the other words are$$, true),
  (2, $$The word is skipped, and the other words decide the result$$, false),
  (3, $$"Normal" and "spam" end up with exactly the same score$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'explaining-away', 'medium',
         $$A burglary or an earthquake can set off an alarm, and the two are independent. The alarm rings. Then you learn that there was an earthquake. What happens to the probability of a burglary?$$,
         $$The alarm made both causes more likely. Once the earthquake accounts for it, there is less reason to suspect a burglary, though both could have happened. This is called explaining away.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch9.S3.html#SS2',
         ARRAY['bayesian-networks', 'independence']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays the same, because the two events are independent$$, false),
  (1, $$It rises, because the alarm now has two possible causes$$, false),
  (2, $$It falls, because the earthquake accounts for the alarm$$, true),
  (3, $$It becomes zero, because an alarm has only a single cause$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'risk-aversion-utility', 'medium',
         $$A person prefers a sure £50 to a fair coin toss for £100 or nothing. How can expected utility theory explain this?$$,
         $$Both options average £50, but the theory averages utility, not money. If the second £50 adds less utility than the first, the sure amount has the higher expected utility.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/vpis/utilities.html#71-utilities',
         ARRAY['utility', 'risk']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each extra pound adds less utility than the one before$$, true),
  (1, $$The person must believe that the coin toss is not fair$$, false),
  (2, $$It cannot, because both of the options average £50$$, false),
  (3, $$Each extra pound adds more utility than the one before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'bandit-problem', 'medium',
         $$What makes a standard multi-armed bandit problem simpler than a full reinforcement learning problem?$$,
         $$A bandit has only one situation, and each choice affects only the reward received now. In the full problem, actions also lead to new states with different prospects.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch13.S5.html',
         ARRAY['bandits']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$There is no need to try actions that look worse so far$$, false),
  (1, $$An action does not change the situation faced next$$, true),
  (2, $$Each of the actions can be tried only a single time$$, false),
  (3, $$The average reward of each action is known in advance$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sparse-reward', 'medium',
         $$A robot gets a reward only when it completes a long task. Why does learning by trial and error barely get started?$$,
         $$Early behaviour is close to random and almost never completes the task. Until a reward is seen, nothing tells the agent which of its actions were good.$$,
         'https://www.andrew.cmu.edu/course/10-703/textbook/BartoSutton.pdf#page=491',
         ARRAY['rewards', 'sparse-rewards']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The robot is punished each time it does not succeed$$, false),
  (1, $$Random attempts almost never arrive at the reward$$, true),
  (2, $$A rare reward makes the robot stop exploring early$$, false),
  (3, $$A single reward is too small to change the policy$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-based-learning', 'medium',
         $$What sets model-based reinforcement learning apart from model-free reinforcement learning?$$,
         $$A model predicts the next state and reward, so the agent can plan by trying actions in the model first. Both kinds may use neural networks, and both need rewards.$$,
         'https://spinningup.openai.com/en/latest/spinningup/rl_intro2.html#model-free-vs-model-based-rl',
         ARRAY['model-based', 'model-free']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It uses a neural network to choose each of its actions$$, false),
  (1, $$It uses rewards, which the other kind does not$$, false),
  (2, $$It uses predictions of what each action leads to$$, true),
  (3, $$It uses recordings of experts instead of trials$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'policy-iteration-stops', 'medium',
         $$An agent knows exactly how its actions change the world. Policy iteration repeats two steps: work out the value of every state under the current policy, then pick the action that looks best in each state. What does it mean if this leaves the policy unchanged?$$,
         $$If a better policy existed, some action would look better in at least one state, and the second step would switch to it. So the method does not get stuck at a policy that is merely good.$$,
         'https://inst.eecs.berkeley.edu/~cs188/textbook/mdp/policies-iteration.html#44-policy-iteration',
         ARRAY['policies', 'planning']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is the best policy only among those much like it$$, false),
  (1, $$The values of the states must have been wrong$$, false),
  (2, $$No other policy can give any state a higher value$$, true),
  (3, $$More rounds are needed before the policy improves$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reversed-arrow', 'hard',
         $$A Bayesian network for two dependent variables has an arrow from A to B. Could a network with the arrow from B to A describe the same joint probabilities?$$,
         $$The joint probability can be split as P(A) times P(B given A), or as P(B) times P(A given B). The arrow shows how the tables are arranged, and does not by itself prove a cause.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch9.S3.html',
         ARRAY['bayesian-networks', 'causality']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Yes, any joint distribution of the two can be written both ways$$, true),
  (1, $$No, because turning the arrow makes A and B independent$$, false),
  (2, $$Yes, but only if A and B are equally likely to be true$$, false),
  (3, $$No, because an arrow has to run from a cause to its effect$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'likely-states-likely-path', 'hard',
         $$In a hidden Markov model, you use all the observations to find the most probable state at each time step, one step at a time. Why might this list not be the most probable sequence of states?$$,
         $$Each step is judged alone, so the list can contain a move between two states that is rare or even impossible. Finding the best sequence means scoring whole paths.$$,
         'https://en.wikipedia.org/wiki/Forward%E2%80%93backward_algorithm#Backward_probabilities',
         ARRAY['hidden-markov-models', 'sequences']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can name only the states that were seen in training$$, false),
  (1, $$It ignores the observations made at the later time steps$$, false),
  (2, $$It uses only the starting probabilities of the states$$, false),
  (3, $$It ignores how likely the moves between the states are$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'worthless-information', 'hard',
         $$You are deciding whether to take an umbrella. When is even a perfect weather forecast worth nothing for this decision?$$,
         $$Information has value only through better decisions. If you would do the same after every possible forecast, knowing it gains you nothing.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch12.S4.html',
         ARRAY['utility', 'value-of-information']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When it will probably say what you expect$$, false),
  (1, $$When the forecast can be had free of charge$$, false),
  (2, $$When you would act the same whatever it said$$, true),
  (3, $$When rain and sunshine seem equally likely to you$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'q-learning-off-policy', 'hard',
         $$A Q-learning agent takes some random actions in order to explore. In what sense is its learning "off-policy"?$$,
         $$It updates its estimates as if the best-looking action will be taken next, whatever the agent then does. It can thus learn the best policy from exploratory behaviour.$$,
         'https://artint.info/3e/html/ArtInt3e.Ch13.S7.html',
         ARRAY['q-learning', 'off-policy']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It learns the value of exactly the policy it follows$$, false),
  (1, $$It learns without ever taking an action in the world$$, false),
  (2, $$It learns only the rewards and never finds a policy$$, false),
  (3, $$It learns about one policy while it acts by another$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'on-policy-near-cliff', 'hard',
         $$The shortest path runs beside a cliff, and the agent sometimes takes a random step. Why does Sarsa, an on-policy method, tend to learn a safer path than Q-learning does?$$,
         $$Sarsa learns the value of what the agent really does, random steps included, so states beside the cliff look bad. Q-learning values them as if no random step would follow.$$,
         'https://www.andrew.cmu.edu/course/10-703/textbook/BartoSutton.pdf#page=154',
         ARRAY['sarsa', 'q-learning', 'on-policy']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It takes far fewer random steps than Q-learning does$$, false),
  (1, $$Its values include the cost of its own random steps$$, true),
  (2, $$Its values include a larger penalty for each fall$$, false),
  (3, $$It has a map of the cliff before it starts to learn$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'circling-for-bonus', 'hard',
         $$To guide learning, extra rewards are added for progress towards a goal. Rewards are not discounted. Which design makes sure that walking in circles earns nothing extra?$$,
         $$If each change of distance is paid for in both directions, a loop always adds up to zero. Paying only for progress lets the agent step back and forth to collect bonuses.$$,
         'https://people.eecs.berkeley.edu/~russell/papers/icml99-shaping.pdf#page=2',
         ARRAY['reward-shaping']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A step closer and a step away both earn a bonus$$, false),
  (1, $$A step away costs as much as a step closer earns$$, true),
  (2, $$A step closer earns much less than reaching the goal$$, false),
  (3, $$A step closer earns a bonus, a step away costs nothing$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'maximisation-bias', 'hard',
         $$Q-learning uses the highest of several noisy estimates as the value of the next state. Why does this tend to come out too high?$$,
         $$Some estimates are too high by chance and some too low. Picking the highest favours those with lucky errors, even if each estimate alone is right on average.$$,
         'https://www.andrew.cmu.edu/course/10-703/textbook/BartoSutton.pdf#page=156',
         ARRAY['q-learning', 'bias']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The highest one often owes its place to a lucky error$$, true),
  (1, $$Noise pushes every single one of the estimates upwards$$, false),
  (2, $$The estimates of all the actions are added together$$, false),
  (3, $$The highest one is always based on the oldest rewards$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'policy-gradient-baseline', 'hard',
         $$A policy gradient method makes actions more likely when they lead to high returns. Often a baseline, such as the average return from that state, is subtracted from the return first. Why?$$,
         $$The baseline does not depend on the action, so it leaves the average update unchanged. It can remove much of the random variation between updates, which speeds up learning.$$,
         'https://www.andrew.cmu.edu/course/10-703/textbook/BartoSutton.pdf#page=351',
         ARRAY['policy-gradients', 'variance']
  FROM topics WHERE slug = 'uncertainty-reinforcement-learning'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Updates vary less, but keep the same average$$, true),
  (1, $$The agent aims for a goal that is easier to reach$$, false),
  (2, $$Updates can be made without any new experience$$, false),
  (3, $$Returns become smaller, so the agent explores more$$, false)
) AS v(position, text, is_correct);
