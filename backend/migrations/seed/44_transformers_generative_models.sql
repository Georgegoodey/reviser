INSERT INTO topics (slug, title, path, description) VALUES ('transformers-generative-models', $$Transformers and generative models$$, ARRAY['Artificial Intelligence', 'Deep learning'], $$Word and sentence embeddings, attention, multi-head attention, positional information, causal masking, encoders and decoders, tokenisation, pretraining, learning from human preferences, low-rank adaptation, distillation, quantisation, autoencoders, generative adversarial networks, diffusion models, and contrastive learning of images and text.$$);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'embeddings-express-similarity', 'easy',
         $$What can learned word embeddings express that one-hot vectors (a single 1, with zeros elsewhere) cannot?$$,
         $$Any two different one-hot vectors are equally unlike each other. Learned embeddings are dense vectors in which words used in similar ways end up close together.$$,
         'https://d2l.ai/chapter_natural-language-processing-pretraining/word2vec.html#one-hot-vectors-are-a-bad-choice',
         ARRAY['embeddings', 'similarity']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many words the vocabulary contains$$, false),
  (1, $$How similar two words are in meaning$$, true),
  (2, $$Which word the vector stands for$$, false),
  (3, $$Where the word appears in a sentence$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'attention-weighted-average', 'easy',
         $$In an attention layer, how is the output for one query formed?$$,
         $$The query is compared with every key, and softmax turns the scores into weights that sum to 1. The output is the average of the values under those weights.$$,
         'https://d2l.ai/chapter_attention/queries-keys-values.html#attention-as-differentiable-lookup',
         ARRAY['attention', 'queries-keys-values']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As an average of the keys, weighted by the size of each value$$, false),
  (1, $$As a copy of the one value whose key is equal to the query$$, false),
  (2, $$As the sum of the query and all the keys, ignoring their match$$, false),
  (3, $$As an average of the values, weighted by how well each key matches$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'causal-mask-purpose', 'easy',
         $$Why does a transformer that is trained to predict the next token use a causal mask?$$,
         $$The next token is part of the training text. Without the mask, a position could look at the token it has to predict and copy it.$$,
         'https://d2l.ai/chapter_transformers/encoders-decoders.html#the-masked-language-modeling-mlm-objective',
         ARRAY['causal-mask', 'language-models']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To hide rare tokens, so that common ones are learned first$$, false),
  (1, $$To stop each position from seeing the tokens that come after it$$, true),
  (2, $$To make each token attend only to its nearest neighbours$$, false),
  (3, $$To make the model ignore the padding added to short sequences$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'subword-tokens-new-words', 'easy',
         $$Why do many language models split text into pieces that can be smaller than words?$$,
         $$New words keep appearing, so no list of whole words is complete. A word that is not in the vocabulary can still be written as a series of smaller known pieces.$$,
         'https://huggingface.co/docs/transformers/tokenizer_summary#tokenization-algorithms',
         ARRAY['tokenisation', 'subwords']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A piece of a word has a clearer meaning than the whole word$$, false),
  (1, $$A whole word cannot be represented by a single vector$$, false),
  (2, $$A text split into smaller pieces needs fewer tokens$$, false),
  (3, $$An unseen word can still be built from known pieces$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'distillation-student-teacher', 'easy',
         $$What is the aim of knowledge distillation?$$,
         $$A small student model is trained on the outputs of a large teacher model. The student is cheaper to run, though it is often somewhat less accurate.$$,
         'https://developers.google.com/machine-learning/crash-course/llm/tuning#distillation',
         ARRAY['distillation', 'efficiency']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To add new facts to a model without changing its weights$$, false),
  (1, $$To remove wrong or repeated facts from the training data$$, false),
  (2, $$To merge several datasets into a single shorter one$$, false),
  (3, $$To train a smaller model to imitate a larger one$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'quantisation-fewer-bits', 'easy',
         $$What does it mean to quantise a trained neural network?$$,
         $$Weights, and sometimes activations, are stored in a low-precision format such as 8-bit integers. This saves memory and can speed up the arithmetic, but rounding can reduce accuracy.$$,
         'https://huggingface.co/docs/optimum/concept_guides/quantization',
         ARRAY['quantisation', 'efficiency']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To store its numbers with fewer bits$$, true),
  (1, $$To remove the layers that matter least$$, false),
  (2, $$To limit the length of its outputs$$, false),
  (3, $$To split it across several devices$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gan-discriminator-role', 'easy',
         $$In a generative adversarial network (GAN), what does the discriminator learn to do?$$,
         $$The generator turns random noise into examples, and the discriminator tries to spot them among real ones. Its judgement tells the generator how to improve.$$,
         'https://developers.google.com/machine-learning/gan/gan_structure',
         ARRAY['gan', 'discriminator']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tell real examples from generated ones$$, true),
  (1, $$Sort the generated examples into classes$$, false),
  (2, $$Turn random noise into realistic examples$$, false),
  (3, $$Compress real examples into short codes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'diffusion-learns-denoising', 'easy',
         $$What does the neural network in a diffusion model learn to do?$$,
         $$Adding noise to real examples follows a fixed rule and needs no learning. The network learns the reverse direction, so new examples can be made by starting from pure noise and removing it in steps.$$,
         'https://lilianweng.github.io/posts/2021-07-11-diffusion-models/#reverse-diffusion-process',
         ARRAY['diffusion', 'generation']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tell noisy examples from the outputs of a second network$$, false),
  (1, $$Add the right amount of noise to hide a real example$$, false),
  (2, $$Draw a finished example from noise in one exact step$$, false),
  (3, $$Reverse the gradual adding of noise to real examples$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'static-embeddings-word-senses', 'medium',
         $$What is a limit of static word embeddings, which store one vector for each word?$$,
         $$A word such as "crane" can be a bird or a machine, but a static table gives both the same vector. Contextual models compute a vector for each occurrence from the words around it.$$,
         'https://d2l.ai/chapter_natural-language-processing-pretraining/bert.html#from-context-independent-to-context-sensitive',
         ARRAY['embeddings', 'context']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A word with two meanings gets the same vector in every sentence$$, true),
  (1, $$They can be learned only from text that people have labelled$$, false),
  (2, $$Each vector must be as long as the whole vocabulary$$, false),
  (3, $$Words that appear in similar contexts end up far apart$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'contrastive-large-batches', 'medium',
         $$A model learns to match images with captions: within each batch, an image should score higher with its own caption than with the other captions. Why do large batches tend to help?$$,
         $$The other captions in the batch serve as wrong answers. A larger batch offers more of them, and more varied ones, so the model must learn finer differences.$$,
         'https://lilianweng.github.io/posts/2021-05-31-contrastive/#large-batch-size',
         ARRAY['contrastive-learning', 'images-and-text']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The image and text encoders no longer need a shared vector space$$, false),
  (1, $$Each image is given more correct captions, written by other people$$, false),
  (2, $$Each image is compared with more, and more varied, wrong captions$$, true),
  (3, $$The model sees the class of each image, not only its caption$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'multi-head-attention-purpose', 'medium',
         $$What does multi-head attention offer that a single attention head does not?$$,
         $$One head gives each token a single set of weights and so a single blended result. Several heads have their own projections and weights, so one token can gather different kinds of information at once.$$,
         'https://d2l.ai/chapter_attention/multihead-attention.html#projected-heads',
         ARRAY['multi-head-attention', 'attention']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The head with the highest score is used and the others are ignored$$, false),
  (1, $$A token can attend to the other tokens in several ways at once$$, true),
  (2, $$Each head reads its own part of the sequence, so none reads it all$$, false),
  (3, $$The heads run one after another, each correcting the one before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'cross-attention-sources', 'medium',
         $$In an encoder-decoder transformer for translation, where do the inputs to the decoder's cross-attention come from?$$,
         $$The decoder asks what it needs for the next word, so it supplies the queries. The encoded source sentence supplies the keys to match and the values to read.$$,
         'https://d2l.ai/chapter_transformers/encoders-decoders.html#the-decoder-block-and-encoderdecoder',
         ARRAY['cross-attention', 'encoder-decoder']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Queries from the encoder, keys and values from the decoder$$, false),
  (1, $$Queries, keys and values all from the encoder$$, false),
  (2, $$Queries from the decoder, keys and values from the encoder$$, true),
  (3, $$Queries and keys from the decoder, values from the encoder$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'masked-token-pretraining', 'medium',
         $$Some models are pretrained by hiding random tokens and predicting them, instead of predicting the next token. What does this allow?$$,
         $$The hidden token is replaced in the input, so the model may look at everything else without seeing the answer. This suits tasks that analyse a whole text, while next-token prediction suits writing text.$$,
         'https://d2l.ai/chapter_transformers/encoders-decoders.html#sec-encdec-choosing',
         ARRAY['pretraining', 'masked-language-models']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model can use the text on both sides of a token$$, true),
  (1, $$The model can learn from labels written by people$$, false),
  (2, $$The model can be scored on every token, hidden or not$$, false),
  (3, $$The model can write long texts from left to right$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reward-model-comparisons', 'medium',
         $$When people's preferences are used to train a language model, what is the separate reward model usually trained on?$$,
         $$People compare several outputs for the same prompt and say which they prefer. The reward model learns to give preferred outputs a higher score, and that score then guides the language model.$$,
         'https://ar5iv.labs.arxiv.org/html/2203.02155#S3.SS1.SSS0.Px2',
         ARRAY['human-preferences', 'reward-model']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The probability the language model gives to each of its outputs$$, false),
  (1, $$People's choices between different outputs for the same prompt$$, true),
  (2, $$A fixed list of rules that states the correct output for each prompt$$, false),
  (3, $$The text used in pretraining, with each document scored by its length$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'low-rank-adaptation', 'medium',
         $$How does low-rank adaptation (LoRA) make fine-tuning a large model cheaper?$$,
         $$The change to each large weight matrix is written as a product of two thin matrices, which have far fewer entries. Only these are trained, and they can be merged into the original weights afterwards.$$,
         'https://ar5iv.labs.arxiv.org/html/2106.09685#S4.SS1',
         ARRAY['low-rank-adaptation', 'fine-tuning']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It trains all the original weights, but on far fewer examples$$, false),
  (1, $$It removes the least important weights and trains those that are left$$, false),
  (2, $$It freezes the original weights and trains small matrices added to them$$, true),
  (3, $$It trains a small copy of the model and then discards the original$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'autoencoder-bottleneck', 'medium',
         $$An autoencoder is trained to reproduce its own input. Why is its middle layer often made smaller than the input?$$,
         $$The aim is a useful short code, not the copy itself. A narrow middle layer cannot pass everything through, so the network has to keep the most important features.$$,
         'https://www.deeplearningbook.org/contents/autoencoders.html#pf2',
         ARRAY['autoencoders', 'representation']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can then reproduce every input without any loss of detail$$, false),
  (1, $$It can then be trained without comparing the output to the input$$, false),
  (2, $$It must learn the class labels, which take up less space$$, false),
  (3, $$It must keep the most important features instead of simply copying$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sentence-embeddings-search', 'medium',
         $$You want the closest match to a sentence among a million others. Why compute an embedding for each sentence instead of running a transformer on every pair?$$,
         $$Each sentence is encoded once, and its vector can be stored and compared cheaply with any new query. A model that reads two sentences together must run again for every pair.$$,
         'https://ar5iv.labs.arxiv.org/html/1908.10084#S1',
         ARRAY['sentence-embeddings', 'search']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The stored vectors can be reused, and comparing them is cheap$$, true),
  (1, $$An embedding keeps every detail of a sentence, so none is lost$$, false),
  (2, $$A comparison of vectors is always more accurate than reading both$$, false),
  (3, $$A transformer cannot take two sentences as a single input$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'attention-score-scaling', 'hard',
         $$Transformers divide the dot products of queries and keys by the square root of the vector size. What problem does this prevent?$$,
         $$Dot products of longer vectors tend to spread over a wider range. After softmax, one weight would then be close to 1 and the others close to 0, where the gradient is tiny.$$,
         'https://d2l.ai/chapter_attention/attention-scoring.html#score-variance-and-the-1sqrtd-factor',
         ARRAY['attention', 'softmax']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Negative scores cannot be turned into weights by softmax$$, false),
  (1, $$Large scores push softmax to extremes, with tiny gradients$$, true),
  (2, $$Large scores make the attention weights add up to more than 1$$, false),
  (3, $$Long sequences get higher scores than short sequences$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'vae-prior-term', 'hard',
         $$A variational autoencoder (VAE) is trained to reconstruct its input. A second loss term pulls the distribution of codes for each input towards a fixed simple distribution, the prior. Why does this matter for making new examples?$$,
         $$New examples are made by drawing a code from the prior and decoding it. This works only if the decoder was trained on codes like those the prior produces.$$,
         'https://www.deeplearningbook.org/contents/generative_models.html#pf2b',
         ARRAY['variational-autoencoders', 'generation']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The reconstruction is then exact, so new examples have no errors$$, false),
  (1, $$Each input then has one exact code, which can be looked up later$$, false),
  (2, $$Codes drawn from the prior are then ones the decoder can handle$$, true),
  (3, $$The decoder can then ignore the code and rely on the prior alone$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reparameterisation-trick', 'hard',
         $$In a variational autoencoder, the encoder outputs a mean and a spread, and a code is sampled from them. Why is the sample computed as the mean plus the spread times separate random noise?$$,
         $$A plain random draw gives backpropagation no path to the mean and the spread. With the noise as an outside input, the code is an ordinary function of both, so the encoder can be trained.$$,
         'https://lilianweng.github.io/posts/2018-08-12-vae/#reparameterization-trick',
         ARRAY['variational-autoencoders', 'backpropagation']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The random noise then cancels out before it reaches the decoder$$, false),
  (1, $$The encoder can then be trained without any gradients$$, false),
  (2, $$Gradients can then flow through the sample back to the encoder$$, true),
  (3, $$The code then always equals the mean, so the output is stable$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'gan-strong-discriminator', 'hard',
         $$In the original GAN objective, the generator is trained to lower the discriminator's success. Why can a nearly perfect discriminator stop the generator from learning?$$,
         $$When the discriminator rejects every generated example with confidence, small changes to the generator hardly alter its verdict. The gradient is then close to zero, which is why other generator losses are often used.$$,
         'https://d2l.ai/chapter_generative-adversarial-networks/gan.html#saturating-versus-non-saturating-weights',
         ARRAY['gan', 'vanishing-gradients']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its confident verdicts leave the generator with almost no gradient$$, true),
  (1, $$It begins to accept generated examples, so there is nothing to improve$$, false),
  (2, $$It has learned all the real examples, so none are left for the generator$$, false),
  (3, $$Its verdicts are close to random, so the feedback has no meaning$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-attention-ignores-order', 'hard',
         $$A self-attention layer has no mask and gets no information about positions. What happens to its outputs if the input tokens are reordered?$$,
         $$Each output depends on the set of tokens, not on where they stand. This is why transformers add positional information; otherwise two sentences with the same words in another order would look alike.$$,
         'https://d2l.ai/chapter_attention/positional-information.html#sec-pos-ignores-order',
         ARRAY['positional-information', 'attention']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They stay correct only for tokens next to their old neighbours$$, false),
  (1, $$They all become equal to the average of the tokens$$, false),
  (2, $$They change completely, because each weight belongs to a position$$, false),
  (3, $$They are the same vectors, reordered in the same way$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'preference-training-penalty', 'hard',
         $$When a language model is trained to maximise a learned reward, a penalty is often added for moving far from the starting model. Why?$$,
         $$The learned reward is only a rough stand-in for what people want, so it may give nonsense a high score. Staying near the starting model, which already writes well, helps to keep the outputs sensible.$$,
         'https://huggingface.co/blog/rlhf#fine-tuning-with-rl',
         ARRAY['human-preferences', 'reward-model']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The reward can be computed only for outputs of the starting model$$, false),
  (1, $$The penalty reduces the number of weights the model has to store$$, false),
  (2, $$The starting model already gets the highest reward that is possible$$, false),
  (3, $$The model could otherwise learn poor outputs that fool the reward$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'soft-targets-information', 'hard',
         $$In distillation, why can a student model learn more from the teacher's probabilities for all classes than from the correct label alone?$$,
         $$For a picture of a cat, a teacher may give "dog" a small probability and "bus" a far smaller one. Such differences show how the teacher generalises, and a single label hides them.$$,
         'https://ar5iv.labs.arxiv.org/html/1503.02531#S1',
         ARRAY['distillation', 'soft-targets']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$They remove the need for example inputs when training the student$$, false),
  (1, $$They also show which wrong classes the teacher finds more likely$$, true),
  (2, $$They are always closer to the truth than the correct label is$$, false),
  (3, $$They also show the student which weights the teacher uses$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'diffusion-noise-shortcut', 'hard',
         $$Training a diffusion model needs examples at many noise levels. Why is there no need to add the noise one small step at a time?$$,
         $$A sum of independent Gaussian noise steps is again Gaussian. The noisy example at any step can therefore be computed from the clean one with a single random draw.$$,
         'https://lilianweng.github.io/posts/2021-07-11-diffusion-models/#forward-diffusion-process',
         ARRAY['diffusion', 'gaussian-noise']
  FROM topics WHERE slug = 'transformers-generative-models'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Only the last step matters, because the network never sees the others$$, false),
  (1, $$The network learns to add the noise, so it can do so in one step$$, false),
  (2, $$Many small Gaussian steps combine into one step with a known formula$$, true),
  (3, $$Every noise level gives the same noisy example, so one is enough$$, false)
) AS v(position, text, is_correct);
