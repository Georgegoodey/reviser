WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agents-md-purpose', 'easy',
         $$What is an `AGENTS.md` file in a repository for?$$,
         $$It is an open format that many coding agents read. It holds build steps, test commands and conventions that agents need but that would clutter a README written for people.$$,
         'https://agents.md/#why',
         ARRAY['agents-md', 'instructions']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Listing the coding agents that are allowed to open the repository, and who runs them$$, false),
  (1, $$Keeping a log of every change that an agent has made$$, false),
  (2, $$Telling coding agents how to build, test and change the project$$, true),
  (3, $$Replacing the README, so that people and agents read one file$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'agent-check-it-can-run', 'easy',
         $$Why does it help to give a coding agent a test command that it can run itself?$$,
         $$A check that comes back pass or fail lets the agent notice a mistake, fix it and run the check again. Without one, it can only stop when the work looks done.$$,
         'https://code.claude.com/docs/en/best-practices#give-claude-a-check-to-run',
         ARRAY['verification', 'tests']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$It can see a failure and fix it before handing over$$, true),
  (1, $$Passing tests prove that the code contains no bugs$$, false),
  (2, $$It no longer has to read the code that it is changing$$, false),
  (3, $$Its answers become the same every time it is asked$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'worktree-per-parallel-agent', 'easy',
         $$Several coding agents work on one Git repository at the same time. What does giving each its own worktree (a separate checkout) achieve?$$,
         $$Each agent edits, builds and tests its own copy of the files. The branches can still conflict later, when they are merged.$$,
         'https://cursor.com/blog/agent-best-practices#native-worktree-support',
         ARRAY['git-worktree', 'parallel-agents']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The finished branches can no longer conflict when merged$$, false),
  (1, $$Every agent sees the others' edits as they are made$$, false),
  (2, $$The agents cannot read any files outside their own checkout$$, false),
  (3, $$The agents do not overwrite each other's files$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'small-agent-changes', 'easy',
         $$Why ask a coding agent for several small, self-contained changes instead of one huge change?$$,
         $$Reviewers read small changes more thoroughly and can see their effect more easily. If one turns out to be wrong, less work is lost and it is simpler to roll back.$$,
         'https://google.github.io/eng-practices/review/developer/small-cls.html#why',
         ARRAY['review', 'small-changes']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Git refuses to merge a change that touches many files$$, false),
  (1, $$Each one is easier to review properly and to undo$$, true),
  (2, $$Small changes do not need tests of their own$$, false),
  (3, $$A small change cannot introduce a bug$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'plan-before-editing', 'easy',
         $$For which task is it most worthwhile to agree a plan with a coding agent before it edits any code?$$,
         $$When a task is complex or ambiguous, a plan brings out wrong assumptions while they are still cheap to correct. Small, familiar changes can go straight to coding.$$,
         'https://learn.chatgpt.com/guides/best-practices#plan-first-for-difficult-tasks',
         ARRAY['planning']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A spelling mistake in one error message, with the exact file and line already given$$, false),
  (1, $$A failing test whose cause and fix you already know$$, false),
  (2, $$A vaguely described feature that affects many parts of the system$$, true),
  (3, $$A routine version bump that the agent has done before$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'instruction-file-what-to-include', 'medium',
         $$A coding agent reads a repository's instruction file at the start of every task. Which line most deserves a place in it?$$,
         $$Every line takes some of the agent's attention, so the file should hold what the agent could not work out from the code. General advice, facts already in other files and old history do not help.$$,
         'https://code.claude.com/docs/en/best-practices#keep-claude-md-short',
         ARRAY['agents-md', 'instructions', 'context']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$"Write clean, readable code and follow good engineering practice"$$, false),
  (1, $$"`src/legacy` is still in use, but do not copy its patterns"$$, true),
  (2, $$"The project's dependencies are listed in `package.json`"$$, false),
  (3, $$"In May we fixed the login bug by adding a missing null check"$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'skill-loading-on-demand', 'medium',
         $$In the open Agent Skills format, a skill is a folder with a `SKILL.md` file of instructions. An agent has fifty skills installed. What does it normally load at startup?$$,
         $$The name and description are just enough to tell when a skill is relevant. The full instructions are read when a task matches, and extra files only when they are needed.$$,
         'https://agentskills.io/specification#progressive-disclosure',
         ARRAY['agent-skills', 'context']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The full instructions of every skill, but none of their scripts$$, false),
  (1, $$Nothing at all, until the user asks for a skill by name$$, false),
  (2, $$The full instructions of the skills it used last$$, false),
  (3, $$Only the name and description of each skill$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'reviewer-always-finds-something', 'medium',
         $$You ask a second agent to look for problems in a change that a coding agent has made. Why should you not simply fix everything it reports?$$,
         $$Some findings will be matters of taste or cases that cannot happen, and fixing them adds needless code. Ask for gaps that affect correctness, and judge each finding.$$,
         'https://code.claude.com/docs/en/best-practices#review-against-your-spec',
         ARRAY['review', 'agent-reviewer']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$A reviewer told to find problems tends to report some even in good code$$, true),
  (1, $$An agent cannot find real mistakes in code that was written by another agent$$, false),
  (2, $$A finding counts only if the agent that wrote the code agrees with it$$, false),
  (3, $$A second agent sees only the files that the first agent left unchanged$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'fresh-chat-after-repeated-mistakes', 'medium',
         $$In one long conversation, a coding agent keeps making the same mistake, and your corrections do not help. What is usually the best next step?$$,
         $$Failed attempts and old details pile up in a long conversation and distract the agent. A new one starts without them, and you can put what you have learned into the task.$$,
         'https://cursor.com/blog/agent-best-practices#when-to-start-a-new-conversation',
         ARRAY['context', 'conversations']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Repeat the last correction in the same conversation, but in stronger words$$, false),
  (1, $$Ask the agent to go on until it notices the mistake itself$$, false),
  (2, $$Start a new conversation with a clearer description of the task$$, true),
  (3, $$Paste the whole conversation into the next message as a reminder$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'sandbox-needs-network-limit', 'hard',
         $$A coding agent's sandbox blocks writing outside the project. Commands can still read the whole disk and use the network. Which attack by injected instructions is still possible?$$,
         $$Stealing data needs only reading and a way out. That is why a sandbox should limit both files and network access.$$,
         'https://www.anthropic.com/research/claude-code-sandboxing#sandboxing-a-safer-and-more-autonomous-approach',
         ARRAY['sandbox', 'network', 'prompt-injection']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Reading a private key and sending it to the attacker$$, true),
  (1, $$Adding a program that starts whenever the computer is switched on$$, false),
  (2, $$Deleting the files of your other projects$$, false),
  (3, $$None, because the agent can change only the project$$, false)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'credential-outside-sandbox', 'hard',
         $$A coding agent in a sandbox must push its work to a Git server. Which design best protects the login token if injected instructions take control of the agent?$$,
         $$Anything inside the sandbox can be read by an agent that has been taken over. If a proxy outside checks each push and adds the token itself, the agent never holds the token.$$,
         'https://www.anthropic.com/research/claude-code-sandboxing#claude-code-on-the-web-running-claude-code-securely-in-the-cloud',
         ARRAY['secrets', 'sandbox']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$The token is an environment variable, and the instructions say never to print it$$, false),
  (1, $$The token is in a file that Git is told to ignore$$, false),
  (2, $$The token is stored encrypted in the sandbox, with its key beside it$$, false),
  (3, $$A proxy outside the sandbox adds the token to pushes that it allows$$, true)
) AS v(position, text, is_correct);

WITH q AS (
  INSERT INTO mc_questions (topic_id, key, difficulty, front, explanation, source, tags)
  SELECT id, 'passing-tests-after-agent-fix', 'hard',
         $$You told a coding agent to make a failing test suite pass, and now it does. Why is this alone weak evidence that the code is right?$$,
         $$Changing, skipping or deleting a test also turns the suite green. Check what the change did to the tests before you trust the result.$$,
         'https://docs.github.com/en/copilot/tutorials/review-ai-generated-code#5-spot-ai-specific-pitfalls',
         ARRAY['review', 'tests']
  FROM topics WHERE slug = 'coding-agents'
  RETURNING id
)
INSERT INTO mc_choices (question_id, position, text, is_correct)
SELECT q.id, v.position, v.text, v.is_correct
FROM q CROSS JOIN (VALUES
  (0, $$Tests cannot find errors in code that a model has written$$, false),
  (1, $$The agent may have weakened the tests instead of fixing the code$$, true),
  (2, $$A test run counts only when a person starts it$$, false),
  (3, $$A passing test suite shows only that the code compiles$$, false)
) AS v(position, text, is_correct);
