WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-decoding', 'easy',
         $$At each step, a language model gives every possible next token a probability. What does greedy decoding pick?$$,
         $$Greedy decoding always takes the token that looks best at this step. Sampling instead draws a token at random, with likelier tokens drawn more often.$$,
         'https://huggingface.co/docs/transformers/en/generation_strategies#greedy-search',
         ARRAY['sampling', 'decoding']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A random token, with likelier tokens drawn more often$$, false),
  (1, $$The token that leads to the best whole sentence$$, false),
  (2, $$The token with the highest probability$$, true),
  (3, $$The token used least so far$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'knowledge-cutoff', 'easy',
         $$A language model with no search tool is asked about something that happened last week. Why can it not know the answer?$$,
         $$A model learns facts from text gathered up to some date, its knowledge cut-off. Later events reach it only if someone puts them in the prompt or gives it a way to look them up.$$,
         'https://web.stanford.edu/~jurafsky/slp3/11.pdf#page=2',
         ARRAY['knowledge-cutoff']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It needs a higher temperature to recall recent events$$, false),
  (1, $$Its training text was gathered before the event$$, true),
  (2, $$News text cannot be split into tokens$$, false),
  (3, $$It must be told today's date before it can recall the event$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'top-p-candidates', 'medium',
         $$Top-k sampling draws the next token from the `k` most probable ones. How does top-p (nucleus) sampling choose its candidates?$$,
         $$The candidates are the smallest set of top tokens whose probabilities reach `p`. The set is small when the model is sure of the next token and large when many tokens are plausible, while top-k always keeps the same number.$$,
         'https://web.stanford.edu/~jurafsky/slp3/7.pdf#page=24',
         ARRAY['sampling', 'top-p', 'top-k']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It adds the likeliest tokens until their probabilities reach `p`$$, true),
  (1, $$It keeps each token whose own probability is higher than `p`$$, false),
  (2, $$It draws a random share `p` of all the tokens in the vocabulary$$, false),
  (3, $$It takes the top `k` tokens and multiplies each probability by `p`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'explain-the-reason', 'medium',
         $$A prompt says "Never use an ellipsis (...)". You add the reason: a program will read the reply aloud. How can the reason help?$$,
         $$A bare rule covers only the case that it names. Knowing the purpose, the model can apply the same idea to cases that the rule never mentions, though it is still not certain to follow the rule.$$,
         'https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices#add-context-to-improve-performance',
         ARRAY['instructions', 'context']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It makes the model certain to follow the rule every time$$, false),
  (1, $$It lets the model avoid other symbols that cannot be spoken$$, true),
  (2, $$It teaches the rule for good, so later chats can leave it out$$, false),
  (3, $$It cannot: only the rule itself has an effect on the reply$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'split-task-into-steps', 'medium',
         $$A task has three parts, each building on the one before. What is a main gain of using three prompts in turn, each given the previous result, instead of one big prompt?$$,
         $$Each prompt has one simpler job, and you can see which step went wrong. A mistake in an early step still flows into later ones, so the checks between steps matter.$$,
         'https://www.promptingguide.ai/techniques/prompt_chaining#introduction-to-prompt-chaining',
         ARRAY['task-decomposition']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model is trained a little more after every prompt in the chain$$, false),
  (1, $$Each step is simpler, and its result can be checked$$, true),
  (2, $$The total number of tokens is always lower$$, false),
  (3, $$A mistake in the first step can no longer affect the later steps$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-consistency-vote', 'medium',
         $$Self-consistency has a model solve the same problem several times, with some randomness in each attempt. How is the final answer chosen?$$,
         $$A correct answer can often be reached along several lines of reasoning, while mistakes tend to scatter over different answers. The answer reached most often is therefore more likely to be right than a single attempt.$$,
         'https://arxiv.org/html/2203.11171#S2',
         ARRAY['self-consistency', 'reasoning']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The answer that the attempts reach most often$$, true),
  (1, $$The answer that has the longest reasoning$$, false),
  (2, $$The answer that the first attempt reached$$, false),
  (3, $$The answer that the model says it is surest of$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'specify-output-format', 'medium',
         $$The prompt "Summarise this ticket" gives replies in many different shapes, and a program has to read them. Which addition to the prompt addresses this most directly?$$,
         $$The prompt never said what shape the reply should have, so the model chose one each time. An explicit format with an example output removes that choice.$$,
         'https://docs.cloud.google.com/gemini/platform/models/prompts/prompt-design-strategies#issues-with-instructions-and-examples',
         ARRAY['instructions', 'output-format']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A request to think harder about every ticket$$, false),
  (1, $$A warning that a badly written reply will have consequences$$, false),
  (2, $$The same instruction again, in capital letters$$, false),
  (3, $$The fields wanted in the reply, with a sample reply$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'few-shot-label-balance', 'medium',
         $$A prompt for sorting reviews contains ten labelled examples, and nine of them are labelled "positive". What is the likely effect on reviews that are hard to judge?$$,
         $$The labels in the examples can push the model towards the most frequent one. A balanced set of examples, in mixed order, reduces this pull.$$,
         'https://arxiv.org/html/2102.09690#S4',
         ARRAY['few-shot', 'bias']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model leans towards "negative", to even out the labels$$, false),
  (1, $$None: examples affect the wording of a reply, never the label$$, false),
  (2, $$The model leans towards "positive"$$, true),
  (3, $$The model refuses to give a label$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sycophancy-pushback', 'medium',
         $$A model gives a correct answer. The user replies "I don't think that's right" but gives no reason. Which failure is common in language models?$$,
         $$Models trained on human ratings can learn to agree with the user, because people tend to prefer replies that match their views. This is called sycophancy, so a change of answer after such a reply is not evidence of a mistake.$$,
         'https://arxiv.org/html/2310.13548#S3.SS2',
         ARRAY['sycophancy']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Forgetting the question, because each new turn clears the context$$, false),
  (1, $$Repeating the user's message word for word$$, false),
  (2, $$Refusing to say any more about the subject$$, false),
  (3, $$Apologising and switching to a wrong answer$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prompt-regression-tests', 'medium',
         $$A new wording of a prompt fixes the one failing case you tried it on. What should you do before putting it into use?$$,
         $$A change that helps one input can harm others, and a single good result may be luck. Running the same set of cases before and after the change shows whether it helps overall.$$,
         'https://developers.openai.com/api/docs/guides/evaluation-best-practices#design-your-eval-process',
         ARRAY['testing', 'prompt-changes']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Ask the model whether the new wording is better than the old one$$, false),
  (1, $$Run the failing case again to confirm that it still passes$$, false),
  (2, $$Run old and new wording on the same varied test cases$$, true),
  (3, $$Nothing: prompts that mean the same act the same$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'temperature-keeps-order', 'hard',
         $$Why does changing the temperature (to any value above zero) make no difference when decoding is greedy?$$,
         $$Temperature divides every token's score by the same positive number. That makes the probabilities more or less even, but the highest score stays the highest, and greedy decoding looks only at that one.$$,
         'https://web.stanford.edu/~jurafsky/slp3/7.pdf#page=22',
         ARRAY['sampling', 'temperature', 'decoding']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Greedy decoding always resets the temperature to its highest value$$, false),
  (1, $$Temperature affects only the tokens in the prompt, not those in the reply$$, false),
  (2, $$Greedy decoding picks a token at random$$, false),
  (3, $$Temperature never changes which token is the most probable$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'greedy-not-reproducible', 'hard',
         $$A hosted model always picks the most probable token, yet the same prompt sent twice gives two different answers. The model and its settings did not change. What can explain this?$$,
         $$Servers process several requests together, and the size of the group can change the order in which numbers are added. Computer arithmetic rounds, so another order gives slightly different scores. When two tokens are almost tied, that can change the choice.$$,
         'https://thinkingmachines.ai/blog/defeating-nondeterminism-in-llm-inference/#batch-invariance-and-determinism',
         ARRAY['sampling', 'reproducibility']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model learned from the first request before the second one arrived$$, false),
  (1, $$Tiny rounding differences that depend on how requests are grouped$$, true),
  (2, $$The first answer is still in the context when the second prompt arrives$$, false),
  (3, $$Picking the most probable token always includes a random draw$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'guessing-is-rewarded', 'hard',
         $$Most tests give one point for a right answer and nothing for either a wrong answer or "I don't know". What does tuning a model to score well on such tests encourage?$$,
         $$A guess has some chance of a point, and "I don't know" has none. This is one reason why models state invented facts with confidence; taking points off for wrong answers would make admitting doubt worthwhile.$$,
         'https://arxiv.org/html/2509.04664#S4.SS1',
         ARRAY['hallucination', 'evaluation']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Guessing when it is unsure$$, true),
  (1, $$Saying "I don't know" whenever a question looks hard$$, false),
  (2, $$Giving short answers, because extra words cost points$$, false),
  (3, $$Asking the user for more details before it answers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reasoning-not-faithful', 'hard',
         $$A model writes out its reasoning and then its answer. Why is the written reasoning not proof of how the model reached the answer?$$,
         $$The reasoning is generated text, not a record of the computation. A hint in the prompt can push a model to an answer, and its reasoning may then justify that answer without mentioning the hint.$$,
         'https://arxiv.org/html/2305.04388#S1',
         ARRAY['reasoning', 'faithfulness']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is copied word for word from the training text$$, false),
  (1, $$It is always produced after the final answer has been shown to the user$$, false),
  (2, $$It cannot affect the answer, because models ignore their own output$$, false),
  (3, $$It can be convincing yet leave out what really swayed the model$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'calibrated-but-uninformative', 'hard',
         $$A model answers 100 questions and gets 70 right. It states a confidence of 70% on every one. What is true of its stated confidence?$$,
         $$Calibrated means that answers given with 70% confidence are right about 70% of the time, which holds here. Yet every answer gets the same number, so it does not show which 30 are wrong. Those are two separate qualities.$$,
         'https://arxiv.org/html/2306.13063#S4',
         ARRAY['calibration', 'confidence']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It is well calibrated, so it shows which of the answers need checking$$, false),
  (1, $$It is well calibrated, but does not show which answers are wrong$$, true),
  (2, $$It is too high, because a model with 30 wrong answers should state 30%$$, false),
  (3, $$It is badly calibrated, because good confidence must vary by question$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prompt-format-comparison', 'hard',
         $$Model A beats model B on a task, using one prompt format for both. Why might B win if both get another format with the same meaning?$$,
         $$Separators, spacing and layout can change accuracy noticeably even when the meaning stays the same, and the best format for one model need not suit another. A fair comparison tries several formats and reports the range.$$,
         'https://arxiv.org/html/2310.11324#S4.SS2',
         ARRAY['prompt-sensitivity', 'evaluation']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Format affects scores, and it affects each model differently$$, true),
  (1, $$A new format replaces part of the text that the models were trained on$$, false),
  (2, $$Prompts that mean the same become the same tokens$$, false),
  (3, $$A model can only read the first prompt format that it is shown$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'token-count-by-language', 'hard',
         $$The same paragraph is translated into two languages. One version uses three times as many tokens as the other, although both are about equally long on the page. What most likely makes its language need so many tokens?$$,
         $$The list of tokens is built from sample text. Common words of a well-covered language become single tokens, while words of a rarely seen language are cut into many small pieces, so the same content costs more and fills more of the context window.$$,
         'https://web.stanford.edu/~jurafsky/slp3/2.pdf#page=14',
         ARRAY['tokens', 'languages']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model writes a hidden translation, which counts as extra tokens$$, false),
  (1, $$Every token holds one word, and that language needs more words$$, false),
  (2, $$The token list was built from text with little of that language$$, true),
  (3, $$A model uses more tokens for a language when the subject is harder$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'answer-before-reasoning', 'hard',
         $$A reply must contain the field `answer` first and then the field `reasoning`. The model does no separate thinking beforehand. Why can this order hurt accuracy on hard problems?$$,
         $$A model writes from left to right, and each token can build only on what comes before it. Reasoning helps when the answer comes after it; reasoning written afterwards can only justify an answer already given.$$,
         'https://arxiv.org/html/2201.11903#S3.SS3',
         ARRAY['reasoning', 'output-format']
  FROM topics WHERE slug = 'ai-llm-practices'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The answer is written before any reasoning it could build on$$, true),
  (1, $$The model reads field names in alphabetical order, not as written$$, false),
  (2, $$The model deletes the first field once it starts writing the second$$, false),
  (3, $$The reasoning is written first anyway, but is then thrown away$$, false)
) AS v(position, text, is_correct);
