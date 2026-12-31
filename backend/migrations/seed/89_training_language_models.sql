INSERT INTO topics (slug, title, path, description) VALUES ('training-language-models', $$Training language models$$, ARRAY['Artificial Intelligence', 'Language models'], $$How large language models are made: tokens and next-token prediction, cleaning the training text, scaling laws, training on many devices, fine-tuning on instructions, learning from preferences and checkable rewards, mixture of experts and the cost of use.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'perplexity-lower-is-better', 'easy',
         $$Two language models use the same tokeniser and are tested on the same unseen text. Model A has the lower perplexity. What does this show?$$,
         $$Perplexity measures how surprised a model is by a text. The more probability it gives, on average, to each token that really comes next, the lower the perplexity.$$,
         'https://d2l.ai/chapter_recurrent-neural-networks/language-model.html#perplexity',
         ARRAY['perplexity', 'evaluation']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A split the text into fewer tokens, so it had fewer chances to go wrong$$, false),
  (1, $$A gave the tokens that really came next a higher probability overall$$, true),
  (2, $$A writes answers that people find clearer and less confusing to read$$, false),
  (3, $$A has fewer weights, so it needed less computation to read the text$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'base-model-continues-text', 'easy',
         $$A base model is a language model that has only been pretrained. You give it "What is the capital of France?" and it replies "What is the capital of Germany?". What is the best explanation?$$,
         $$Pretraining teaches a model to predict what comes next. In real text, a quiz question is often followed by another one. Instruction tuning is what teaches it to answer.$$,
         'https://rlhfbook.com/c/04-instruction-tuning#instruction-fine-tuning',
         ARRAY['base-models', 'instruction-tuning']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can read only one language and misread the question$$, false),
  (1, $$It has never seen the name of the capital in its training text$$, false),
  (2, $$It ran out of room in its context window before the answer$$, false),
  (3, $$It learned to continue text, not to answer requests$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chat-template-role', 'easy',
         $$What does a chat template do with a conversation before the model reads it?$$,
         $$A language model reads a single sequence of tokens. The template wraps each message in special tokens that show whether it came from the system, the user or the assistant.$$,
         'https://rlhfbook.com/c/04-instruction-tuning#chat-templates-and-the-structure-of-instructions',
         ARRAY['chat-templates', 'instruction-tuning']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It removes the messages that have nothing to do with the latest question$$, false),
  (1, $$It rewrites the user's messages, so that the requests are easier to follow$$, false),
  (2, $$It joins the messages into one sequence and marks who wrote each one$$, true),
  (3, $$It shortens the older messages, so that all of them fit into the context window$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gradient-accumulation', 'easy',
         $$The batch you want to train on does not fit into a GPU's memory. How does gradient accumulation solve this?$$,
         $$The summed gradients match those of the full batch, as long as each small batch is weighted by its share. Only one small batch is in memory at a time, but each update takes several passes.$$,
         'https://d2l.ai/chapter_computational-performance/memory-precision.html#sec-mp-accumulation',
         ARRAY['gradient-accumulation', 'memory']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It trains on one small part of the batch and skips the rest until the next epoch$$, false),
  (1, $$It updates the weights after every small batch, with a smaller learning rate each time$$, false),
  (2, $$It adds up the gradients of several small batches, then updates the weights once$$, true),
  (3, $$It keeps only the largest gradients of the batch and treats the others as zero$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'learning-rate-warm-up', 'easy',
         $$What happens during learning rate warm-up?$$,
         $$Early updates are the least reliable, and large ones can ruin the starting weights. After the warm-up, the learning rate is usually lowered again as training goes on.$$,
         'https://d2l.ai/chapter_optimization/lr-scheduler.html#sec-scheduler-warmup',
         ARRAY['learning-rate', 'schedules']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The first layers are trained alone before the later ones are added$$, false),
  (1, $$The learning rate falls slowly from its peak to near zero by the end$$, false),
  (2, $$The model trains on a few easy texts before it sees the full dataset$$, false),
  (3, $$The learning rate climbs from near zero to its peak in the first steps$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'data-parallelism', 'easy',
         $$How is the work shared out in plain data parallelism?$$,
         $$The devices then combine their gradients, so that every copy of the model gets the same update. Splitting the layers or the weight matrices are other kinds of parallelism.$$,
         'https://d2l.ai/chapter_computational-performance/multiple-gpus.html#sec-mg-splitting',
         ARRAY['parallelism', 'data-parallelism']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each device trains a separate model, and only the best one is kept$$, false),
  (1, $$Each device has a full copy of the model and handles part of the batch$$, true),
  (2, $$Each device has a slice of every weight matrix, and they combine results$$, false),
  (3, $$Each device has some of the layers and passes its results to the next$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'deduplicating-training-text', 'easy',
         $$Web pages gathered for pretraining contain many repeated passages. What is a benefit of removing the repeats?$$,
         $$A model trained on the text with its repeats removed produces memorised passages far less often. Training also costs less, because there is less text to process, and the model predicts new text no worse.$$,
         'https://ar5iv.labs.arxiv.org/html/2107.06499#S1',
         ARRAY['training-data', 'deduplication']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model is less likely to repeat training text word for word$$, true),
  (1, $$The remaining text is certain to be true and well written$$, false),
  (2, $$The model no longer needs any examples of good answers later on$$, false),
  (3, $$The tokeniser can give every word a token of its own$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'verifiable-reward-task', 'easy',
         $$In reinforcement learning with verifiable rewards, a program checks each answer and sets the reward. Which task suits this best?$$,
         $$Tests either pass or fail, so a program can score the code. The quality of a poem, advice or an explanation is a matter of judgement, which is where a learned reward model comes in.$$,
         'https://rlhfbook.com/c/07-reasoning#the-role-of-rlvr',
         ARRAY['reinforcement-learning', 'verifiable-rewards']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Writing a poem that will move its readers$$, false),
  (1, $$Giving kind advice to somebody who is upset$$, false),
  (2, $$Explaining a hard idea in a friendly way$$, false),
  (3, $$Writing a function that must pass a set of tests$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'letters-hidden-by-tokens', 'medium',
         $$A language model with a subword tokeniser may miscount how often a letter appears in a common word. What makes this hard for it?$$,
         $$Each token reaches the model as an ID, which says nothing about spelling. The model can only pick up spelling indirectly, from patterns in its training text.$$,
         'https://ar5iv.labs.arxiv.org/html/2206.02608#S1',
         ARRAY['tokenisation', 'spelling']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its vocabulary leaves out most of the common words$$, false),
  (1, $$Its input is token IDs, which do not show the letters inside$$, true),
  (2, $$Its tokeniser merges repeated letters in a word into one$$, false),
  (3, $$Its attention layers can look at each letter only once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quality-filter-dialects', 'medium',
         $$Web pages for pretraining are filtered by a classifier that learned to prefer text like that of encyclopaedias and books. What is a likely side effect?$$,
         $$The classifier treats "unlike an encyclopaedia" as "poor quality". Good writing in a dialect or an informal style can fail that test, so the model sees less of it.$$,
         'https://ar5iv.labs.arxiv.org/html/2303.18223#S4.SS1.SSS2',
         ARRAY['training-data', 'filtering']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Good text in dialects or informal language is thrown away$$, true),
  (1, $$The model loses the ability to write in a formal style$$, false),
  (2, $$Questions from public tests are added to the training data$$, false),
  (3, $$Pages that repeat each other take up more of the data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prompt-masked-in-loss', 'medium',
         $$Supervised fine-tuning uses pairs of a prompt and a good response. The prompt tokens are often masked out of the loss. What does this mean?$$,
         $$The prompt still goes in as context. Only errors on the response tokens change the weights, because the aim is to answer users, not to imitate their messages.$$,
         'https://rlhfbook.com/c/04-instruction-tuning#implementation-details',
         ARRAY['instruction-tuning', 'loss-masking']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model learns from the prompt first and from the response in a later stage$$, false),
  (1, $$The model never sees the prompt and has to work it out from the response$$, false),
  (2, $$The model is shown the prompt with some of its words replaced by blanks$$, false),
  (3, $$The model reads the prompt but learns only from predicting the response$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'best-of-n-keeps-weights', 'medium',
         $$A model writes ten answers to each request. A reward model scores them, and the user sees only the best one. How does this differ from reinforcement learning with the same reward model?$$,
         $$This is called best-of-n sampling. It only picks among answers that the model can already write, so every request costs extra computation. Reinforcement learning changes the model itself during training.$$,
         'https://rlhfbook.com/c/09-rejection-sampling#related-best-of-n-sampling',
         ARRAY['best-of-n', 'reward-models']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It needs a person to rate all ten of the answers$$, false),
  (1, $$It teaches the model to write better first answers$$, false),
  (2, $$It leaves the weights of the language model unchanged$$, true),
  (3, $$It works only if a program can check every answer for errors$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'catastrophic-forgetting-remedy', 'medium',
         $$A general language model is trained further on legal documents only. It gets better at law but much worse at other tasks. Which change tackles the cause most directly?$$,
         $$This is called catastrophic forgetting: weights that mattered for the old tasks are overwritten to suit the new one. If the old kind of data stays in the mix, the weights must keep serving both.$$,
         'https://ar5iv.labs.arxiv.org/html/1612.00796#S1',
         ARRAY['catastrophic-forgetting', 'fine-tuning']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Mix general training text in with the legal documents$$, true),
  (1, $$Train for more steps on the same legal documents$$, false),
  (2, $$Remove the repeated passages from the legal documents$$, false),
  (3, $$Raise the learning rate, so that it adapts faster$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'scaling-size-and-data', 'medium',
         $$For a fixed amount of training compute, you can train a larger model on less text or a smaller model on more text. According to scaling laws, which choice gives the lowest loss?$$,
         $$A model that is too large for its data and a model that is too small for its data both waste compute. As the budget grows, both the size and the amount of text should grow.$$,
         'https://d2l.ai/chapter_transformers/scaling-laws.html#the-compute-optimal-split-nc-and-dc',
         ARRAY['scaling-laws', 'training-compute']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A balance between the size and the amount of text$$, true),
  (1, $$The smallest model, trained on as much text as possible$$, false),
  (2, $$The largest model that will fit into memory$$, false),
  (3, $$Any mix, since only the total compute matters$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'activation-checkpointing', 'medium',
         $$Backpropagation needs the results that each layer produced in the forward pass. Activation checkpointing keeps only some of them in memory. What is the price?$$,
         $$The method saves memory by spending time. The gradients are the same as before, because the missing results are worked out again from the ones that were kept.$$,
         'https://d2l.ai/chapter_computational-performance/memory-precision.html#sec-mp-checkpointing',
         ARRAY['checkpointing', 'memory']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The gradients become rough estimates of the true ones$$, false),
  (1, $$The layers without stored results are not updated in that step$$, false),
  (2, $$The model can handle only shorter texts once it is trained$$, false),
  (3, $$The other results must be computed again in the backward pass$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mixture-of-experts-saving', 'medium',
         $$In a mixture-of-experts layer, a router sends each token to only a few of many expert networks. Compared with using all the experts for every token, what does this save?$$,
         $$The cost per token depends on the experts that are used. Any expert may be needed for the next token, so all of them must still be stored.$$,
         'https://d2l.ai/chapter_transformers/moe.html#sec-moe-conditional',
         ARRAY['mixture-of-experts', 'inference']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Computation for each token, but not the memory for the weights$$, true),
  (1, $$Both the computation for each token and the memory for the weights$$, false),
  (2, $$Memory for the weights, but not computation for each token$$, false),
  (3, $$Neither of these, since it only reduces the training text needed$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'training-on-own-output', 'medium',
         $$A model is trained on text that an earlier model wrote, a third is trained on the second one's text, and so on. Nothing is filtered, and no human text is added. What tends to disappear?$$,
         $$Each round favours what the model already finds likely, so the range of the text narrows. This is called model collapse. Mixing in human text and filtering the output help to avoid it.$$,
         'https://rlhfbook.com/c/12-synthetic-data#the-roles-of-synthetic-data',
         ARRAY['synthetic-data', 'model-collapse']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The most common words and phrases$$, false),
  (1, $$Sentences that sound natural$$, false),
  (2, $$The mistakes of the first model$$, false),
  (3, $$Rare facts and unusual styles$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'perplexity-needs-same-tokeniser', 'hard',
         $$Model A has a much lower perplexity than model B on the same text. But A's tokens are single characters, while B's are mostly whole words. Why does this not show that A is the better model?$$,
         $$A character has few possible successors, so each guess is easier, but A must make far more guesses. A fair measure divides the total surprise by something that both share, such as the number of bytes.$$,
         'https://d2l.ai/chapter_recurrent-neural-networks/language-model.html#sec-bits-per-byte',
         ARRAY['perplexity', 'tokenisation']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Perplexity adds up over the whole text, so the model with more tokens looks better$$, false),
  (1, $$Perplexity counts only exact matches, and long words are rarely matched exactly$$, false),
  (2, $$Perplexity is an average per token, and one character is easier to guess than one word$$, true),
  (3, $$Perplexity falls as a vocabulary grows, and characters need the larger vocabulary$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'training-in-parallel-over-positions', 'hard',
         $$A transformer language model can learn to predict the next token at every position of a text in one pass. But it generates new text one token at a time. Why?$$,
         $$To predict token 10, the model needs tokens 1 to 9. In training they come from the text itself, and a mask hides the later ones. In generation, token 9 must be chosen before token 10 can be predicted.$$,
         'https://d2l.ai/chapter_transformers/gpt.html#sec-gpt-objective',
         ARRAY['next-token-prediction', 'generation']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$In training, the correct earlier tokens are already known for every position$$, true),
  (1, $$In training, each position can also look at the tokens that come after it$$, false),
  (2, $$In training, every position has its own set of weights to work with$$, false),
  (3, $$In training, each position is predicted without using the earlier tokens$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'smaller-model-more-text', 'hard',
         $$For a given amount of training compute, one balance of model size and text gives the lowest loss. Why might a team still choose a smaller model and train it on far more text than that balance suggests?$$,
         $$The balance counts only the cost of training. A model with many users runs far more often than it is trained, so accepting some extra training cost for a cheaper model can pay off.$$,
         'https://d2l.ai/chapter_transformers/scaling-laws.html#training-past-the-chinchilla-optimum-for-inference',
         ARRAY['scaling-laws', 'inference-cost']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The smaller model reaches a lower loss for the same training compute$$, false),
  (1, $$The smaller model is cheaper every time that somebody uses it$$, true),
  (2, $$The smaller model needs no fine-tuning once it has seen enough text$$, false),
  (3, $$The smaller model can store more facts for each token that it reads$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'mixed-precision-master-weights', 'hard',
         $$Mixed precision training does most of its arithmetic in 16-bit numbers, but applies the updates to a 32-bit copy of the weights. What would go wrong with 16-bit weights alone?$$,
         $$Near a given weight, 16-bit numbers lie far apart. A step smaller than half that gap is rounded back to where it began, so many small steps in the same direction would add up to nothing.$$,
         'https://d2l.ai/chapter_builders-guide/numerics.html#rounding-of-small-updates',
         ARRAY['mixed-precision', 'numerical-precision']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Many weights would become negative and cancel each other$$, false),
  (1, $$Many updates would be too small to change a weight at all$$, true),
  (2, $$The model would need twice as much memory for its weights$$, false),
  (3, $$The gradients would have to be computed on a slower processor$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reward-scores-only-differences', 'hard',
         $$A standard reward model is trained only on which of two answers to the same prompt people preferred. Suppose you add 5 to its score for every answer. What happens to the preferences it predicts?$$,
         $$The predicted chance that one answer is preferred depends only on the gap between the two scores. For this reason, a score of 7 has no meaning of its own.$$,
         'https://rlhfbook.com/c/05-reward-models#training-a-bradley-terry-reward-model',
         ARRAY['reward-models', 'preference-data']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They become more certain, since all the scores are now higher$$, false),
  (1, $$They become less certain, since the scores are now closer in ratio$$, false),
  (2, $$They stay the same, since only the gap between scores counts$$, true),
  (3, $$They favour longer answers, since these had higher scores already$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dpo-chosen-answer-can-fall', 'hard',
         $$Direct preference optimisation (DPO) trains on pairs of a chosen and a rejected answer. Its loss falls when the chosen answer gains probability relative to the rejected one. What can happen to the chosen answer while the loss falls?$$,
         $$The loss looks only at how the ratio of the two probabilities changes, not at either one alone. The probability that both lose then goes to other answers, which may not be in the data at all.$$,
         'https://rlhfbook.com/c/08-direct-alignment#numerical-concerns-weaknesses-and-alternatives',
         ARRAY['dpo', 'preference-data']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can become less likely only if the rejected one becomes more likely$$, false),
  (1, $$It must stay as likely as before, since only the rejected one is changed$$, false),
  (2, $$It can become less likely, if the rejected one falls by a larger factor$$, true),
  (3, $$It must become more likely, since the two probabilities add up to 1$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quantisation-outlier-weight', 'hard',
         $$A block of weights is quantised to 256 evenly spaced levels, which run from its smallest value to its largest. One weight is far larger than all the others. What is the effect?$$,
         $$The levels must stretch to reach the one large value, so few of them fall where most weights lie. Leaving out extreme values or using separate ranges for small groups of weights reduces the harm.$$,
         'https://ar5iv.labs.arxiv.org/html/2103.13630#S3.SS3',
         ARRAY['quantisation', 'outliers']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The large weight falls outside the range and is set to zero$$, false),
  (1, $$The levels crowd around the small weights, where most values lie$$, false),
  (2, $$The large weight is rounded coarsely, and the others stay exact$$, false),
  (3, $$The levels lie far apart, so the other weights are rounded coarsely$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tensor-parallelism-fast-links', 'hard',
         $$Pipeline parallelism gives each device a run of whole layers. Tensor parallelism splits the weight matrices of every layer between devices. Why does tensor parallelism usually need faster links between them?$$,
         $$Each device computes only part of a layer's output, so the parts must be combined before the next step. In a pipeline, results cross between devices only where one run of layers ends.$$,
         'https://d2l.ai/chapter_computational-performance/multiple-gpus.html#sec-mg-splitting',
         ARRAY['parallelism', 'communication']
  FROM topics WHERE slug = 'training-language-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The devices must wait until the previous one has finished$$, false),
  (1, $$The devices must exchange results within every layer$$, true),
  (2, $$The devices must each hold a full copy of the weights$$, false),
  (3, $$The devices must each load the whole training text$$, false)
) AS v(position, text, is_correct);
