WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-name-says-action', 'easy',
         $$Which tool name gives a model the clearest idea of when to use the tool?$$,
         $$A verb and a noun say what the tool does and to what. Names such as `process` or `handle_data` could mean almost anything, so the model has to guess.$$,
         'https://adk.dev/tools-custom/#defining-effective-tool-functions',
         ARRAY['naming', 'tool-selection']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$`handle_request_data`$$, false),
  (1, $$`cancel_booking`$$, true),
  (2, $$`process_data`$$, false),
  (3, $$`run_task`$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'enum-limits-values', 'easy',
         $$A tool parameter may only be `low`, `normal` or `high`. What does listing these values as an enum in the schema achieve?$$,
         $$An enum is a fixed list of allowed values. The model can read the list before it calls the tool, and a schema check can refuse anything outside it.$$,
         'https://json-schema.org/understanding-json-schema/reference/enum',
         ARRAY['schemas', 'enums']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model sees which values are allowed, and any other value can be rejected$$, true),
  (1, $$The model must give all three of the values each time that it calls the tool$$, false),
  (2, $$The tool picks the best of the three values, so the model does not have to choose$$, false),
  (3, $$The tool accepts any text and turns it into the closest of the three values$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'empty-success-says-so', 'easy',
         $$A tool does its job but has no output to show. What should it send back to the model?$$,
         $$An empty reply is ambiguous: the model cannot tell success from a silent failure, and may repeat the call. One short sentence removes the doubt.$$,
         'https://arxiv.org/html/2405.15793#S3.p7',
         ARRAY['tool-results', 'feedback']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$An empty reply, so that no tokens are used$$, false),
  (1, $$An error message, so that the model tries a different tool instead$$, false),
  (2, $$A short message saying that it succeeded and had no output$$, true),
  (3, $$The full log of everything that it did internally$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'known-argument-supplied-by-code', 'medium',
         $$A customer has one order open in an app, and the app knows its ID. An agent in the app has a `submit_refund` tool. How should the tool get the order ID?$$,
         $$Every argument that the model fills in is a chance for a mistake. If the program already knows the value, it should supply it and leave the parameter out of the tool that the model sees.$$,
         'https://developers.openai.com/api/docs/guides/function-calling#best-practices-for-defining-functions',
         ARRAY['parameters', 'reducing-errors']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model copies it from the conversation into a required parameter$$, false),
  (1, $$The app's code adds it, and the model is never asked for it$$, true),
  (2, $$The model guesses it, and the tool reports an error if it is wrong$$, false),
  (3, $$The tool asks the customer to type it in before every refund$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'merge-calls-always-made-together', 'medium',
         $$To open an account, an agent must always make the same three calls in the same order. What is the best way to offer this to the model?$$,
         $$The order never changes, so there is nothing for the model to decide. Doing the sequence in code saves model calls and removes the chance of a skipped or swapped step.$$,
         'https://huggingface.co/docs/smolagents/tutorials/building_good_agents#the-best-agentic-systems-are-the-simplest-simplify-the-workflow-as-much-as-you-can',
         ARRAY['consolidation', 'workflow-tools']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$One tool whose code makes all three calls in that order$$, true),
  (1, $$Three tools whose descriptions give the order to use them in$$, false),
  (2, $$Three tools, with a fourth one that lists the correct order$$, false),
  (3, $$One general tool that can send any request to the service$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'readable-identifiers', 'medium',
         $$A search tool returns results as long random IDs with no names or titles. Which problem does this make more likely?$$,
         $$Models handle meaningful names far better than long random strings. Returning a title, or a short simple ID beside it, helps the model pick and copy the right one.$$,
         'https://www.anthropic.com/research/writing-tools-for-agents#returning-meaningful-context-from-your-tools',
         ARRAY['tool-results', 'identifiers']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The search finds fewer results than it would with titles$$, false),
  (1, $$The IDs reveal the content of the results to other users$$, false),
  (2, $$The model refuses to call the search tool a second time$$, false),
  (3, $$The model picks or copies the wrong ID in its next call$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'truncation-must-be-visible', 'medium',
         $$A tool cuts its output off at a size limit. What else should it do when that happens?$$,
         $$Without a notice, the model may take the part it sees for the whole. The message can also suggest a filter or the next page, so that the model knows how to go on.$$,
         'https://www.anthropic.com/research/writing-tools-for-agents#optimizing-tool-responses-for-token-efficiency',
         ARRAY['truncation', 'tool-results']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Say that the output was cut and how to get the rest or narrow the request$$, true),
  (1, $$Say nothing about it, because a notice would only use up more of the limit$$, false),
  (2, $$Report the call as failed, without saying that some output was found$$, false),
  (3, $$Run the same request again until the output fits within the limit$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'dry-run-same-checks', 'medium',
         $$A tool that changes data offers a dry run mode. What should a dry run do?$$,
         $$A dry run is useful only if it predicts the real run. It therefore applies the same permission and validity checks and shows the expected outcome, but leaves the data untouched.$$,
         'https://google.aip.dev/163#guidance',
         ARRAY['dry-run', 'side-effects']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Make the change at once, and undo it if nobody confirms it in time$$, false),
  (1, $$Check only the format of the arguments, and always report success$$, false),
  (2, $$Make the same checks as the real call, but change nothing$$, true),
  (3, $$Make the change on a small part of the data to see whether it works$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'long-job-returns-id', 'medium',
         $$A tool starts a report that takes 20 minutes to build. Which design suits an agent best?$$,
         $$A call that stays open for 20 minutes blocks the agent and is likely to hit a time limit. With a job ID, the agent can do other work and check again later.$$,
         'https://google.aip.dev/151#long-running-operations',
         ARRAY['long-running-work', 'async-tools']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Keep the call open until the report is ready, however long that takes$$, false),
  (1, $$Return an error at once, so that the agent calls again until it works$$, false),
  (2, $$Return an empty report at once, and fill it in later without a notice$$, false),
  (3, $$Return a job ID at once, and offer a tool to check on the job$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'tool-search-not-for-small-sets', 'medium',
         $$An agent can start with only a search tool and load other tools when it finds that it needs them. When is this least useful?$$,
         $$Loading on demand saves context when most tools go unused. With a small set that is always needed, the search only adds an extra step before the real work.$$,
         'https://pydantic.dev/docs/ai/tools-toolsets/tools-advanced/#tool-search',
         ARRAY['tool-search', 'loading-on-demand']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$When there are hundreds of tools and each task uses two or three$$, false),
  (1, $$When the tool definitions take up much of the context window$$, false),
  (2, $$When the tools cover separate subjects, such as sales and payroll$$, false),
  (3, $$When there are few tools and nearly every task uses all of them$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'failure-not-worth-retrying', 'medium',
         $$A tool can tell the model either "correct the arguments and try again" or "this has failed, choose another way". Which failure calls for the second message?$$,
         $$New arguments can fix a bad format, a missing field or a value out of range. They cannot make a service do something that it does not offer, so inviting a retry would waste steps.$$,
         'https://pydantic.dev/docs/ai/tools-toolsets/tools-advanced/#tool-failed',
         ARRAY['errors', 'retries']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A date was given in the wrong format$$, false),
  (1, $$A required field was left empty$$, false),
  (2, $$The service does not support this operation$$, true),
  (3, $$A quantity was above the allowed maximum$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'timeout-outcome-unknown', 'hard',
         $$A tool asks a service to send an email, and the call times out. What does the agent now know about the email?$$,
         $$The request may have failed on the way in, or the work may have been done and only the reply lost. The caller sees the same timeout in both cases, so the tool should report the outcome as unknown.$$,
         'https://builder.aws.com/content/3EumjoZascWd1oZiEgL8ORlv3qE/timeouts-retries-and-backoff-with-jitter',
         ARRAY['timeouts', 'side-effects']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It was not sent, because a timeout cancels the request$$, false),
  (1, $$It was sent, because the service had accepted the call$$, false),
  (2, $$It is still waiting, and will be sent when the agent calls again$$, false),
  (3, $$Nothing certain: it may or may not have been sent$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'duplicate-detection-by-arguments', 'hard',
         $$To stop accidental repeats, a tool ignores any call whose arguments are the same as those of an earlier call. What is the flaw in this?$$,
         $$Equal arguments do not prove a repeat: a user may really want two identical orders. A request ID chosen by the caller shows whether a call is a retry or a new wish.$$,
         'https://aws.amazon.com/builders-library/making-retries-safe-with-idempotent-APIs/',
         ARRAY['idempotency', 'request-ids']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Two identical calls can never happen, so the check has no effect$$, false),
  (1, $$Two identical calls may both be intended, such as two equal orders$$, true),
  (2, $$A retry always has different arguments, so it can never be recognised$$, false),
  (3, $$Comparing arguments changes them, so the first call fails as well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'adding-pages-breaks-callers', 'hard',
         $$A tool has always returned the whole list. A new version returns the first 50 items and a token for the next page. Why can this break existing agents without any error?$$,
         $$The call still succeeds and looks normal, so nothing signals that items are missing. Changes to what a result means can break callers even when the format stays valid.$$,
         'https://google.aip.dev/158#backwards-compatibility',
         ARRAY['pagination', 'versioning']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The new version refuses every call that does not include a page token$$, false),
  (1, $$Prompts and code written for the old version take 50 items for the whole list$$, true),
  (2, $$The extra token makes the result too long for the model to read it$$, false),
  (3, $$The first 50 items are returned in a format that the model cannot read$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'default-hides-missing-argument', 'hard',
         $$A `book_flight` tool has a `destination` parameter with the default value `"Paris"`. Why is the default a bad idea here?$$,
         $$A default makes the parameter optional, so nothing forces the model to ask for a value that only the user can give. Defaults suit real options, such as the number of results per page.$$,
         'https://adk.dev/tools-custom/#defining-effective-tool-functions',
         ARRAY['defaults', 'parameters']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$If the model leaves it out, the tool books Paris and nobody is warned$$, true),
  (1, $$If the model gives another city, the tool still books Paris$$, false),
  (2, $$A default value stops the model from seeing the parameter's description$$, false),
  (3, $$A parameter with a default value cannot be given a type in the schema$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-calls-around-a-write', 'hard',
         $$In one turn, a model asks for three tool calls: read a record, change that record, and read it again. Why should the program not simply run all three at once?$$,
         $$Calls that run together have no fixed order. A tool that changes shared data should act as a barrier: earlier calls finish first, it runs alone, and later calls wait for it.$$,
         'https://pydantic.dev/docs/ai/tools-toolsets/tools-advanced/#parallel-tool-calls-concurrency',
         ARRAY['parallel-calls', 'side-effects']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether each read sees the old or the new record would be left to chance$$, true),
  (1, $$Both reads would always see the new record, as writes are run first$$, false),
  (2, $$The model can receive the result of only one call in each turn$$, false),
  (3, $$The change would be applied twice, once for each of the two reads$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'removed-tool-still-in-history', 'hard',
         $$Halfway through a run, a program removes a tool's definition from an agent's context. Earlier calls to that tool are still there. What can go wrong next?$$,
         $$The history now refers to a tool that is no longer described. The model may call it anyway or make up its arguments. Some systems keep the definition and block the calls instead.$$,
         'https://manus.im/blog/Context-Engineering-for-AI-Agents-Lessons-from-Building-Manus',
         ARRAY['tool-definitions', 'context']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model cannot call any tool, as all definitions must stay the same$$, false),
  (1, $$The model may be confused and try to call the tool that is now missing$$, true),
  (2, $$The model repeats its earlier calls, as their results are removed too$$, false),
  (3, $$The program must run the earlier calls again, as they are no longer valid$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'code-keeps-data-out-of-context', 'hard',
         $$An agent needs one total from 10,000 rows that a tool returns. Why can it be better to let the model write code that calls the tool, and run that code in a sandbox?$$,
         $$With a direct call, all rows would enter the context and the model would have to add them up by reading. Code handles them outside the context, and the model reads only the total.$$,
         'https://blog.cloudflare.com/code-mode/',
         ARRAY['code-execution', 'token-cost']
  FROM topics WHERE slug = 'agentic-tooling'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The rows are compressed in the sandbox, so that the model can read them all$$, false),
  (1, $$The code runs inside the model, so that no tool has to be called$$, false),
  (2, $$The rows stay in the sandbox, and only the total goes back to the model$$, true),
  (3, $$The code is always correct, so that the total needs no checking$$, false)
) AS v(position, text, is_correct);
