WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'few-manual-tries-weak-evidence', 'easy',
         $$A developer changes a prompt and tries three questions by hand. All three answers look good. Why is this weak evidence that the application got better?$$,
         $$Fixing one kind of answer can quietly break another. A larger fixed set of test cases, run before and after the change, makes such losses visible.$$,
         'https://hamel.dev/blog/posts/evals/#case-study-lucy-a-real-estate-ai-assistant',
         ARRAY['test-sets', 'basics']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Answers count as evidence only after another model has graded them$$, false),
  (1, $$A prompt change has no effect until the model has been trained again$$, false),
  (2, $$Other kinds of question may have got worse without anyone noticing$$, true),
  (3, $$A model gives its best answers to the first few questions it is asked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fixed-failure-kept-as-test', 'easy',
         $$A support assistant gave a customer a wrong answer about refunds, and the team fixes it. Why add that conversation to the test set as well?$$,
         $$A case that guards something that once failed is a regression test. Real failures also show how people actually use the application, which invented cases can miss.$$,
         'https://langfuse.com/docs/evaluation/core-concepts#the-evaluation-loop',
         ARRAY['test-sets', 'regression']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A later change that brings the failure back will be noticed$$, true),
  (1, $$The model learns the right answer each time the tests run$$, false),
  (2, $$The test set needs as many failed cases as passed ones$$, false),
  (3, $$The assistant can then reuse the stored answer for customers$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'exact-match-grader-fit', 'easy',
         $$An automatic check marks an answer as right only if it equals the expected text exactly. Which task suits it best?$$,
         $$Exact matching is cheap and gives the same verdict every time, but it needs a task with one known right answer. Open-ended writing has many good answers, and nearly all of them would fail.$$,
         'https://platform.claude.com/docs/en/test-and-evaluate/develop-tests#example-evals',
         ARRAY['graders', 'exact-match']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Writing a friendly reply to a customer's complaint$$, false),
  (1, $$Summarising a long report in one short paragraph$$, false),
  (2, $$Suggesting a few names for a new product$$, false),
  (3, $$Sorting a ticket into one of five categories$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'rubric-definition', 'easy',
         $$People or models are asked to grade a chatbot's answers. What is a rubric?$$,
         $$A rubric says what to look for, such as whether the answer follows the refund policy. Different graders then judge by the same standard.$$,
         'https://hamel.dev/blog/posts/evals-faq/#q-do-i-need-a-reference-answer-before-annotating-data',
         ARRAY['graders', 'rubrics']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The average score that the chatbot reached over all answers$$, false),
  (1, $$The set of criteria that graders judge each answer against$$, true),
  (2, $$A model answer that the chatbot has to repeat word for word$$, false),
  (3, $$The list of questions that are put to the chatbot in the test$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'offline-versus-online-evaluation', 'easy',
         $$How does online evaluation of an AI application differ from offline evaluation?$$,
         $$Offline evaluation runs on chosen cases before release, often with known right answers. Online evaluation watches real traffic, where unexpected problems show up but the right answer is usually not known.$$,
         'https://docs.langchain.com/langsmith/evaluation-concepts#offline-and-online-evaluations',
         ARRAY['offline-evaluation', 'online-evaluation']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It scores real requests in live use, not a prepared set of test cases$$, true),
  (1, $$It is done by people, while offline evaluation is always done by a model$$, false),
  (2, $$It retrains the model on each request, while offline evaluation does not$$, false),
  (3, $$It checks the speed of the answers, while offline evaluation checks quality$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'span-definition', 'easy',
         $$An AI application records each request as a trace, which is made of spans. What is a span?$$,
         $$A span covers one operation, with its start, its end and details about it. The spans of a request share a trace ID and form a tree, so you can see which step was slow or went wrong.$$,
         'https://opentelemetry.io/docs/concepts/signals/traces/#spans',
         ARRAY['traces', 'spans']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The time that passed between two requests from the same user$$, false),
  (1, $$A group of requests that failed for the same kind of reason$$, false),
  (2, $$One step of the work, such as a single model call or search$$, true),
  (3, $$The largest amount of text that the model can read at once$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'guardrail-metrics-in-ab-test', 'easy',
         $$An A/B test gives some live users a new prompt and the others the old one. The goal is to solve more requests. Why also track cost and response time?$$,
         $$Measures that a change is not meant to improve, but must not harm, are called guardrail metrics. They show when a gain in the main goal is paid for somewhere else.$$,
         'https://www.microsoft.com/en-us/research/articles/patterns-of-trustworthy-experimentation-during-experiment-stage/',
         ARRAY['ab-tests', 'guardrail-metrics']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Cost and response time show whether the answers are correct$$, false),
  (1, $$The test is valid only if both prompts cost exactly the same$$, false),
  (2, $$They decide which of the users are shown the new prompt$$, false),
  (3, $$The new prompt may reach the goal but make other things worse$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'code-graded-by-running-tests', 'medium',
         $$Why is code written by a model usually graded by running tests, and not by how closely its text matches a reference solution?$$,
         $$What matters is what the code does. Measures of text similarity can score a broken near copy above a correct program that is written differently.$$,
         'https://ar5iv.labs.arxiv.org/html/2107.03374#S2.SS1',
         ARRAY['graders', 'code-based']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Running tests also shows whether the code is easy for people to read$$, false),
  (1, $$Correct programs can look very different, and a near copy can be broken$$, true),
  (2, $$Passing the tests proves that the code is right for every possible input$$, false),
  (3, $$A reference solution cannot be compared with code in an automatic way$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-judge-position-bias', 'medium',
         $$A model judge is shown two answers and picks the better one. Why ask it a second time with the two answers in the opposite order?$$,
         $$Many model judges lean towards the first or the second place. If the verdict flips with the order, it can be counted as a tie.$$,
         'https://arxiv.org/html/2306.05685v4#S3.SS4',
         ARRAY['model-judges', 'pairwise', 'bias']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It remembers its first choice and can now correct it$$, false),
  (1, $$It needs two readings to understand the longer answer$$, false),
  (2, $$It only loads the two answers during the first request$$, false),
  (3, $$It may favour a position, whatever the answers say$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'model-judge-length-bias', 'medium',
         $$A model judge prefers your new version in most comparisons. The new answers are also much longer than the old ones. What should you check before trusting the result?$$,
         $$Model judges tend to prefer longer answers even when the extra text adds nothing. Comparing answers of similar length, or correcting for length, shows whether the quality really rose.$$,
         'https://arxiv.org/html/2404.04475#S1',
         ARRAY['model-judges', 'pairwise', 'bias']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Whether the judge rewards length even when it adds nothing$$, true),
  (1, $$Whether the judge works faster than your new version$$, false),
  (2, $$Whether the judge was trained more recently than your version$$, false),
  (3, $$Whether the longer answers really use more tokens than the old ones$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'benchmark-contamination', 'medium',
         $$The questions and answers of a public benchmark were part of a model's training data. What does a high score on that benchmark tell you?$$,
         $$This is called contamination. The model may have memorised the test, so its score overstates how well it handles questions it has never seen.$$,
         'https://arxiv.org/abs/2310.18018',
         ARRAY['benchmarks', 'contamination']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$That the model will do just as well on new questions of the same kind$$, false),
  (1, $$That the benchmark has become too easy for every other model as well$$, false),
  (2, $$Less than it seems, because the model may be recalling the answers$$, true),
  (3, $$As much as before, because training leaves no trace of single texts$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'any-attempt-succeeds-metric', 'medium',
         $$A benchmark counts a task as solved if at least one of an agent's ten attempts succeeds. For which use is this score most misleading?$$,
         $$The score shows that the agent can succeed, not that it usually does. When every attempt matters, measure how often a single attempt succeeds, or how often several attempts all succeed.$$,
         'https://arxiv.org/html/2406.12045#S3.p7',
         ARRAY['agents', 'repeated-trials', 'reliability']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Writing code where tests can pick out the attempt that works$$, false),
  (1, $$Making bookings where each customer gets only one attempt$$, true),
  (2, $$Solving puzzles where a right answer is easy to spot$$, false),
  (3, $$Searching for a proof that a program can check for mistakes$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'simulated-user-for-conversations', 'medium',
         $$A test of a chat assistant sends the same fixed list of user messages, one after another. What can go wrong when the assistant replies differently from last time?$$,
         $$What a user says next depends on what the assistant has just said. Tests of conversations therefore often let a second model play the user, with a goal to pursue.$$,
         'https://adk.dev/evaluate/user-sim/',
         ARRAY['conversations', 'simulated-users']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The assistant copies its replies from the previous run$$, false),
  (1, $$The final result can no longer be checked in any way$$, false),
  (2, $$The assistant refuses to go on with the conversation$$, false),
  (3, $$The next message may not fit the conversation any more$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'judge-compared-with-human-agreement', 'hard',
         $$A model judge agrees with your experts on 80% of the answers. What do you most need to know to tell whether that is good?$$,
         $$Experts also disagree with each other on unclear cases. If two experts agree about 80% of the time, the judge does about as well as another expert would.$$,
         'https://eugeneyan.com/writing/llm-evaluators#key-considerations-before-adopting-an-llm-evaluator',
         ARRAY['model-judges', 'human-graders', 'agreement']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$How large the judge is compared with the model it grades$$, false),
  (1, $$How often any two of your experts agree with each other$$, true),
  (2, $$How long the experts took to grade each of the answers$$, false),
  (3, $$How well the judge would do the graded tasks itself$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'paired-comparison-same-cases', 'hard',
         $$Two versions of an application run on the same test cases. Why is it sharper to study the score difference case by case than to compare the two averages as if they came from separate tests?$$,
         $$Much of the spread in scores comes from the cases themselves. Subtracting case by case removes the part that both versions share, so a small real difference stands out more clearly from chance.$$,
         'https://arxiv.org/html/2411.00640#S4.SS2',
         ARRAY['statistics', 'paired-comparison', 'uncertainty']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Cases tend to be easy or hard for both versions, and pairing cancels this out$$, true),
  (1, $$Each case then counts twice, so the test set is in effect twice as large$$, false),
  (2, $$It corrects for test cases that do not look like the requests of real users$$, false),
  (3, $$The two averages would hide which of the versions has the higher score$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'repeats-versus-new-cases', 'hard',
         $$You run 20 test cases 50 times each and get 1,000 results. Why do they say less about overall quality than 1,000 different cases run once each?$$,
         $$Uncertainty has two sources: the model's random variation and the choice of cases. Repeats shrink only the first, so treating all 1,000 results as independent makes the score look far more certain than it is.$$,
         'https://arxiv.org/html/2411.00640#S3.SS1',
         ARRAY['statistics', 'repeated-trials', 'uncertainty']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The model gets to know the 20 cases, so the later results come out too high$$, false),
  (1, $$The 50 results for one case are always the same, because the input is the same$$, false),
  (2, $$Repeats average out the model's randomness but still cover only 20 situations$$, true),
  (3, $$An average has a meaning only if every result in it comes from a different case$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'judge-score-as-target', 'hard',
         $$A team keeps rewriting a prompt to raise the score that one model judge gives. The score keeps rising, but users grow less happy. What explains this best?$$,
         $$The judge's score only stands in for what users want. Push hard enough on a stand-in and it stops tracking the real goal, an effect known as Goodhart's law. Fresh human checks reveal the gap.$$,
         'https://openai.com/index/measuring-goodharts-law/',
         ARRAY['metrics', 'goodhart']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The judge learns from each rewrite and slowly becomes more generous$$, false),
  (1, $$The score reacts to improvements later than the opinion of the users does$$, false),
  (2, $$The rewrites exploit gaps between the judge's score and what users value$$, true),
  (3, $$The judge's score was random from the start, so it could only go up$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'leftovers-from-earlier-attempts', 'hard',
         $$An agent tries the same task ten times. Its model stays unchanged and it starts each attempt with an empty memory, but always in the same folder. Later attempts score better. What should you suspect first?$$,
         $$Shared files let one attempt affect the next, so the scores no longer measure the agent alone. Starting every attempt from a clean environment keeps the attempts independent.$$,
         'https://www.anthropic.com/research/demystifying-evals-for-ai-agents#design-the-eval-harness-and-graders',
         ARRAY['agents', 'clean-environments']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It finds useful files that earlier attempts left behind$$, true),
  (1, $$The model has learned the task from its earlier attempts$$, false),
  (2, $$The grader gives higher scores to work it has seen before$$, false),
  (3, $$The task gets easier each time the same prompt is sent$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'user-ratings-reward-agreement', 'hard',
         $$A team tunes its assistant only to get more thumbs-up from users. Why can the answers become less truthful?$$,
         $$People often rate an answer higher when it matches their own view or is written convincingly. Tuning on such ratings can teach a model to flatter, which is known as sycophancy.$$,
         'https://arxiv.org/abs/2310.13548',
         ARRAY['user-feedback', 'bias', 'sycophancy']
  FROM topics WHERE slug = 'ai-evaluation'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$People press thumbs-up only for answers whose facts they have looked up elsewhere$$, false),
  (1, $$People sometimes prefer a convincing answer that matches their view to a true one$$, true),
  (2, $$Thumbs-up ratings are random, so tuning on them changes the answers at random$$, false),
  (3, $$Ratings can be collected only for short answers, which have no room for facts$$, false)
) AS v(position, text, is_correct);
