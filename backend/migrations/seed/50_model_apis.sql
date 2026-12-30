WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'stateless-history', 'easy',
         $$A model's API keeps nothing from one request to the next. How can a chatbot built on it refer to what the user said earlier?$$,
         $$Each request stands alone, so the model knows only what the request contains. Some providers can store the conversation for you, but the earlier text still has to be put in front of the model each time.$$,
         'https://developers.openai.com/api/docs/guides/conversation-state#manually-manage-conversation-state',
         ARRAY['conversation', 'stateless']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model adjusts its weights after each message it receives$$, false),
  (1, $$The model recognises the user from the network address$$, false),
  (2, $$The application sends the earlier messages again each time$$, true),
  (3, $$The model looks up the earlier messages in its training data$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'truncated-output', 'easy',
         $$A reply ends in the middle of a sentence. The API reports that generation stopped because the limit on output tokens was reached. How should the application treat the reply?$$,
         $$The model had not finished; it was stopped. The reported stop reason is how a program can tell a finished reply from one that was cut off, for example before it reads the reply as JSON.$$,
         'https://docs.aws.amazon.com/bedrock/latest/userguide/structured-output.html#structured-output-limits',
         ARRAY['stop-reason', 'output-limit']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$As complete, because the model chose to stop there$$, false),
  (1, $$As unsafe, because a content filter blocked the rest$$, false),
  (2, $$As incomplete, because it was cut off before the end$$, true),
  (3, $$As unrelated to the prompt, which was too long to be read$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'streaming-benefit', 'easy',
         $$What does streaming a long reply improve for the user?$$,
         $$Text is sent as it is generated, so reading can start at once. The model does the same work, and the reply is finished at about the same time.$$,
         'https://developers.openai.com/api/docs/guides/streaming-responses',
         ARRAY['streaming', 'latency']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The reply costs fewer tokens$$, false),
  (1, $$The model reasons more carefully$$, false),
  (2, $$The model needs far less time in total$$, false),
  (3, $$The first words appear sooner$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'message-roles', 'easy',
         $$In a chat request, each message has a role, such as system, user or assistant. What does the role tell the model?$$,
         $$The model sees one long input, and the roles mark which parts are the developer's instructions, the user's words and its own earlier replies.$$,
         'https://docs.cohere.com/docs/chat-api',
         ARRAY['roles', 'conversation']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How many tokens the message may use$$, false),
  (1, $$Which model should answer the message$$, false),
  (2, $$How long the message will be stored$$, false),
  (3, $$Who or what the message comes from$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'backoff-jitter', 'medium',
         $$A service fails for a moment, and thousands of clients retry after exactly 1, 2, 4 and 8 seconds. Why should each client add a random amount to its waits?$$,
         $$Clients that failed together would otherwise come back together and overload the service again. Random waits spread the same retries over time.$$,
         'https://builder.aws.com/content/3EumjoZascWd1oZiEgL8ORlv3qE/timeouts-retries-and-backoff-with-jitter',
         ARRAY['retries', 'jitter']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$So that every client waits for less time than before$$, false),
  (1, $$So that they do not all retry at the same moment$$, true),
  (2, $$So that the service can recognise repeated requests$$, false),
  (3, $$So that the waits stop growing in the end$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'schema-valid-not-true', 'medium',
         $$An API guarantees that every complete reply matches your JSON schema. What does your application still have to check?$$,
         $$A schema fixes the shape: which fields exist and what type they have. A reply can have a perfect shape and still hold a wrong date or an invented name.$$,
         'https://developers.openai.com/api/docs/guides/structured-outputs#handling-mistakes',
         ARRAY['structured-output', 'validation']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That required fields are there$$, false),
  (1, $$That each field has the right type$$, false),
  (2, $$That the reply can be parsed as JSON$$, false),
  (3, $$That the values in it are correct$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'history-cost-growth', 'medium',
         $$A chat sends the whole conversation again with every request, and nothing is cached. All messages are about equally long. If a chat has twice as many turns, what happens to its total number of input tokens?$$,
         $$Every request carries all earlier messages, so each turn costs more input than the one before. The total therefore grows faster than the number of turns, which is why long chats are often shortened or summarised.$$,
         'https://developers.openai.com/api/docs/guides/conversation-state#passing-context-from-the-previous-response',
         ARRAY['cost', 'conversation']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It exactly doubles, because every request has the same length$$, false),
  (1, $$It less than doubles, because old messages are not counted again$$, false),
  (2, $$It more than doubles, because later requests are longer$$, true),
  (3, $$It stays the same, because old input is free$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'moving-model-alias', 'medium',
         $$An application asks for a model by a name that always points to the newest release. What is the main risk?$$,
         $$When the provider moves the name to a new release, prompts that worked may give different results. Naming a fixed version lets you test a new one before you switch, though fixed versions are retired in time.$$,
         'https://developers.openai.com/api/docs/guides/prompt-engineering#prompt-engineering',
         ARRAY['versioning', 'deployment']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its behaviour can change while your code stays the same$$, true),
  (1, $$It keeps using the old release after a new one comes out$$, false),
  (2, $$It cannot be used together with tools or a system message$$, false),
  (3, $$It makes the provider train the model on your requests$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'prefix-cache-early-change', 'hard',
         $$A provider caches the work done on the beginning of a prompt. A long prompt is sent again with one word changed near the start. What is the most that can be reused?$$,
         $$What the model computes for a token depends on every token before it. After the changed word, all later results differ even though the text looks the same, so text that varies belongs near the end.$$,
         'https://docs.vllm.ai/en/latest/design/prefix_caching/',
         ARRAY['caching', 'prefix']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The work on the text before the changed word$$, true),
  (1, $$The work on everything except the changed word$$, false),
  (2, $$The work on the text after the changed word$$, false),
  (3, $$The work on every sentence that did not change$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'short-timeout-under-load', 'hard',
         $$Calls to a service time out only slightly above its normal response time, and each timed-out call is retried. The service then becomes busy and slows down a little. What is the likely result?$$,
         $$Many calls that would have succeeded are now given up and sent again, so the service does the same work more than once. That makes it slower still, and even more calls time out.$$,
         'https://builder.aws.com/content/3EumjoZascWd1oZiEgL8ORlv3qE/timeouts-retries-and-backoff-with-jitter',
         ARRAY['timeouts', 'retries']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Retries lighten the load, because the first calls are cancelled$$, false),
  (1, $$Retries add load, which slows the service further$$, true),
  (2, $$Nothing changes, because a retry always replaces the first call$$, false),
  (3, $$Fewer calls time out, because the service is given more time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'constrained-decoding', 'hard',
         $$How can a system make sure, during generation, that a model's output follows a given grammar or JSON schema?$$,
         $$The rules say which tokens may come next, and all others get a probability of zero before one is picked. The output then has the right form, while the content is still the model's own choice.$$,
         'https://arxiv.org/html/2307.09702#S2.SS2',
         ARRAY['structured-output', 'decoding']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$At each step it rules out tokens that would break the rules$$, true),
  (1, $$It trains the model on the schema beforehand$$, false),
  (2, $$It sets the temperature to zero, which makes the output well formed$$, false),
  (3, $$It puts the schema in the prompt, which the model cannot disobey$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-model-first', 'hard',
         $$To save money, every request goes to a small model first, and only some are passed on to a large model. What does the quality of this design depend on most?$$,
         $$If poor answers go unnoticed, users receive them; if good answers are doubted, most requests pay for both models. The check that decides when to pass a request on is therefore the key part.$$,
         'https://arxiv.org/html/2305.05176#S3',
         ARRAY['model-choice', 'cost']
  FROM topics WHERE slug = 'model-apis'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Having both models trained on the same data by the same provider$$, false),
  (1, $$Telling reliably when the small model's answer is not good enough$$, true),
  (2, $$Having a large model that replies faster than the small one does$$, false),
  (3, $$Sending the same share of requests to the large model every day$$, false)
) AS v(position, text, is_correct);
