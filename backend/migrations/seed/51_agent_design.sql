WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agent-loop-result-fed-back', 'easy',
         $$In the basic loop of an LLM agent, what happens just after a tool has run?$$,
         $$The result goes back to the model, which uses it to choose the next step or to finish. This repeats until the task is done or a limit is reached.$$,
         'https://huggingface.co/docs/smolagents/conceptual_guides/intro_agents#an-introduction-to-agentic-systems',
         ARRAY['agent-loop', 'tools']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Its result is added to the context, and the model decides what to do next$$, true),
  (1, $$Its result goes straight to the user, and the model is not called again$$, false),
  (2, $$The model's weights are updated with the result before the next step$$, false),
  (3, $$The model is called again with only the original request, without the result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agent-worth-it-unknown-steps', 'easy',
         $$Which feature of a task is the best sign that an agent may be worth its extra cost over a fixed sequence of steps?$$,
         $$An agent earns its cost when the path has to be worked out along the way. If the same known steps handle every case, ordinary code with a few model calls is cheaper and more predictable.$$,
         'https://huggingface.co/docs/smolagents/conceptual_guides/intro_agents#-when-to-use-agents---when-to-avoid-them',
         ARRAY['when-to-use-agents', 'workflows']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The same four steps handle every request that comes in$$, false),
  (1, $$The steps it needs cannot be known in advance$$, true),
  (2, $$It must give exactly the same output for the same input each time$$, false),
  (3, $$One model call with a good prompt already handles it well$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'chain-check-between-steps', 'easy',
         $$In prompt chaining, each model call works on the output of the call before it. What is the purpose of a check placed between two calls?$$,
         $$A poor result early in a chain spreads to every later step. A check lets the program retry, ask for help or stop while the problem is still small.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/ai-agent-design-patterns#reliability',
         ARRAY['prompt-chaining', 'validation']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$To let the two calls run at the same time$$, false),
  (1, $$To give the second call a longer context window$$, false),
  (2, $$To catch a bad result before later steps build on it$$, true),
  (3, $$To make the first call produce the same text every time$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'parallel-needs-independence', 'easy',
         $$Which subtasks are the best fit for several model calls running at the same time?$$,
         $$Work can run side by side only when no part has to wait for another. If one subtask needs the result of another, the two must run in order.$$,
         'https://openai.github.io/openai-agents-python/multi_agent/#orchestrating-via-code',
         ARRAY['parallelization', 'workflows']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Subtasks in which each one refines the result of the one before$$, false),
  (1, $$Subtasks that do not need each other's results$$, true),
  (2, $$Subtasks that all rewrite the same paragraph$$, false),
  (3, $$Subtasks whose order is fixed by the process they follow$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'step-limit-stops-endless-loop', 'easy',
         $$An agent can decide for itself when it has finished. Why should its loop still have a maximum number of steps?$$,
         $$If the agent never recognises that it is done, or can never reach the goal, the loop would go on without end. A hard limit in code stops it whatever the model decides.$$,
         'https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system#loop-pattern',
         ARRAY['stopping-conditions', 'budgets']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model needs to know the number of steps before it can call a tool$$, false),
  (1, $$A run that uses every step it is allowed gives a better answer$$, false),
  (2, $$It may never decide that it has finished, and run without end$$, true),
  (3, $$The limit makes each single step faster to complete$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'checkpoint-purpose', 'easy',
         $$What is a checkpoint in a long agent run?$$,
         $$A checkpoint stores where the run has got to. After a crash, a pause or a restart, the work continues from there and does not begin again.$$,
         'https://docs.langchain.com/oss/python/langgraph/checkpointers#why-use-checkpointers',
         ARRAY['checkpoints', 'state']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A test that compares the final answer with a known correct one$$, false),
  (1, $$Saved state from which the run can continue after it stops$$, true),
  (2, $$A rule that forbids the agent to call a certain tool$$, false),
  (3, $$A shorter version of the prompt that is used to save tokens$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'plan-first-cannot-see-results', 'medium',
         $$An agent writes its whole plan before it runs any tool, and never changes it. What is the main weakness compared with choosing each step after seeing the last result?$$,
         $$Tools often reveal something the plan did not expect, such as a missing record. An agent that acts, observes and then decides can adjust, while a fixed plan carries on regardless.$$,
         'https://docs.cloud.google.com/architecture/choose-design-pattern-agentic-ai-system#react-pattern',
         ARRAY['planning', 'replanning']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The plan must be written by a person, because a model cannot write one$$, false),
  (1, $$The plan makes it impossible to run any of the steps in parallel$$, false),
  (2, $$The plan cannot adapt to what the tools reveal along the way$$, true),
  (3, $$The plan makes the model run again after every tool result$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'approval-on-risky-calls-only', 'medium',
         $$An agent makes many harmless lookups and now and then a change that is hard to undo. Where is the best place to require human approval?$$,
         $$Approval is most useful where a mistake would be costly. Asking about every lookup slows the work and gives people many requests that do not matter, while asking only at the end is too late.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/ai-agent-design-patterns#human-participation',
         ARRAY['human-in-the-loop', 'approval']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$On every call, because only a person can judge which ones are harmless$$, false),
  (1, $$On the calls that make risky changes, while lookups run freely$$, true),
  (2, $$On the final answer only, once all the calls have been made$$, false),
  (3, $$On the first call of each run, which then covers the rest of the calls$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'error-compounds-over-steps', 'medium',
         $$An agent gets each step right 95% of the time. Errors are independent and never corrected, and every step must be right. What happens to the chance that the whole run is right as steps are added?$$,
         $$All steps must succeed, so their chances multiply: `0.95 × 0.95 × ...`. Even a small error rate per step makes a long run without correction likely to fail.$$,
         'https://huyenchip.com/2025/01/07/agents.html#agent_overview',
         ARRAY['compounding-errors', 'reliability']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It stays at 95%, as each step has the same chance as the others$$, false),
  (1, $$It rises, as the later steps average out the earlier mistakes$$, false),
  (2, $$It keeps shrinking towards zero, as the chances multiply$$, true),
  (3, $$It falls by five percentage points per step until it reaches zero$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'limit-reached-fallback', 'medium',
         $$An agent reaches its step limit before the task is finished. Which behaviour is the most useful to build in?$$,
         $$A limit needs a planned outcome. The work done so far may still help, but it must not look like a finished answer, and hard cases may need a person.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/ai-ml/guide/ai-agent-design-patterns#maker-checker-loops',
         ARRAY['stopping-conditions', 'fallback']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Raise the limit each time that it is reached, so that every run can finish in the end$$, false),
  (1, $$Return the best result so far as the answer, without mentioning the limit$$, false),
  (2, $$Delete the work so far and start the same run again from the beginning$$, false),
  (3, $$Return the best result so far, marked as unfinished, or pass it to a person$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'self-review-without-feedback', 'medium',
         $$A model answers a reasoning problem and is then asked to check its own answer, with no tool, test or other new information. Why is this a weak safeguard?$$,
         $$Nothing in the second look tells the model where it went wrong. Studies found that such self-correction often fails to help and can make results worse, while outside feedback such as a test result gives it something to act on.$$,
         'https://arxiv.org/html/2310.01798#S3',
         ARRAY['reflection', 'self-correction']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It cannot read text that it has written itself, so it only ever repeats the first answer$$, false),
  (1, $$It always finds a fault in its first answer, so the final answer is always different$$, false),
  (2, $$It judges with the same abilities that made the mistake, and may even spoil a right answer$$, true),
  (3, $$It learns the wrong answer permanently, because the review step changes its weights$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-labels-code-branches', 'medium',
         $$A model puts each request into one of five fixed categories, and ordinary code then picks the next step. What does this gain over letting the model choose every step freely?$$,
         $$Code limits the system to a small set of paths, which makes its cost and behaviour easier to predict. The label itself still comes from the model, so it can be wrong.$$,
         'https://openai.github.io/openai-agents-python/multi_agent/#orchestrating-via-code',
         ARRAY['deterministic-code', 'routing']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Every request is certain to reach the right path, as code makes the final choice$$, false),
  (1, $$Requests that fit none of the five categories are handled better than before$$, false),
  (2, $$The model no longer has to read the request, so the first step costs nothing$$, false),
  (3, $$The possible paths are known and can be tested, though a label may still be wrong$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'irreversible-step-last', 'hard',
         $$A run has several steps that can be undone and one that cannot, such as sending a legal notice. If the order is free, where should the step that cannot be undone go?$$,
         $$Until that step runs, a failure can still be repaired by undoing the others. If it runs after the checks and the risky steps, a late failure cannot leave you with something you are unable to take back.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/compensating-transaction#problems-and-considerations',
         ARRAY['irreversible-actions', 'ordering']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$After all the checks and the steps that might fail$$, true),
  (1, $$First, so that a failure there stops the run at once$$, false),
  (2, $$In the middle, so that half of the steps can still be undone$$, false),
  (3, $$Beside the others in parallel, so that the run ends sooner$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'undo-is-a-new-action', 'hard',
         $$An agent has booked a flight and a hotel, and then the car hire fails. Why is undoing the two bookings different from rolling back a database transaction?$$,
         $$A rollback makes unfinished work vanish. Here the bookings are already real, so the agent must take further actions that offset them, and those may be only partly successful.$$,
         'https://learn.microsoft.com/en-us/azure/architecture/patterns/compensating-transaction#solution',
         ARRAY['compensation', 'reversible-actions']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Each cancellation restores the exact earlier state, but takes longer to do so$$, false),
  (1, $$The bookings can be undone only if they are cancelled at the same moment$$, false),
  (2, $$The bookings undo themselves once the agent reports that the run has failed$$, false),
  (3, $$Each cancellation is a new action, which may cost a fee or fail itself$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'resume-reruns-code-before-pause', 'hard',
         $$An agent framework pauses for approval by saving its state. When it resumes, it runs the current step again from the beginning. What must be true of any code in that step before the pause?$$,
         $$The code before the pause runs once before the approval and again after it. An operation that is safe to repeat is called idempotent. Creating a record there could create it twice, so such effects belong after the pause.$$,
         'https://docs.langchain.com/oss/python/langgraph/interrupts#side-effects-called-before-interrupt-must-be-idempotent',
         ARRAY['resuming', 'idempotency']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It must finish in less time than the approval takes$$, false),
  (1, $$Running it a second time must do no harm$$, true),
  (2, $$It must not read any data, only write it$$, false),
  (3, $$It must ask for the approval twice, once in each run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'replay-needs-recorded-model-call', 'hard',
         $$Some systems recover a crashed run by running its workflow code again and reusing the recorded results of finished steps. Why must a call to a model be one of those recorded steps?$$,
         $$Replay works only if the code makes the same decisions as before. A model can answer the same prompt differently, so its first answer is recorded and reused.$$,
         'https://docs.temporal.io/workflows#resuming-a-workflow',
         ARRAY['durable-execution', 'determinism']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A new call could give a different answer and send the run down another path$$, true),
  (1, $$A new call would be refused, as a model accepts each prompt only once$$, false),
  (2, $$A model call is too slow to be made from code that runs a workflow$$, false),
  (3, $$A recorded call trains the model to give a better answer in the next run$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'crash-between-effect-and-save', 'hard',
         $$An agent saves a checkpoint after every tool call. Why does this not guarantee that a payment tool pays only once?$$,
         $$Paying and saving are two separate actions, so one can happen without the other. The resumed run sees no record of the payment and may repeat it, unless the payment service itself detects the duplicate.$$,
         'https://openai.github.io/openai-agents-python/human_in_the_loop/#recovering-after-a-crash',
         ARRAY['checkpoints', 'exactly-once']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A crash can come after the payment but before the checkpoint is saved$$, true),
  (1, $$A checkpoint stores only the messages, so it can never include a tool result$$, false),
  (2, $$A checkpoint is deleted as soon as the next tool call has started$$, false),
  (3, $$A payment is always sent twice, once to check it and once to make it$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'voting-with-shared-errors', 'hard',
         $$Three different models answer the same question, and the majority wins. Why can this protect less than expected?$$,
         $$Voting helps most when mistakes are independent, because they then tend to cancel out. Different models often fail on the same questions and in the same way, so the majority can be wrong together.$$,
         'https://arxiv.org/html/2603.06612#S4.SS1',
         ARRAY['voting', 'correlated-errors']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Models copy each other's answers while they are producing their own$$, false),
  (1, $$A majority of three is never reached, as models rarely agree on anything$$, false),
  (2, $$The vote always picks the answer of the least capable of the models$$, false),
  (3, $$Models often share the same mistakes, so a wrong answer can still win$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'plan-in-plain-language', 'hard',
         $$A planner can write steps in plain language ("find last week's best seller") or as exact function names. What is the trade-off of plain language?$$,
         $$Exact names tie the plan to one version of the tools. Plain steps are more robust, but something must still translate each one into a real call.$$,
         'https://huyenchip.com/2025/01/07/agents.html#planning_granularity',
         ARRAY['planning', 'granularity']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Plans survive changes to the tools, but need a further step to become calls$$, true),
  (1, $$Plans can be run directly as they are, but break when a tool is renamed$$, false),
  (2, $$Plans are always correct, but the model needs far longer to write them$$, false),
  (3, $$Plans need no tools at all, but can only be carried out by a person$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'upfront-plan-saves-tokens', 'hard',
         $$One agent plans all its tool calls in a single model call. Another calls the model again after every tool result. Why does the first often use far fewer input tokens?$$,
         $$Each model call must include what came before, so the instructions and earlier results are paid for again and again. Planning once avoids most of that, at the price of not adapting along the way.$$,
         'https://arxiv.org/html/2305.18323#S2.SS2',
         ARRAY['planning', 'token-cost']
  FROM topics WHERE slug = 'agentic-development'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The tools return shorter results when they are all planned in advance$$, false),
  (1, $$The model can leave out the tool results from its final answer$$, false),
  (2, $$The tool calls run one after another, so fewer of them are needed$$, false),
  (3, $$The instructions and the growing history are not sent again at every step$$, true)
) AS v(position, text, is_correct);
